package  main     // gsl_integration

import "core:c"
import "core:fmt"
import "core:math"


// Odin Bindings for C lib GSL (GNU Scientific Library)
//
// This block binds the necessary functions and types from the GSL integration
// header (<gsl/gsl_integration.h>). We tell the Odin compiler to link against
// the 'gsl' and 'gslcblas' libraries, which is what GSL requires.


// `gsl_integration_workspace` is an opaque struct in C. We define it
// as a distinct rawptr in Odin to give it a unique type.
gsl_integration_workspace :: distinct rawptr

// `gsl_function` is a C struct that holds the function to integrate
// and any associated parameters.
gsl_function :: struct {

	// The function pointer. C `double (*)(double, void *)` becomes
	// `proc(f64, rawptr) -> f64` in Odin.
	function: proc( x : f64, param : rawptr ) -> f64,

	// Parameters to pass to the function. C `void *` becomes `rawptr`.
	params:   rawptr,
}

when ODIN_OS == .Linux do foreign import my_gsl {
        "system:gsl",
        "system:gslcblas",
    }

@(default_calling_convention="c")
foreign my_gsl {

	// C: gsl_integration_workspace * gsl_integration_workspace_alloc(size_t n);
	gsl_integration_workspace_alloc :: proc( n: u64 ) -> ^gsl_integration_workspace ---

	// C: void gsl_integration_workspace_free(gsl_integration_workspace * w);
	gsl_integration_workspace_free :: proc( w: ^gsl_integration_workspace ) ---

	/*
	C: int gsl_integration_qags(const gsl_function * f,
	                            double a, double b,
	                            double epsabs, double epsrel, size_t limit,
	                            gsl_integration_workspace * workspace,
	                            double * result, double * error);
	*/
	gsl_integration_qags :: proc(
		f:        ^gsl_function,
		a:        f64,
		b:        f64,
		epsabs:   f64,
		epsrel:   f64,
		limit:    u64,
		workspace: ^gsl_integration_workspace,
		result:   ^f64,
		error:    ^f64,
	) -> c.int ---

}


// The Odin equivalent of the C function to integrate: sin(x).
// Its signature must match the `function` pointer type in `gsl.gsl_function`.
f :: proc( x: f64, params: rawptr ) -> f64 {

    // We ignore the params pointer, just like in the C example.
	// `_ = params` silences the "unused variable" warning.
	_ = params
	return math.sin(x)
}

main :: proc() {

    /* 1) Allocate an integration workspace of size 1000 */
	w := gsl_integration_workspace_alloc( 1000 )

	/* 6) Free the workspace (using defer for automatic cleanup) */
	// In Odin, we use `defer` to ensure resources are freed when the
	// procedure exits, preventing memory leaks. This is more robust
	// than remembering to call free() at the end of the function.
	defer gsl_integration_workspace_free( w )

	/* 2) Set up the gsl_function struct */
	F: gsl_function
	F.function = f
	F.params   = nil // Odin's equivalent of C's NULL for rawptr

	/* 3) Variables to hold the result and estimated error */
	result, error: f64

	/* 4) Perform the integration from x=0 to x=π */
	status := gsl_integration_qags(
		& F,
		0.0,
		math.PI, // Use Odin's built-in PI constant
		0.0,     // absolute error tolerance
		1e-7,    // relative error tolerance
		1000,    // workspace size / subinterval limit
		w,
		&result,
		&error,
	)

	// It's good practice to check the return status of GSL functions.
	if status != 0 {

		fmt.eprintf( "GSL integration failed with status code: %d\n", status )
		return
	}

	/* 5) Print out the results */
	fmt.printf( "Integral of sin(x) from 0 to pi = %.8f\n", result )
	fmt.printf( "Estimated error                  = %.8f\n", error )

	// The expected result is -cos( π ) - ( -cos( 0 ) ) = -( -1 ) - ( -1 ) = 2
	fmt.printf( "Expected result                  = %.8f\n", 2.0 )
}

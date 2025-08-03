package  main     // gsl_integration

import "core:c"
import "core:fmt"
import "core:math"


//  Odin Bindings for C lib GSL (GNU Scientific Library)
//
// We tell the Odin compiler to link against
// the 'gsl' and 'gslcblas' libraries, which is what GSL requires.

when ODIN_OS == .Linux do foreign import my_gsl {
        "system:gsl",
        "system:gslcblas",
    }

@(default_calling_convention="c")
foreign my_gsl {

    gsl_sf_bessel_J0 :: proc ( x : f64 ) -> f64 ---
}

main :: proc ( ) {

    x : f64 = 5.0;
    y : f64 = gsl_sf_bessel_J0( x )
    fmt.printfln( "J0( %f ) = %.18f\n", x, y )

    // Result
    // J0(5) = -1.775967713143382642e-01
}

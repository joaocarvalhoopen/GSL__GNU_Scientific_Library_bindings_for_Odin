// gsl_poly.odin

package gsl_odin

import "core:fmt"
import "core:math"
// import "core:math/cmplx"

import cl "core:c"
import "core:c/libc"

import "core:strings"

// Odin Bindings for C lib GSL (GNU Scientific Library)
//
// We tell the Odin compiler to link against
// the 'gsl' and 'gslcblas' libraries, which is what GSL requires.

when ODIN_OS == .Linux do foreign import my_gsl {
        "system:gsl",
        "system:gslcblas",
    }

@(default_calling_convention="c")
foreign my_gsl {


    /* Evaluate polynomial
    *
    * c[0] + c[1] x + c[2] x^2 + ... + c[len-1] x^(len-1)
    *
    * exceptions: none
    */

    /* real polynomial, real x */
    // INLINE_DECL double gsl_poly_eval(const double c[], const int len, const double x);
    gsl_poly_eval :: proc ( c : [ ^ ]f64, len : cl.int, x : f64 ) -> f64 ---

    /* real polynomial, complex x */
    // INLINE_DECL gsl_complex gsl_poly_complex_eval (const double c [], const int len, const gsl_complex z);
    gsl_poly_complex_eval :: proc ( c : [ ^ ]f64, len : cl.int, z : gsl_complex ) -> gsl_complex ---

    /* complex polynomial, complex x */
    // INLINE_DECL gsl_complex gsl_complex_poly_complex_eval (const gsl_complex c [], const int len, const gsl_complex z);
    gsl_complex_poly_complex_eval :: proc ( c : [ ^ ]gsl_complex, len : cl.int, z : gsl_complex ) -> gsl_complex ---

    // int gsl_poly_eval_derivs(const double c[], const size_t lenc, const double x, double res[], const size_t lenres);
    gsl_poly_eval_derivs :: proc ( c : [ ^ ]f64, lenc : size_t, x : f64, res : [ ^ ]f64, lenres : size_t ) -> cl.int ---


    /*

    #ifdef HAVE_INLINE
    INLINE_FUN
    double
    gsl_poly_eval(const double c[], const int len, const double x)
    {
    int i;
    double ans = c[len-1];
    for(i=len-1; i>0; i--) ans = c[i-1] + x * ans;
    return ans;
    }

    INLINE_FUN
    gsl_complex
    gsl_poly_complex_eval(const double c[], const int len, const gsl_complex z)
    {
    int i;
    gsl_complex ans;
    GSL_SET_COMPLEX (&ans, c[len-1], 0.0);
    for(i=len-1; i>0; i--) {
        /* The following three lines are equivalent to
        ans = gsl_complex_add_real (gsl_complex_mul (z, ans), c[i-1]);
        but faster */
        double tmp = c[i-1] + GSL_REAL (z) * GSL_REAL (ans) - GSL_IMAG (z) * GSL_IMAG (ans);
        GSL_SET_IMAG (&ans, GSL_IMAG (z) * GSL_REAL (ans) + GSL_REAL (z) * GSL_IMAG (ans));
        GSL_SET_REAL (&ans, tmp);
    }
    return ans;
    }

    INLINE_FUN
    gsl_complex
    gsl_complex_poly_complex_eval(const gsl_complex c[], const int len, const gsl_complex z)
    {
    int i;
    gsl_complex ans = c[len-1];
    for(i=len-1; i>0; i--) {
        /* The following three lines are equivalent to
        ans = gsl_complex_add (c[i-1], gsl_complex_mul (x, ans));
        but faster */
        double tmp = GSL_REAL (c[i-1]) + GSL_REAL (z) * GSL_REAL (ans) - GSL_IMAG (z) * GSL_IMAG (ans);
        GSL_SET_IMAG (&ans, GSL_IMAG (c[i-1]) + GSL_IMAG (z) * GSL_REAL (ans) + GSL_REAL (z) * GSL_IMAG (ans));
        GSL_SET_REAL (&ans, tmp);
    }
    return ans;
    }
    #endif /* HAVE_INLINE */

    */


    /* Work with divided-difference polynomials, Abramowitz & Stegun 25.2.26 */

    // int gsl_poly_dd_init (double dd[], const double x[], const double y[], size_t size);
    gsl_poly_dd_init :: proc ( dd : [ ^ ]f64, x : [ ^ ]f64, y : [ ^ ]f64, size : size_t ) -> cl.int ---

    // INLINE_DECL double gsl_poly_dd_eval (const double dd[], const double xa[], const size_t size, const double x);
    gsl_poly_dd_eval :: proc ( dd : [ ^ ]f64, xa : [ ^ ]f64, size : size_t, x : f64 ) -> f64 ---

    /*
    #ifdef HAVE_INLINE
    INLINE_FUN
    double
    gsl_poly_dd_eval(const double dd[], const double xa[], const size_t size, const double x)
    {
    size_t i;
    double y = dd[size - 1];
    for (i = size - 1; i--;) y = dd[i] + (x - xa[i]) * y;
    return y;
    }
    #endif /* HAVE_INLINE */

*/

    // int gsl_poly_dd_taylor (double c[], double xp, const double dd[], const double x[], size_t size, double w[]);
    gsl_poly_dd_taylor :: proc ( c : [ ^ ]f64, xp : f64, dd : [ ^ ]f64, x : [ ^ ]f64, size : size_t, w : [ ^ ]f64 ) -> cl.int ---

    // int gsl_poly_dd_hermite_init (double dd[], double z[], const double xa[], const double ya[], const double dya[], const size_t size);
    gsl_poly_dd_hermite_init :: proc ( dd : [ ^ ]f64, z : [ ^ ]f64, xa : [ ^ ]f64, ya : [ ^ ]f64, dya : [ ^ ]f64, size : size_t ) -> cl.int ---

    /* Solve for real or complex roots of the standard quadratic equation,
    * returning the number of real roots.
    *
    * Roots are returned ordered.
    */
    // int gsl_poly_solve_quadratic (double a, double b, double c, double * x0, double * x1);
    gsl_poly_solve_quadratic :: proc ( a : f64, b : f64, c : f64, x0 : ^f64, x1 : ^f64 ) -> cl.int ---

    // int gsl_poly_complex_solve_quadratic (double a, double b, double c, gsl_complex * z0, gsl_complex * z1);
    gsl_poly_complex_solve_quadratic :: proc ( a : f64, b : f64, c : f64, z0 : ^gsl_complex, z1 : ^gsl_complex ) -> cl.int ---


    /* Solve for real roots of the cubic equation
    * x^3 + a x^2 + b x + c = 0, returning the
    * number of real roots.
    *
    * Roots are returned ordered.
    */
    // int gsl_poly_solve_cubic (double a, double b, double c, double * x0, double * x1, double * x2);
    gsl_poly_solve_cubic :: proc ( a : f64, b : f64, c : f64, x0 : ^f64, x1 : ^f64, x2 : ^f64 ) -> cl.int ---


    // int gsl_poly_complex_solve_cubic (double a, double b, double c, gsl_complex * z0, gsl_complex * z1, gsl_complex * z2);
    gsl_poly_complex_solve_cubic :: proc ( a : f64, b : f64, c : f64, z0 : ^gsl_complex, z1 : ^gsl_complex, z2 : ^gsl_complex ) -> cl.int ---


    /* Solve for the complex roots of a general real polynomial */

    /*

    typedef struct {
        size_t nc ;
        double * matrix ;
    } gsl_poly_complex_workspace ;

    */

    // gsl_poly_complex_workspace * gsl_poly_complex_workspace_alloc (size_t n);
    gsl_poly_complex_workspace_alloc :: proc ( n : size_t ) -> ^gsl_poly_complex_workspace ---

    // void gsl_poly_complex_workspace_free (gsl_poly_complex_workspace * w);
    gsl_poly_complex_workspace_free :: proc (  w : ^gsl_poly_complex_workspace ) ---

    // int gsl_poly_complex_solve (const double * a, size_t n, gsl_poly_complex_workspace * w, gsl_complex_packed_ptr z);
    gsl_poly_complex_solve :: proc ( a : [^]f64, n : size_t, w : ^gsl_poly_complex_workspace, z : [^]gsl_complex ) -> cl.int ---

}

gsl_poly_complex_workspace :: struct {

    nc       : size_t,
    matrix_a : [^]f64
}


// Nicier Odin

/* real polynomial, real x */
// INLINE_DECL double gsl_poly_eval(const double c[], const int len, const double x);
gsl_poly_eval_od :: proc ( c : [ ]f64, x : f64 ) -> f64 {

    return gsl_poly_eval( raw_data( c ), cl.int( len( c ) ), x )
}

// Nicier Odin

/* real polynomial, complex x */
// INLINE_DECL gsl_complex gsl_poly_complex_eval (const double c [], const int len, const gsl_complex z);
gsl_poly_complex_eval_od :: proc ( c : [  ]f64, len_a : cl.int, z : gsl_complex ) -> gsl_complex {

    return gsl_poly_complex_eval( raw_data( c ), cl.int( len( c ) ), z )
}

// Nicier Odin

/* complex polynomial, complex x */
// INLINE_DECL gsl_complex gsl_complex_poly_complex_eval (const gsl_complex c [], const int len, const gsl_complex z);
gsl_complex_poly_complex_eval_od :: proc ( c : [ ]gsl_complex, len_a : cl.int, z : gsl_complex ) -> gsl_complex  {

    return gsl_complex_poly_complex_eval( raw_data( c ), cl.int( len( c ) ), z )
}

// Nicier Odin

// int gsl_poly_eval_derivs(const double c[], const size_t lenc, const double x, double res[], const size_t lenres);
gsl_poly_eval_derivs_od :: proc ( c : [ ]f64, x : f64, res : [ ]f64 ) -> cl.int  {

    len_c  := len( c )
    len_res := len( res )
    return gsl_poly_eval_derivs( raw_data( c ), len_c, x, raw_data( res ), len_res )
}

// Nicier Odin

// int gsl_poly_dd_init (double dd[], const double x[], const double y[], size_t size);
gsl_poly_dd_init_od :: proc ( dd : [ ]f64, x : [ ]f64, y : [ ]f64, size : size_t ) -> cl.int {

    return gsl_poly_dd_init( raw_data( dd ), raw_data( x ), raw_data( y ), size )
}

// Nicier Odin

// INLINE_DECL double gsl_poly_dd_eval (const double dd[], const double xa[], const size_t size, const double x);
gsl_poly_dd_eval_od :: proc ( dd : [ ]f64, xa : [ ]f64, size : size_t, x : f64 ) -> f64 {

    size : size_t = len( xa )
    return gsl_poly_dd_eval( raw_data( dd ), raw_data( xa ), size, x )
}

// Nicier Odin

// int gsl_poly_dd_taylor (double c[], double xp, const double dd[], const double x[], size_t size, double w[]);
gsl_poly_dd_taylor_od :: proc ( c : [ ]f64, xp : f64, dd : [ ]f64, x : [ ]f64, w : [ ]f64 ) -> cl.int {

    size :size_t = len( x )
    return gsl_poly_dd_taylor( raw_data( c ), xp, raw_data( dd ), raw_data ( x ), size, raw_data ( w ) )
}

// Nicier Odin

// int gsl_poly_dd_hermite_init (double dd[], double z[], const double xa[], const double ya[], const double dya[], const size_t size);
gsl_poly_dd_hermite_init_od :: proc ( dd : [ ]f64, z : [ ]f64, xa : [ ]f64, ya : [ ]f64, dya : [ ]f64 ) -> cl.int {

    size : size_t = len( dya )
    return gsl_poly_dd_hermite_init( raw_data ( dd ), raw_data ( z ), raw_data( xa ), raw_data( ya ), raw_data( dya ), size )
}

// Nicier Odin

gsl_poly_complex_solve_od :: proc ( a : [ ]f64, w : ^gsl_poly_complex_workspace, z : [ ]gsl_complex ) -> cl.int {

    // TODO : Validate mathematically this assert because I made it jnc.
    // assert( len( a ) == len( z ) - 1 )
    return gsl_poly_complex_solve( raw_data( a ), len( a ), w, raw_data( z ) )
}



//
// Tests
//

/*

Result

(base) joaocarvalho@soundofsilence:~/z_gsl/gsl_odin_bindings/gsl_c_examples/polinomials> ./polinomials.exe
z0 = -0.809016994374947673 +0.587785252292473359
z1 = -0.809016994374947673 -0.587785252292473359
z2 = +0.309016994374947507 +0.951056516295152976
z3 = +0.309016994374947507 -0.951056516295152976
z4 = +0.999999999999999889 +0.000000000000000000

*/



test_poly_complex_solve :: proc ( ) {

    /* coefficients of P(x) =
    -1 + x^5
    */
    a : [ 6 ]f64 = { -1, 0, 0, 0, 0, 1 }
    // z : [ 10 ]gsl_complex_packed_ptr
    z : [ 5 ]gsl_complex
    w : ^gsl_poly_complex_workspace = gsl_poly_complex_workspace_alloc( 6 )

    // The 3 ways work:
    //
    // gsl_poly_complex_solve( raw_data( a[ : ] ), 6, w, raw_data( z[ : ] ) )
    // gsl_poly_complex_solve( raw_data( a[ : ] ), len( a ), w, raw_data( z[ : ] ) )
    status : cl.int = gsl_poly_complex_solve_od( a[ : ], w, z[ : ] )

    if status == cl.int( Gsl_Error.GSL_SUCCESS ) {

        msg : string = strings.clone_from_cstring( gsl_strerror( status ) )
        fmt.printfln( "%s\n", msg )
    }

    // Only this one is necessary.
    if status != cl.int( Gsl_Error.GSL_SUCCESS ) {

        msg : string = strings.clone_from_cstring( gsl_strerror( status ) )
        fmt.printfln( "%s\n", msg )
    }

    gsl_poly_complex_workspace_free( w )
    for i in 0 ..< 5 {

        fmt.printf ("z%d = %.18f %.18f\n", i, real( z[ i ] ), imag( z[ i ] ) )
    }
}

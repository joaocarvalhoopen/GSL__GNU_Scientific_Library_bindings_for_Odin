// gsl_math.odin

package gsl_odin

import "core:fmt"
import "core:math"

import c "core:c"
import "core:c/libc"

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

    // IMPORTANT : This include doesn't have function to bind, only DEFINES to transform into functions and constants to make.

}


// Constants
M_E        :: 2.71828182845904523536028747135      /* e */
M_LOG2E    :: 1.44269504088896340735992468100      /* log_2 (e) */
M_LOG10E   :: 0.43429448190325182765112891892      /* log_10 (e) */
M_SQRT2    :: 1.41421356237309504880168872421      /* sqrt(2) */
M_SQRT1_2  :: 0.70710678118654752440084436210      /* sqrt(1/2) */
M_SQRT3    :: 1.73205080756887729352744634151      /* sqrt(3) */
M_PI       :: 3.14159265358979323846264338328      /* pi */
M_PI_2     :: 1.57079632679489661923132169164      /* pi/2 */
M_PI_4     :: 0.78539816339744830961566084582     /* pi/4 */
M_SQRTPI   :: 1.77245385090551602729816748334      /* sqrt(pi) */
M_2_SQRTPI :: 1.12837916709551257389615890312      /* 2/sqrt(pi) */
M_1_PI     :: 0.31830988618379067153776752675      /* 1/pi */
M_2_PI     :: 0.63661977236758134307553505349      /* 2/pi */
M_LN10     :: 2.30258509299404568401799145468      /* ln(10) */
M_LN2      :: 0.69314718055994530941723212146      /* ln(2) */
M_LNPI     :: 1.14472988584940017414342735135      /* ln(pi) */
M_EULER    :: 0.57721566490153286060651209008      /* Euler constant */


/* other needlessly compulsive abstractions */

// #define GSL_IS_ODD(n)  ((n) & 1)

GSL_IS_ODD :: proc ( n : c.int ) -> c.int {

   return n & 1
}

// #define GSL_IS_EVEN(n) (!(GSL_IS_ODD(n)))

GSL_IS_EVEN :: proc ( n : c.int ) -> c.int {

   return GSL_IS_ODD( n ) == 1 ? 0 : 1
}

// #define GSL_SIGN(x)    ((x) >= 0.0 ? 1 : -1)

GSL_SIGN :: proc ( x : f64 ) -> c.int {

    return ( x >= 0.0 ? 1 : -1 )
}

/* Return nonzero if x is a real number, i.e. non NaN or infinite. */
// #define GSL_IS_REAL(x) (gsl_finite(x))

GSL_IS_REAL :: proc ( x : f64 ) -> c.int {

    return gsl_finite( x )
}


/* Definition of an arbitrary function with parameters */

/*

struct gsl_function_struct
{
    double (* function) (double x, void * params);
    void * params;
};

*/


gsl_function_struct :: struct {

    function : proc ( x : f64, params : rawptr ) -> f64,
    params : rawptr,
}

// typedef struct gsl_function_struct gsl_function ;

// Alias
gsl_function :: gsl_function_struct


// #define GSL_FN_EVAL(F,x) (*((F)->function))(x,(F)->params)


GSL_FN_EVAL :: proc ( F : gsl_function, x : f64 ) {

    F.function( x, F.params )
}

/* Definition of an arbitrary function returning two values, r1, r2 */

/*

struct gsl_function_fdf_struct
{
    double (* f) (double x, void * params);
    double (* df) (double x, void * params);
    void (* fdf) (double x, void * params, double * f, double * df);
    void * params;
};

typedef struct gsl_function_fdf_struct gsl_function_fdf ;

*/

gsl_function_fdf_struct :: struct {

    f   : proc ( x : f64, params : rawptr ) -> f64,
    df  : proc ( x : f64, params : rawptr ) -> f64,
    fdf : proc ( x : f64, params : rawptr, f : ^f64, df : ^f64 ),
    params : rawptr,
}

// alias
gsl_function_fdf :: gsl_function_fdf_struct


// #define GSL_FN_FDF_EVAL_F(FDF,x) (*((FDF)->f))(x,(FDF)->params)

GSL_FN_FDF_EVAL_F :: proc ( FDF : gsl_function_fdf , x : f64 ) {

    FDF.f( x, FDF.params )
}

// #define GSL_FN_FDF_EVAL_DF(FDF,x) (*((FDF)->df))(x,(FDF)->params)

GSL_FN_FDF_EVAL_DF :: proc ( FDF : gsl_function_fdf, x : f64 ) {

    FDF.df( x, FDF.params )
}

// #define GSL_FN_FDF_EVAL_F_DF(FDF,x,y,dy) (*((FDF)->fdf))(x,(FDF)->params,(y),(dy))

GSL_FN_FDF_EVAL_F_DF :: proc ( FDF : gsl_function_fdf, x : f64, y : f64, dy : f64 ) {

    y_inner  := y
    dy_inner := dy
    FDF.fdf( x, FDF.params, &y_inner, &dy_inner )
}

/* Definition of an arbitrary vector-valued function with parameters */

/*

struct gsl_function_vec_struct
{
  int (* function) (double x, double y[], void * params);
  void * params;
};

typedef struct gsl_function_vec_struct gsl_function_vec ;

*/

gsl_function_vec_struct :: struct {

    function : proc ( x : f64, y : [^]f64, params : rawptr ) -> c.int,
    params   : rawptr
}

// alias
gsl_function_vec :: gsl_function_vec_struct


// #define GSL_FN_VEC_EVAL(F,x,y) (*((F)->function))(x,y,(F)->params)

GSL_FN_VEC_EVAL :: proc ( F : gsl_function_vec, x : f64, y : [^]f64 ) {

    F.function( x, y, F.params )
}

// gsl_sys.odin

package gsl_odin

import "core:fmt"
import "core:math"

import "core:c"


// Odin Bindings for C lib GSL (GNU Scientific Library)
//
// We tell the Odin compiler to link against
// the 'gsl' and 'gslcblas' libraries, which is what GSL requires.

when ODIN_OS == .Linux do foreign import my_gsl {
        "system:gsl",
        "system:gslcblas",
    }

// NOTE: The other files have the foreign my_gsl {  function and variable declaration }

@(default_calling_convention="c")
foreign my_gsl {

    // double gsl_log1p (const double x);
    gsl_log1p :: proc ( x : f64 ) -> f64 ---

    // double gsl_expm1 (const double x);
    gsl_expm1 :: proc ( x : f64 ) -> f64 ---

    // double gsl_hypot (const double x, const double y);
    gsl_hypot :: proc ( x : f64, y : f64 ) -> f64 ---

    // double gsl_hypot3 (const double x, const double y, const double z);
    gsl_hypot3 :: proc ( x : f64, y : f64, z : f64 ) -> f64 ---

    // double gsl_acosh (const double x);
    gsl_acosh :: proc  ( x : f64 ) -> f64 ---


    // double gsl_asinh (const double x);
    gsl_asinh :: proc ( x : f64 ) -> f64 ---

    // double gsl_atanh (const double x);
    gsl_atanh :: proc ( x : f64 ) -> f64 ---

    // int gsl_isnan (const double x);
    gsl_isnan :: proc ( x : f64 ) -> c.int ---

    // int gsl_isinf (const double x);
    gsl_isinf :: proc ( x : f64 ) -> c.int ---


    // int gsl_finite (const double x);
    gsl_finite :: proc ( x : f64 ) -> c.int ---

    // double gsl_nan (void);
    gsl_nan :: proc ( ) -> f64 ---

    // double gsl_posinf (void);
    gsl_posinf :: proc ( ) -> f64 ---

    // double gsl_neginf (void);
    gsl_neginf :: proc ( ) -> f64 ---

    // double gsl_fdiv (const double x, const double y);
    gsl_fdiv :: proc ( x : f64, y : f64 ) -> f64 ---

    // double gsl_coerce_double (const double x);
    gsl_coerce_double :: proc ( x : f64 ) -> f64 ---

    // float gsl_coerce_float (const float x);
    gsl_coerce_float :: proc ( x : f32 ) -> f32 ---

    // TODO: There are no 128 bit float in Odin :-)
    // long double gsl_coerce_long_double (const long double x);

    // double gsl_ldexp(const double x, const int e);
    gsl_ldexp :: proc ( x : f64, e : c.int ) -> f64 ---

    // double gsl_frexp(const double x, int * e);
    gsl_frexp :: proc ( x : f64, e : ^c.int) -> f64 ---

    // int gsl_fcmp (const double x1, const double x2, const double epsilon);
    gsl_fcmp :: proc ( x1 : f64, x2 : f64, epsilon : f64 ) -> int ---

}

// gsl_pow_int.odin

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

    // INLINE_DECL double gsl_pow_2(const double x);
    gsl_pow_2 :: proc ( x : f64 ) -> f64 ---

    // INLINE_DECL double gsl_pow_3(const double x);
    gsl_pow_3 :: proc ( x : f64 ) -> f64 ---

    // INLINE_DECL double gsl_pow_4(const double x);
    gsl_pow_4 :: proc ( x : f64 ) -> f64 ---

    // INLINE_DECL double gsl_pow_5(const double x);
    gsl_pow_5 :: proc ( x : f64 ) -> f64 ---

    // INLINE_DECL double gsl_pow_6(const double x);
    gsl_pow_6 :: proc ( x : f64 ) -> f64 ---

    // INLINE_DECL double gsl_pow_7(const double x);
    gsl_pow_7 :: proc ( x : f64 ) -> f64 ---

    // INLINE_DECL double gsl_pow_8(const double x);
    gsl_pow_8 :: proc ( x : f64 ) -> f64 ---

    // INLINE_DECL double gsl_pow_9(const double x);
    gsl_pow_9 :: proc ( x : f64 ) -> f64 ---

    /*

    #ifdef HAVE_INLINE
    INLINE_FUN double gsl_pow_2(const double x) { return x*x;   }
    INLINE_FUN double gsl_pow_3(const double x) { return x*x*x; }
    INLINE_FUN double gsl_pow_4(const double x) { double x2 = x*x;   return x2*x2;    }
    INLINE_FUN double gsl_pow_5(const double x) { double x2 = x*x;   return x2*x2*x;  }
    INLINE_FUN double gsl_pow_6(const double x) { double x2 = x*x;   return x2*x2*x2; }
    INLINE_FUN double gsl_pow_7(const double x) { double x3 = x*x*x; return x3*x3*x;  }
    INLINE_FUN double gsl_pow_8(const double x) { double x2 = x*x;   double x4 = x2*x2; return x4*x4; }
    INLINE_FUN double gsl_pow_9(const double x) { double x3 = x*x*x; return x3*x3*x3; }
    #endif

    */

    // double gsl_pow_int(double x, int n);
    gsl_pow_int :: proc ( x : f64 , n : c.int ) -> f64 ---

    // double gsl_pow_uint(double x, unsigned int n);
    gsl_pow_uint :: proc ( x : f64, n : c.uint ) -> f64 ---

}

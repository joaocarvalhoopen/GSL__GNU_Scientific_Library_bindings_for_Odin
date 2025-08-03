// gsl_minmax.odin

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

    // IMPORTANT : This include doesn't have function to bind, only DEFINES to transform into functions and constants to make.

}



/* Define MAX and MIN macros/functions if they don't exist. */

/* plain old macros for general use */

/*

#define GSL_MAX(a,b) ((a) > (b) ? (a) : (b))
#define GSL_MIN(a,b) ((a) < (b) ? (a) : (b))

*/

GSL_MAX :: #force_inline proc ( a : f64, b : f64 ) -> f64 {

    return a > b ? a : b
}

GSL_MIN :: #force_inline proc ( a : f64, b : f64 ) -> f64 {

    return a < b ? a : b
}


/* function versions of the above, in case they are needed */

/*  Não vamos usar estas.
double gsl_max (double a, double b);
double gsl_min (double a, double b);

*/

/* inline-friendly strongly typed versions */

GSL_MAX_INT :: proc ( a : c.int, b : c.int ) -> c.int {

    return max( a, b )
}

GSL_MIN_INT :: proc ( a : c.int, b : c.int ) -> c.int {

    return min( a, b )
}

GSL_MAX_DBL :: proc ( a : f64, b : f64 ) -> f64 {

    return max( a, b )
}

GSL_MIN_DBL :: proc ( a : f64, b : f64 ) -> f64 {

    return min( a, b )
}

/*  IMPORTANTE : Odin doesn't have 128 bit floats.

INLINE_FUN long double
GSL_MAX_LDBL (long double a, long double b)
{
  return GSL_MAX (a, b);
}

INLINE_FUN long double
GSL_MIN_LDBL (long double a, long double b)
{
  return GSL_MIN (a, b);
}

*/

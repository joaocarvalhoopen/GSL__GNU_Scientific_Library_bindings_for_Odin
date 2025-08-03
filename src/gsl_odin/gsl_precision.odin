// gsl_precision.odin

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


/* A type for the precision indicator.
 * This is mainly for pedagogy.
 */
// typedef  unsigned int  gsl_prec_t;

// alias
gsl_prec_t :: c.uint


/* The number of precision types.
 * Remember that precision-mode
 * can index an array.
 */
// #define _GSL_PREC_T_NUM 3

_GSL_PREC_T_NUM :: 3


/* Arrays containing derived
 * precision constants for the
 * different precision levels.
 */

/*

GSL_VAR const double gsl_prec_eps[];
GSL_VAR const double gsl_prec_sqrt_eps[];
GSL_VAR const double gsl_prec_root3_eps[];
GSL_VAR const double gsl_prec_root4_eps[];
GSL_VAR const double gsl_prec_root5_eps[];
GSL_VAR const double gsl_prec_root6_eps[];

*/

gsl_prec_eps       : [^]f64
gsl_prec_sqrt_eps  : [^]f64
gsl_prec_root3_eps : [^]f64
gsl_prec_root4_eps : [^]f64
gsl_prec_root5_eps : [^]f64
gsl_prec_root6_eps : [^]f64

// gsl_nan.odin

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

/*

# define GSL_POSINF (gsl_posinf())
# define GSL_NEGINF (gsl_neginf())

*/

GSL_POSINF :: #force_inline proc ( ) -> f64 {

    return gsl_posinf( )
}

GSL_NEGINF :: #force_inline proc ( ) -> f64 {

    return gsl_neginf( )
}

// # define GSL_NAN (gsl_nan())

GSL_NAN :: #force_inline proc ( )  -> f64 {

    return gsl_nan( )
}

/*

#define GSL_POSZERO (+0.0)
#define GSL_NEGZERO (-0.0)

*/

GSL_POSZERO :: +0.0
GSL_NEGZERO :: -0.0

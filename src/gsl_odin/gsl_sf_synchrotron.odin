// TODO: IMPLEMENT

// gsl_sf_synchrotron.odin

package gsl_odin

import "core:fmt"
import "core:math"

import cl "core:c"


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

    // gsl_sf_bessel_J0 :: proc ( x : f64 ) -> f64 ---

}

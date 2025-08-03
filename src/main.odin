// Project name : gsl_odin_bindings
// Description  : The GSL - GNU Scientific Library is the a advanced mathematical library.
// Author       : Joao Carvalho
// Date         : 2025.07.03
// License      : GPL License, the same has the GSL - GNU Scientific Library .

package main

import "core:fmt"
import "core:math"

import gsl "./gsl_odin"

main :: proc ( ) {

    fmt.println( "\nBegin - gsl_odin_bindings...\n\n" )

    gsl.test_gsl_odin_001( )

    gsl.test_poly_complex_solve( )

    fmt.println( "\n\n... end - gsl_odin_bindings." )
}

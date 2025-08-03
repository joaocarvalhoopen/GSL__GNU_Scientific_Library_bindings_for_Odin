#include <stdio.h>
#include <gsl/gsl_sf_bessel.h>

#include <gsl/gsl_errno.h>
#include <gsl/gsl_math.h>
#include <gsl/gsl_complex.h>
#include <gsl/gsl_complex_math.h>
#include <gsl/gsl_poly.h>

// Ficheiros que falta fazer com as special functions do livro de referencia pag 35 a pag

// #include <gsl/gsl_sf.h>         /* This one include all the others */

#include <gsl/gsl_sf_result.h>
#include <gsl/gsl_sf_airy.h>
#include <gsl/gsl_sf_bessel.h>
#include <gsl/gsl_sf_clausen.h>
#include <gsl/gsl_sf_coulomb.h>
#include <gsl/gsl_sf_dawson.h>
#include <gsl/gsl_sf_debye.h>
#include <gsl/gsl_sf_dilog.h>
#include <gsl/gsl_sf_elementary.h>
#include <gsl/gsl_sf_ellint.h>
#include <gsl/gsl_sf_elljac.h>
#include <gsl/gsl_sf_erf.h>
#include <gsl/gsl_sf_exp.h>
#include <gsl/gsl_sf_expint.h>
#include <gsl/gsl_sf_fermi_dirac.h>
#include <gsl/gsl_sf_gamma.h>
#include <gsl/gsl_sf_hermite.h>
#include <gsl/gsl_sf_hyperg.h>
#include <gsl/gsl_sf_legendre.h>
#include <gsl/gsl_sf_log.h>
#include <gsl/gsl_sf_mathieu.h>
#include <gsl/gsl_sf_pow_int.h>
#include <gsl/gsl_sf_psi.h>
#include <gsl/gsl_sf_synchrotron.h>
#include <gsl/gsl_sf_transport.h>
#include <gsl/gsl_sf_trig.h>
#include <gsl/gsl_sf_zeta.h>

/*
touch gsl_sf_result.odin \
gsl_sf_airy.odin \
gsl_sf_bessel.odin \
gsl_sf_clausen.odin \
gsl_sf_coulomb.odin \
gsl_sf_dawson.odin \
gsl_sf_debye.odin \
gsl_sf_dilog.odin \
gsl_sf_elementary.odin \
gsl_sf_ellint.odin \
gsl_sf_elljac.odin \
gsl_sf_erf.odin \
gsl_sf_exp.odin \
gsl_sf_expint.odin \
gsl_sf_fermi_dirac.odin \
gsl_sf_gamma.odin \
gsl_sf_hermite.odin \
gsl_sf_hyperg.odin \
gsl_sf_legendre.odin \
gsl_sf_log.odin \
gsl_sf_mathieu.odin \
gsl_sf_pow_int.odin \
gsl_sf_psi.odin \
gsl_sf_synchrotron.odin \
gsl_sf_transport.odin \
gsl_sf_trig.odin \
gsl_sf_zeta.h

*/

// Testes Ver exemplos das páginas 81 e 82 do livro de referencia




int main ( void ) {

    double x = 5.0;
    double y = gsl_sf_bessel_J0( x );
    printf ( "J0(%g) = %.18e\n", x, y );






    return 0;
}

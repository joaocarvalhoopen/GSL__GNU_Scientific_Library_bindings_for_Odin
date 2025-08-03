#include <stdio.h>
#include <math.h>
#include <gsl/gsl_integration.h>

/* The function to integrate: sin(x) */
double f(double x, void * params) {
    (void)(params);  /* avoid unused-parameter warning */
    return sin(x);
}

int main(void) {
    /* 1) Allocate an integration workspace of size 1000 */
    gsl_integration_workspace * w = gsl_integration_workspace_alloc(1000);

    /* 2) Set up the gsl_function struct */
    gsl_function F;
    F.function = &f;
    F.params   = NULL;

    /* 3) Variables to hold the result and estimated error */
    double result, error;

    /* 4) Perform the integration from x=0 to x=π,
          with absolute error tol=0 and relative tol=1e-7,
          using up to 1000 subintervals */
    gsl_integration_qags(
        &F,
        0.0, M_PI,
        0.0, 1e-7,
        1000,
        w,
        &result,
        &error
    );

    /* 5) Print out the results */
    printf("Integral of sin(x) from 0 to pi = %.8f\n", result);
    printf("Estimated error                  = %.8f\n", error);

    /* 6) Free the workspace */
    gsl_integration_workspace_free(w);

    return 0;
}

// gsl_error.odin

package gsl_odin

import "core:fmt"
import "core:math"

import cl "core:c"
import "core:c/libc"

// Odin Bindings for C lib GSL (GNU Scientific Library)
//
// We tell the Odin compiler to link against
// the 'gsl' and 'gslcblas' libraries, which is what GSL requires.

when ODIN_OS == .Linux do foreign import my_gsl {
        "system:gsl",
        "system:gslcblas",
    }


// typedef's
gsl_error_handler_t :: proc ( reason : cstring, file : cstring, line : cl.int, gsl_errno : cl.int )

gsl_stream_handler_t :: proc ( label : cstring, file : cstring, line : cl.int, reason : cstring )


@(default_calling_convention="c")
foreign my_gsl {

    // void gsl_error (const char * reason, const char * file, int line,
    //                int gsl_errno);
    gsl_error :: proc ( reason : cstring, file : cstring, line : cl.int, gsl_errno : cl.int ) ---

    // void gsl_stream_printf (const char *label, const char *file,
    //                        int line, const char *reason);
    gsl_stream_printf :: proc ( label : cstring, file : cstring, line : cl.int, reason : cstring ) ---

    // const char * gsl_strerror (const int gsl_errno);
    gsl_strerror :: proc ( gsl_errno : cl.int ) -> cstring ---

    // typedef void gsl_error_handler_t (const char * reason, const char * file,
    //                                   int line, int gsl_errno);

    // typedef void gsl_stream_handler_t (const char * label, const char * file,
    //                                    int line, const char * reason);

    // gsl_error_handler_t * gsl_set_error_handler :: proc ( gsl_error_handler_t * new_handler )
    gsl_set_error_handler :: proc ( new_handler : gsl_error_handler_t ) -> gsl_error_handler_t ---

    // gsl_error_handler_t * gsl_set_error_handler_off :: proc ( void )
    gsl_set_error_handler_off :: proc ( ) -> gsl_error_handler_t ---

    // gsl_stream_handler_t * gsl_set_stream_handler ( gsl_stream_handler_t * new_handler );
    gsl_set_stream_handler :: proc ( new_handler : gsl_stream_handler_t ) -> gsl_stream_handler_t ---

    // FILE * gsl_set_stream (FILE * new_stream);

    gsl_set_stream :: proc ( new_stream : ^ libc.FILE ) -> ^ libc.FILE ---

}

Gsl_Error :: enum {

    GSL_SUCCESS  = 0,
    GSL_FAILURE  = -1,
    GSL_CONTINUE = -2,  /* iteration has not converged */
    GSL_EDOM     = 1,   /* input domain error, e.g sqrt(-1) */
    GSL_ERANGE   = 2,   /* output range error, e.g. exp(1e100) */
    GSL_EFAULT   = 3,   /* invalid pointer */
    GSL_EINVAL   = 4,   /* invalid argument supplied by user */
    GSL_EFAILED  = 5,   /* generic failure */
    GSL_EFACTOR  = 6,   /* factorization failed */
    GSL_ESANITY  = 7,   /* sanity check failed - shouldn't happen */
    GSL_ENOMEM   = 8,   /* malloc failed */
    GSL_EBADFUNC = 9,   /* problem with user-supplied function */
    GSL_ERUNAWAY = 10,  /* iterative process is out of control */
    GSL_EMAXITER = 11,  /* exceeded max number of iterations */
    GSL_EZERODIV = 12,  /* tried to divide by zero */
    GSL_EBADTOL  = 13,  /* user specified an invalid tolerance */
    GSL_ETOL     = 14,  /* failed to reach the specified tolerance */
    GSL_EUNDRFLW = 15,  /* underflow */
    GSL_EOVRFLW  = 16,  /* overflow  */
    GSL_ELOSS    = 17,  /* loss of accuracy */
    GSL_EROUND   = 18,  /* failed because of roundoff error */
    GSL_EBADLEN  = 19,  /* matrix, vector lengths are not conformant */
    GSL_ENOTSQR  = 20,  /* matrix not square */
    GSL_ESING    = 21,  /* apparent singularity detected */
    GSL_EDIVERGE = 22,  /* integral or series is divergent */
    GSL_EUNSUP   = 23,  /* requested feature is not supported by the hardware */
    GSL_EUNIMPL  = 24,  /* requested feature not (yet) implemented */
    GSL_ECACHE   = 25,  /* cache limit exceeded */
    GSL_ETABLE   = 26,  /* table limit exceeded */
    GSL_ENOPROG  = 27,  /* iteration is not making progress towards solution */
    GSL_ENOPROGJ = 28,  /* jacobian evaluations are not improving the solution */
    GSL_ETOLF    = 29,  /* cannot reach the specified tolerance in F */
    GSL_ETOLX    = 30,  /* cannot reach the specified tolerance in X */
    GSL_ETOLG    = 31,  /* cannot reach the specified tolerance in gradient */
    GSL_EOF      = 32   /* end of file */
}


/* GSL_ERROR: call the error handler, and return the error code */

/*

#define GSL_ERROR(reason, gsl_errno)
       do {
       gsl_error (reason, __FILE__, __LINE__, gsl_errno) ;
       return gsl_errno ;
       } while (0)

*/

GSL_ERROR :: proc ( reason : cstring, gsl_errno : cl.int ) -> cl.int {

    gsl_error(reason, #file, #line, gsl_errno )
    return gsl_errno
}

/* GSL_ERROR_VAL: call the error handler, and return the given value */

/*

#define GSL_ERROR_VAL(reason, gsl_errno, value)
       do {
       gsl_error (reason, __FILE__, __LINE__, gsl_errno) ;
       return value ;
       } while (0)

*/

GSL_ERROR_VAL :: proc ( reason : cstring, gsl_errno : cl.int, value : f64 ) -> f64 {

    gsl_error( reason, #file, #line, gsl_errno )
    return value
}

// TODO : I have to return a value of complex, I have to make other function in here that receives and returns a complex value.
// aqui

/* GSL_ERROR_VOID: call the error handler, and then return
   (for void functions which still need to generate an error) */

/*

#define GSL_ERROR_VOID(reason, gsl_errno)
       do {
       gsl_error (reason, __FILE__, __LINE__, gsl_errno) ;
       return ;
       } while (0)

*/

GSL_ERROR_VOID :: proc( reason : cstring, gsl_errno : cl.int ) {

    gsl_error( reason, #file, #line, gsl_errno )
}


/* GSL_ERROR_NULL suitable for out-of-memory conditions */

/*

#define GSL_ERROR_NULL(reason, gsl_errno) GSL_ERROR_VAL(reason, gsl_errno, 0)

*/

GSL_ERROR_NULL :: proc ( reason : cstring, gsl_errno : cl.int ) {

   GSL_ERROR_VAL( reason, gsl_errno, 0 )
}


/* Sometimes you have several status results returned from
 * function calls and you want to combine them in some sensible
 * way. You cannot produce a "total" status condition, but you can
 * pick one from a set of conditions based on an implied hierarchy.
 *
 * In other words:
 *    you have: status_a, status_b, ...
 *    you want: status = (status_a if it is bad, or status_b if it is bad,...)
 *
 * In this example you consider status_a to be more important and
 * it is checked first, followed by the others in the order specified.
 *
 * Here are some dumb macros to do this.
 */

/*
#define GSL_ERROR_SELECT_2(a,b)       ((a) != GSL_SUCCESS ? (a) : ((b) != GSL_SUCCESS ? (b) : GSL_SUCCESS))
#define GSL_ERROR_SELECT_3(a,b,c)     ((a) != GSL_SUCCESS ? (a) : GSL_ERROR_SELECT_2(b,c))
#define GSL_ERROR_SELECT_4(a,b,c,d)   ((a) != GSL_SUCCESS ? (a) : GSL_ERROR_SELECT_3(b,c,d))
#define GSL_ERROR_SELECT_5(a,b,c,d,e) ((a) != GSL_SUCCESS ? (a) : GSL_ERROR_SELECT_4(b,c,d,e))
*/


GSL_ERROR_SELECT_2 :: #force_inline proc ( a : cl.int, b : cl.int ) -> cl.int {

    return ( a != cl.int( Gsl_Error.GSL_SUCCESS ) ? a : ( b != cl.int( Gsl_Error.GSL_SUCCESS ) ? b : cl.int( Gsl_Error.GSL_SUCCESS ) ) )
}

GSL_ERROR_SELECT_3 :: #force_inline proc ( a : cl.int, b : cl.int, c : cl.int ) -> cl.int {

    return ( a != cl.int( Gsl_Error.GSL_SUCCESS ) ? a : GSL_ERROR_SELECT_2( b, c ) )
}

GSL_ERROR_SELECT_4 :: #force_inline proc ( a : cl.int, b : cl.int, c : cl.int, d : cl.int ) -> cl.int {

    return ( a != cl.int( Gsl_Error.GSL_SUCCESS ) ? a : GSL_ERROR_SELECT_3( b, c, d ) )
}

GSL_ERROR_SELECT_5 :: #force_inline proc ( a : cl.int, b : cl.int, c : cl.int, d : cl.int, e : cl.int ) -> cl.int {

   return ( a  != cl.int( Gsl_Error.GSL_SUCCESS ) ?  a : GSL_ERROR_SELECT_4( b, c, d, e ) )
}


/*

#define GSL_STATUS_UPDATE(sp, s) do { if ((s) != GSL_SUCCESS) *(sp) = (s);} while(0)

*/

GSL_STATUS_UPDATE :: proc ( status_ptr : ^ cl.int, status : cl.int ) {

    if status != cl.int( Gsl_Error.GSL_SUCCESS ) {

        status_ptr^ = status
    }
}

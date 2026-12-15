\name{quadratic-checks}
\alias{check_design}
\alias{fit_quad}
\alias{curve_table}
\alias{mc_check}
\title{Check, fit, and simulate a quadratic regression}
\usage{
check_design(beta, x, sigma, ylim = c(0, 22))
fit_quad(dat, yvar, beta)
curve_table(fit, xs = -7:7)
mc_check(beta, x, sigma, nrep = 1000L)
}
\arguments{
\item{beta}{Intercept, linear coefficient, and quadratic coefficient.}
\item{x}{Numeric predictor values. The design check requires 30 distinct values.}
\item{sigma}{Standard deviation of the normal errors.}
\item{ylim}{Lower and upper plotting limits.}
\item{dat}{Data frame with column \code{x} and a response column.}
\item{yvar}{Name of the response column.}
\item{fit}{Fitted quadratic model returned in the \code{fit} component.}
\item{xs}{Predictor values at which to calculate fitted responses.}
\item{nrep}{Number of simulated datasets. Set the random seed before calling.}
}
\description{Check the plotting design, estimate the quadratic regression,
calculate fitted coordinates, or assess standard errors and interval coverage
over repeated simulations.}
\value{\code{check_design()} returns the curve limits and expected quadratic
t-ratio. \code{fit_quad()} returns the fitted model, coefficient table, and
residual standard deviation. \code{curve_table()} returns a data frame of fitted
coordinates. \code{mc_check()} returns a matrix of empirical standard deviations,
mean standard errors, and coverage rates.}

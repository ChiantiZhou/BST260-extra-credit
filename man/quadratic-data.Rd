\name{quadratic-data}
\alias{simulate_quad}
\alias{compare_datasets}
\title{Simulate quadratic data and compare readings}
\usage{
simulate_quad(beta, x, sigma, seed)

compare_datasets(truth, other, tol = 0.05)
}
\arguments{
\item{beta}{Intercept, linear coefficient, and quadratic coefficient.}
\item{x}{Numeric predictor values.}
\item{sigma}{Standard deviation of the normal errors.}
\item{seed}{Random seed for the simulation.}
\item{truth, other}{Numeric vectors in matching order.}
\item{tol}{Absolute difference above which a reading counts as different.}
}
\description{Generate responses for a quadratic model or summarize the differences between two sets of readings.}
\value{A data frame. The simulation returns the predictors, means, and exact and rounded responses. The comparison returns the count above tolerance, the maximum absolute difference, and the root mean squared error.}

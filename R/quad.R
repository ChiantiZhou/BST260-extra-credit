simulate_quad <- function(beta, x, sigma, seed) {
  set.seed(seed)
  mu <- drop(cbind(1, x, x^2) %*% beta)
  y <- mu + stats::rnorm(length(x), sd = sigma)
  data.frame(x, mu, y, y1 = round(y, 1))
}

compare_datasets <- function(truth, other, tol = 0.05) {
  stopifnot(length(truth) == length(other))
  difference <- other - truth
  data.frame(
    over_tolerance = sum(abs(difference) > tol),
    largest_gap = max(abs(difference)),
    rmse = sqrt(mean(difference^2))
  )
}

check_design <- function(beta, x, sigma, ylim = c(0, 22)) {
  stopifnot(length(beta) == 3L, all(is.finite(beta)), all(beta != 0),
            length(x) == 30L, all(is.finite(x)), !anyDuplicated(x),
            length(sigma) == 1L, is.finite(sigma), sigma > 0,
            length(ylim) == 2L, all(is.finite(ylim)), ylim[1] < ylim[2])
  X <- cbind(1, x, x^2)
  limits <- range(drop(X %*% beta))
  expected_t <- abs(beta[3]) / (sigma * sqrt(solve(crossprod(X))[3, 3]))
  if (limits[1] < ylim[1] || limits[2] > ylim[2]) {
    warning("The true curve falls outside the plotting range.")
  }
  if (expected_t < 5) {
    warning("The expected t-ratio for the quadratic term is below 5.")
  }
  c(minimum = limits[1], maximum = limits[2], expected_t = expected_t)
}

fit_quad <- function(dat, yvar, beta) {
  stopifnot(is.character(yvar), length(yvar) == 1L,
            yvar %in% names(dat), "x" %in% names(dat), length(beta) == 3L)
  formula <- stats::reformulate(c("x", "I(x^2)"), response = as.name(yvar))
  fit <- stats::lm(formula, data = dat)
  fit_summary <- summary(fit)
  ci <- stats::confint(fit)
  table <- cbind(stats::coef(fit_summary)[, 1:2], ci, truth = beta,
                 covered = ci[, 1] <= beta & beta <= ci[, 2])
  list(fit = fit, table = as.data.frame(table), sigma = fit_summary$sigma)
}

curve_table <- function(fit, xs = -7:7) {
  data.frame(x = xs, fitted = stats::predict(fit, newdata = data.frame(x = xs)))
}

mc_check <- function(beta, x, sigma, nrep = 1000L) {
  stopifnot(length(nrep) == 1L, is.finite(nrep), nrep >= 2L,
            nrep == floor(nrep))
  mu <- drop(cbind(1, x, x^2) %*% beta)
  runs <- replicate(nrep, {
    simulated_y <- mu + stats::rnorm(length(x), sd = sigma)
    model <- stats::lm(simulated_y ~ x + I(x^2))
    ci <- stats::confint(model)
    cbind(estimate = stats::coef(model),
          se = stats::coef(summary(model))[, "Std. Error"],
          covered = ci[, 1] <= beta & beta <= ci[, 2])
  })
  cbind(empirical_sd = apply(runs[, "estimate", ], 1, stats::sd),
        mean_se = rowMeans(runs[, "se", ]),
        coverage = rowMeans(runs[, "covered", ]))
}

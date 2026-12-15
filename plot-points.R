args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1 || !grepl("^[0-9]{4}$", args[1])) {
  stop("Give one four-digit seed in MMDD format.")
}
month <- as.integer(substr(args[1], 1, 2))
if (is.na(as.Date(paste0("2000", args[1]), "%Y%m%d"))) {
  stop("Use a valid month and day.")
}
seed <- as.integer(args[1])
sigma <- 2 + month / 100
x <- seq(-7.5, 7, by = 0.5)
beta <- c(5, 0.4, 0.18)

X <- cbind(1, x, x^2)
mu <- drop(X %*% beta)
quadratic_se <- sigma * sqrt(solve(crossprod(X))[3, 3])
stopifnot(all(beta != 0), length(unique(x)) == 30,
          min(mu) >= 0, max(mu) <= 22,
          abs(beta[3]) / quadratic_se >= 5)

set.seed(seed)
y <- mu + rnorm(length(x), sd = sigma)
print(data.frame(x, pencil_curve = round(mu, 2), ink_point = round(y, 1)),
      row.names = FALSE)

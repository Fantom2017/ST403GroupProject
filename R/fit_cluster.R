

#' A function for fitting a clustering algorithm on given data
#'
#'
#' @param data
#' @param cluster_method
#' @param ...
#'
#' @returns object of type, based on the method used for clustering
#' @importFrom
#' @export
#'
#' @examples
#'
#'
fit.cluster <- function(data,
                        cluster_method = c("hierarchical", "kmeans", "spectral"),
                        ...) {
  cluster_method <- match.arg(cluster_method)
  arguments <- list(...)
  fit <- switch(
    cluster_method,
    "kmeans"       = .fit.kmeans(data, ...),
    "hierarchical" = .fit_hierarchical(data, ...),
    "spectral" = .fit.spectral(data, ...)
  )
  attr(fit, "data") <- data
  class(fit) <- c(paste0("cluster_", cluster_method), class(fit))
  return(fit)
}
fit <- fit.cluster(mtcars, hclust_method = "average")
attributes(fit)

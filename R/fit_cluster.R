fit.cluster <- function(data, cluster_method = c("kmeans", "hierarchical"), ...) {
  cluster_method <- match.arg(cluster_method)
  fit <- switch(
    cluster_method,
    "kmeans"       = kmeans(data, ...),
    "hierarchical" = hclust(dist(data), ...)
  )
  attr(fit, "data") <-data
  class(fit) <- c(paste0("cluster_", cluster_method), class(fit))

  return(fit)
}

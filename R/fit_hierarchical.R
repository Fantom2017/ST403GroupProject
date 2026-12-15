

#' Helper function for fitting the hierarchical clustering
#'
#' @param data
#' @param dist_method
#' @param hclust_method
#' @param ...
#'
#' @importFrom stats "dist" "hclust:
#' @returns
#' @export
#'
#' @examples
#'
.fit_hierarchical <- function(data, dist_method = "euclidean",
                              hclust_method = "average",
                              ...){
  hclust_obj <- stats::hclust(stats::dist(data, method = dist_method), method = hclust_method)
  return(hclust_obj)
}

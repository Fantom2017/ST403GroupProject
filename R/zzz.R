

.fit_hierarchical <- function(data, dist_method = "euclidean",
                              hclust_method = "average",
                              ...){
  hclust_obj <- hclust(dist(data, method = dist_method), method = hclust_method)
  return(hclust_obj)
}

.fit.kmeans <- function(data, ...){

}

.fit.spectral <- function(data, ...){

}

#' Run k means clustering
#' @param data data frame
#' @param centers number of clusters
#' @return kmeans object
#' @export
run_kmeans <- function(data, centers) {
  kmeans(data, centers = centers)
}

#' Plot k means clusters
#' @param data data frame
#' @param kmeans_result output from run_kmeans
#' @return ggplot object
#' @export
plot_kmeans <- function(data, kmeans_result) {

  df <- as.data.frame(data)
  df$cluster <- factor(kmeans_result$cluster)

  ggplot2::ggplot(df, ggplot2::aes(x = df[,1], y = df[,2], color = cluster)) +
    ggplot2::geom_point()
}

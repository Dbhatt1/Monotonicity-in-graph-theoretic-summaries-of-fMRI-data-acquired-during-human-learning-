library(ANTs)

csv_files <- list.files("hc", pattern = ".csv", full.names = TRUE)
window_size <- 9
shift <- 9
num_windows <- floor(280 / shift)
start_index <- 12

for (file in csv_files) {
  data <- read.table(file, header = TRUE, sep = ",")
  
  bc_time_series <- matrix(0, nrow = num_windows, ncol = ncol(data))
  
  for (i in 1:num_windows) {
    window_start <- start_index + (i - 1) * shift
    window_end <- window_start + (window_size - 1)
    
    if (window_end > nrow(data)) break
    
    window_data <- data[window_start:window_end,]
    
    corr <- cor(window_data)
    corr[corr == 1] <- 0
    
    z <- abs(FisherZ(corr))
    
    betweenness_centrality <- met.betweenness(z, shortest.weight = FALSE, sym = TRUE)
    
    bc_array <- betweenness_centrality
    spearman_rank <- rank(bc_array)
    
    bc_time_series[i, ] <- spearman_rank
  }
  
  base_name <- tools::file_path_sans_ext(file)
  output_file <- paste0(base_name, "_bc.csv")
  write.csv(bc_time_series, file = output_file)
}

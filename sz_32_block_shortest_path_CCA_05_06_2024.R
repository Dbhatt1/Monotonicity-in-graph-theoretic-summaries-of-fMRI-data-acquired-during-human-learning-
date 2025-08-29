### WORKING SO FAR

# list of packages to install
packages_to_install <- c("openxlsx", "xlsx", "igraph")

# install packages if not already installed
for (package_name in packages_to_install) {
  if (!require(package_name, character.only = TRUE)) {
    install.packages(package_name)
  }
}

# load packages
library(openxlsx, xlsx, igraph)

# set working directory
setwd("/Users/cliffordabel2/Library/CloudStorage/Dropbox/Work/Projects/Average Shortest Paths") # your working directory here

# load in data
load("sz_fc_matrices.RData")


# fisher z transformation of pearson r values

# define a recursive function to apply atanh() to all matrices in a nested list
apply_abs_atanh <- function(x) {
  if (is.list(x)) {
    # If x is a list, recursively apply apply_abs_atanh to each element of the list
    return(lapply(x, apply_abs_atanh))
  } else if (is.matrix(x)) {
    # If x is a matrix, apply the abs(atanh()) function to each element of the matrix
    return(abs(atanh(x)))
  } else {
    # If x is neither a list nor a matrix, return it unchanged
    return(x)
  }
}

# apply to master list
connectome_list <- apply_abs_atanh(sz_fc_matrices)









# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b1_encode_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b1_encode_shortest_paths <- c(b1_encode_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b1_encode_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b1_encode_shortest_paths <- calculate_average_shortest_paths(connectome_list[[1]][[1]])

b1_encode_mean_shortest_path_length <- mean(b1_encode_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b2_encode_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b2_encode_shortest_paths <- c(b2_encode_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b2_encode_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b2_encode_shortest_paths <- calculate_average_shortest_paths(connectome_list[[1]][[2]])

b2_encode_mean_shortest_path_length <- mean(b2_encode_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b3_encode_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b3_encode_shortest_paths <- c(b3_encode_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b3_encode_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b3_encode_shortest_paths <- calculate_average_shortest_paths(connectome_list[[1]][[3]])

b3_encode_mean_shortest_path_length <- mean(b3_encode_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b4_encode_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b4_encode_shortest_paths <- c(b4_encode_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b4_encode_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b4_encode_shortest_paths <- calculate_average_shortest_paths(connectome_list[[1]][[4]])

b4_encode_mean_shortest_path_length <- mean(b4_encode_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b5_encode_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b5_encode_shortest_paths <- c(b5_encode_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b5_encode_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b5_encode_shortest_paths <- calculate_average_shortest_paths(connectome_list[[1]][[5]])

b5_encode_mean_shortest_path_length <- mean(b5_encode_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b6_encode_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b6_encode_shortest_paths <- c(b6_encode_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b6_encode_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b6_encode_shortest_paths <- calculate_average_shortest_paths(connectome_list[[1]][[6]])

b6_encode_mean_shortest_path_length <- mean(b6_encode_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b7_encode_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b7_encode_shortest_paths <- c(b7_encode_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b7_encode_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b7_encode_shortest_paths <- calculate_average_shortest_paths(connectome_list[[1]][[7]])

b7_encode_mean_shortest_path_length <- mean(b7_encode_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b8_encode_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b8_encode_shortest_paths <- c(b8_encode_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b8_encode_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b8_encode_shortest_paths <- calculate_average_shortest_paths(connectome_list[[1]][[8]])

b8_encode_mean_shortest_path_length <- mean(b8_encode_shortest_paths)






# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b1_enc_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b1_enc_rest_shortest_paths <- c(b1_enc_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b1_enc_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b1_enc_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[2]][[1]])

b1_enc_rest_mean_shortest_path_length <- mean(b1_enc_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b2_enc_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b2_enc_rest_shortest_paths <- c(b2_enc_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b2_enc_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b2_enc_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[2]][[2]])

b2_enc_rest_mean_shortest_path_length <- mean(b2_enc_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b3_enc_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b3_enc_rest_shortest_paths <- c(b3_enc_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b3_enc_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b3_enc_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[2]][[3]])

b3_enc_rest_mean_shortest_path_length <- mean(b3_enc_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b4_enc_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b4_enc_rest_shortest_paths <- c(b4_enc_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b4_enc_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b4_enc_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[2]][[4]])

b4_enc_rest_mean_shortest_path_length <- mean(b4_enc_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b5_enc_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b5_enc_rest_shortest_paths <- c(b5_enc_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b5_enc_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b5_enc_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[2]][[5]])

b5_enc_rest_mean_shortest_path_length <- mean(b5_enc_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b6_enc_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b6_enc_rest_shortest_paths <- c(b6_enc_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b6_enc_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b6_enc_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[2]][[6]])

b6_enc_rest_mean_shortest_path_length <- mean(b6_enc_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b7_enc_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b7_enc_rest_shortest_paths <- c(b7_enc_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b7_enc_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b7_enc_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[2]][[7]])

b7_enc_rest_mean_shortest_path_length <- mean(b7_enc_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b8_enc_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b8_enc_rest_shortest_paths <- c(b8_enc_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b8_enc_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b8_enc_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[2]][[8]])

b8_enc_rest_mean_shortest_path_length <- mean(b8_enc_rest_shortest_paths)






# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b1_retrieval_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b1_retrieval_shortest_paths <- c(b1_retrieval_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b1_retrieval_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b1_retrieval_shortest_paths <- calculate_average_shortest_paths(connectome_list[[3]][[1]])

b1_retrieval_mean_shortest_path_length <- mean(b1_retrieval_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b2_retrieval_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b2_retrieval_shortest_paths <- c(b2_retrieval_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b2_retrieval_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b2_retrieval_shortest_paths <- calculate_average_shortest_paths(connectome_list[[3]][[2]])

b2_retrieval_mean_shortest_path_length <- mean(b2_retrieval_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b3_retrieval_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b3_retrieval_shortest_paths <- c(b3_retrieval_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b3_retrieval_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b3_retrieval_shortest_paths <- calculate_average_shortest_paths(connectome_list[[3]][[3]])

b3_retrieval_mean_shortest_path_length <- mean(b3_retrieval_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b4_retrieval_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b4_retrieval_shortest_paths <- c(b4_retrieval_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b4_retrieval_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b4_retrieval_shortest_paths <- calculate_average_shortest_paths(connectome_list[[3]][[4]])

b4_retrieval_mean_shortest_path_length <- mean(b4_retrieval_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b5_retrieval_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b5_retrieval_shortest_paths <- c(b5_retrieval_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b5_retrieval_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b5_retrieval_shortest_paths <- calculate_average_shortest_paths(connectome_list[[3]][[5]])

b5_retrieval_mean_shortest_path_length <- mean(b5_retrieval_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b6_retrieval_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b6_retrieval_shortest_paths <- c(b6_retrieval_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b6_retrieval_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b6_retrieval_shortest_paths <- calculate_average_shortest_paths(connectome_list[[3]][[6]])

b6_retrieval_mean_shortest_path_length <- mean(b6_retrieval_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b7_retrieval_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b7_retrieval_shortest_paths <- c(b7_retrieval_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b7_retrieval_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b7_retrieval_shortest_paths <- calculate_average_shortest_paths(connectome_list[[3]][[7]])

b7_retrieval_mean_shortest_path_length <- mean(b7_retrieval_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b8_retrieval_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b8_retrieval_shortest_paths <- c(b8_retrieval_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b8_retrieval_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b8_retrieval_shortest_paths <- calculate_average_shortest_paths(connectome_list[[3]][[8]])

b8_retrieval_mean_shortest_path_length <- mean(b8_retrieval_shortest_paths)






# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b1_retr_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b1_retr_rest_shortest_paths <- c(b1_retr_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b1_retr_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b1_retr_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[4]][[1]])

b1_retr_rest_mean_shortest_path_length <- mean(b1_retr_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b2_retr_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b2_retr_rest_shortest_paths <- c(b2_retr_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b2_retr_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b2_retr_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[4]][[2]])

b2_retr_rest_mean_shortest_path_length <- mean(b2_retr_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b3_retr_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b3_retr_rest_shortest_paths <- c(b3_retr_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b3_retr_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b3_retr_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[4]][[3]])

b3_retr_rest_mean_shortest_path_length <- mean(b3_retr_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b4_retr_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b4_retr_rest_shortest_paths <- c(b4_retr_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b4_retr_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b4_retr_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[4]][[4]])

b4_retr_rest_mean_shortest_path_length <- mean(b4_retr_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b5_retr_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b5_retr_rest_shortest_paths <- c(b5_retr_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b5_retr_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b5_retr_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[4]][[5]])

b5_retr_rest_mean_shortest_path_length <- mean(b5_retr_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b6_retr_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b6_retr_rest_shortest_paths <- c(b6_retr_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b6_retr_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b6_retr_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[4]][[6]])

b6_retr_rest_mean_shortest_path_length <- mean(b6_retr_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b7_retr_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b7_retr_rest_shortest_paths <- c(b7_retr_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b7_retr_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b7_retr_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[4]][[7]])

b7_retr_rest_mean_shortest_path_length <- mean(b7_retr_rest_shortest_paths)

# Function to calculate average shortest path length for a list of matrices
calculate_average_shortest_paths <- function(matrix_list) {
  b8_retr_rest_shortest_paths <- c()  # Initialize vector to store shortest paths
  
  # Iterate through each matrix in the list
  for (correlation_matrix in matrix_list) {
    # Convert the matrix into an igraph object
    graph <- graph.adjacency(correlation_matrix, weighted = TRUE, mode = "undirected")
    
    # Calculate the shortest paths between all pairs of nodes
    shortest_paths <- distances(graph)
    
    # Calculate the average shortest path length for the graph
    average_shortest_path <- mean(shortest_paths, na.rm = TRUE)
    
    # Append the average shortest path length to the vector
    b8_retr_rest_shortest_paths <- c(b8_retr_rest_shortest_paths, average_shortest_path)
  }
  
  # Return the vector of average shortest path lengths
  return(b8_retr_rest_shortest_paths)
}


# Apply the function to calculate average shortest paths for the list of matrices
b8_retr_rest_shortest_paths <- calculate_average_shortest_paths(connectome_list[[4]][[8]])

b8_retr_rest_mean_shortest_path_length <- mean(b8_retr_rest_shortest_paths)







encode_group_mean_shortest_paths <- c(
  b1_encode_mean_shortest_path_length, 
  b2_encode_mean_shortest_path_length,
  b3_encode_mean_shortest_path_length,
  b4_encode_mean_shortest_path_length,
  b5_encode_mean_shortest_path_length,
  b6_encode_mean_shortest_path_length,
  b7_encode_mean_shortest_path_length,
  b8_encode_mean_shortest_path_length
)

enc_rest_group_mean_shortest_paths <- c(
  b1_enc_rest_mean_shortest_path_length, 
  b2_enc_rest_mean_shortest_path_length,
  b3_enc_rest_mean_shortest_path_length,
  b4_enc_rest_mean_shortest_path_length,
  b5_enc_rest_mean_shortest_path_length,
  b6_enc_rest_mean_shortest_path_length,
  b7_enc_rest_mean_shortest_path_length,
  b8_enc_rest_mean_shortest_path_length
)


retrieval_group_mean_shortest_paths <- c(
  b1_retrieval_mean_shortest_path_length, 
  b2_retrieval_mean_shortest_path_length,
  b3_retrieval_mean_shortest_path_length,
  b4_retrieval_mean_shortest_path_length,
  b5_retrieval_mean_shortest_path_length,
  b6_retrieval_mean_shortest_path_length,
  b7_retrieval_mean_shortest_path_length,
  b8_retrieval_mean_shortest_path_length
)

retr_rest_group_mean_shortest_paths <- c(
  b1_retr_rest_mean_shortest_path_length, 
  b2_retr_rest_mean_shortest_path_length,
  b3_retr_rest_mean_shortest_path_length,
  b4_retr_rest_mean_shortest_path_length,
  b5_retr_rest_mean_shortest_path_length,
  b6_retr_rest_mean_shortest_path_length,
  b7_retr_rest_mean_shortest_path_length,
  b8_retr_rest_mean_shortest_path_length
)



write.csv(encode_group_mean_shortest_paths, file = "sz_encode_group_mean_shortest_paths.csv")
write.csv(enc_rest_group_mean_shortest_paths, file = "sz_encode_rest_group_mean_shortest_paths.csv")
write.csv(retrieval_group_mean_shortest_paths, file = "sz_retrieval_group_mean_shortest_paths.csv")
write.csv(retr_rest_group_mean_shortest_paths, file = "sz_retrieval_rest_group_mean_shortest_paths.csv")\





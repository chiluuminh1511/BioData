  # Tải dữ liệu
  data(iris)
  
  # Tên các đặc tính
  features <- c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width")
  
  # Tạo bảng kết quả
  results <- data.frame()
  
  for (feature in features) {
    data <- iris[[feature]]
    
    # Shapiro-Wilk Test
    test_result <- shapiro.test(data)
    stat <- test_result$statistic
    p_val <- test_result$p.value
    
    # Diễn giải
    conclusion <- ifelse(p_val > 0.05, "Chuẩn ✓", "Không chuẩn ✗")
    
    results <- rbind(results, data.frame(
      Feature = feature,
      W_statistic = round(stat, 4),
      p_value = round(p_val, 6),
      Conclusion = conclusion
    ))
    
    cat(sprintf("%s:
  ", feature))
    cat(sprintf("  W = %.4f, p-value = %.6f
  ", stat, p_val))
    cat(sprintf("  Kết luận: %s
  
  ", conclusion))
  }
  
  # In bảng
  print(results)
  
  # Chi tiết cho Sepal.Length
  cat("
  ========== CHI TIẾT: SEPAL LENGTH ==========
  ")
  sepal_length <- iris$Sepal.Length
  
  cat(sprintf("Mean: %.4f
  ", mean(sepal_length)))
  cat(sprintf("Median: %.4f
  ", median(sepal_length)))
  cat(sprintf("SD: %.4f
  ", sd(sepal_length)))
  
  # Skewness & Kurtosis
  library(moments)
  cat(sprintf("Skewness: %.4f
  ", skewness(sepal_length)))
  cat(sprintf("Kurtosis: %.4f
  ", kurtosis(sepal_length)))
  
  
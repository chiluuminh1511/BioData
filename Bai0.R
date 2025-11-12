#install.packages cài đặt gói 
#c() c() được sử dụng để tạo một danh sách (vector) các tên gói, cho phép bạn truyền toàn bộ danh sách đó vào hàm install.packages() chỉ bằng một lần gọi.

install.packages(c("tidyverse", "ggplot2", "plotly", "caret"))

# Load library
library(tidyverse)
#Please download and install Rtools 4.5 from https://cran.r-project.org/bin/windows/Rtools/.

# Load Iris dataset (built-in)
data(iris)

# Xem 6 dòng đầu
head(iris)

# Thống kê mô tả
summary(iris)

# Tính mean theo nhóm
iris %>% 
  group_by(Species) %>% 
  summarise(mean_sepal = mean(Sepal.Length))

# Vẽ box plot
ggplot(iris, aes(x=Species, y=Petal.Length, fill=Species)) +
  geom_boxplot() +
  theme_minimal()
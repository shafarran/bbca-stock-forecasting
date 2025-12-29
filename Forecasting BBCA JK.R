#import library
library(TSA)
library(tseries)
library(forecast)
library(lmtest) 

#Import Dataset
View(BCA)

#Menghapus Kolom, hanya akan digunakan kolom Date dan Close
BCA <- BCA[, -c(which(names(BCA) %in% c("Open", "High", "Low", "Adj.Close", "Volume")))]
View(BCA)

summary(BCA)
df <- ts(BCA[,2],start = c(2015,7), frequency = 12)
tsdisplay(df)
adf.test(df) #belum stasioner

# Differencing
df1 <- diff(df)
tsdisplay(df1)
adf.test(df1)

# Spesifikasi Model
eacf(df1)

# Memeriksa AIC dan BIC
model1 <- Arima(df1, order = c(0,1,0), include.constant = TRUE)
model2 <- Arima(df1, order = c(0,1,1), include.constant = TRUE)
model3 <- Arima(df1, order = c(1,1,1), include.constant = TRUE)
model4 <- Arima(df1, order = c(1,1,2), include.constant = TRUE)
model5 <- Arima(df1, order = c(2,1,2), include.constant = TRUE)
cbind(model1,model2,model3,model4,model5)


#Diagnostic model 5
checkresiduals(model5) #residual tidak berkorelasi
adf.test(model5$residuals) #MODEL STASIONER
jarque.bera.test(model5$residuals) ##MODEL NORMAL

# Forecasting
mod <- Arima(df, order = c(2,1,2))
mod
# Forecast 12 bulan kedepan
for12 <- forecast(mod, h = 12)
autoplot(for12)
for12

# SES
# Mencocokkan Single Exponential Smoothing model
ses_model <- ses(df)

# Summary of the model
summary(ses_model)

# Plot SES Model
plot(ses_model)

# Forecast 6 bulan kedepan
forecasted_values <- forecast(ses_model, h=6)
plot(forecasted_values)



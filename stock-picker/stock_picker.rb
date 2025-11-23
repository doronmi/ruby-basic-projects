# Implement a method #stock_picker that takes in an array of stock prices, one for each hypothetical day. 
# It should return a pair of days representing the best day to buy and the best day to sell. 
# Days start at 0.
# 

def stock_picker(daily_price_array) 
  best_buy_day=0
  best_sell_day=0
  best_buy_price=0
  best_sell_price=0
  best_profit=0

  daily_price_array.each_index do |buy_index|
    break if buy_index == daily_price_array.length-1 
      
    rest_of_days_array = daily_price_array.drop(buy_index+1)
    max_sell_price = rest_of_days_array.max
    max_sell_date = rest_of_days_array.index(max_sell_price)
    max_profit = rest_of_days_array[max_sell_date] - daily_price_array[buy_index]

    if max_profit>best_profit
      best_buy_day = buy_index
      best_sell_day = buy_index + max_sell_date +1
      best_buy_price = daily_price_array[buy_index]
      best_sell_price = rest_of_days_array[max_sell_date]
      best_profit=max_profit
    end  
  end
  res= {
      best_buy_day: best_buy_day,
      best_sell_day: best_sell_day,
      best_buy_price: best_buy_price,
      best_sell_price: best_sell_price,
      best_profit: best_profit,
  }
  res
end


res= stock_picker([17,3,6,9,15,8,6,1,10])
p res
# [1,4]  # for a profit of $15 - $3 == $12


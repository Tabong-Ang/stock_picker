def stock_picker(price_array)
  if price_array.length < 2
    return []
  end
  max_profit = price_array[1] - price_array[0]
  best_day_pair = [0, 1]

  (0...price_array.length - 1).each do |buy_day|
    (buy_day + 1...price_array.length).each do |sell_day|
      profit = price_array[sell_day] - price_array[buy_day]
      if profit > max_profit
        max_profit = profit
        best_day_pair = [buy_day, sell_day]
      end
    end
  end
  best_day_pair
end

    
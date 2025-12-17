def invalid_id?(num)
  str_num = num.to_s
  length = str_num.length
  return false if length.odd?  # ID must be of even length

  half_length = length / 2
  str_num[0...half_length] == str_num[half_length...length]
end

def find_invalid_ids(ranges)
  invalid_ids_sum = 0

  ranges.split(',').each do |range_str|
    start_id, end_id = range_str.split('-').map(&:to_i)

    (start_id..end_id).each do |id|
      invalid_ids_sum += id if invalid_id?(id)
    end
  end

  invalid_ids_sum
end

# Updated input with specific ranges
input_ranges = "7777742220-7777814718,3201990-3447830,49-86,653243-683065,91-129," +
               "24-41,1-15,2678-4638,1407-2511,221-504,867867-942148," +
               "1167452509-1167622686,9957459726-9957683116,379068-535983," +
               "757-1242,955118-1088945,297342-362801,548256-566461," +
               "4926-10075,736811-799457,1093342-1130060,620410-651225," +
               "65610339-65732429,992946118-993033511,5848473-5907215," +
               "17190619-17315301,203488-286290,15631-36109," +
               "5858509282-5858695889,87824047-87984031," +
               "1313113913-1313147594,795745221-795825571," +
               "46303-100636,4743038-4844422"

# Calculate the sum of invalid IDs
result = find_invalid_ids(input_ranges)
puts result

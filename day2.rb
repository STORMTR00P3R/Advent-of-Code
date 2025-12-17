def invalid_id(lowest_bound, id)
  

end

invalid_ids = []

all_IDs = File.read("input-2.txt").split(",")

all_IDs.each do |range|
  lower_bound = range.split("-")[0].to_i
  upper_bound = range.split("-")[-1].to_i

  puts "Range: #{lower_bound} to #{upper_bound}:"
  (lower_bound..upper_bound).each do |n|
    n = n.to_s
    puts n
    # puts "INVALID: #{n}" if invalid_id(n) 
  end

  puts "\n"
  
end

puts "\nInvalid IDs: #{invalid_ids.count}"

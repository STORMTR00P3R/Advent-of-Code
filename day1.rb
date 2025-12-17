zeros_count = 0
dial_location = 50 

File.foreach("input.txt") do |line|
  direction = line[0]
  clicks = line[1..].to_i

  if direction == "R"
    clicks.times do
      dial_location = (dial_location + 1) % 100
      zeros_count += 1 if dial_location == 0
    end
  end

  if direction == "L"
    clicks.times do
      dial_location = (dial_location - 1) % 100
      zeros_count += 1 if dial_location == 0
    end
  end

end

puts "Password #{zeros_count}"
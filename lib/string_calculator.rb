class StringCalculator
  @@call_count = 0

  def self.add(numbers)
    @@call_count += 1

    return 0 if numbers.empty?

    delimiters = [",", "\n"]

    if numbers.start_with?("//")
      nums = numbers.split("\n", 2)
      custom_delimiter = nums[0][2..]
      numbers = nums[1]
      delimiters << custom_delimiter
    end
    nums = numbers.split(Regexp.union(delimiters)).map(&:to_i).reject { |n| n > 1000 }

		negatives = nums.select { |n| n < 0 }
		raise "negative numbers not allowed: #{negatives.join(',')}" if negatives.any?

    nums.sum
  end

  def self.get_called_count
    @@call_count
  end

  def self.reset_count!
    @@call_count=0
  end
end

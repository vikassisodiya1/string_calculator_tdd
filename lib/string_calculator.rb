class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    parts = numbers.split(/,|\n/).map(&:to_i)
    parts.sum
  end
end

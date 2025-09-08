class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    delimiters = [",", "\n"]

    if numbers.start_with?("//")
      parts = numbers.split("\n", 2)
      custom_delimiter = parts[0][2..]
      numbers = parts[1]
      delimiters << custom_delimiter
    end

    parts = numbers.split(Regexp.union(delimiters)).map(&:to_i)
    parts.sum
  end
end

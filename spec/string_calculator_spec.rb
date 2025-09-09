require 'rspec'
require_relative '../lib/string_calculator'

RSpec.describe StringCalculator do
  describe ".add" do
    it "returns 0 for an empty string" do
      expect(StringCalculator.add("")).to eq(0)
    end

    it "returns the number itself for a single number" do
      expect(StringCalculator.add("1")).to eq(1)
    end

    it "returns sum for two comma-separated numbers" do
      expect(StringCalculator.add("1,2")).to eq(3)
    end

    it "returns sum for multiple comma-separated numbers" do
      expect(StringCalculator.add("1,2,3,4")).to eq(10)
    end

    it "handles new lines between numbers" do
      expect(StringCalculator.add("1\n2,3")).to eq(6)
    end

    it "supports custom delimiter" do
      expect(StringCalculator.add("//;\n1;2")).to eq(3)
    end

    it "raises exception on negative numbers" do
      expect { StringCalculator.add("1,-2,3") }.to raise_error("negative numbers not allowed: -2")
    end

    it "shows all negative numbers in exception" do
      expect { StringCalculator.add("1,-2,-3,4") }.to raise_error("negative numbers not allowed: -2,-3")
    end

    it "returns how many times add has been called" do
      StringCalculator.reset_count!
      StringCalculator.add("1,2")
      StringCalculator.add("3")
      expect(StringCalculator.get_called_count).to eq(2)
    end

    it "ignores numbers greater than 1000" do
      expect(StringCalculator.add("2,1001")).to eq(2)
    end

    it "supports delimiters of any length" do
      expect(StringCalculator.add("//[***]\n1***2***3")).to eq(6)
    end

    it "supports multiple delimiters" do
      expect(StringCalculator.add("//[*][%]\n1*2%3")).to eq(6)
    end

    it "supports multiple delimiters with length longer than one char" do
      expect(StringCalculator.add("//[**][%%]\n1**2%%3")).to eq(6)
    end
  end
end

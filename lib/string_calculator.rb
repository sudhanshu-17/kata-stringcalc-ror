# frozen_string_literal: true

class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    # Split by comma or newline, convert to integers, and sum
    numbers.split(/[,\n]/).map(&:to_i).sum
  end
end
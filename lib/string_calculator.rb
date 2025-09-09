# frozen_string_literal: true

class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    delimiter, numbers_to_process = parse_delimiter_and_numbers(numbers)
    numbers_to_process.split(delimiter).map(&:to_i).sum
  end

  private

  def parse_delimiter_and_numbers(numbers)
    if numbers.start_with?('//')
      delimiter_end = numbers.index("\n")
      custom_delimiter = Regexp.escape(numbers[2...delimiter_end])
      numbers_to_process = numbers[(delimiter_end + 1)..]
      [Regexp.new(custom_delimiter), numbers_to_process]
    else
      [/[,\n]/, numbers]
    end
  end
end
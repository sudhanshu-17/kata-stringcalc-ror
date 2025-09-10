# frozen_string_literal: true

class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    delimiter, numbers_to_process = parse_delimiter_and_numbers(numbers)
    number_array = extract_numbers(numbers_to_process, delimiter)

    validate_no_negatives(number_array)
    number_array.sum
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

  def extract_numbers(numbers_string, delimiter)
    numbers_string.split(delimiter)
                  .reject(&:empty?)
                  .map(&:to_i)
  end

  def validate_no_negatives(numbers)
    negatives = numbers.select(&:negative?)

    return if negatives.empty?

    negative_list = negatives.join(',')
    raise ArgumentError, "negative numbers not allowed #{negative_list}"
  end
end

# frozen_string_literal: true

require 'spec_helper'

RSpec.describe StringCalculator do
  let(:calculator) { described_class.new }

  describe '#add' do
    it 'returns 0 for empty string' do
      expect(calculator.add('')).to eq(0)
    end

    it 'returns the number for single number string' do
      expect(calculator.add('1')).to eq(1)
      expect(calculator.add('5')).to eq(5)
    end

    it 'returns sum for two comma-separated numbers' do
      expect(calculator.add('1,5')).to eq(6)
      expect(calculator.add('1,2')).to eq(3)
    end

    it 'returns sum for multiple comma-separated numbers' do
      expect(calculator.add('1,2,3,4,5')).to eq(15)
      expect(calculator.add('2,2,2,2,2')).to eq(10)
    end

    it 'handles new lines between numbers' do
      expect(calculator.add("1\n2,3")).to eq(6)
      expect(calculator.add("1,2\n3")).to eq(6)
    end

    context 'with custom delimiters' do
      it 'supports different delimiters' do
        expect(calculator.add("//;\n1;2")).to eq(3)
        expect(calculator.add("//|\n1|2|3")).to eq(6)
        expect(calculator.add("//***\n2***3***3")).to eq(8)
      end
    end

    context 'with negative numbers' do
      it 'raises exception for single negative number' do
        expect { calculator.add('-1') }
            .to raise_error(ArgumentError, 'negative numbers not allowed -1')
      end

      it 'shows all negative numbers in exception message' do
        expect { calculator.add('2,-4,3,-5') }
            .to raise_error(ArgumentError, 'negative numbers not allowed -4,-5')
      end
    end
    context 'edge cases' do
      it 'handles empty segments gracefully' do
        expect(calculator.add('1,,2')).to eq(3)
        expect(calculator.add("1,\n,2")).to eq(3)
      end

      it 'handles zero values' do
        expect(calculator.add('0,1,0')).to eq(1)
      end
    end
  end
end
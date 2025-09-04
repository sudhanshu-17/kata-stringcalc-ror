# frozen_string_literal: true

require 'spec_helper'

RSpec.describe StringCalculator do
  let(:calculator) { described_class.new }

  describe '#add' do
    it 'returns 0 for empty string' do
      expect(calculator.add('')).to eq(0)
    end
  end
end
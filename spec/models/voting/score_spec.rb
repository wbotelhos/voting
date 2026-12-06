# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Voting::Voting, '#score' do
  it 'returns the positive minus the negative votes' do
    expect(described_class.new(negative: 2, positive: 5).score).to eq 3
    expect(described_class.new(negative: 5, positive: 2).score).to eq(-3)
    expect(described_class.new(negative: 0, positive: 0).score).to eq 0
  end
end

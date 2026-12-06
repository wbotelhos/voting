# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Voting::Vote, '#with_value?' do
  context 'when the vote is positive' do
    let!(:vote) { build(:voting_vote, positive: 1) }

    it { expect(vote.with_value?(:positive)).to eq(true) }
    it { expect(vote.with_value?('positive')).to eq(true) }
    it { expect(vote.with_value?(:negative)).to eq(false) }
    it { expect(vote.with_value?(nil)).to eq(true) }
  end

  context 'when the vote is negative' do
    let!(:vote) { build(:voting_vote, negative: 1) }

    it { expect(vote.with_value?(:negative)).to eq(true) }
    it { expect(vote.with_value?(:positive)).to eq(false) }
  end
end

# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Voting::Vote, '#authored_by?' do
  let!(:author) { create(:author) }
  let!(:vote) { create(:voting_vote, author:, positive: 1) }

  context 'when the author gave the vote' do
    it { expect(vote.authored_by?(author)).to eq(true) }
  end

  context 'when another author gave the vote' do
    let!(:other) { create(:author) }

    it { expect(vote.authored_by?(other)).to eq(false) }
  end
end

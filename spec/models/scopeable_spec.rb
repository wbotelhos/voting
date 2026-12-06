# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Voting::Scopeable, '#in_scope?' do
  let!(:category) { create(:category) }
  let!(:other) { create(:category) }

  context 'when the record has no scope' do
    let!(:voting) { build(:voting_voting, scopeable: nil) }

    it { expect(voting.in_scope?(nil)).to eq(true) }
    it { expect(voting.in_scope?(category)).to eq(false) }
  end

  context 'when the record has a scope' do
    let!(:voting) { build(:voting_voting, scopeable: category) }

    it { expect(voting.in_scope?(category)).to eq(true) }
    it { expect(voting.in_scope?(other)).to eq(false) }
    it { expect(voting.in_scope?(nil)).to eq(false) }
  end
end

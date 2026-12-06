# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Voting::Extension, '#vote_for' do
  let!(:author) { create(:author) }
  let!(:comment) { create(:comment) }

  context 'with no scopeable' do
    it 'delegates to vote object' do
      allow(Voting::Vote).to receive(:vote_for)

      author.vote_for comment

      expect(Voting::Vote).to have_received(:vote_for).with(author:, resource: comment, scopeable: nil)
    end
  end

  context 'with scopeable' do
    let!(:category) { build(:category) }

    it 'delegates to vote object' do
      allow(Voting::Vote).to receive(:vote_for)

      author.vote_for comment, scope: category

      expect(Voting::Vote).to have_received(:vote_for).with(author:, resource: comment, scopeable: category)
    end
  end
end

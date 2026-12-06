# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Voting::Extension, '.down' do
  let!(:author) { create(:author) }
  let!(:comment) { create(:comment) }

  context 'with no scopeable' do
    it 'delegates to create method' do
      allow(Voting::Vote).to receive(:create)

      author.down comment

      expect(Voting::Vote).to have_received(:create).with(author:, resource: comment, scopeable: nil, value: -1)
    end
  end

  context 'with scopeable' do
    let!(:category) { build(:category) }

    it 'delegates to create method' do
      allow(Voting::Vote).to receive(:create)

      author.down comment, scope: category

      expect(Voting::Vote).to have_received(:create).with(author:, resource: comment, scopeable: category, value: -1)
    end
  end
end

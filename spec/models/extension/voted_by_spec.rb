# frozen_string_literal: true

require 'rails_helper'
require 'support/shared_context/with_database_records'

RSpec.describe Voting::Extension, '#voted_by?' do
  include_context 'with database records'

  shared_examples 'a vote reader' do
    context 'when the author is nil' do
      it { expect(resource.voted_by?(nil, :positive)).to eq(false) }
    end

    context 'when the author voted positive' do
      it { expect(resource.voted_by?(author_1, :positive)).to eq(true) }
      it { expect(resource.voted_by?(author_1, :negative)).to eq(false) }
    end

    context 'when the author voted negative' do
      it { expect(resource.voted_by?(author_2, :negative)).to eq(true) }
      it { expect(resource.voted_by?(author_2, :positive)).to eq(false) }
    end

    context 'when the value is a string' do
      it { expect(resource.voted_by?(author_1, 'positive')).to eq(true) }
    end

    context 'when there is no value' do
      it { expect(resource.voted_by?(author_1)).to eq(true) }
    end

    context 'when the author did not vote' do
      let(:stranger) { create(:author) }

      it { expect(resource.voted_by?(stranger, :positive)).to eq(false) }
      it { expect(resource.voted_by?(stranger)).to eq(false) }
    end

    context 'when the author voted another resource only' do
      it { expect(comment_3.voted_by?(author_1, :positive)).to eq(false) }
    end

    context 'with scope' do
      it { expect(resource.voted_by?(author_1, :positive, scope: category)).to eq(true) }
      it { expect(resource.voted_by?(author_1, :negative, scope: category)).to eq(false) }
      it { expect(resource.voted_by?(author_3, :positive, scope: category)).to eq(false) }
    end

    context 'when comparing with the author query' do
      it { expect(resource.voted_by?(author_3, :positive)).to eq(author_3.voted?(comment_1, :positive)) }
      it { expect(resource.voted_by?(author_3, :negative)).to eq(author_3.voted?(comment_1, :negative)) }
    end
  end

  context 'when the votes records are not loaded' do
    let(:resource) { Comment.find(comment_1.id) }

    it_behaves_like 'a vote reader'
  end

  context 'when the votes records are loaded' do
    let(:resource) { Comment.includes(:votes_records).find(comment_1.id) }

    it_behaves_like 'a vote reader'
  end
end

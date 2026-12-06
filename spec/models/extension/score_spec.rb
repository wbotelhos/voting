# frozen_string_literal: true

require 'rails_helper'
require 'support/shared_context/with_database_records'

RSpec.describe Voting::Extension, '#score' do
  include_context 'with database records'

  shared_examples 'a score reader' do
    it { expect(resource_1.score).to eq(1) }
    it { expect(resource_2.score).to eq(-1) }

    context 'with scope' do
      it { expect(resource_1.score(scope: category)).to eq(0) }
    end

    context 'when there is no voting for the scope' do
      it { expect(resource_3.score(scope: category)).to eq(0) }
    end
  end

  context 'when the voting records are not loaded' do
    let(:resource_1) { Comment.find(comment_1.id) }
    let(:resource_2) { Comment.find(comment_2.id) }
    let(:resource_3) { Comment.find(comment_3.id) }

    it_behaves_like 'a score reader'
  end

  context 'when the voting records are loaded' do
    let(:resources) { Comment.includes(:voting_records).index_by(&:id) }
    let(:resource_1) { resources[comment_1.id] }
    let(:resource_2) { resources[comment_2.id] }
    let(:resource_3) { resources[comment_3.id] }

    it_behaves_like 'a score reader'
  end

  context 'when the resource has no voting' do
    before { Voting::Voting.where(resource: comment_3).delete_all }

    it { expect(Comment.find(comment_3.id).score).to eq(0) }
  end
end

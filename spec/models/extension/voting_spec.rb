# frozen_string_literal: true

require 'rails_helper'
require 'support/shared_context/with_database_records'

RSpec.describe Voting::Extension, '.voting' do
  include_context 'with database records'

  context 'with no scope' do
    it 'returns voting record' do
      expect(comment_1.voting).to eq Voting::Voting.find_by(resource: comment_1, scopeable: nil)
    end
  end

  context 'with scope' do
    it 'returns scoped voting record' do
      expect(comment_1.voting(scope: category)).to eq Voting::Voting.find_by(resource: comment_1, scopeable: category)
    end
  end

  context 'when the voting records are loaded' do
    let(:resource) { Comment.includes(:voting_records).find(comment_1.id) }

    context 'with no scope' do
      it { expect(resource.voting).to eq(Voting::Voting.find_by(resource: comment_1, scopeable: nil)) }
    end

    context 'with scope' do
      it { expect(resource.voting(scope: category)).to eq(Voting::Voting.find_by(resource: comment_1, scopeable: category)) }
    end

    context 'when there is no voting for the scope' do
      let(:other) { create(:category) }

      it { expect(resource.voting(scope: other)).to eq(nil) }
    end
  end

  context 'when destroy author' do
    it 'does not destroy resource voting' do
      expect(Voting::Voting.where(resource: comment_1).count).to eq 2

      author_1.destroy!

      expect(Voting::Voting.where(resource: comment_1).count).to eq 2
    end
  end

  context 'when destroy resource' do
    it 'destroys resource voting too' do
      expect(Voting::Voting.where(resource: comment_1).count).to eq 2

      comment_1.destroy!

      expect(Voting::Voting.where(resource: comment_1).count).to eq 0
    end
  end
end

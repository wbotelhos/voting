# frozen_string_literal: true

FactoryBot.define do
  factory :voting_vote, class: 'Voting::Vote' do
    author
    resource { association :comment }
  end
end

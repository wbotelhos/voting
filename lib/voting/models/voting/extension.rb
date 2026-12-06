# frozen_string_literal: true

module Voting
  module Extension
    extend ActiveSupport::Concern

    included do
      def down(resource, author: self, scope: nil)
        vote resource, -1, author:, scope:
      end

      def up(resource, author: self, scope: nil)
        vote resource, 1, author:, scope:
      end

      def vote(resource, value, author: self, scope: nil)
        Vote.create author:, resource:, scopeable: scope, value:
      end

      def vote_for(resource, scope: nil)
        Vote.vote_for author: self, resource:, scopeable: scope
      end

      def voted?(resource, value = nil, scope: nil)
        query = { author: self, resource:, scopeable: scope }

        query[value] = 1 unless value.nil?

        Vote.exists? query
      end

      def votes(scope: nil)
        votes_records.where scopeable: scope
      end

      def voted(scope: nil)
        voted_records.where scopeable: scope
      end

      # Returns the voting of the resource for the scope, read from memory when `voting_records` is loaded.
      #
      # @param scope [ActiveRecord::Base, nil] the object used as scope
      # @return [Voting::Voting, nil] the voting, or nil when there is none for the scope
      #
      # @example
      #   Comment.includes(:voting_records).map(&:voting)
      def voting(scope: nil)
        if voting_records.loaded?
          voting_records.detect { |record| record.in_scope?(scope) }
        else
          voting_records.find_by(scopeable: scope)
        end
      end

      # Returns the positive votes minus the negative ones, or 0 when there is no voting.
      #
      # @param scope [ActiveRecord::Base, nil] the object used as scope
      # @return [Integer] the net score
      def score(scope: nil)
        voting(scope:)&.score || 0
      end

      # Tells if the author voted the resource, read from memory when `votes_records` is loaded.
      #
      # @param author [ActiveRecord::Base, nil] the voter
      # @param value [Symbol, String, nil] `:positive` or `:negative`, or nil for any vote
      # @param scope [ActiveRecord::Base, nil] the object used as scope
      # @return [Boolean]
      #
      # @example
      #   Comment.includes(:votes_records).map { |comment| comment.voted_by?(user, :positive) }
      def voted_by?(author, value = nil, scope: nil)
        return false if author.nil?

        if votes_records.loaded?
          votes_records.any? do |record|
            record.authored_by?(author) && record.in_scope?(scope) && record.with_value?(value)
          end
        else
          author.voted?(self, value, scope:)
        end
      end

      def voting_warm_up(scoping: nil)
        return Voting.find_or_create_by(resource: self) if scoping.blank?

        [scoping].flatten.compact.map do |attribute|
          next unless respond_to?(attribute)

          [public_send(attribute)].flatten.compact.map do |object|
            Voting.find_or_create_by! resource: self, scopeable: object
          end
        end.flatten.compact
      end
    end

    module ClassMethods
      def voting(as: nil, scoping: nil)
        after_create -> { voting_warm_up scoping: }, unless: -> { as == :author }

        has_many :voting_records,
          as: :resource,
          class_name: '::Voting::Voting',
          dependent: :destroy

        has_many :votes_records,
          as: :resource,
          class_name: '::Voting::Vote',
          dependent: :destroy

        has_many :voted_records,
          as: :author,
          class_name: '::Voting::Vote',
          dependent: :destroy

        scope :order_by_voting, lambda { |column = :estimate, direction = :desc, scope: nil|
          scopeable_id, scopeable_type = ::Voting.scope_values(scope)

          scope_values = { scopeable_id:, scopeable_type: }

          includes(:voting_records)
            .where(Voting.table_name => scope_values)
            .order("#{Voting.table_name}.#{column} #{direction}")
        }
      end
    end
  end
end

# frozen_string_literal: true

module Voting
  module Scopeable
    def in_scope?(scope)
      id, type = ::Voting.scope_values(scope)

      scopeable_id == id && scopeable_type == type
    end
  end
end

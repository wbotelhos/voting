# frozen_string_literal: true

module Voting
  module_function

  def scope_values(scope)
    return [nil, nil] if scope.nil?

    [scope.id, scope.class.base_class.name]
  end
end

require 'voting/models/voting/extension'
require 'voting/models/voting/scopeable'
require 'voting/models/voting/vote'
require 'voting/models/voting/voting'

ActiveSupport.on_load(:active_record) { include Voting::Extension }

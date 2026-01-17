# frozen_string_literal: true

module SimpleService
  # Required dependency for ActiveModel::Errors
  extend ActiveModel::Naming

  attr_reader :result
  attr_accessor :exception

  module ClassMethods
    def call(*args, **kwargs)
      if args.present? && kwargs.present?
        new(*args, **kwargs)
      elsif args.present?
        new(*args)
      elsif kwargs.present?
        new(**kwargs)
      else
        new
      end.call
    end
  end

  def self.prepended(base)
    base.extend(ClassMethods)
  end

  def call
    raise NotImplementedError unless defined?(super)

    @called = true
    @result = super

    self
  end

  def success?
    called? && !failed?
  end
  alias_method :successful?, :success?

  def failed?
    called? && errors.any?
  end

  def errors
    return super if defined?(super)

    @errors ||= ActiveModel::Errors.new(self)
  end

  def errors_sentence
    errors.full_messages.to_sentence
  end

  # The following methods are needed to be minimally implemented
  def read_attribute_for_validation(attr)
    send(attr)
  end

  def self.human_attribute_name(attr, _options = {})
    attr
  end

  def self.lookup_ancestors
    [self]
  end

  private

  def called?
    @called ||= false
  end
end

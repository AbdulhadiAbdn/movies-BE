# frozen_string_literal: true

class RecordNotUniqueHandler
  attr_reader :exception

  def initialize(exception)
    @exception = exception
  end

  def message
    object = model.new

    attribute = column_names.find do |column_name|
      object._validators[column_name].any? { |validator| validator.class == ActiveRecord::Validations::UniquenessValidator }
    end

    return I18n.with_locale { object.errors.generate_message(:base, :taken) } if attribute.nil?

    format(message_format, message: object.errors.generate_message(attribute, :taken), attribute: model.human_attribute_name(attribute))
  end

  private

  def model
    return @model if instance_variable_defined?(:@model)

    @model = table_name.classify.safe_constantize
    @model ||= ApplicationRecord.subclasses.find { |model| model.table_name == table_name }
  end

  def table_name
    return @table_name if instance_variable_defined?(:@table_name)

    query_words = exception.sql.split(/\W+/)
    table_index = { 'insert' => 2, 'update' => 1 }
    @table_name = query_words[table_index[query_words.first.downcase]]
  end

  def column_names
    @column_names ||= exception.message[/(?<=Key [(])[^)]+/].split(',').map { |column_name| column_name.strip.to_sym }
  end

  def message_format
    if I18n.locale == :en
      '%{attribute} %{message}'
    else
      '%{message}'
    end
  end
end

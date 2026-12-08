module Mutations
  class CompanyCreate < GraphQL::Schema::Mutation
    description "Creates a new company"
    type Types::CompanyType

    argument :name, String, required: true
    argument :location, String, required: true

    def resolve(name:, location:)
      company = Company.new(name: name, location: location)
      if company.save
        company
      else
        raise GraphQL::ExecutionError.new("Error creating company", extensions: company.errors.to_hash)
      end
    end
  end
end
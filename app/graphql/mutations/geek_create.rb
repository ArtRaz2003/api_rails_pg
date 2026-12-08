module Mutations
  class GeekCreate < GraphQL::Schema::Mutation
    description "Creates a new geek"
    type Types::GeekType

    argument :name, String, required: true
    argument :stack, String, required: true
    argument :resume, String, required: false

    def resolve(name:, stack:, resume: nil)
      geek = Geek.new(name: name, stack: stack, resume: resume)
      if geek.save
        geek
      else
        raise GraphQL::ExecutionError.new("Error creating geek", extensions: geek.errors.to_hash)
      end
    end
  end
end
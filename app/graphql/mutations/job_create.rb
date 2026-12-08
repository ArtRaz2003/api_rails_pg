module Mutations
  class JobCreate < GraphQL::Schema::Mutation
    description "Creates a new job"
    type Types::JobType

    argument :name, String, required: true
    argument :place, String, required: true
    argument :company_id, ID, required: true

    def resolve(name:, place:, company_id:)
      job = Job.new(name: name, place: place, company_id: company_id)
      if job.save
        job
      else
        raise GraphQL::ExecutionError.new("Error creating job", extensions: job.errors.to_hash)
      end
    end
  end
end
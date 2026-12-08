Rails.application.routes.draw do
  if Rails.env.development?
    mount GraphiQL::Rails::Engine, at: "/graphiql", graphql_path: "/graphql"
  end

  post "/graphql", to: "graphql#execute"
  get "/graphql", to: "graphql#execute"

  scope module: "api" do
    namespace :v1 do
      resources :jobs do
        resources :applies
      end
      resources :companies do
        match "mark_deleted", to: "companies#mark_deleted", via: :put
        resources :jobs
      end
      resources :geeks do
        resources :applies
      end
      resources :applies

      match "/:id/mark_deleted", to: "companies#mark_deleted", via: :put
    end
  end

  match "*path", to: "application#catch_404", via: :all
end
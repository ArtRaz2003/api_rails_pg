require "sinatra/base"
require "sinatra/namespace"

module MyAppModule
  class App < Sinatra::Base
    register Sinatra::Namespace

    get "/" do
      "Hello My Sinatra - Easy and Wide world!"
    end

    # Перенаправление (redirect)
    get "/redirect" do
      redirect to("/hello/World")
    end

    # Именованный параметр (можно через params[:name] или переменную блока |n|)
    get "/hello/:name" do |n|
      "Sinatra приветствует тебя, #{n}!"
    end

    # Регулярное выражение с параметром блока
    get %r{.*/hello/([\w]+).*} do |c|
      "Hello, #{c}!"
    end

    # Маска splat (*)
    get "/say/*/to/*" do
      params["splat"].to_s
    end

    # Маска с точкой (/download/path/to/file.xml)
    get "/download/*.*" do |path, ext|
      [path, ext].to_s
    end

    # Необязательный параметр (/jobs, /jobs.json, /jobs.xml)
    get "/jobs.?:format?" do
      "Да, работает этот маршрут! Формат: #{params[:format] || 'не указан'}"
    end

    # Пространство имён (namespace)
    namespace "/api/v1" do
      get "/*" do
        "I don't know what is the #{params[:splat]}. It's what you typed."
      end
    end

    # Общий перехватчик — всегда в самом конце!
    get "/*" do
      "I don't know what is the #{params[:splat]}. It's what you typed."
    end
  end
end
# Ruby Sinatra bookstore app (build variant 1)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-bookstore-123"

ITEMS = []

get "/bookstores" do
  ITEMS.join("\n")
end

post "/bookstores" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end

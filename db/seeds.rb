# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
user = User.create(email_address: "user@example.com", password: "password", password_confirmation: "password")
User.create(email_address: "admin@example.com", password: "password", password_confirmation: "password", staff: true)

user.seekrits.create(title: "My first sekret", content: "I really liked working with ColdFusion")
user.seekrits.create(title: "My second sekret", content: "I didn't think ASP was that bad")
user.seekrits.create(title: "My final sekret", content: "I think Drupal was pretty cool")

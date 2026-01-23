# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

User.find_or_create_by!(login: "admin") do |user|
  user.display_name = "Administrator"
  user.password = "admin"
  user.password_confirmation = "admin"
end

admin = User.find_by!(login: "admin")

thread = ForumThread.find_or_create_by!(title: "Rozmowa admina") do |t|
  t.topic = "General"
  t.user = admin
end

Comment.find_or_create_by!(body: "Komentarz admina", forum_thread: thread, user: admin)

puts "Seed data loaded: Admin user, thread, and comment created/verified."

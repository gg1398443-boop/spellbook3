# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

10.times do |user|
  user = User.new(email: "#{user}@#{user}", password: "123456", password_confirmation: "123456")
  if !user.valid?
    p user.errors.full_messages.to_sentence
  else
    user.save
  end
  # user.sent_requests.build(receiver: User.first, requestor: user)
end

User.first.sent_requests.build(receiver: User.second).save
User.first.sent_requests.build(receiver: User.first).save
User.first.sent_requests.build(receiver: User.fourth).save

10.times do |post|
  post = Post.new(title: "This the #{post}th post", content: "#{post}. Ah yes... #{post}. Such as splending unique number. Is is all over the galaxy and the universe. This number, #{post}, is truly special.", user: User.all[post])

  if !post.valid?
    p post.errors.full_messages.to_sentence
  else
    post.save
  end
end

[
  { post: Post.first, user: User.last },
  { post: Post.last, user: User.fifth },
  { post: Post.last, user: User.first }
].each do |post|
  like = Like.new(post)
  if !like.valid?
    p like.errors.full_messages.to_sentence
  else
    like.save
  end
end

[
  { post: Post.first, user: User.last, content: "Intersting." },
  { post: Post.last, user: User.fifth, content: "I think the guy bellow me meant Interesting." },
  { post: Post.last, user: User.first, content: "Truly, dumb mistake, you forgot the quotes though. (idiot)" }
].each do |comment|
  comment = Comment.new(comment)
  if !comment.valid?
    p comment.errors.full_messages.to_sentence
  else
    comment.save
  end
end

require 'faker'

puts "🧹 Resetting database..."

# Ordre important pour respecter les contraintes FK
Like.delete_all
Comment.delete_all
Tagging.delete_all
Tag.delete_all
Gossip.delete_all
User.delete_all
City.delete_all

puts "🌆 Creating cities..."
10.times do
  City.create!(
    name: Faker::Address.city,
    zip_code: Faker::Address.zip_code
  )
end

puts "👤 Creating users..."
10.times do
  User.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    email: Faker::Internet.email,
    age: rand(18..80),
    city: City.all.sample,
  )
end

puts "🗣️ Creating gossips..."
20.times do
  Gossip.create!(
    title: Faker::Lorem.sentence(word_count: 3),
    content: Faker::Lorem.paragraph(sentence_count: 2),
    user: User.all.sample
  )
end

puts "🏷️ Creating tags..."
tags = ["#fun", "#drama", "#work", "#family", "#secret", "#love", "#holiday", "#party"]
tags.each do |tag_name|
  Tag.create!(title: tag_name)
end

puts "🔗 Associating tags to gossips..."
Gossip.all.each do |gossip|
  rand(1..3).times do
    Tagging.create!(
      gossip: gossip,
      tag: Tag.all.sample
    )
  end
end

puts "❤️ Creating likes..."
20.times do
  Like.create!(
    user: User.all.sample,
    gossip: Gossip.all.sample
  )
end

puts "💬 Creating comments (and nested comments)..."
Gossip.all.each do |gossip|
  rand(1..3).times do
    comment = Comment.create!(
      content: Faker::Lorem.sentence(word_count: 10),
      user: User.all.sample,
      commentable: gossip
    )
    
    # nested comments on comments
    rand(0..2).times do
      Comment.create!(
        content: Faker::Lorem.sentence(word_count: 5),
        user: User.all.sample,
        commentable: comment
      )
    end
  end
end

puts "✅ Seeding done!"


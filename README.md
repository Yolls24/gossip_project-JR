# 📢 The Gossip Project

Welcome to **The Gossip Project**, a Ruby on Rails application where juicy rumors, spicy comments, and secret messages come together in the ultimate social app powered by Bitchin'Tech™. 🚀

## 🧠 The Pitch

Imagine a social network where each user can:

- Post gossip (anonymous or not)
- Add tags to their gossips (#romance, #drama, etc.)
- Comment on gossips... and even on other comments 💬
- Like the juiciest content ❤️
- Send private messages to their favorite gossipers 📩
- Search for gossips by city, date, user, popularity, or tag

## 🏗️ Tech Stack

- **Ruby** (recommended version: `3.x`)
- **Rails** (recommended version: `7.x`)
- Database: `SQLite3` (dev), `PostgreSQL` (prod)
- Useful gems: `faker`, `dotenv-rails`, etc.

---

## 📊 Database Models

### 👤 User
- `first_name` (string)
- `last_name` (string)
- `description` (text)
- `email` (string)
- `age` (integer)
- ➕ Belongs to a `City`
- ➕ Has many `Gossips`, `Comments`, `Likes`, and `PrivateMessages`

### 🏙️ City
- `name` (string)
- `zip_code` (string)
- ➕ Has many `Users`

### 🗣️ Gossip
- `title` (string)
- `content` (text)
- ➕ Belongs to a `User`
- ➕ Has many `Tags` through `GossipTags`
- ➕ Has many `Comments`
- ➕ Has many `Likes`

### 🏷️ Tag
- `title` (string)
- ➕ Has many `Gossips` through `GossipTags`

### 🔗 GossipTag (join table)
- `gossip_id`
- `tag_id`

### 💬 Comment
- `content` (text)
- ➕ Belongs to a `User`
- ➕ Belongs to a `Gossip` **or** another `Comment` (polymorphic)
- ➕ Can have nested comments (optional)
- ➕ Has many `Likes`

### ❤️ Like
- Polymorphic: can like a `Gossip` or a `Comment`
- ➕ Belongs to a `User`

### ✉️ PrivateMessage
- `content` (text)
- ➕ Belongs to a `Sender` (`User`)
- ➕ Has and belongs to many `Recipients` (`Users`)

---

## 🌱 Database Seed

Generated with `Faker`:

- 10 cities
- 10 users linked to cities
- 20 gossips linked to users
- 10 tags linked to gossips via `GossipTags`
- A few private messages between users
- 20 comments on gossips or other comments
- 20 likes randomly distributed between gossips and comments

---

## 🔥 Advanced Features (optional)

- 🔁 Nested comments (using polymorphism)
- 🔍 Advanced search by user, city, tag, date, likes
- 📈 Top gossips ranked by popularity

---

## 🚀 Getting Started

```bash
git clone https://github.com/your-username/the-gossip-project.git
cd the-gossip-project
bundle install
rails db:create db:migrate db:seed
rails server

# db/seeds.rb
# D-08 : 2 utilisateurs, 3 projets, 6 taches avec statuts varies

# Nettoyage avant seeding (idempotent)
Task.destroy_all
Project.destroy_all
User.destroy_all

user1 = User.create!(
  email: "alice@example.com",
  password: "password123",
  password_confirmation: "password123"
)

user2 = User.create!(
  email: "bob@example.com",
  password: "password123",
  password_confirmation: "password123"
)

project1 = user1.projects.create!(
  name: "Site web portfolio",
  description: "Refonte du site personnel"
)

project2 = user1.projects.create!(
  name: "Application mobile",
  description: "App de suivi de sport"
)

project3 = user2.projects.create!(
  name: "Blog technique",
  description: "Articles sur Ruby on Rails"
)

project1.tasks.create!([
  { title: "Choisir un theme",           status: "done",        due_date: Date.today - 7  },
  { title: "Rediger la page A propos",   status: "in_progress", due_date: Date.today + 3  },
  { title: "Configurer le deploiement",  status: "pending",     due_date: Date.today + 14 }
])

project2.tasks.create!([
  { title: "Maquette wireframe",  status: "done",    due_date: Date.today - 14 },
  { title: "Integrer l'API",     status: "pending", due_date: Date.today + 7  }
])

project3.tasks.create!([
  { title: "Premier article", status: "in_progress", due_date: Date.today + 2 }
])

puts "Seeds OK : #{User.count} users, #{Project.count} projets, #{Task.count} taches"

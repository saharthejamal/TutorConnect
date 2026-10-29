users = [
  {
    email_address: "student@tutorconnect.com",
    password: "Student123!",
    role: :student
  },
  {
    email_address: "tutor@tutorconnect.com",
    password: "Tutor123!",
    role: :tutor
  },
  {
    email_address: "admin@tutorconnect.com",
    password: "Admin123!",
    role: :administrator
  }
]

users.each do |attributes|
  user = User.find_or_initialize_by(email_address: attributes[:email_address])
  user.assign_attributes(attributes)
  user.save!
end

puts "TutorConnect test users created successfully!"
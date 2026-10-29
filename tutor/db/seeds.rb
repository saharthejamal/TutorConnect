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

# Create tutoring subjects
math = Subject.find_or_create_by!(name: "Mathematics")
science = Subject.find_or_create_by!(name: "Science")
computer_science = Subject.find_or_create_by!(name: "Computer Science")
english = Subject.find_or_create_by!(name: "English")

# Find the existing tutor account
tutor = User.find_by!(email_address: "tutor@tutorconnect.com")

# Create or update the tutor profile
profile = TutorProfile.find_or_initialize_by(user: tutor)

profile.update!(
  name: "Alex Johnson",
  bio: "Experienced tutor specializing in Mathematics and Computer Science."
)

# Assign subjects to the tutor
[math, computer_science].each do |subject|
  TutorSubject.find_or_create_by!(
    tutor_profile: profile,
    subject: subject
  )
end

puts "Tutor profiles and subjects created successfully!"

# Create sample tutor availability for the next 7 days
profile = TutorProfile.find_by!(name: "Alex Johnson")

# Remove previously seeded availability to avoid duplicates
profile.availabilities.delete_all

# Create three upcoming time slots
[1, 2, 3].each do |days_from_now|
  date = Date.current + days_from_now

  start_time = Time.zone.local(
    date.year, date.month, date.day, 14, 0
  )

  profile.availabilities.create!(
    start_time: start_time,
    end_time: start_time + 1.hour
  )
end

puts "Tutor availability created successfully!"
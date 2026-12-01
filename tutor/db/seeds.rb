# TutorConnect local demonstration data

unless Rails.env.development?
  abort "Demo seeds may only be run in development."
end

# ==========================================
# 1. Create demonstration users
# ==========================================

users = [
  {
    email_address: "student@tutorconnect.com",
    password: "Student123!",
    role: :student
  },
  {
    email_address: "student2@tutorconnect.com",
    password: "Student123!",
    role: :student
  },
  {
    email_address: "tutor@tutorconnect.com",
    password: "Tutor123!",
    role: :tutor
  },
  {
    email_address: "tutor2@tutorconnect.com",
    password: "Tutor123!",
    role: :tutor
  },
  {
    email_address: "tutor3@tutorconnect.com",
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
  user = User.find_or_initialize_by(
    email_address: attributes[:email_address]
  )

  user.assign_attributes(attributes)
  user.save!
end

puts "Demo users created successfully!"

# ==========================================
# 2. Create subjects
# ==========================================

math = Subject.find_or_create_by!(
  name: "Mathematics"
)

science = Subject.find_or_create_by!(
  name: "Science"
)

computer_science = Subject.find_or_create_by!(
  name: "Computer Science"
)

english = Subject.find_or_create_by!(
  name: "English"
)

puts "Subjects created successfully!"

# ==========================================
# 3. Create tutor profiles
# ==========================================

tutor_data = [
  {
    email: "tutor@tutorconnect.com",
    name: "Alex Johnson",
    bio: "Experienced tutor specializing in Mathematics and Computer Science.",
    subjects: [math, computer_science]
  },
  {
    email: "tutor2@tutorconnect.com",
    name: "Jordan Smith",
    bio: "Tutor specializing in Mathematics and Science.",
    subjects: [math, science]
  },
  {
    email: "tutor3@tutorconnect.com",
    name: "Taylor Williams",
    bio: "Tutor specializing in English and academic writing.",
    subjects: [english]
  }
]

profiles = tutor_data.map do |data|
  user = User.find_by!(
    email_address: data[:email]
  )

  profile = TutorProfile.find_or_initialize_by(
    user: user
  )

  profile.update!(
    name: data[:name],
    bio: data[:bio]
  )

  data[:subjects].each do |subject|
    TutorSubject.find_or_create_by!(
      tutor_profile: profile,
      subject: subject
    )
  end

  profile
end

puts "Tutor profiles created successfully!"

# ==========================================
# 4. Create future availability
# ==========================================

profiles.each do |profile|
  [1, 2, 3].each do |days_from_now|
    date = Date.current + days_from_now

    [14, 15].each do |hour|
      start_time = Time.zone.local(
        date.year,
        date.month,
        date.day,
        hour,
        0
      )

      end_time = start_time + 30.minutes

      overlapping = profile.availabilities.where(
        "start_time < ? AND end_time > ?",
        end_time,
        start_time
      ).exists?

      next if overlapping

      profile.availabilities.create!(
        start_time: start_time,
        end_time: end_time
      )
    end
  end
end

puts "Tutor availability created successfully!"

# ==========================================
# 5. Display summary
# ==========================================

puts ""
puts "===================================="
puts "TutorConnect demo data is ready"
puts "===================================="
puts "Users: #{User.count}"
puts "Tutors: #{TutorProfile.count}"
puts "Subjects: #{Subject.count}"
puts "Availability slots: #{Availability.count}"
puts "Appointments: #{Appointment.count}"
puts "===================================="
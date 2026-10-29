class PagesController < ApplicationController
  def login
  end

 def student
    @tutors = [
      { name: "Racheal", subject: "Mathematics", next_slot: "Monday, 10:00 AM" },
      { name: "Nathan", subject: "Computer Science", next_slot: "Monday, 1:00 PM" },
      { name: "Emily", subject: "Physics", next_slot: "Tuesday, 11:00 AM" }
    ]

    @appointments = [
      { tutor: "Racheal", subject: "Mathematics",
        time: "Monday, 10:00 AM", status: "Booked" },
      { tutor: "Nathan", subject: "Computer Science",
        time: "Friday, 2:00 PM", status: "Completed" }
    ]
  end

  def tutor
    @appointments = [
      { student: "Student One", subject: "Mathematics",
        time: "Monday, 10:00 AM", status: "Booked" },
      { student: "Student Two", subject: "Algebra",
        time: "Monday, 1:00 PM", status: "Booked" }
    ]

    @availability = [
      { day: "Tuesday", time: "10:00 AM - 11:00 AM", status: "Available" },
      { day: "Tuesday", time: "1:00 PM - 2:00 PM", status: "Available" }
    ]
  end

  def admin
    @users = [
      { name: "Student One", role: "Student" },
      { name: "Racheal", role: "Tutor" },
      { name: "Admin One", role: "Administrator" }
    ]
  end
end

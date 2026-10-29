class AllowRebookingCancelledAppointments < ActiveRecord::Migration[8.1]
  def change
    remove_index :appointments, :availability_id

    add_index :appointments,
              :availability_id,
              unique: true,
              where: "status = 'confirmed'",
              name: "index_appointments_on_confirmed_availability"
  end
end
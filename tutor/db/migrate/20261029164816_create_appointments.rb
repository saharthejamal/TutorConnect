class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.references :user, null: false, foreign_key: true
      t.references :availability, null: false, foreign_key: true, index: { unique: true }
      t.string :status, null: false, default: "confirmed"

      t.timestamps
    end
  end
end
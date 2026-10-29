class CreateTutorSubjects < ActiveRecord::Migration[8.1]
  def change
    create_table :tutor_subjects do |t|
      t.references :tutor_profile, null: false, foreign_key: true
      t.references :subject, null: false, foreign_key: true

      t.timestamps
    end
  end
end

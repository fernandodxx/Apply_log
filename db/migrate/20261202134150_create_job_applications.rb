class CreateJobApplications < ActiveRecord::Migration[8.1]
  def change
    create_table :job_applications do |t|
      t.references :company, null: false, foreign_key: true
      t.string :position
      t.string :job_url
      t.decimal :salary
      t.string :workplace_type
      t.string :status
      t.date :applied_at

      t.timestamps
    end
  end
end

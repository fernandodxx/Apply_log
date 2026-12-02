class CreateNotes < ActiveRecord::Migration[8.1]
  def change
    create_table :notes do |t|
      t.references :job_application, null: false, foreign_key: true
      t.string :title
      t.text :content

      t.timestamps
    end
  end
end

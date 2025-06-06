class CreateAppointements < ActiveRecord::Migration[8.0]
  def change
    create_table :appointements do |t|
      t.datetime :date
      t.timestamps
      t.belongs_to :doctor, index: true
      t.belongs_to :patient, index: true
    end
  end
end

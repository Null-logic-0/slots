class CreateSpins < ActiveRecord::Migration[8.1]
  def change
    create_table :spins do |t|
      t.text :values

      t.timestamps
    end
  end
end

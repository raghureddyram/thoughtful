class CreatePackages < ActiveRecord::Migration[7.1]
  def change
    create_table :packages do |t|
      t.float :width, null: false
      t.float :height, null: false
      t.float :length, null: false
      t.float :mass, null: false
      t.string :stack, null: false

      t.timestamps
    end
  end
end

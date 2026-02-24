class CreateTodo2s < ActiveRecord::Migration[8.0]
  def change
    create_table :todo2s do |t|
      t.string :todo
      t.string :explan
      t.boolean :pass

      t.timestamps
    end
  end
end

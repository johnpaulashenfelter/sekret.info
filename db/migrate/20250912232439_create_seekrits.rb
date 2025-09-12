class CreateSeekrits < ActiveRecord::Migration[8.1]
  def change
    create_table :seekrits do |t|
      t.string :title
      t.text :content

      t.timestamps
    end
  end
end

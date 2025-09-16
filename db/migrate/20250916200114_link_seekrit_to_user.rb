class LinkSeekritToUser < ActiveRecord::Migration[8.1]
  def change
    add_column :seekrits, :user_id, :integer
  end
end

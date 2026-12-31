class CreateFriendships < ActiveRecord::Migration[8.1]
  def change
    create_table :friendships do |t|
      t.belongs_to :friend, null: false
      t.belongs_to :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end

class CreateRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :requests do |t|
      t.belongs_to :requestor, null: false
      t.belongs_to :receiver, null: false

      t.timestamps
    end
  end
end

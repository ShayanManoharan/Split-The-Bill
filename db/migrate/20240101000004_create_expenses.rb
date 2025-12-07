class CreateExpenses < ActiveRecord::Migration[7.0]
  def change
    create_table :expenses do |t|
      t.string :description
      t.decimal :amount, precision: 10, scale: 2
      t.date :date
      t.references :trip, null: false, foreign_key: true
      t.integer :paid_by_id

      t.timestamps
    end
    
    add_index :expenses, :paid_by_id
  end
end


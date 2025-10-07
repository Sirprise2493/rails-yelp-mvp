class CreateReviews < ActiveRecord::Migration[7.1]
  def change
    create_table :reviews do |t|
      t.integer :rating, null: false
      t.text :content, null: false
      t.references :restaurant, null: false, foreign_key: true

      t.timestamps
    end
     add_check_constraint :reviews, "rating BETWEEN 0 AND 5", name: "reviews_rating_between_0_and_5"
  end
end

class CreateQuizResponses < ActiveRecord::Migration[8.0]
  def change
    create_table :quiz_responses do |t|
      t.references :quiz_attempt, null: false, foreign_key: true
      t.references :quiz_question, null: false, foreign_key: true
      t.string :answer
      t.boolean :is_correct

      t.timestamps
    end
  end
end

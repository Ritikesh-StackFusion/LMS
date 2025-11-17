json.extract! quiz_question, :id, :quiz_id, :question_text, :question_type, :options, :correct_answer, :created_at, :updated_at
json.url quiz_question_url(quiz_question, format: :json)

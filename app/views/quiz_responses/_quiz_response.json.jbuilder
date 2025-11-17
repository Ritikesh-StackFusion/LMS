json.extract! quiz_response, :id, :quiz_attempt_id, :quiz_question_id, :answer, :is_correct, :created_at, :updated_at
json.url quiz_response_url(quiz_response, format: :json)

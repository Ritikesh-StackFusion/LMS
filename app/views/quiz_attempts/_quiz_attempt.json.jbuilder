json.extract! quiz_attempt, :id, :user_id, :quiz_id, :score, :submitted_at, :created_at, :updated_at
json.url quiz_attempt_url(quiz_attempt, format: :json)

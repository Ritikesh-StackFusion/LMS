json.extract! submission, :id, :assignment_id, :user_id, :submitted_at, :grade, :feedback, :created_at, :updated_at
json.url submission_url(submission, format: :json)

json.extract! enrollment, :id, :user_id, :course_id, :enrolled_on, :created_at, :updated_at
json.url enrollment_url(enrollment, format: :json)

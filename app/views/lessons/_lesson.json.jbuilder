json.extract! lesson, :id, :course_id, :title, :content, :position, :release_date, :created_at, :updated_at
json.url lesson_url(lesson, format: :json)

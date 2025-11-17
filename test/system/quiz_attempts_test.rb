require "application_system_test_case"

class QuizAttemptsTest < ApplicationSystemTestCase
  setup do
    @quiz_attempt = quiz_attempts(:one)
  end

  test "visiting the index" do
    visit quiz_attempts_url
    assert_selector "h1", text: "Quiz attempts"
  end

  test "should create quiz attempt" do
    visit quiz_attempts_url
    click_on "New quiz attempt"

    fill_in "Quiz", with: @quiz_attempt.quiz_id
    fill_in "Score", with: @quiz_attempt.score
    fill_in "Submitted at", with: @quiz_attempt.submitted_at
    fill_in "User", with: @quiz_attempt.user_id
    click_on "Create Quiz attempt"

    assert_text "Quiz attempt was successfully created"
    click_on "Back"
  end

  test "should update Quiz attempt" do
    visit quiz_attempt_url(@quiz_attempt)
    click_on "Edit this quiz attempt", match: :first

    fill_in "Quiz", with: @quiz_attempt.quiz_id
    fill_in "Score", with: @quiz_attempt.score
    fill_in "Submitted at", with: @quiz_attempt.submitted_at.to_s
    fill_in "User", with: @quiz_attempt.user_id
    click_on "Update Quiz attempt"

    assert_text "Quiz attempt was successfully updated"
    click_on "Back"
  end

  test "should destroy Quiz attempt" do
    visit quiz_attempt_url(@quiz_attempt)
    click_on "Destroy this quiz attempt", match: :first

    assert_text "Quiz attempt was successfully destroyed"
  end
end

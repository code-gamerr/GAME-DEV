extends GutTest

var timing_profile: TimingProfile
var focus_service: FocusResourceService

func before_each():
	timing_profile = load("res://focus_thread/data/timing_profile.gd").new()
	focus_service = FocusResourceService.new()

func test_timing_perfect_window():
	var grade = timing_profile.grade_for_charge(0.95)
	assert_eq(grade, timing_profile.TimingGrade.PERFECT, "Should be PERFECT timing")

func test_timing_good_window():
	var grade = timing_profile.grade_for_charge(0.75)
	assert_eq(grade, timing_profile.TimingGrade.GOOD, "Should be GOOD timing")

func test_focus_resource_spending():
	assert_true(focus_service.spend(30), "Should successfully spend focus")
	assert_almost_eq(focus_service.current, 70, 0.01, "Focus should be 70 after spending 30")

func test_focus_resource_insufficient():
	focus_service.current = 10
	assert_false(focus_service.spend(30), "Should fail to spend insufficient focus")

func test_focus_resource_refund():
	focus_service.spend(30)
	focus_service.refund(30)
	assert_almost_eq(focus_service.current, 100, 0.01, "Focus should be back to 100 after refund")


import unittest


def calculate_score(frequency, marks, recency):
    return (
        0.4 * frequency
        + 0.3 * marks
        + 0.3 * recency
    )


def confidence_label(
    score,
    appearance_years,
    total_years,
    appeared_latest,
    partly_readable=False,
    borderline=False,
):
    appearances = len(set(appearance_years))

    if total_years < 3 or appearances <= 1:
        label = "Low"
    elif score >= 0.80 and appearances >= 3 and appeared_latest:
        label = "High"
    elif score >= 0.50 or appearances == 2:
        label = "Medium"
    else:
        label = "Low"

    if label == "High" and (partly_readable or borderline):
        label = "Medium"
    elif label == "Medium" and (partly_readable or borderline):
        label = "Low"

    return label


class TestRepeatScanScoring(unittest.TestCase):

    def test_maximum_score(self):
        self.assertAlmostEqual(
            calculate_score(1.0, 1.0, 1.0),
            1.0
        )

    def test_minimum_score(self):
        self.assertAlmostEqual(
            calculate_score(0.0, 0.0, 0.0),
            0.0
        )

    def test_frequency_has_highest_weight(self):
        frequency_effect = calculate_score(1, 0, 0)
        marks_effect = calculate_score(0, 1, 0)

        self.assertGreater(
            frequency_effect,
            marks_effect
        )

    def test_high_confidence(self):
        self.assertEqual(
            confidence_label(
                0.85, [2022, 2023, 2024], 3, True
            ),
            "High"
        )

    def test_exact_080_boundary(self):
        self.assertEqual(
            confidence_label(
                0.80, [2022, 2023, 2024], 3, True
            ),
            "High"
        )

    def test_below_080(self):
        self.assertEqual(
            confidence_label(
                0.79, [2022, 2023, 2024], 3, True
            ),
            "Medium"
        )

    def test_exact_050_boundary(self):
        self.assertEqual(
            confidence_label(
                0.50, [2023, 2024, 2025], 3, True
            ),
            "Medium"
        )

    def test_two_years_is_medium(self):
        self.assertEqual(
            confidence_label(
                0.85, [2023, 2024], 3, True
            ),
            "Medium"
        )

    def test_one_appearance_is_low(self):
        self.assertEqual(
            confidence_label(
                0.90, [2024], 3, True
            ),
            "Low"
        )

    def test_fewer_than_three_papers_is_low(self):
        self.assertEqual(
            confidence_label(
                0.95, [2023, 2024], 2, True
            ),
            "Low"
        )

    def test_borderline_downgrades_confidence(self):
        self.assertEqual(
            confidence_label(
                0.90, [2022, 2023, 2024], 3, True,
                borderline=True
            ),
            "Medium"
        )

    def test_unreadable_downgrades_confidence(self):
        self.assertEqual(
            confidence_label(
                0.90, [2022, 2023, 2024], 3, True,
                partly_readable=True
            ),
            "Medium"
        )


if __name__ == "__main__":
    unittest.main()

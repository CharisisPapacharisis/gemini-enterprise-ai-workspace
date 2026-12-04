import unittest

from commercial_calculator.tools import (
    calculate_commercial_proposal,
)


class TestCommercialCalculator(unittest.TestCase):

    def test_standard_proposal(self):
        result = calculate_commercial_proposal(
            quantity=1000,
            unit_price_eur=299,
            unit_cost_eur=180,
            discount_pct=25,
        )

        self.assertEqual(result["status"], "success")
        self.assertEqual(result["net_revenue_eur"], 224250)
        self.assertEqual(result["gross_profit_eur"], 44250)
        self.assertEqual(result["gross_margin_pct"], 19.73)
        self.assertEqual(
            result["discount_approval"], "Sales Director"
        )
        self.assertFalse(result["margin_exception_required"])
        self.assertFalse(result["approval_granted"])

    def test_margin_exception(self):
        result = calculate_commercial_proposal(
            quantity=1000,
            unit_price_eur=299,
            unit_cost_eur=195,
            discount_pct=25,
        )

        self.assertEqual(result["gross_margin_pct"], 13.04)
        self.assertTrue(result["margin_exception_required"])

    def test_large_deal(self):
        result = calculate_commercial_proposal(
            quantity=2000,
            unit_price_eur=299,
            unit_cost_eur=180,
            discount_pct=15,
        )

        self.assertTrue(result["large_deal_review_required"])

    def test_invalid_discount(self):
        result = calculate_commercial_proposal(
            quantity=100,
            unit_price_eur=299,
            unit_cost_eur=180,
            discount_pct=100,
        )

        self.assertEqual(result["status"], "error")


if __name__ == "__main__":
    unittest.main()
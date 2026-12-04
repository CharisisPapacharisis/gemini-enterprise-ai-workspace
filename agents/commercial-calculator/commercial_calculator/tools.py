
from decimal import ROUND_HALF_UP, Decimal


def calculate_commercial_proposal(
    quantity: int,
    unit_price_eur: float,
    unit_cost_eur: float,
    discount_pct: float,
) -> dict:
    """Calculate commercial profitability and required approvals.

    Args:
        quantity: Number of units in the proposal.
        unit_price_eur: Selling price per unit before discount.
        unit_cost_eur: Cost per unit.
        discount_pct: Discount percentage on a 0-100 scale.

    Returns:
        Financial calculations and applicable NRG policy requirements.
    """

    try:
        price = Decimal(str(unit_price_eur))
        cost = Decimal(str(unit_cost_eur))
        discount = Decimal(str(discount_pct))

        if not all(
            value.is_finite()
            for value in (price, cost, discount)
        ):
            raise ValueError("Inputs must be finite numbers.")

        if quantity <= 0:
            raise ValueError("Quantity must be positive.")

        if price <= 0 or cost < 0:
            raise ValueError("Invalid unit price or cost.")

        if discount < 0 or discount >= 100:
            raise ValueError(
                "Discount must be between 0 and below 100."
            )

        gross_sales = Decimal(quantity) * price

        net_revenue = gross_sales * (
            Decimal(1) - discount / Decimal(100)
        )

        cogs = Decimal(quantity) * cost
        gross_profit = net_revenue - cogs
        margin_pct = gross_profit / net_revenue * Decimal(100)

        if discount <= 10:
            discount_approval = "Sales Representative"
        elif discount <= 20:
            discount_approval = "Sales Manager"
        elif discount <= 30:
            discount_approval = "Sales Director"
        else:
            discount_approval = "CFO"

        margin_exception = margin_pct < Decimal(18)
        large_deal_review = net_revenue > Decimal(250000)

        required_reviews = [discount_approval]

        if margin_exception:
            required_reviews.append("CFO margin exception")

        if large_deal_review:
            required_reviews.append(
                "Sales Director and Finance deal review"
            )

        def rounded(value: Decimal) -> float:
            return float(
                value.quantize(
                    Decimal("0.01"),
                    rounding=ROUND_HALF_UP,
                )
            )

        return {
            "status": "success",
            "policy_version": "NRG-SALES-002-v1.0",
            "currency": "EUR",
            "quantity": quantity,
            "discount_pct": rounded(discount),
            "gross_sales_eur": rounded(gross_sales),
            "net_revenue_eur": rounded(net_revenue),
            "cost_of_goods_sold_eur": rounded(cogs),
            "gross_profit_eur": rounded(gross_profit),
            "gross_margin_pct": rounded(margin_pct),
            "discount_approval": discount_approval,
            "margin_exception_required": margin_exception,
            "large_deal_review_required": large_deal_review,
            "required_reviews": required_reviews,
            "approval_granted": False,
        }

    except (ValueError, ArithmeticError, TypeError) as error:
        return {
            "status": "error",
            "message": str(error),
        }

"""Deterministic weighted risk calculation; accepts one JSON CLI argument."""
import json
import sys
from decimal import Decimal, InvalidOperation

DIMENSIONS = {"financial", "delivery", "quality", "compliance", "information_security"}

def number(value):
    if isinstance(value, bool) or not isinstance(value, (int, float, str, Decimal)):
        raise ValueError("Expected numeric value")
    result = Decimal(str(value))
    if not result.is_finite() or not 0 <= result <= 100:
        raise ValueError("Values must be finite and between 0 and 100")
    return result

def calculate(data):
    scores, weights, bands = data["scores"], data["weights"], data["bands"]
    if set(scores) != DIMENSIONS or set(weights) != DIMENSIONS:
        raise ValueError("Exactly five recognized dimensions required")
    scores = {k: number(v) for k, v in scores.items()}
    weights = {k: number(v) for k, v in weights.items()}
    if sum(weights.values()) != 100:
        raise ValueError("Weights must total 100 percent")
    if set(bands) != {"low", "moderate", "high", "critical"}:
        raise ValueError("Four risk band lower bounds required")
    bands = {k: number(v) for k, v in bands.items()}
    if not bands["low"] > bands["moderate"] > bands["high"] > bands["critical"] == 0:
        raise ValueError("Invalid risk band ordering")
    contributions = {k: scores[k] * weights[k] / 100 for k in sorted(DIMENSIONS)}
    total = sum(contributions.values())
    risk = next(k for k in ("low", "moderate", "high", "critical") if total >= bands[k])
    return {"weighted_score": str(total), "risk": risk, "contributions": {k: str(v) for k, v in contributions.items()}, "calculation_method": "weighted-score-v1"}

if __name__ == "__main__":
    try:
        if len(sys.argv) != 2:
            raise ValueError("Provide one JSON argument")
        print(json.dumps(calculate(json.loads(sys.argv[1], parse_float=Decimal))))
    except (ValueError, KeyError, TypeError, InvalidOperation, AttributeError) as exc:
        print(json.dumps({"error": str(exc)}), file=sys.stderr)
        sys.exit(1)

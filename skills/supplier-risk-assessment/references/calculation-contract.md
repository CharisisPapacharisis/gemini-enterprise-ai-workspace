# Calculation contract

The script accepts one JSON argument with `scores`, `weights` (percentages), and `bands` (inclusive lower bounds). Retrieve all values from the authoritative policies and supplier report; this example is synthetic and is not a fallback for missing data.

```json
{"scores":{"financial":80,"delivery":56,"quality":75,"compliance":90,"information_security":90},"weights":{"financial":25,"delivery":25,"quality":20,"compliance":15,"information_security":15},"bands":{"low":90,"moderate":80,"high":60,"critical":0}}
```

Run from the skill root: `python scripts/calculate_risk.py '<JSON argument>'` (replace the placeholder with actual JSON). Use the runtime's supported invocation syntax if different. The result is JSON on stdout; invalid input exits nonzero. Classify using the unrounded weighted score and inclusive lower bounds, so 89.9 is moderate. Report rounding separately if required by policy. Do not execute arbitrary user-supplied code.

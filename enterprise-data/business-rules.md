
# Enterprise Knowledge — Business Rules

## Purpose

This document defines the canonical synthetic business
rules used across the Nordic Retail Group knowledge base.

It serves as a design reference and evaluation baseline.

This file is not intended for ingestion into
Gemini Enterprise.

## HR Rules

- Sweden annual leave: 30 working days.
- Germany annual leave: 28 working days.
- Standard working week: 40 hours.
- Remote working: maximum 3 days per week.
- Sweden hotel limit: 1600 SEK per night.
- Germany hotel limit: 150 EUR per night.
- Denmark hotel limit: 1200 DKK per night.
- Norway hotel limit: 1700 NOK per night.
- Finland hotel limit: 145 EUR per night.
- Expense submission deadline: 30 calendar days.
- International travel requires manager approval.
- Standard flight class: economy.
- Business class requires a flight exceeding
  8 hours and director approval.

## Product Portfolio

| Product ID | Product | B2B price EUR |
|---|---|---:|
| PRD-101 | NRG SmartHub Pro | 299 |
| PRD-102 | NRG AirPure X2 | 449 |
| PRD-103 | NRG EcoWash 700 | 699 |
| PRD-104 | NRG HomeSense Kit | 199 |
| PRD-105 | NRG EnergyMonitor | 149 |

## Sales Rules

- Sales representative discount limit: 10%.
- Sales manager discount limit: 20%.
- Sales director discount limit: 30%.
- Discounts above 30% require CFO approval.
- Standard payment terms: Net 30.
- Extended payment terms require Finance approval.
- Proposal validity: 30 days.
- Deals above EUR 250000 require Sales Director
  and Finance approval.
- Minimum gross margin: 18%, unless CFO exception.
- Non-standard contract terms require Legal review.

## Customer Accounts

| Customer | Country | Annual revenue EUR | Renewal |
|---|---|---:|---|
| Arctic Stores | Sweden | 1200000 | 2027-03-31 |
| Baltic Commerce | Finland | 780000 | 2027-06-30 |
| Alpine Retail | Germany | 950000 | 2027-09-30 |

## Customer Opportunities and Risks

### Arctic Stores

Opportunity: Smart home product expansion.
Risk: Increasing price competition.

### Baltic Commerce

Opportunity: Energy-efficient appliances.
Risk: Requested 60-day payment terms.

### Alpine Retail

Opportunity: Premium air purification products.
Risk: Supplier diversification strategy.

## Procurement Rules

- Supplier onboarding requires financial,
  compliance, and security checks.
- Contracts above EUR 100000 annually require
  formal supplier risk assessment.
- Contracts above EUR 250000 annually require
  CFO and Legal approval.
- Critical suppliers require quarterly reviews.
- Renewal review starts at least 90 days before expiry.
- Minimum acceptable performance score: 80/100.
- High-risk suppliers require remediation plans.
- Critical-risk suppliers require executive approval
  before renewal.
- General financial approval requirements apply
  in addition to procurement-specific controls.

## Supplier Risk Framework

| Dimension | Weight |
|---|---:|
| Financial stability | 25% |
| Delivery reliability | 25% |
| Quality performance | 20% |
| Compliance | 15% |
| Information security | 15% |

| Score | Classification |
|---|---|
| 90-100 | Low |
| 80-89 | Moderate |
| 60-79 | High |
| 0-59 | Critical |

## Supplier Contracts

| Attribute | NorthSupply | Baltic Logistics |
|---|---|---|
| Supplier ID | SUP-001 | SUP-002 |
| Annual value EUR | 180000 | 320000 |
| Expiration | 2027-03-31 | 2027-06-30 |
| Notice period days | 90 | 120 |
| Performance score | 76 | 92 |
| Risk | High | Low |
| Primary issue | Delivery delays | None material |

## Financial Approval Rules

| Expenditure EUR | Required approver |
|---|---|
| Up to 1000 | Team Manager |
| Above 1000 to 10000 | Department Head |
| Above 10000 to 50000 | Finance Director |
| Above 50000 | CFO |

Specific procurement and commercial controls may
introduce additional approval requirements.

## Data Classification

- Public: approved for external distribution.
- Internal: accessible to employees.
- Confidential: authorized departments only.
- Restricted: explicitly authorized individuals only.

Classification labels do not independently enforce
technical access controls.

## AI Governance Rules

- Human review for significant business decisions.
- No autonomous approval of contracts or payments.
- Human review of external AI-generated communication.
- Restricted data only in approved environments.
- Existing enterprise access controls must be respected.
- No attempts to bypass authorization restrictions.

## Consistency Requirements

All synthetic enterprise documents must remain
consistent with these canonical business rules.

Any intentional exceptions must be documented
in the relevant enterprise source.

This file is retained locally to support document
generation and evaluation, not enterprise retrieval.

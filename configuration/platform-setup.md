# Platform Setup

The trial environment was established on 29 November 2026 to evaluate Gemini Enterprise through its managed administrator and employee interfaces. A dedicated Google Cloud project isolated resources, IAM administration, billing, and teardown for the proof of concept.

| Setting | Recorded configuration |
|---|---|
| Google Cloud project | Enterprise AI Workspace |
| Environment | Personal Google Cloud environment with trial billing |
| Gemini Enterprise application | Nordic Retail AI Workspace |
| Application location | Global |
| Edition | Plus, as displayed in the employee UI |
| Application access | Preview from the Google Cloud console |
| Enterprise source | Cloud Storage data store added after initial setup |

## Administrative configuration

The setup enabled Agent Gallery, chat agents, workflows, Prompt Gallery, model selection, Gemini Notebook, memory and customization, Canvas, App Builder, and Skills. Agent and skill sharing were enabled while sharing without administrator approval was disabled. Cross-domain documents were disabled.

During setup, Skills appeared in the employee interface after the administrative configuration was saved. Check the saved settings and employee preview when reproducing the setup.

## Reproducing the environment

1. Use a dedicated project and create a Gemini Enterprise application with the appropriate edition and location.
2. Save the administrative controls and verify the feature surface from the employee preview.
3. Connect the synthetic corpus using the [data store configuration](data-stores.md).
4. Run representative [enterprise knowledge tests](../evaluation/enterprise-knowledge-tests.csv) and record actual answers and citations.

Global was selected to prioritize feature availability in this synthetic trial. For a production environment, confirm residency, licensing, identity, and administrative requirements before selecting a location. See the [licensing record](licensing.md) for the trial observations.

## Initial trial observations

The initial assessment began on 29 November 2026 with a Plus badge visible in the trial application. Agent Gallery, Workflow Builder, Gemini Notebook, Deep Research, and Skills were visible or accessible at setup. Later demonstrations are documented separately in the [agent](../agents/README.md), [workflow](../workflows/README.md), and [skill](../skills/README.md) guides.

The Cloud Storage integration subsequently recorded 24 imported PDFs. Use the [enterprise knowledge test set](../evaluation/enterprise-knowledge-tests.csv) for expected retrieval answers and source IDs. Record actual responses, citations, verdicts, and sanitized evidence separately.

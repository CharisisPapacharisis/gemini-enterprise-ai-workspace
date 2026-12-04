# Skill Architecture and Execution Model

A skill is a reusable package that tells the Gemini Enterprise assistant how to perform a task. It follows the open Agent Skills standard. The required `SKILL.md` file contains YAML metadata, including a name and description, followed by Markdown instructions. A package can also include reference files, output templates, and optional executable helpers. Gemini Enterprise supports Python and Bash for those helpers. [Google Cloud skills guide](https://docs.cloud.google.com/gemini/enterprise/docs/skills)

| Component | Purpose | Nordic Retail Group example |
|---|---|---|
| Prompt | One-time request | “Review this customer proposal.” |
| Skill | Reusable methodology | Commercial Proposal Reviewer |
| Agent | Specialized assistant | Sales Intelligence Agent |
| Tool | Executable capability | Query a database |
| Workflow | Multi-step orchestration | Supplier renewal assessment |
| Data store | Searchable enterprise knowledge | Indexed price lists, corporate policies, and contracts |

## Skill package structure

A skill package can combine instructions, executable helpers, supporting documentation, and output templates. This example shows how the Commercial Proposal Reviewer could be organized.

```text
commercial-proposal-reviewer/
├── SKILL.md
├── scripts/
│   └── calculate_proposal.py
├── references/
│   └── review-methodology.md
└── assets/
    └── proposal-review-template.md
```

| Component | Required | Purpose |
|---|---|---|
| `SKILL.md` | Yes | Defines the skill's name, description, and core review instructions. |
| `scripts/` | No | Holds executable Python or Bash helpers, such as a script that calculates discounts from supplied prices. |
| `references/` | No | Holds supporting documentation the assistant can consult as needed, such as guidance for handling incomplete proposals. |
| `assets/` | No | Holds output resources, such as a template with sections for calculations, policy findings, and recommendations. |

Google distinguishes references, which provide additional context when needed, from assets, which are intended for use in generated outputs. Keeping reporting templates in `assets/` lets teams update organizational reporting standards independently of the instructions in `SKILL.md`. [Google Cloud skill package guidance](https://docs.cloud.google.com/gemini/enterprise/docs/skills#skill_file_format_and_directory_structure)

Upload a standalone `SKILL.md` when the skill only needs instructions. Upload a ZIP package when those instructions depend on scripts, references, or templates. [Google Cloud skill upload guidance](https://docs.cloud.google.com/gemini/enterprise/docs/skills#upload_a_skill)

## Commercial Proposal Reviewer

The skill defines which checks to perform and how to report them. The connected data store holds the product portfolio, pricing rules, and proposal guidelines. The assistant retrieves the applicable facts and applies the review method. Keeping prices and policies in their source documents lets NRG update them through the ingestion process without editing every skill that uses them. [Data store configuration](../configuration/data-stores.md)

1. An employee asks the assistant to review a customer proposal and supplies the proposal.
2. The assistant selects a relevant skill, or the employee invokes it explicitly.
3. The assistant uses the skill instructions and any relevant references or helpers. It retrieves the product prices and commercial policies available through enterprise search.
4. The assistant produces a consistent review with calculations, compliance findings, missing information, and recommendations.

This is the proposed execution model for the proof of concept. Useful validation cases include a proposal with an out-of-policy discount and one with a missing list price. In the second case, the review should identify the missing input before calculating a discount.

## Invoking a skill

| Mechanism | Example |
|---|---|
| Automatic selection | “Review this customer proposal.” Gemini uses the skill description and trigger guidance to identify a match. |
| At-mention | Type `@` and select Commercial Proposal Reviewer from the mentions menu. |
| Slash invocation | Type `/` and select Commercial Proposal Reviewer from the skills menu. |
| Direct request | “Use the Commercial Proposal Reviewer skill to review this proposal.” |

Describe when the skill applies in the metadata as well as what it does. For this skill, proposal review, discount checks, and approval requirements give the assistant more useful selection cues than a generic description such as “helps Sales.” Google also documents starting a new chat from the skill's preview. [Google Cloud invocation guidance](https://docs.cloud.google.com/gemini/enterprise/docs/skills#invoke_a_skill_in_a_conversation)

## Versioning and deployment

Skill owners can inspect and restore earlier versions in Gemini Enterprise. In the web app, open **Skills**, select a skill you own, and choose **More options → Version history**. Restoring an earlier version copies its instructions and files into a new current version and preserves the intervening history. [Google Cloud version history guide](https://docs.cloud.google.com/gemini/enterprise/docs/skills#view_and_restore_skill_versions)

| Mechanism | Responsibility |
|---|---|
| Git repository | Tracks skill source files for engineering review and reproducible packaging. |
| Gemini Enterprise version history | Tracks deployed skill content and lets the owner restore an earlier version in the application. |

Nordic Retail Group's proposed release process is:

```mermaid
flowchart LR
    A["Skill source files"] --> B["Git review"]
    B --> C["Build ZIP package"]
    C --> D["Upload to Gemini Enterprise"]
    D --> E["Administrator approves sharing"]
    E --> F["Distribute to employees"]
```

The proof of concept uses manual ZIP uploads. For a controlled release, record the Git commit associated with the deployed version so reviewers can reproduce the package or reconcile the source after a restore in the web app. Administrator approval applies when required by the application's skill-sharing settings. [Google Cloud sharing guide](https://docs.cloud.google.com/gemini/enterprise/docs/skills#share_a_skill)

## Production review for executable skills

A skill package can contain executable code alongside natural-language instructions. Review both before approving the packaged version for employee use.

| Review area | What to check |
|---|---|
| Script behavior and dependencies | Inspect what each script reads, writes, and executes. Review its dependencies and test expected inputs, invalid inputs, and failure handling. |
| Information handling and external communication | Identify what data the skill reads, stores, logs, or sends. Verify that any external destinations are approved and that the skill handles sensitive data and credentials appropriately. |
| Ownership and maintenance | Assign an owner to maintain instructions and dependencies, respond to defects, and coordinate updates or rollback. |
| Distribution and approval | Confirm the intended audience and required sharing approvals. Record the reviewed Git commit and deployed version so approvers can identify the package employees receive. |

## Employee Skills and Agent Platform Skill Registry

Google uses the term *skill* for both the employee-facing feature in Gemini Enterprise and the developer-managed packages in Agent Platform. The two surfaces serve different audiences and have separate deployment paths.

| Dimension | Gemini Enterprise Skills | Agent Platform Skill Registry |
|---|---|---|
| Primary audience | Employees and business users | Developers and platform teams |
| Management | Gemini Enterprise web app | Developer APIs and platform tooling |
| Consumption | Employee-facing Gemini Enterprise assistant | Compatible developer-built agents, including supported Agent Platform managed agents |
| Deployment | Upload a standalone `SKILL.md` or a ZIP package | Publish and version skill packages in the registry, then configure a supported agent to load them |

Google's Gemini Enterprise documentation says employee-facing skills are unavailable for use with agents and that a prompt cannot invoke both an agent and a skill. The NRG roadmap therefore treats assistant skills and Workflow Builder agents as separate implementation paths. The Commercial Proposal Reviewer is designed for the assistant. A dedicated agent or workflow would need its review steps defined through its own supported configuration. [Gemini Enterprise skills limits](https://docs.cloud.google.com/gemini/enterprise/docs/skills#limitations)

For the Procurement Analyst, reuse the Supplier Risk Assessment methodology by defining the assessment steps in the agent's own instructions or workflow configuration. Direct invocation of the installed employee-facing skill is outside the supported integration path.

Gemini Enterprise Agent Platform also provides a developer-oriented Skill Registry for managing reusable skill packages and revisions. Supported Agent Platform managed agents can mount skills from that registry. This is a separate deployment path from creating and invoking an employee-facing skill in the Gemini Enterprise web app. [Skill Registry guide](https://docs.cloud.google.com/gemini-enterprise-agent-platform/build/skill-registry/create-manage) · [Managed agent configuration](https://docs.cloud.google.com/gemini-enterprise-agent-platform/build/managed-agents/create-manage)

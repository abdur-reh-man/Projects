# AI-Augmented Business Process Automation for Client Acquisition

> A production-oriented business process automation case study that combines **n8n, Apify, ClickUp, Claude AI, Google Drive, and REST APIs** to reduce repetitive work in Upwork-based client acquisition.

## Why this project is different

This is not only a conceptual automation proposal. The project documents the design and live deployment of two connected workflows for a consulting firm's real client-acquisition process. The system keeps a human reviewer at the final proposal-submission step while automating the repetitive work before it.

The repository currently contains the full project report and presentation. Production workflow exports, API credentials, and private client data are not included.

## Business problem

Consultants were manually searching Upwork, checking client and job criteria, copying information into internal tools, and drafting proposals. The process took approximately **20-25 minutes per opportunity**, creating a bottleneck in daily outreach volume and consistency.

## Solution architecture

### Workflow 1 - Job Extraction and Qualification

1. A ClickUp action triggers the n8n workflow.
2. Consultant-specific search settings are loaded.
3. Apify collects relevant Upwork job listings.
4. More than ten screening rules are applied, including client quality, competition, budget, and keyword criteria.
5. Duplicate and unsuitable jobs are removed.
6. Qualified opportunities are created as pre-populated ClickUp tasks.

### Workflow 2 - AI Proposal Generation

1. n8n receives the selected ClickUp task.
2. Job and client details are retrieved.
3. The workflow selects one of seven consultant-specific AI personas.
4. Claude Sonnet generates a tailored proposal through the Anthropic API.
5. Selected proposals are formatted as documents and uploaded to Google Drive.
6. The final draft is posted back to ClickUp for human review and submission.

## Reported impact

| Metric | Manual process | Automated process |
|---|---:|---:|
| Human effort per opportunity | 20-25 minutes | Under 2 minutes |
| Job-extraction capacity | Manual listing review | Up to 200 jobs per keyword in 4-8 minutes |
| Proposal generation | Manual drafting | Approximately 25-60 seconds |
| Proposal-generation cost | Staff time | Less than US$0.03 per proposal |
| Human-effort reduction | - | More than 90% |

The report describes validation using live bid-tracking data at Soch Consulting and shows how low-code automation can increase outreach capacity without proportionally increasing headcount.

## Technology stack

- **n8n** - workflow orchestration
- **Apify** - Upwork job extraction
- **ClickUp** - control panel, task routing, and review
- **Claude / Anthropic API** - proposal drafting
- **Google Drive** - proposal document storage
- **JavaScript code nodes** - filtering, transformation, and routing logic
- **REST APIs and webhooks** - service integration

## Key design decisions

- Consultant-specific prompts were used instead of one generic proposal template.
- Final Upwork submission remains manual to preserve quality control and platform compliance.
- Job extraction and proposal generation were separated into modular workflows.
- ClickUp provides operational visibility through task statuses and comments.
- Human judgment is redirected toward opportunity selection, positioning, and relationship management.

## Repository contents

| File | Description |
|---|---|
| [`SPROJ_DISC_G1_ProfZaidSaeed.docx`](<SPROJ_DISC_G1_ProfZaidSaeed.docx>) | Full senior-year project report, architecture, methodology, results, limitations, and appendices |
| [`Presentation_Automations in Business Operations DISC G%23 01.pptx`](<Presentation_Automations in Business Operations DISC G%23 01.pptx>) | Presentation summarising the business problem, workflows, and impact |

## Limitations

- Automated submission to Upwork is intentionally excluded.
- Scraping logic may require maintenance if platform page structures change.
- Conversion-rate impact requires a longer observation period.
- Adding consultants requires persona and workflow configuration.
- The repository does not contain runnable workflow JSON exports.

## Future development

- Add a performance dashboard for bid volume, costs, responses, and conversions.
- Build a feedback loop that improves prompts using proposal outcomes.
- Extend prospecting to LinkedIn and direct outreach.
- Add CRM integration and real-time Slack or WhatsApp notifications.
- Package the workflow as a configurable SaaS solution for consulting firms.

## Author

**Abdur Rehman Ahmed**  
[LinkedIn](https://www.linkedin.com/in/abdur-rehman-ahmed/) | [GitHub](https://github.com/abdur-reh-man)

## Note

This repository is provided as an academic and portfolio case study. Do not add API keys, cookies, client records, or platform credentials to a public repository.

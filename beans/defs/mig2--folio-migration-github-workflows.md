---
# mig2
$schema: bean/1.0.0
title: GitHub Workflows & Final Cleanup
status: completed
type: task
priority: normal
created_at: 2026-06-14T00:00:00Z
updated_at: 2026-09-26T10:55:15Z
parent: miga
---

# GitHub Workflows & Final Cleanup

**Goal**: Migrate GitHub workflows to the `folio-assistant/.github/workflows/` path and strip all residual testing frameworks (e.g., Playwright) and generic python scripts from the root `qou` directory.

**Constraints**: This must be executed safely to avoid breaking current CI/CD. Route the main repository workflows to trigger the folio-assistant environments.

---
name: landing-organization
description: Owner's 2026-12-03 ruling on harness site landing/navbar organization (Documents, Folders, Processes)
metadata:
  type: project
  modified: 2026-12-03T19:45:46.277Z
---
Owner rulings 2026-12-03 (thread "Explain contents card sections versus folders"):
- Landing should match the expanded navbar, one shared model.
- Top level is Documents, Folders, Processes. Harnesses are tooling: bury in navbar bottom tray / landing footer.
- Visualizers and folder hierarchy are views of the KG; they live inside Folders (people know the word).
- Processes keep the KG-dependency (by harness) view as a tab, plus a human topical view: grouped by goal (Add content, Check, Compute, Publish, Plan and decide, Set up), and each folder lists the processes acting on it.
- Generator: cat-harness-tools scripts/gen-landing-sections.ts (landingSections), navbar in scripts/lib/navbar.ts. Sibling PR cat-harness-tools#2608 added byType() grouping.

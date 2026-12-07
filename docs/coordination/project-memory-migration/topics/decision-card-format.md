---
name: decision-card-format
description: User 2026-12-03: every decision card carries full structured context (decided / blast radius / default / recommendation / per-option means-costs-risks-commits), prose mirror posted first
metadata:
  type: feedback
---
User (2026-12-03 20:46Z): "cards here w/ context, pros, cons, options recommendations" and wants it as a KG skill.
Shape: what is being decided; blast radius (files/blocks touched); default if unanswered; recommendation with one-line judgement; per option: what it means, what it costs, what it risks, what it commits to; one option marked Recommended. Post the prose version (with math) just before the card.

**Why:** user is disabled and taps cards; terse cards force typed follow-ups.
**How to apply:** every request_decision in this project. Related: [[binding-gap-map-bond-exchange]].

Skill merged 2026-12-03 (PR #11093): skills/local/author-decision-card.md, schema schemas/decision-card/decision-card.schema.json, checker `python3 scripts/check-decision-card.py card.json [--prose|--card]`. Write the card as JSON, run the checker, post --prose first, then the --card payload.

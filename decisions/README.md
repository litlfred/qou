# Decision log

One file per decision, `records/DR-*.json`, in the cat-harness
`decision-record/1.0.0` contract. Open items (raised, triaged, recommended)
and closed items (decided, enacted, withdrawn, duplicate, superseded) are one
list. Open [`index.html`](index.html) to browse; it reads `index.json`, which
`scripts/decision-log/build_index.py` writes after validating every record.

Skill: [`skills/local/decision-log.md`](../skills/local/decision-log.md).
The first 954 records were back-filled on 2026-12-11 from
`docs/coordination/owner-rulings.md` by
`scripts/decision-log/backfill_owner_rulings.py`; the ledger row stays the
verbatim source, and the record holds the cleaned statement.

# Handover: coordinator (session_01EucfRmMzrEARLFNgZfhwsQ)

Written 2026-12-01 ~19:10Z. Role: merge/re-pin coordinator and site/PDF publisher for the M_tower swarm.

## Publish state

| What | State |
|---|---|
| Site on gh-pages | `f7cbbda4aee`, "Publish qou 1f7da74faec" (18:44Z, another route) |
| Paper PDFs on gh-pages | `643bf697cf6`, "paper PDFs at 28b5327d8" (18:58Z) |
| My publish in flight | `publish-main-local.sh --deploy` from main `2a87cff1f5a`, started ~18:20Z, in its site steps at 19:05Z. It may have pushed by the time you read this; check `git log -1 origin/gh-pages`. |
| main | `5fabf28b007` at 19:05Z |

## Platform pins in qou (index.config.json)

| Layer | Pin | Carries |
|---|---|---|
| cat-harness-tools | `8a7188f` (#10698) | #2594 (link check decodes entities; QA page links only drawn sections, ruling 1A) and #2595 (1B: values.jsonld mints no IRI; 2B: a doc shell leaves out the host's provenance logs) |
| folio-assistant-core | `bebd361` (#10593) | #926 (root INDEX.md as landing preamble) and #927 (each bibliography reference served at its IRI, ruling 2A) |
| folio-assistant-sci | `aab7e4f` (#10593) | #258 (a Lean declaration's IRI is its page, ruling 3A) |

The owner's rulings: 1A/2A/3A (#10517), and "927 go, 1B, 2b" (row in #10593).

## Pending

1. **Post-publish check.** When a publish of main ≥ `75e5159` is on gh-pages, the site-link child (`session_01EucfRoMQB5ovb298uxMRvb`) reruns `check-site-iris --sample 0` and links.json. The expected state is 0 unresolved and a small residual. Still unasked: 919 library manifests mint IRIs under `litlfred.github.io/folio-assistant/...`, which is the owner's question.
2. **Post-merge audits are red on main**, and were before the 2026-11-30 batch: base-ring grew 514, transcendental-boundary 68 new. Bean `qou-e9hg` is on the beans branch.
3. **Accuracy.** No value moved across 17 re-run witnesses (#10559, #10567, #10752). The scorecard import-cone warnings are date-based. Re-run the producer and diff the payload before committing anything.
4. **folio-assistant-sci gen-skill-commands** fails on every re-pin (`.claude/commands/model-estimates-with-error.md` has no committed command in that layer). It's a sci-side fix and has not been filed.

## Traps found this session

- **Library ingests that skip `l1-blocks`** blocked the site publish three times: #10515, #10514's six books, and #10730. Any PR touching `library/` must pass `check:l1-complete` before merge.
- **Never switch the branch of a checkout a publish is running in.** It mixes trees. Use a separate worktree.
- **`publish-main-local.sh` exits 2 if main moves** between your fetch and its own check. Fetch and run back to back, and retry.
- **A PR can merge at an older head** while a fix is being pushed (#10559 at 2c628ae). Re-check the merged sha.
- **The disk fills.** The site build needs about 6 GB or more. Remove `build/site-work`, old worktrees and `/tmp/docgen-*` first.

## Exact next step

Check `git log -1 origin/gh-pages`. If it is not a publish of the current main, run in a clean qou-layer checkout:
`git fetch origin main && git checkout -B main origin/main && bash scripts/publish-main-local.sh --deploy`. Then ping the site-link child for the end-state check.

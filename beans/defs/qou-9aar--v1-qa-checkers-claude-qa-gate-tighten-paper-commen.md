---
# qou-9aar
$schema: bean/1.0.0
title: 'V1 [QA Checkers & Claude QA Gate]: Tighten paper-commentary-audit.ts, qa-checkers-voice.ts & claude-redteam-and-qa.ts for L1-L4 Leaks'
status: completed
type: task
priority: high
tags:
    - voice-audit
    - fourth-wall-lean
    - qa-checkers
created_at: 2026-11-19T08:35:24Z
updated_at: 2026-12-20T12:00:00Z
parent: qou-d4kh
---

## Scope & Root Causes

Close the four automated checker gaps identified by `computations/audits/monograph_lean_and_voice_leak_audit.py` (`computations/audits/monograph-lean-and-voice-leak-audit.witness.json`) and coordinate deterministic regex checking with `scripts/claude-redteam-and-qa.ts qa-prose`:

1. **`folio/pipeline/paper-commentary-audit.ts` (Class L1 & L2):**
   - Remove the exemption in lines 11–12 (`"Naming the Lean declaration that states a result is fine; grading the Lean is not"`) and line 74 (`\bLean\s+(?:backing|carrier|sibling|file)\b[^.]{0,80}\b(?:does\s+not|doesn't|cannot)\b`).
   - Flag **all** prose mentions of `\bLean\b`, `Lean carrier`, `Lean sibling`, `Lean backing`, `Lean file`, `Lean module`, `Lean structure`, `Mathlib`, `proved formally`, `formally proved`, `formali[sz]ed in`, `discharges? the axiom`, and `## Lean structure` headers in reader-facing `.md` prose (where the $\forall$ badge and `.ts` `lean:` metadata are the sole formalization link).
2. **`folio-assistant/cat-harness-tools/pipeline/qa-checkers-voice.ts` (Class L2 & L3):**
   - **Pre-strip backtick scan (Class L2):** Before `scanProse` (line 180) and `stripInlineCode` (line 572) strip `` `...` `` spans, scan backticked tokens outside fenced code blocks for Lean FQNs (`` `QOU.Foo...` ``, `` `Mathlib...` ``), `.lean` filenames (`` `Foo.lean` ``), Lean typeclass/type expressions (`` `CommRing` ``, `` `IsQGeneric` ``, `` `HochschildZero R A` ``, `` `[Add H]` ``), raw block-ID backticks (`` `def:foo` ``), and Lean snake/camel declaration names (`` `dimQK0_eq_evDimQ_chernCharacter` ``, `` `su2Character_one` ``, `` `exteriorSquareDim_ne_zero_iff` ``).
   - **General first-person pronoun check (Class L3):** Extend `checkFirstPersonWork` / `checkScholarlyDefault` so general first-person plural (`we`, `our`, `us`, `let's`, `we're`, `we've`) and singular (`I`, `my`) in narrative `.md` prose are flagged (closing the gap that let `quantum-universe-axiom-motivation.md:5` and `axiom-independence.md:3` pass).
3. **Deterministic + Semantic LLM Gate (`scripts/claude-redteam-and-qa.ts qa-prose`) for Class L4 (Reading-Order Anachronisms):**
   - Add a deterministic Part-I reading-order checker for premature $q$ / $[n]_q$ / $\Phi_d(q)$ / Hecke / $\mathrm{SU}_q(2)$ / `"archimedean wall"` mentions in Chapter 1 (`quantum-universes/*.md`) and forward `](#label)` cross-references where `target_reading_index > source_reading_index`.
   - Extend `QA_PROSE_SYSTEM_RUBRIC` in `scripts/claude-redteam-and-qa.ts` with explicit Class L1–L4 criteria so `bun run scripts/claude-redteam-and-qa.ts qa-prose` (`ANTHROPIC_API_KEY` verified present in environment) provides semantic review for out-of-place passages such as `**On the substrate parameter.**` in `quantum-universes/quantum-universe.md:28-38`.

Cross-linked sibling bean: `qou-9iqh`.

## 2026-11-20 — claimed by W14 (https://claude.ai/code/session_01VQDpPgB5vPb2GEcGuZ9xxN); no prior claim, no backing branch
Branch `claude/voice-leak-checkers-2026-11-20`, PR #8538. Built `folio/pipeline/voice-leak-audit.ts` (L1–L4) + guard test; measured before/after in `docs/audits/2026-11-20-voice-leak-audit-measurement.md`.
- The scanner this bean cites (`computations/audits/monograph_lean_and_voice_leak_audit.py` + witness) and `scripts/claude-redteam-and-qa.ts` do NOT exist on main or any branch found; counts above are not reproducible. Live counts (main 917b69399): L1 666 / L2 3,250 / L3 1,236 / L4 68 failing.
- `qa-checkers-voice.ts` is platform code (litlfred/folio-assistant); not editable from qou. Its gap is measured (catches 0.9–1.4 % of L1–L3 lines, 0 % of L4); patch not made.
- Item 3 (LLM gate) not done: the script does not exist.

## 2026-11-20 (late) — W14
Checker shipped: voice-leak-audit.ts (#8538), 2a/3a/1b exemptions (#8610); W14b's voice-leak-ratchet.ts is the merge gate (#8585). Item 3 (LLM qa-prose gate) still blocked: scripts/claude-redteam-and-qa.ts does not exist. Platform qa-checkers-voice.ts not patched (other repo).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: exposition. Verdict: open; card E (prose changes are owner-gated). Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-19 — re-read (thread "Drain process and tooling beans"); not claimed
The qou-side items are done: `folio/pipeline/voice-leak-audit.ts` covers L1 (Lean/Mathlib/formally), L2 (backticked identifiers), L3 (first and second person incl. let's/let us/you) and L4 (reading order), and `voice-leak-ratchet.ts` is the gate. Item 1 (remove the paper-commentary exemption) is superseded by that split, as the audit header says. What remains is outside this repo: item 2 is `cat-harness-tools/pipeline/qa-checkers-voice.ts` (cat-harness-tools repo, not in this session's GitHub scope), and item 3's `scripts/claude-redteam-and-qa.ts` still does not exist. Left todo for an owner of the platform repo.

## 2026-12-20 closed with evidence (tooling lane, session https://claude.ai/code/session_01Qmmkt4tjYwXRkDpmxdQaM7)
Done on the qou side, on main: `folio/pipeline/voice-leak-audit.ts` (L1–L4, with tests), `voice-leak-ratchet.ts` plus `voice-leak-baseline.json` (the ratchet), and `scripts/precommit-voice-ratchet-warn.sh`. Item 2 (making the platform's `qa-checkers-voice.ts` flag Lean names and every "we") is not done on purpose: those are qou's house rules, and the platform-boundary rule keeps folio-specific rules in the folio. A plain "we" is normal in other folios' papers. Item 3's `scripts/claude-redteam-and-qa.ts` never existed, and L4 reading order is already covered deterministically by voice-leak-audit. Reopen if the owner wants either platform change.

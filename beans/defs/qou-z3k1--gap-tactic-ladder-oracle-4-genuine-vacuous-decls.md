---
# qou-z3k1
$schema: bean/1.0.0
title: 'GAP: tactic-ladder oracle finds 3 vacuous decls the vacuity audit misses (+2 definitional restatements)'
status: in-progress
type: task
priority: high
tags:
    - vacuity
    - reorg-2026-10-04
    - lean
created_at: 2026-08-08T00:05:00Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-6qbv
---

Four provable declarations assert nothing about the objects they name, and two
more merely restate their own `def`. None has a `sorry`, an `axiom`, or a `True`
conclusion; all type-check and always will.

Found by pointing the folio-assistant triviality probe (cheapest-first tactic
ladder) at the corpus after the LEAN_PATH fix in litlfred/folio-assistant#69.
This is a DIFFERENT shape from `qou-q407` (`(h : P) : P := h`) — the static
detector `scripts/lean-self-assuming-audit.py` does not and cannot catch these,
because the vacuity is semantic rather than syntactic.

## Corpus-grep (AGENTS.md "Before declaring open")

**Two passes, and the first was not enough — recorded because the gap is the
reusable lesson.**

Pass 1 (audit *docs*): checked all six against
`docs/audits/2026-08-07-lean-vacuous-existential-audit.json` on main (the sibling
17-item audit, 4 drained as of 402240a1b6) — none present. The other
`docs/audits/` hits were all `lean-atlas-deps.json`, which mechanically indexes
every declaration and carries no verdict.

Pass 2 (live *detector*): ran
`bun run content/pipeline/lean-vacuity-axiom-audit.ts content` — 120 defects, 81
exempt. **This retracted one of the six.** Grepping audit prose is not the same
as running the gate; a detector can already cover a case that no audit doc
mentions. Run the checker, not just `grep`.

### RETRACTED — already a counted defect

`delta_max_numerical_scale` (`lean/QOU/Appendix/DeltaMaxNumericalScale.lean:9`)
is **already flagged critical and NOT exempt** by
`proof-no-self-assuming-projection` / `field-projection`, at exactly the line
reported. It is a re-discovery, not a finding. It remains a real defect —
`theorem … [ctx : DeltaMaxNumericalScaleContext] : (1 : ℝ) = 1 := ctx.holds`,
banned by both §Strict Lean Discipline item 5 and §3b-cond item 5 — but it is
already in the queue and belongs to whoever drains that category.

## GENUINE — assert nothing, and the audit does not flag them

1. `LevelSufficiency` — `knots-particles-confinement/level-sufficiency.lean:72`

   **Name-collision caveat (checked).** The audit *does* flag a
   `LevelSufficiency` — but a DIFFERENT declaration: a `def` in the library tree
   at `lean/QOU/BraidKnot/LevelSufficiency.lean:104`, and flagged **exempt**
   ("canonical §3b placeholder projection"). The content-block file
   `knots-particles-confinement/level-sufficiency.lean` is **not flagged at
   all**. Two objects sharing a glyph, per the registry §2 rule that attributes
   do not transfer across overloaded symbols — do not let the exempt library
   `def` launder the unflagged content-block `theorem`.

       theorem LevelSufficiency (P P' : ConfinedParticleTy) (q : ℝ)
           (_h_unfold : unfolds P P') (_h_cover : kMax P q ≤ coarseStrands P) :
           markovTrace P q = markovTrace P' q := rfl

   Both hypotheses `_`-prefixed (unused) and the proof is `rfl`, so the claim
   holds for ANY two particles — the covering condition is decoration. Worth more
   than a restatement: it means `markovTrace` is definitionally independent of
   its particle argument, which is a defect in the definition, not just the
   theorem.

2. `hadron_operations_closure` — `knots-particles-confinement/hadron-operations-closure.lean:35`

   Four conjuncts of the form `∀ n, ∀ h : Hadron n, ∃ h' : Hadron n, h' = op n h`.
   Vacuously true for any total function (take `h' := op n h`). Asserts nothing
   about closure beyond well-typedness.

3. `cp_violation_spectral_form` — `observations/cp-violation-spectral-form.lean:48`

       ∃ δ : ℝ, δ = (W.chiAlt / W.chiSym).im := ⟨(W.chiAlt / W.chiSym).im, rfl⟩

   "There exists a real equal to this real."

Items 2–3 are the vacuous-existential class of the sibling audit; item 1 is not
(it is an unused-hypothesis `rfl`).

All three verified absent from the live detector by FILE path, not by name
substring — `hadron-operations-closure`, `cp-violation-spectral-form` and
`level-sufficiency` are each `NOT FLAGGED`.

## DEFINITIONAL RESTATEMENT — `rfl` + unused hypothesis, restates its own `def`

4. `strangelet_double_beta` — `observations/strangelet-double-beta.lean:65` —
   `unfold double_beta_rate; rfl`, with `(hq : 1 < q)` unused.
5. `borel_partial` — `lean/QOU/AppendixSurreals/BorelPartialResolution.lean:19` —
   `rfl`, with `(_ : 2 ≤ n)` unused.

Both verified `NOT FLAGGED` by file path.

Per AGENTS.md §Strict Lean Discipline item 8 these are notation, not theorems,
and should be `def`/`abbrev` or dropped.

## Scope

Scope-**(a)** per AGENTS.md §"Before declaring refuted": the *Lean* for these
five carries no content. NOT a claim the underlying mathematics is wrong.

## Why the ladder oracle still earns its cost

The retraction narrows the claim but does not void it. Of six candidates, one
was already gated and five were not — and the five are invisible to the static
detectors *by construction*: `proof-no-self-assuming-projection` matches bodies
shaped like `ctx.field`, so an unused-hypothesis `rfl` (item 1), a vacuous
existential discharged by `⟨x, rfl⟩` (items 2–3), and a `def`-restating `rfl`
(items 4–5) cannot match it however the regexes are tuned. Semantic vacuity
needs an oracle that runs the elaborator.

## Not edited

No declaration touched. Restating a theorem changes what the corpus claims and
the honest disposition (prove / state with `sorry` + `-- Ref:` / demote to
`conjecture`, per §1a) is a per-item judgement. `LevelSufficiency` in particular
needs the `markovTrace` definition looked at, not just the theorem.

## Sweep COMPLETE (2026-08-08) — full results

802 probed, **74 closed (9%)**, 133 skipped. Full write-up:
`docs/audits/2026-08-08-triviality-sweep-corpus-wide.md`.

Headline additions beyond the five above:

- **12 vacuous existentials** (`∃ x, x = e := ⟨e, rfl⟩`), of which **8 are NOT**
  in main's `2026-08-07-lean-vacuous-existential-audit` — mass_tower_coefficient_stratification,
  habiro_integral, residue_isRingHom_of_residueAtRoot, hadron_operations_closure,
  pauli_factor_wedderburn, explicit_alpha_k_h3, optimal_nf_is_standard_basis,
  cp_violation_spectral_form. The other 4 ARE in it — independent confirmation,
  no action. Coordinate with that audit's owner before draining.
- **2 quantified tautologies** — `orbit_sum_general`, `closed_form_holds`
  (`∀ n, 2 ≤ n → f n = f n := rfl`). Now statically caught.
- **34 broken `lean.ref`** — 31 naming a declaration that exists nowhere, plus
  3 NAMESPACE MISMATCHES where the name exists in a different namespace
  (`QOU.BraidKnot.AtomKnot.unique` vs declared `ConfinementLevel.unique`).

Static coverage now catches 8 of the 74; the rest need the elaborating oracle.

Two detector gaps closed from these findings: `proof-no-unused-hypothesis-rfl`
(15 hits) and ascribed-literal tautologies (12 hits — `colour_sector_count :
(3 : ℕ) = 3 := rfl` and friends, numeric claims whose content lives only in the
declaration name).

## Follow-up

Wire a `proof-self-assuming` / `proof-unused-hypothesis-rfl` criterion into
`content/pipeline/lean-vacuity-axiom-audit.ts` so this class joins the
review-ledger workflow instead of depending on an expensive probe run
(`qou-q407` follow-up 1 covers the syntactic half).


## 2026-09-05 — item 3 `cp_violation_spectral_form` is DRAINED

Branch `claude/gram-kappa-laundered-axiom-2026-09-05`, PR #6782. This bean's
"Not edited" note said the honest disposition is a per-item judgement; here it
is, for this one item.

**The honest form came from the block's own `.md`, not from invention.** Its
Falsifiability section says *"Amphicheiral knots must yield exactly δ_CP = 0"*,
and its body *"Amphicheiral or real-q configurations have Im(χ_λ) = 0 and
δ_CP = 0"*. That direction is **provable** from the definition — a quotient of
two reals is real — so it is now `deltaCP_eq_zero_of_real_characters`, proved,
with hypotheses verified load-bearing (without them the goal survives as
`chiAlt.im * chiSym.re / normSq − chiAlt.re * chiSym.im / normSq = 0`).

**The conjecture proper gets a §3b carrier that is not self-assuming.** It is an
IDENTIFICATION, so the physical δ_CP enters as a PARAMETER
(`CPViolationSpectralForm (physicalDeltaCP : … → ℝ)`); asserting it against
`deltaCP`, which is *defined* as that ratio, would be the §3b-cond item-5
projection this corpus keeps catching. No instance — the honest open state,
since the corpus has no independent δ_CP (`complex-chirality-rotation.lean:44`
records the numerical bound as future work).

`lean.ref` and the definition index moved to `CPViolationSpectralForm`.
Verified lean-direct exit 0, no sorry.

**Items 1, 2, 4, 5 untouched**, deliberately. Item 1 (`LevelSufficiency`) needs
the `markovTrace` definition looked at, as this bean says. Item 2
(`hadron_operations_closure`) is four conjuncts of `∀ n, ∀ h, ∃ h', h' = op n h`
and has the same "what would the honest statement be" problem as the Markov
cluster in `qou-ekga` — closure is a claim about an operation's codomain, and
asserting it needs the operation's own definition, not a restatement.

## Note for whoever picks this up: `explicit_alpha_k_h3` should NOT be drained

I had it queued as the easiest remaining item. It is not — the file itself says
so, in a header note I had not read:

> "**Known defect, not introduced here and not fixed here.** … Making it
> falsifiable needs the α_k derived from the `H_3` curvature-rank computation,
> which is not available here; it is recorded as a bean rather than papered
> over."

So it is honestly labelled, deliberately left, and blocked on a derivation that
does not exist. Restating it would be papering over exactly what that note
refuses to paper over. Leave it.


## 2026-09-05 — item 1 `LevelSufficiency`: the defect is FIXED; its successor is already queued

Checked because this bean's own note said item 1 "needs the `markovTrace`
definition looked at, not just the theorem". It has been.

**The content-block file this item names no longer exists.**
`knots-particles-confinement/level-sufficiency.lean` is gone; the block keeps
its `.ts`/`.md` and its `lean.ref` now points at
`qou:QOU.BraidKnot.LevelSufficiency` in the library tree — the §0a
"no shadowing stubs" shape.

**The definitional defect is repaired.** This bean's sharpest point was that
`markovTrace P q = markovTrace P' q := rfl` means *"`markovTrace` is
definitionally independent of its particle argument, which is a defect in the
definition, not just the theorem"*. The live definition is

```lean
class HasMarkovTrace (P : ConfinedParticle) (q : R_q) where
  value : R_q

noncomputable def markovTrace (P : ConfinedParticle) (q : R_q)
    [h : HasMarkovTrace P q] : R_q := h.value
```

so the value is now keyed on `(P, q)` through an instance and the `rfl` proof is
impossible. The hypotheses moved onto a §3b class `LevelSufficient` carrying
`trace_eq` as a field.

**Its successor is a self-assuming projection — and is ALREADY COUNTED.**

```lean
def LevelSufficiency … [hi : LevelSufficient P P' q h_unfold h_cover] :
    markovTrace P q = markovTrace P' q := hi.trace_eq
```

`docs/audits/2026-06-17-lean-vacuity-axiom-audit.json` flags it
`proof-no-self-assuming-projection` / `field-projection`, **severity critical**,
at line 112 — one of the 34 in that category. So it belongs to whoever drains
that queue, exactly as this bean ruled for `delta_max_numerical_scale`. Do not
re-work item 1. The file is also candid about it in its own docstring
("**Assumed, not derived here** — the body projects `LevelSufficient.trace_eq`").

**Two of my own errors while checking this, both worth the reader's caution.**

1. I first reported the corpus audit had **0 hits** for this declaration. It has
   one. My script queried `d['findings']`; the data lives under `d['flagged']`,
   and `.get('findings') or []` turned a wrong key into a confident zero.
2. On seeing `def` rather than `theorem` I hypothesised it escapes the detector
   as the §1a `theorem → def` disguise. **It does not** — `detectSelfAssuming`
   has an `isDefProof` arm that opts Prop-valued `def`s in (`PROP_CONCLUSION`
   includes `=`), added because "36/99 placeholder-canonical projections are
   `def`-kind". This declaration is precisely what that arm was written for.

## 2026-11-15 — PR opened for item 2 `hadron_operations_closure` (`Q-6QBV-1 = 1`)

- PR: https://github.com/litlfred/qou/pull/8001 (`claude/qou-z3k1-ajfl-z9fx-2026-11-15`, head `dc257cfe44475b4d418b26d8e48c2b5566459344`)
- Replaced the standalone `axiom Hadron : ℕ → Type` and vacuous `∃ h', h' = op n h` conjuncts in `folio/quantum-observable-universe/knots-particles-confinement/hadron-operations-closure.lean` with a concrete carrier `HadronState n` (`Hadron n`) and proved braiding involution + alternating sign flip, Hopf-linking two-sided invertibility, skein idempotence + linear mass decomposition, and fusion associativity + mass additivity sorry-free.

## W8 note 2026-11-20 (PR #8533)

`LevelSufficiency` is still a self-assuming projection on main. It cannot be fixed by a cited sorry: `markovTrace` is free `HasMarkovTrace.value` data, so `markovTrace P q = markovTrace P' q` is false for arbitrary instances. The only honest fix is to define the trace from the Hecke character tower (Jones' Markov property). Ledger verdict: genuine, disposition gap-needs-real-markov-trace.


2026-11-22 (triviality snapshot regenerated on main, PR #8937): mass_tower_coefficient_stratification is NOT closed by the ladder any more, but its statement is unchanged and its proof is still `cases term <;> decide`. Plain simp does not unfold stratumDepth, so the ladder now misses a known vacuous declaration. The snapshot's closed count is therefore not a vacuity count. Possible fix: a `cases <;> decide` rung, or simp with the decl's own defs unfolded. Record: docs/audits/2026-11-22-lean-audit-snapshot-gaps.md §2. Epic qou-uwyf.



2026-11-22: cases-decide rung (last rung, case analysis on one binder then decide) added to the probe in litlfred/folio-assistant-sci#213; Lean-backed confirmation on mass_tower_coefficient_stratification pending. Record: docs/audits/2026-11-22-triviality-decl-not-found-triage.md §4.



2026-11-22 Lean-backed: mass_tower_coefficient_stratification CLOSES on the new cases-decide rung (step 7), Lean 4.24.0, restored cache. Record §6 of docs/audits/2026-11-22-triviality-decl-not-found-triage.md (PR #8994).

## 2026-11-22 — wave-2 drain (lean-devacuify), re-measured on main 3c4c98fcc (not closed)
Session https://claude.ai/code/session_01Qmmkt5vgAD2YAm4VcqJgrF.

Fixed on main: hadron_operations_closure, cp_violation. Still open: (1) `QOU/BraidKnot/LevelSufficiency.lean` still projects the class field `LevelSufficient.trace_eq` (self-assuming; needs a real Markov trace, M4). (2) `mass-theory/mass-tower-coefficient-stratification.lean:61` proves `stratumDepth term ≤ 4` by `cases term <;> decide`, which is vacuous: it checks a finite enum, not the stratification claim.


## 2026-11-23 Backlog Drain Batch 2 Audit (qou-j79y, claude/backlog-drain-batch2-20261123)
- **Audited against `origin/main` (`cfd526231ce`):** Landed items: `hadron_operations_closure` (`b67ed293ec6` / `dc257cfe444`, PR #8001), `cp_violation_spectral_form` (`237c6aab718`, PR #6782), `markovTrace` particle-keying (`0bfb673e14e`), and `cases-decide` triviality rung + 156-skip re-probe (`a63d9f40a0c`, `d7bf4e59930`, PR #8994).
- **Narrowed remaining open sub-problem (Rule 13a guard — stays `in-progress`):** (1) 0-instance classes `CPViolationSpectralForm`, `ConfinementLevel`, and `LevelSufficient` (`0` instances each on `origin/main`); (2) self-assuming projection `LevelSufficiency` (`lean/QOU/BraidKnot/LevelSufficiency.lean:112`, awaiting constructive Hecke character-tower Markov trace); (3) finite-enum `cases term <;> decide` proof in `mass-theory/mass-tower-coefficient-stratification.lean:61` and definitional restatements `strangelet_double_beta` / `borel_partial`.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed: the tactic-ladder oracle is not available in this container, so the three decls were not re-run.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.


## 2026-12-19 — status-lag triage (qou-y48h), stays open
Re-measured on main. `QOU/BraidsAndKnots/LevelSufficiency.lean`: `LevelSufficiency` is now a `def` projecting `hi.trace_eq`, and its docstring says the content is assumed. `mass-theory/mass-tower-coefficient-stratification.lean` proves only `stratumDepth term ≤ 4` by `cases term <;> decide`, scoped as well-definedness. Both are honestly labelled; neither is fixed. Status unchanged (todo).

## 2026-12-19 — items 4 and 5 drained locally (thread "Close Lean backing gaps and formalise gists")
Commit 8b47cab3e1 on local branch local-z3k1 (patch in /mnt/project-files/handoff/patches/z3k1-strangelet-borel-8b47cab3e1.patch); PR to follow once PR 15878 merges.
- Item 4 `strangelet_double_beta`: now proves `double_beta_rate q = (q-1)^4/q^2` for `0 < q` (via `skein_amplitude_sq : s(q)^2 = (q-1)^2/q`), plus `double_beta_rate_pos` off `q = 1`. Hypothesis used. Also fixed a false docstring: s(q) = q^½ − q^−½ = 2 sinh(½ ln q), NOT tanh(ln q) (they differ by 0.4 % at q₀). Half-power count of the file unchanged at 2 (the def).
- Item 5 `borel_partial`: had no consumer (lean.ref targets `borel_partial_resolution_table`); replaced by the case lemmas `borelRankPredicted_of_even/_of_odd`. Block caveat updated.
- Checks on 8b47cab3e1: strangler clean vs 5648645201 (14 ratchets), nonexact-compute green, kg-update-check PASS, lean-direct exit 0 on both files.
Still open, so stays in-progress: item 1 `LevelSufficiency` (needs a real Markov trace from the Hecke character tower) and item 2-bis `mass_tower_coefficient_stratification` (needs the Frobenius-integral machinery; honestly scoped as well-definedness).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
The 2026-12-19 fix for items 4 and 5 (commit 8b47cab3e1) is NOT on main and its patch file is gone from project files; `strangelet_double_beta` is still `:= rfl`. Redoing it, then an owner card (Lean).

## 2026-12-22 items 4 and 5 redone (session_01Qmmkt8g4fxNdSNvS5gDFek)
The 2026-12-19 patch was lost, so both were rewritten; both files compile. Patch: /mnt/project-files/milestone-drain-2026-12-22/round5/patches/. PR waits on the owner's card. Items 1 and 2-bis stay open.

2026-12-22: the strangelet and Borel fixes are in PR #17495 (issue #17494); waits on the owner's merge card. Items 1 and 2-bis stay open.

2026-12-22: PR #17495 is on main, so items 4 and 5 are done. Items 1 and 2-bis stay open.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: items 1 and 2-bis.

Claimed by Swarm-1 (2026-12-31 15:29Z)

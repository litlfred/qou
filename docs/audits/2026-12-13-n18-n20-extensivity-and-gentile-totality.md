# N18 and N20: extensivity, totality, and Gentile statistics (2026-12-13)

Scope: (a), Conditional where stated. No measured value enters any statement. Nothing is wired, no
register row or content block is changed here; register edits are proposals for the owner.
Lean: [`QOU/MassTheory/MTower/GentileSlotTotality.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/GentileSlotTotality.lean).

Builds on: [`2026-12-05-mass-tower-choices-n18-n20-n25-attack.md`](2026-12-05-mass-tower-choices-n18-n20-n25-attack.md),
[`2026-12-07-n-table-mass-tower-state.md`](2026-12-07-n-table-mass-tower-state.md) (§N18, §N20),
[`2026-12-12-n51-n34-n18-closure-attempts.md`](2026-12-12-n51-n34-n18-closure-attempts.md),
and open PR #13647 (`TransferDetCharacter`, N18 mixed-shape clause narrowed to locality).

## Literature first

- **Intermediate statistics.** G. Gentile, *Osservazioni sopra le statistiche intermedie*, Nuovo
  Cimento 17 (1940) 493: a level holds at most `r` quanta; the grand partition factor is
  `Σ_{n≤r} (x p)^n`, Fermi at `r = 1`, Bose at `r = ∞`. Parastatistics: Greenberg 1964
  (`greenberg1964`), Green 1953. Not in the library; cited as standard.
- **Fermi entire, Bose pole.** Gasper–Rahman 2004 §1.3 (`gasper-rahman-2004`): the exclusion
  product is entire in `x`, the bosonic one has poles. Every truncated (Gentile) factor is a
  polynomial in `x`, so also entire.
- **Exterior algebras of quantum-group modules.** Jimbo 1986 (`jimbo1986`): on `V^{⊗n}` of the
  `gl_N` fundamental, `R̂(v_i ⊗ v_i) = q v_i ⊗ v_i`, so equal labels never lie in the `−q⁻¹`
  channel. Berenstein–Zwicknagl, *Braided symmetric and exterior algebras*, Trans. AMS 360 (2008)
  3429: braided exterior algebras are flat (classical dimensions) for the fundamentals but not for
  general modules; this is the literature form of the corpus's I1 obstruction (`v_m ⊗ v_m` is an
  `R`-eigenvector of the Verma module only at `m = 0`).
- **Corpus.** `SlotTotality.totality_iff`, `SlotExclusionLevels`, `SlotLogTiedFugacity`,
  `ClusterLocality`, `CentreChartVsTrace.scalar_cut_fails_mixed`, PR #13647. A corpus grep for
  "Gentile", "parastatistic" and "intermediate statistic" across `folio/`, `docs/audits/` and the
  Lean tree finds only the Greenberg colour citation in `borromean-decuplet-derivation.md`; no prior
  treatment of the slot alphabet.

## Preregistration

Written before the Lean was checked: `/mnt/project-files/n18-n20-extensivity/preregistration.md`
(project files), questions Q1–Q4 below with the predicted answers.

## Results

| Q | Question | Result |
|---|---|---|
| Q1 | Does totality in the fugacity select exclusion once Gentile orders are allowed? | **No** (prediction confirmed). `gentile_fugacityTotal`: every finite order `r` passes. `gentileFactor_two_ne_exclusion`: order 2 is a different slot. `boson_fails_gentile_passes`: only unbounded occupation fails. |
| Q2 | Does the cited exclusion principle give `r = 1` without I1? | **No.** The principle is about matter-strand pairs (`sign_iff`). It reaches the slot only if slot levels are labels of matter-strand states (I1). With I1 on a Jimbo `gl` weight basis (flat by Berenstein–Zwicknagl), `sign_channel_same_level_vanishes` gives at most one quantum per level, hence `r = 1`, and the fugacity direction of N20 becomes a theorem. With I1 on the Verma `M(−ρ)` it fails (2026-12-05). |
| Q3 | Under I1, is the levels clause of N18 the split (tensor-factor) clause? | **Partly.** The slot partition function of a disjoint union of levels is the product of the two (`Finset.prod_union` on `exclusion_product_eq_sum_subsets`); that is trace multiplicativity on a tensor factor. That the cost is a function of that partition function is still a premise; given it, the logarithm is forced (`tied_eq_smul_log`). No count change. |
| Q4 | Anything new on the mixed-shape cable clause? | Nothing from this thread. PR #13647 (open, another project) proves the form of a gluing-multiplicative cost is `ψ ∘ det`, leaving only locality chosen. Not duplicated here. |

## What this changes

1. **A wording defect.** `rem:mtower-assumed-principles` item 5 says slot totality "selects the
   exclusion statistic", and `SlotTotality.totality_iff` proves that inside a two-letter alphabet.
   With the alphabet widened, totality excludes only unbounded occupation. The base-ring form has the
   same gap: at `x = q` the Gentile level-`m` factor is `Σ_{n≤r} t^{2mn}`, which converges `t`-adically
   for every finite `r` (argued, not in Lean). So the exclusion slot rests on one of two inputs that
   the register does not name: the restriction of the alphabet to `{exclusion, boson}`, or I1 together
   with the cited exclusion principle.
2. **What N20 then carries.** If I1 (on a weight basis with Jimbo braiding) is adopted, N20's
   fugacity half is a theorem and N20 narrows to its `q` half, which is what derives the fidelity
   orientation (former N25). If I1 is not adopted, N20 must also state the alphabet. Either way the
   count stays one.
3. **N18.** Unchanged in count. Its three clauses stand as worded in the register; Q3 shows the
   levels clause and the split clause share one form (additivity over tensor factors) once I1 is
   granted, which supports reading N18 as one principle rather than three.

**Verdict.** N18: (d) premise, no change. N20: (d) premise, with a scope correction: its statistic
selection is conditional on an unnamed alphabet restriction or on I1. Clean negative for "totality
selects exclusion" outside the two-letter alphabet.

## Proposed register edits (for the owner; not applied)

- N20 row: after "Totality", add: "Within the alphabet {exclusion, boson}; over Gentile's
  intermediate statistics, totality in the fugacity excludes only unbounded occupation
  (`GentileSlotTotality.gentile_fugacityTotal`), and the exclusion slot needs either that alphabet or
  the identification of slot levels with matter-strand labels (then the cited exclusion principle
  gives it)."
- `rem:mtower-assumed-principles` item 5: "This selects the exclusion statistic" → "Between the
  exclusion and bosonic statistics this selects the exclusion statistic; finite-order intermediate
  statistics also pass."

Default if nothing is decided: the register keeps its current wording, and this audit plus the Lean
file record the scope.

## Not shown

The `t`-adic Gentile statement in Lean; a derivation of I1 on any module; a proof that the cost is a
function of the slot partition function.

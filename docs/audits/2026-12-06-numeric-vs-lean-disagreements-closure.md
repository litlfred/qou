# Numeric-vs-Lean disagreements: two-term QED neutron and the per-irrep-pole law (2026-12-06)

Follow-up to `2026-12-06-carlson-gamma-ingest-and-numeric-vs-lean-triage.md` (PR 12495).

## Literature
No external literature applies: both items are internal producer-vs-Lean bookkeeping.

## 1. two-term-qed neutron assertion
- Assertion `two_term_neutron_mass_reduces_codata_residual` in
  `computations/two-term-qed-isotope-and-nucleon-compute.witness.json` is **False** and cited
  `QOU.QuantumObservableUniverses.CategoricalLagrangianTwoTermBridge.neutron_twoTerm_mass_lt_oneTerm_mass`.
- Measured: no module `QOU.QuantumObservableUniverses`; the live module is `QOU.CategoricalLagrangianTwoTermBridge`
  (`folio/quantum-observable-universe/lean/QOU/Core/CategoricalLagrangianTwoTermBridge.lean`) and proves the trace
  split, not a mass inequality. `git log -S` finds the theorem name in no commit: it never existed in Lean.
- Numeric side (witness `data`, ruled convention-D base): m_n error 1-term -486288.26 ppb, 2-term plain
  -486641.29 ppb, derived -486423.67 ppb. The 2-term shift moves m_n **away** from CODATA by 353 ppb.
  So the assertion is false, and no Lean theorem could prove it.
- Change made (documentation only): the producer docstring and the assertion `source` no longer cite a nonexistent
  theorem. The assertion stays red (documented negative). Not relaxed or flipped: that is an owner call.
- The witness file is not regenerated (producer hash changed; regenerating needs the engine environment).

## 2. per-irrep-pole law 18Z + 21N + 1
- Lean: `QOU/BraidsAndKnots/CommutativeCrossingEnergy.lean` defines `ord_u_zero_trM Z N := 18*Z + 21*N + 1` and
  "proves" `ord_u_zero_trM_eq` by `rfl`. That is a definition restated, not a derivation of a pole order.
- Current witnesses (proton pin, convention D, producers `per_irrep_pole_*`), computed vs the law:

| nucleus (Z,N) | computed | law | match |
|---|---|---|---|
| proton (1,0) | 18 | 19 | no |
| neutron (0,1) | 18 | 22 | no |
| deuteron (1,1) | 46 | 40 | no |
| tritium (1,2) | 66 | 61 | no |
| helium-3 (2,1) | 58 | 58 | yes |
| helium-4 (2,2) | 78 | 79 | no |

- Observation, not a derivation: for Z,N >= 1 the four computed values satisfy `12Z + 20N + 14`
  (d 46, T 66, He3 58, He4 78). Three parameters on four points, so only one independent check (He4). The single
  nucleons (18, 18) do not fit it. Scope-(a): suggestive, not established, and not to go into Lean as a theorem.
- Bean qou-g94g stays open. What the owner must decide: retire the Lean def and its four specialisations
  (proton 19, deuteron 40, tritium 61, helium-3 58, of which only helium-3 matches) to fsh-guts, or re-state
  them against the D-frame witnesses.

## Not done
Items needing the engine (pyhecke_native, absent here): regenerating the Wedderburn v2 and per-irrep-pole
witnesses. Not examined: chi-convention-audit, alpha_em, deltalambda extensivity, em-linking-upper-bound.

## Update: assertion flipped (owner 2026-12-06 "just give it a try")
`two_term_neutron_mass_reduces_codata_residual` is replaced by `two_term_neutron_mass_does_not_reduce_codata_residual`
(|2-term err| > |1-term err|, the measured sign). Downstream impact, grepped: nothing reads the assertion. The only
other mentions of the producer are the q0 manifest, provenance/drift/q0 audit witnesses (file lists) and docstrings in
`H4GPMTCumulantRatio.lean` about other theorems. No scored value moves: the scored cell uses the covariant all-pairs
shift (0), so m_n stays on the one-term value. The witness is not regenerated (needs the engine environment), so it still
shows the old assertion name and allPassed False until the producer is re-run.

## Update: pole-order law retired (owner card tap 2026-12-06 19:25Z, option A)
`QOU/BraidsAndKnots/CommutativeCrossingEnergy.lean` moved to the Recycle Bin
(`fsh-guts/retired-lean/braids-and-knots/`, bin commit 66fc5da41) and its import removed from `BraidKnot.lean`.
Not done: the content-block sibling `climax-volume-mass/commutative-crossing-energy.lean` (and its `.md`/`.ts`) still
carry the law; it is not in the Lake build. Not machine-validated: `lean` and the block validator were not run here.
Needs a follow-up decision on the block; bean qou-g94g stays open for that.

## Update: content blocks fixed (owner 2026-12-06 19:28Z)
- Sibling `climax-volume-mass/commutative-crossing-energy.lean` retired to fsh-guts (bin commit 5841798eb). The remark block itself
  (commutative limit) never stated the law and stays.
- `climax-volume-mass/branch-phase-mass-tower-witness.md` Caveat stated the law as verified; rewritten to say the earlier closed
  form is not reproduced under convention D (only helium-3 agrees) and the 0.30% claim is not carried over.
- Checks run: deletion guard OK (2 deletions recycled); KG JSON-LD check PASS after regenerating one node.
- Checks not run: `lean` on `BraidKnot.lean` (import removed), render-QA of the edited block, precision gates (no computations
  change beyond a docstring), `.qa.json` sidecar refresh. Bean qou-g94g not closed: no beans mount in this container.

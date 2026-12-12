# m_K/m_π: pair (3,4) selection (S9) and the α_EM "sorry" (S12), status 2026-12-12

Gap-register rows S9 (bean `qou-mk34`, named choice N40) and S12 (red team 2026-08-22). Literature first: read the red team ([2026-08-22-mK-mpi-l2-red-team.md](2026-08-22-mK-mpi-l2-red-team.md)), the 2026-05-29 residual attempt, the N40 row of `intro-named-choices.md`, and `predicted-spectra/em-coupling-chern-simons.lean`. No measured value enters any statement below; the one numeric check is labelled as a sensitivity check.

## S12: the "open sorry" no longer exists, and the dependence is numerically negligible

1. **State of the Lean.** `predicted-spectra/em-coupling-chern-simons.lean` contains no `sorry` (the only hit for the word is a comment). Since bean `qou-08zf` (2026-09-03) the Witten-κ content is the class `ChernSimonsCorrectionConjecture q hq Gq alphaInv`, content-bearing (non-degeneracy, convergence, identity), with **no instance**, and `κ = det G^cl_CS / det Gq` with `Gq` a parameter. The register and the red team still say "open sorry"; the accurate wording is "conditional on a named conjecture class with no instance; none of the 16 enumerated q-deformations of the pairing closes (residual −468 ppb in 1/α_EM)". Scope (a): the 16 readings are not a structural exclusion of the class.
2. **Sensitivity (check, not proof).** In `m_K²/m_π² = [3]_q[4]_q + (α_EM/π)(3q²−1)/(2q²)` the coupling enters only through the second term. Replacing the derived 1/α_EM by a value 468 ppb different moves m_K/m_π by **0.048 ppb**, against a 100× target of 263.6 ppb (from the witness). So the unresolved κ cannot decide the L2 verdict. Float64 sanity run at q₀ = 1.1099785827513808; the shift (5e-11 relative) is far above the double-precision floor but this was not run through the mpmath gates, so treat the digits as two significant figures. It agrees with the red team's 0.05 ppb for the CODATA swap.
3. **Consequence.** The honest L2 caveats for m_K/m_π are (i) the (3,4) pair, (ii) the truncation order of the EM factor, not α_EM. Discharging κ would not move the verdict. S12 should be reworded and de-prioritised; it stays a conditional class (never Derived) and the derivation of `Gq` stays a separate research bean.

## S9: the (3,4) pair

Facts from the corpus: `[3][4] = [2]+[4]+[6]` is a proved q-Clebsch–Gordan identity (Lean sibling of `meson-qcg-fusion-identity`), so the **form** is derived once a pair is given; the **pair** is not. Bean `qou-mk34` / PR 11808 (2026-12-05) showed that under `def:labelled-mass-trace` the kaon and pion share a word (N26) and s, d share the label, so m_K = m_π unless a generation-carrying datum is added; the GMOR reading needs m_s/m̂ = a/c, which is the same open ratio the eightfold thread (E3) owns. Owner ruling 2026-12-07 relabels N40 a fit (Selected row).

Value-blind structure test (the only kind allowed here): any rule must pick `(a,b)` from the algebra, not from m_K/m_π. Candidates the corpus already carries are the fusion channels `[a][b] = Σ [a+b-1-2j]`, the pion carrier T(2,3) and kaon carrier T(2,5) (strand index 2, windings 3 and 5); neither yields the pair (3,4) without reference to the target. I did **not** find a rule giving (3,4) without reference to the target, and I did not write one, because choosing a rule because it returns (3,4) is the selection the N40 relabel records.

**Result: negative / unchanged.** (3,4) stays Selected (a fit). Not marked Derived.

## What would change this (owner choice, not made here)

| Option | Means | Costs | Risks | Commits to |
|---|---|---|---|---|
| A. Reword S12 only | Register and N-table say "conditional class, no instance, numerically irrelevant (0.05 ppb)" | one wording edit, no number moves | none | nothing |
| B. A. plus a generation datum for K | Add a generation-carrying label to the kaon word (gives m_K ≠ m_π); pair then determined by the label | new Lean class plus preregistration, shared with eightfold E3 | new named choice | a new N row |
| C. Leave as is | nothing changes; N40 stays a fit | none | register keeps an overstated "open sorry" | nothing |

Recommendation (my judgement): A now, B only through the eightfold thread.

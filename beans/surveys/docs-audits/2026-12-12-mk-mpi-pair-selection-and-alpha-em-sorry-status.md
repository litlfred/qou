# m_K/m_π: pair (3,4) selection (S9) and the α_EM "sorry" (S12), status 2026-12-12

Gap-register rows S9 (bean `qou-mk34`, named choice N40) and S12 (red team 2026-08-22). Literature first: read the red team ([2026-08-22-mK-mpi-l2-red-team.md](2026-08-22-mK-mpi-l2-red-team.md)), the 2026-05-29 residual attempt, the N40 row of `intro-named-choices.md`, and `predicted-spectra/em-coupling-chern-simons.lean`. No measured value enters any statement below; the one numeric check is labelled as a sensitivity check.

## S12: the "open sorry" no longer exists, and the dependence is numerically negligible

1. **State of the Lean.** `predicted-spectra/em-coupling-chern-simons.lean` contains no `sorry` (the only hit for the word is a comment). Since bean `qou-08zf` (2026-09-03) the Witten-κ content is the class `ChernSimonsCorrectionConjecture q hq Gq alphaInv`, content-bearing (non-degeneracy, convergence, identity), with **no instance**, and `κ = det G^cl_CS / det Gq` with `Gq` a parameter. The register and the red team still say "open sorry"; the accurate wording is "conditional on a named conjecture class with no instance; none of the 16 enumerated q-deformations of the pairing closes (residual −468 ppb in 1/α_EM)". Scope (a): the 16 readings are not a structural exclusion of the class.
2. **Sensitivity (check, not proof).** In `m_K²/m_π² = [3]_q[4]_q + (α_EM/π)(3q²−1)/(2q²)` the coupling enters only through the second term. Replacing the derived 1/α_EM by a value 468 ppb different moves m_K/m_π by **0.048 ppb**, against a 100× target of 263.6 ppb (from the witness). So the unresolved κ cannot decide the L2 verdict. Float64 sanity run at q₀ = 1.1099785827513808; the shift (5e-11 relative) is far above the double-precision floor but this was not run through the mpmath gates, so treat the digits as two significant figures. It agrees with the red team's 0.05 ppb for the CODATA swap.
3. **Consequence.** The honest L2 caveats for m_K/m_π are (i) the (3,4) pair, (ii) the truncation order of the EM factor, not α_EM. Discharging κ would not move the verdict. S12 should be reworded and de-prioritised; it stays a conditional class (never Derived) and the derivation of `Gq` stays a separate research bean.

## S9: the (3,4) pair (corrected after reading the existing arc)

An earlier draft of this section said no value-blind rule was found. That under-read the corpus. The pair has been worked in detail already: [2026-11-20-mk-mpi-derivation-status.md](2026-11-20-mk-mpi-derivation-status.md), [2026-11-27-mk-mpi-selection-status.md](2026-11-27-mk-mpi-selection-status.md) and §§7-11 of [2026-12-05-mk-mpi-fusion-and-gmor-routes.md](2026-12-05-mk-mpi-fusion-and-gmor-routes.md). In summary:

- `QOU.EightfoldWay.StrangeFusionPairSelectionAndDashenShift` characterizes (3,4) as the unique pair whose Clebsch-Gordan range runs [2] to [6], under three named premises (S1 bottom channel [2], S2 top channel the pion crossing count, S3 half-sums of the clasp words (3,3) and (3,5)).
- `KaonChannelRangeFromStrands.lean` (§10) shows S1 and S2 are one condition, implied by S3, so the range [2] to [6] is derived from the strand words.
- What is not derived is the step from fusion to mass: reading m_X²/m_π² as the fused dimension gives [3]² for the pion itself, and normalising at the pion gives [4]/[3], not [3][4]. §9 records the row as a formal Selection (owner tap 2026-12-11 14:37Z); §11 tested five pion-offset fusion rules.
- N40 is relabelled a fit (owner 2026-12-07). The sl₃ channel reading is not a quark-antiquark channel (§8).

**Result: unchanged.** Selected, scope (a). The one untried route named in §9 is a mass functional other than the trace, which changes `def:mass-identity`.

## Option B (backup, tried, not adopted)

Option B was "give the kaon a generation-carrying label so m_K differs from m_π". By the corpus above that does not by itself supply the missing fusion-to-mass rule: the kaon word already carries the generation in its second exponent (3,5), and S3 already uses it. So B adds a named choice without closing the gap. Not adopted, no new choice created.

## S12 wording (owner chose option A, 2026-12-11)

Reworded as: "conditional class `ChernSimonsCorrectionConjecture`, no instance; numerically irrelevant to the L2 verdict (0.048 ppb against 263.6 ppb)". No number moves. The α_EM derivation itself is the sibling arc `qou-aemx` / `qou-08zf`; this note does not touch it.

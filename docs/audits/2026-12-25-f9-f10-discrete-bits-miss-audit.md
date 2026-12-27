# Do the F9/F10 "discrete bits" choose by the miss? (independent check, 2026-12-25)

Thread "Derive generations, chirality and mixing". Restart-map item for this thread. Sources on main c111686de3:
PR #19169 (`QOU/StandardModel/F9F10BringDiscreteBitsAndOrientationLock.lean`, probe
`computations/standard_model/f9_f10_bring_discrete_bits_probe.py`, witness `f9-f10-bring-discrete-bits.witness.json`),
PR #19221 (`F9FinalRibbonBitAndStrongCPProtectionBridge.lean`), and the F9/F10 rows of
`introduction/intro-named-choices.md`. Rule checked: no fitting, and never choose between alternatives by their miss.

## Verdict per bit

| Bit | How it is fixed on main | Verdict |
|---|---|---|
| F9/F10 sheet sign (q vs q⁻¹) | N32, the owner's one root choice for the register (q > 1, h > 0). The σ numbers (|V_ub| −22.2σ, solar +6.4σ) only show the other sheet misses. | **OK as a consequence of N32.** Wording fix only: the F10 row says "excluding the opposite sheet at +6.4σ", which reads as selection by data. It should say the sign follows from N32 and quote the miss of the other sheet as a check. |
| F9 framing k ∈ {+1, 0, −1} | "Global positivity": require a_d c_u − a_u c_d > 0 (the observed ordering \|V_td\|² > \|V_ub\|²) for **every** v > 0. | **Not a derivation, and the data do not select it either.** At the physical point v₀ = √q₀ = 1.05356 all three framings give the observed sign: k = 0 gives 3 − v₀⁴ = 1.77 > 0, and k = −1 gives −2v₀⁵ + v₀⁴ + 2v₀ + 1 = 1.74 > 0. k = 0 fails only for v > 3^{1/4} (q > 1.73), far from q₀. So k = +1 is selected by an extra criterion: an observed inequality required to hold on the whole positive cone. The row's "retiring the framing sign into N32 + global SOS positivity" overstates this. It is a named criterion, and it should be stated as one. |
| F9 ribbon-dressing subsets (16 → 2) | 11/16 cut by the same global-positivity criterion, 3 more by the F16 up-sector lock. | Same caveat as k: the cut rests on the all-v criterion. The remaining pair (0,0,1,0) vs (1,1,1,0) is honestly marked open (#19221 proves they are mutually exclusive). |
| F9 w₂₃ = 0 | "Doubly excluded" by \|V_td\| < \|V_ub\| and \|V_ub\|/\|V_cb\| ≥ \|V_us\|/2. | **Excluded by data**, not derived. The row should say "excluded by the measured ordering". |
| F10 (k_e, ε₂₃) diagonals | Excluded at ≥ 3.9σ by reactor data. The remaining anti-correlated pair is left open for DUNE/Hyper-K. | **Labelled as data in the probe; fine.** The row is correct to keep the pair open. |

## Side findings

- #19221 quotes "QOU's own zero-fit masses/couplings (…, α_s, …)". α_s(M_Z) is Selected in the corpus (PRs 15487, 15565), not zero-fit. That PR adds no block, but its PR text and witness label should not call α_s zero-fit.
- Both Lean files adjoin v with v·v⁻¹ = 1 and use v² where the text says v = q^{1/2}. The half-power audit counts patterns like `v * v = q`; these files write q only through v², so the audit may not see them. Worth one run of `scripts/half-power-audit.py` after a rename-aware check.

## Suggested relabel (needs the owner's card; not done)

1. F9 row: "k = +1 is selected by requiring the observed step-determinant sign for every v > 0 (a named criterion); at q₀ all three framings give the observed sign." Drop "retiring the framing sign".
2. F9 row: "w₂₃ = 0 is excluded by the measured ordering".
3. F10 row: "the sheet sign follows from N32; the other sheet misses the solar angle by 6.4σ (check)".

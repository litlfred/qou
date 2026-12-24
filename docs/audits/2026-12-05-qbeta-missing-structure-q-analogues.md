# Q_β per-state factor: no q-analogue of dim W or of the cubic supplies it (scope-(a) negative) (2026-12-05)

Epic `qou-2tzh`, beans `qou-cds1`, `qou-pdix`. Extends the addendum of `2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md`.
Preregistration (candidate list fixed first): `computations/probes/qbeta_missing_structure/PREREGISTRATION.md`; probe + `result.txt` beside it.

## Literature and corpus first
Corpus: the √5 flag audit, the E₀-form audit, the eigenphase scan and the needed-phase audit all record the requirement
(dim W 3 → 3.349, q⁷ → q^8.056, or main cubic 10.4 % low) and none supplies a source. Outside literature fixes no
normalisation of this weight trace. So the question reduces to whether any q-deformation of the existing objects lands on the requirement.

## Results (proton q₀)
* The main cubic 4x³−3x²+3x−1 (x = q²) is **irreducible over ℚ**: no q-integer or cyclotomic factor to rescale.
* q-analogues of dim W = 3, against the needed 3.349: [3]_q 3.0437 (−9.1 %), [3]_{q²} 3.1767 (−5.1 %), 3q^{1/2} (−5.6 %),
  3q^{2/3} (−4.0 %), 3q^{1/3} (−7.3 %), **3q 3.3299 (−0.57 %)**. Threshold was the ladder rung u² = 7.3e-5: **none passes**.
* Closest: one extra q⁻¹ (q⁷ → q⁸, equivalently dim W → 3q) leaves a residual 0.58 %, about 80× the ladder rung. The needed exponent 8.056 is 8 plus 0.056, so even this is not exact.

## Verdict (scope a)
No object in the cubic part, the dim W slot or a q-power shift supplies the factor within ladder size. The near miss 3q is not a hit and a derivation of an extra q⁻¹ would still leave 0.58 %. Nothing wired; no Lean class needed (no candidate). The missing structure is therefore not a q-deformation of what is already in the per-state functional; remaining options are a new weight (a second functional) or a different assembly, as the shared-trace audit already indicates.

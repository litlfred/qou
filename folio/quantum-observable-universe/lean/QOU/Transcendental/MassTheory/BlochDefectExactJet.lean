import QOU.Transcendental.MassTheory.BlochDefectExactJet.AbsEvenTermLe

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A certified cut on the two-loop Bloch defect from its exact jet

Bean `qou-l4t2`. Archimedean half of `QOU.Core.BlochDefectJet`. The Form C two-loop coefficient
of `α_EM` is built from `deltaB3 q = ζ(3) − Li₃(q⁻²)` (`AlphaEmFormCConditionalContent`). Put
`q = e^ħ` and `x = 2ħ`.

* `BlochDefectJetExpansion ħ` is the **cited** expansion of the polylogarithm about `z = 1`
  (DLMF 25.12.12; Lewin 1981 §7), for `0 < ħ < π`:
  `deltaB3 (e^ħ) = ζ(2)x + (x²/2)(log x − 3/2) + e₃x³ + Σ_{k ≥ 4} e_k x^k`.
  Mathlib has no polylogarithm, so the expansion is a hypothesis, as the Faddeev expansion is
  in PR #11408. Its coefficients are the exact rationals of `QOU.Core.BlochDefectJet`.
* `hasSum_even`: by the inversion parity (`jetCoeff_odd_eq_zero`) only `k = 2m + 4` survive.
* `abs_jetCoeff_even_le`: `|e_{2m+4}| ≤ (π²/3) / ((2m+2)(2m+3)(2m+4)·(2π)^{2m+2})`, from Euler's
  `ζ(2k) = (−1)^{k+1} 2^{2k−1} π^{2k} B_{2k}/(2k)!` (Mathlib `hasSum_zeta_nat`) and
  `ζ(2k) ≤ ζ(2)`.
* `deltaB3_jet_cut`: **the cut.** For every truncation order `M`,
  `|deltaB3 (e^ħ) − main(x) − Σ_{m < M} e_{2m+4} x^{2m+4}| ≤ (π² x²/72) · r^{M+1}/(1 − r)`,
  `r = (x/2π)² = (ħ/π)²`. Each extra order gains the factor `(ħ/π)²`. The series converges
  (radius `ħ < π`); it is not Gevrey like the 4₁ jet, so no optimal truncation is needed.

At the proton pin `ħ = log q₀ ≈ 0.1044`, `r ≈ 1.1·10⁻³`: three digits per order. The numbers
are in the probe `computations/probes/alpha_em_two_loop_exact_jet/`; none enters a proof.

-- Ref: [dlmf] NIST DLMF §25.12.12.
-- Ref: [lewin1981] L. Lewin, Polylogarithms and Associated Functions, North-Holland (1981), §7.

The earlier steps of this file are a chain of modules under `BlochDefectExactJet/`, one
archimedean step each (issue #12834).

Archimedean step: T3 deltaB3_jet_cut
-/
set_option autoImplicit false

namespace QOU.Archimedean
namespace BlochDefectExactJet

open Real
open QOU.Core.BlochDefectJet
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)

/-- **The certified cut.** For `0 < ħ < π`, `x = 2ħ`, `r = (x/2π)² < 1`, and every order `M`:
`|deltaB3 (e^ħ) − main(x) − Σ_{m<M} e_{2m+4} x^{2m+4}| ≤ (π² x²/72)·r^{M+1}/(1 − r)`. -/
theorem deltaB3_jet_cut (ħ : ℝ) [h : BlochDefectJetExpansion ħ] (M : ℕ) :
    |deltaB3 (Real.exp ħ) - mainPart (2 * ħ) -
        ∑ m ∈ Finset.range M, evenTerm (2 * ħ) m| ≤
      π ^ 2 * (2 * ħ) ^ 2 / 72 * ((2 * ħ / (2 * π)) ^ 2) ^ (M + 1) /
        (1 - (2 * ħ / (2 * π)) ^ 2) := by
  set x := 2 * ħ with hx
  set r := (x / (2 * π)) ^ 2 with hr
  set C := π ^ 2 * x ^ 2 / 72 with hC
  have hpi : 0 < π := pi_pos
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by
    have h1 : 0 < x / (2 * π) := by have := h.pos; positivity
    have h2 : x / (2 * π) < 1 := by
      rw [div_lt_one (by positivity)]; have := h.lt_pi; linarith
    rw [hr]; nlinarith
  have hs := hasSum_even ħ
  rw [← hx] at hs
  set s := deltaB3 (Real.exp ħ) - mainPart x
  -- the tail of the jet
  have htail : HasSum (fun m => evenTerm x (m + M)) (s - ∑ m ∈ Finset.range M, evenTerm x m) :=
    (hasSum_nat_add_iff' M).mpr hs
  -- the geometric majorant
  have hgeo : HasSum (fun m : ℕ => C * r ^ (m + M + 1)) (C * r ^ (M + 1) / (1 - r)) := by
    have := (hasSum_geometric_of_lt_one hr0 hr1).mul_left (C * r ^ (M + 1))
    convert this using 1
    · funext m; ring
    · rw [div_eq_mul_inv]
  have hb : ∀ m, |evenTerm x (m + M)| ≤ C * r ^ (m + M + 1) := fun m => abs_evenTerm_le x (m + M)
  have hup := hasSum_le (fun m => (abs_le.mp (hb m)).2) htail hgeo
  have hlo := hasSum_le (fun m => (abs_le.mp (hb m)).1) hgeo.neg htail
  rw [abs_le]
  constructor <;> linarith

end BlochDefectExactJet
end QOU.Archimedean

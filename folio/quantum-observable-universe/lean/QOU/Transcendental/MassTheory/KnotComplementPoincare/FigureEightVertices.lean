import QOU.Core.RileyPoincareWords
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron
import QOU.Transcendental.MassTheory.KnotComplementVolume

/-!
# `KnotComplementPoincare`: Riley's two regular ideal tetrahedra of `4₁`, placed

Split from `QOU.Transcendental.MassTheory.KnotComplementPoincare` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The face pairings, edge holonomies, generator words, vertex and cusp
algebra are stated over any commutative ring in `QOU.Core.RileyPoincareWords`; the overview
is in `KnotComplementPoincare.lean`.

Archimedean step: T2 D41_vertex_spec
-/

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.style.longLine false

namespace QOU.Archimedean.KnotComplementPoincare

open MeasureTheory Set Matrix
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyParabolicRepresentation
open QOU.Core.RileyIdealTriangulations QOU.Core.RileyPoincareWords
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.IdealPoincare
open QOU.Archimedean.KnotComplementVolume _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

/-- `s = 3^{1/4}`, so `placeAt m = !![s⁻¹, m s; 0, s]` and `s² = √3`. -/
noncomputable def sPlace : ℂ := (Real.sqrt (Real.sqrt 3) : ℂ)

/-- **`4₁` as a placed ideal gluing**: `T₁ = (∞, 1, 0, −ω)`, `T₂ = (∞, ω, −1, 0)`. -/
noncomputable def D41 : PlacedIdealGluing 2 where
  toGluing := figGluing
  g := ![placeAt ⟨1 / 2, -(Real.sqrt 3 / 6)⟩, placeAt ⟨-(1 / 2), Real.sqrt 3 / 6⟩]
  t := ![Real.pi / 6, Real.pi / 2]
  α := fun _ => Real.pi / 3
  β := fun _ => Real.pi / 3
  γ := fun _ => Real.pi / 3
  pair := pairW41 omega
  V := figV omega

/-- Closes the `√3` identities met at the six base vertices. -/
macro "sqrt3_tac" : tactic =>
  `(tactic| first
    | done
    | (norm_num; done)
    | (field_simp; nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num),
        Real.sqrt_pos.mpr (show (0:ℝ) < 3 by norm_num)]))

/-- **The vertices of Riley's `4₁` tetrahedra are the ideal vertices of the placed
chimneys**: `(√3)⁻¹ e^{iθ} + m` at `θ ∈ {π/6, 5π/6, 3π/2}` and `{π/2, 7π/6, 11π/6}`. The
archimedean content is the evaluation of `cos`, `sin` at these angles and `√3`, `3^{1/4}`. -/
theorem D41_vertex_spec (i : Fin 2) (m : Fin 4) :
    ∃ κ : ℂ, κ ≠ 0 ∧ D41.V i m = κ • D41.stdVertex i m := by
  have hcp : sPlace ≠ 0 := by
    have : 0 < Real.sqrt (Real.sqrt 3) := Real.sqrt_pos.mpr (Real.sqrt_pos.mpr (by norm_num))
    unfold sPlace
    exact_mod_cast this.ne'
  have sPlace_sq : sPlace ^ 2 = (Real.sqrt 3 : ℂ) := by
    have hs : Real.sqrt (Real.sqrt 3) ^ 2 = Real.sqrt 3 := Real.sq_sqrt (Real.sqrt_nonneg _)
    unfold sPlace
    rw [← Complex.ofReal_pow, hs]
  have coe_placeAt : ∀ m : ℂ,
      ((placeAt m : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) = !![sPlace⁻¹, m * sPlace; 0, sPlace] := by
    intro m
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [placeAt, translation, QOU.Core.MobiusDivisionRing.diagonal, Matrix.mul_apply,
        Fin.sum_univ_two, sPlace]
  have placeAt_mulVec_inf : ∀ m : ℂ,
      ptInf = sPlace • ((placeAt m : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) *ᵥ ![1, 0] := by
    intro m
    rw [coe_placeAt]
    ext j; fin_cases j <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, ptInf, hcp]
  have placeAt_mulVec_pt : ∀ (m E P : ℂ), P = (((Real.sqrt 3)⁻¹ : ℝ) : ℂ) * E + m →
      pt P = sPlace⁻¹ • ((placeAt m : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) *ᵥ ![E, 1] := by
    intro m E P hP
    rw [coe_placeAt]
    ext j; fin_cases j <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, pt, hcp]
    rw [hP, Complex.ofReal_inv, ← sPlace_sq]
    field_simp
  have vertex_eq : ∀ {θ x y : ℝ} {m P : ℂ}, Real.cos θ = x → Real.sin θ = y →
      (Real.sqrt 3)⁻¹ * x + m.re = P.re → (Real.sqrt 3)⁻¹ * y + m.im = P.im →
      P = (((Real.sqrt 3)⁻¹ : ℝ) : ℂ) * Complex.exp (θ * Complex.I) + m := by
    intro θ x y m P hc hs hre him
    rw [show Complex.exp (θ * Complex.I) = ⟨Real.cos θ, Real.sin θ⟩ from
      Complex.ext (Complex.exp_ofReal_mul_I_re θ) (Complex.exp_ofReal_mul_I_im θ)]
    apply Complex.ext <;>
      simp only [Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
        Complex.ofReal_im, zero_mul, sub_zero, add_zero, hc, hs] <;> linarith
  have hpi := Real.pi_pos
  fin_cases i <;> fin_cases m
  · exact ⟨sPlace, hcp, placeAt_mulVec_inf _⟩
  · refine ⟨sPlace⁻¹, inv_ne_zero hcp, placeAt_mulVec_pt _ _ _ (vertex_eq (x := Real.sqrt 3 / 2) (y := 1 / 2)
      ?_ ?_ ?_ ?_)⟩
    · simp [D41, Real.cos_pi_div_six] <;> sqrt3_tac
    · simp [D41, Real.sin_pi_div_six] <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
  · refine ⟨sPlace⁻¹, inv_ne_zero hcp, placeAt_mulVec_pt _ _ _ (vertex_eq (x := -(Real.sqrt 3 / 2)) (y := 1 / 2)
      ?_ ?_ ?_ ?_)⟩
    · (simp [D41]; rw [show Real.pi / 6 + 2 * (Real.pi / 3) = Real.pi - Real.pi / 6 by ring,
        Real.cos_pi_sub, Real.cos_pi_div_six]) <;> sqrt3_tac
    · (simp [D41]; rw [show Real.pi / 6 + 2 * (Real.pi / 3) = Real.pi - Real.pi / 6 by ring,
        Real.sin_pi_sub, Real.sin_pi_div_six]) <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
  · refine ⟨sPlace⁻¹, inv_ne_zero hcp, placeAt_mulVec_pt _ _ _ (vertex_eq (x := 0) (y := -1) ?_ ?_ ?_ ?_)⟩
    · (simp [D41]; rw [show Real.pi / 6 + 2 * (Real.pi / 3) + 2 * (Real.pi / 3) = Real.pi / 2 + Real.pi by ring,
        Real.cos_add_pi, Real.cos_pi_div_two, neg_zero]) <;> sqrt3_tac
    · (simp [D41]; rw [show Real.pi / 6 + 2 * (Real.pi / 3) + 2 * (Real.pi / 3) = Real.pi / 2 + Real.pi by ring,
        Real.sin_add_pi, Real.sin_pi_div_two]) <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
  · exact ⟨sPlace, hcp, placeAt_mulVec_inf _⟩
  · refine ⟨sPlace⁻¹, inv_ne_zero hcp, placeAt_mulVec_pt _ _ _ (vertex_eq (x := 0) (y := 1) ?_ ?_ ?_ ?_)⟩
    · simp [D41, Real.cos_pi_div_two] <;> sqrt3_tac
    · simp [D41, Real.sin_pi_div_two] <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
  · refine ⟨sPlace⁻¹, inv_ne_zero hcp, placeAt_mulVec_pt _ _ _ (vertex_eq (x := -(Real.sqrt 3 / 2)) (y := -(1 / 2))
      ?_ ?_ ?_ ?_)⟩
    · (simp [D41]; rw [show Real.pi / 2 + 2 * (Real.pi / 3) = Real.pi / 6 + Real.pi by ring,
        Real.cos_add_pi, Real.cos_pi_div_six]) <;> sqrt3_tac
    · (simp [D41]; rw [show Real.pi / 2 + 2 * (Real.pi / 3) = Real.pi / 6 + Real.pi by ring,
        Real.sin_add_pi, Real.sin_pi_div_six]) <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
  · refine ⟨sPlace⁻¹, inv_ne_zero hcp, placeAt_mulVec_pt _ _ _ (vertex_eq (x := Real.sqrt 3 / 2) (y := -(1 / 2))
      ?_ ?_ ?_ ?_)⟩
    · (simp [D41]; rw [show Real.pi / 2 + 2 * (Real.pi / 3) + 2 * (Real.pi / 3)
          = -(Real.pi / 6) + 2 * Real.pi by ring, Real.cos_add_two_pi, Real.cos_neg, Real.cos_pi_div_six]) <;> sqrt3_tac
    · (simp [D41]; rw [show Real.pi / 2 + 2 * (Real.pi / 3) + 2 * (Real.pi / 3)
          = -(Real.pi / 6) + 2 * Real.pi by ring, Real.sin_add_two_pi, Real.sin_neg, Real.sin_pi_div_six]) <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac
    · simp [figV, omega] <;> sqrt3_tac

end QOU.Archimedean.KnotComplementPoincare

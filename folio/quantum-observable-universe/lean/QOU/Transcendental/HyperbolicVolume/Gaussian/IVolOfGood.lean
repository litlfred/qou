import QOU.Transcendental.HyperbolicVolume.Gaussian.PtEq
import QOU.Transcendental.HyperbolicVolume.Ideal.IVolShape

/-!
# The volume of the ideal tetrahedra of the Borromean colouring

Archimedean step: T3 `iVol_of_good`
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open BlochWignerLobachevsky IdealTetrahedronConcavity QOU.Archimedean.FiveTermProof
open ClausenFunctionMathlibFiller (Catalan_constant)

/-- The volume of a simplex in the list of `borromean_cells`. -/
theorem iVol_of_good {p u v w : Vec GaussianInt} (h : Good p u v w) (hu : u ≠ ⟨0, 0⟩)
    (hv : v ≠ ⟨0, 0⟩) (hw : w ≠ ⟨0, 0⟩) :
    iVol ![pt p, pt u, pt v, pt w] = chi u v w * Catalan_constant := by
  obtain ⟨rfl, ⟨h0, h⟩ | ⟨bu, bv, bw, huv, h⟩⟩ := h
  · have hp : (⟨1, 0⟩ : Vec GaussianInt) ≠ ⟨0, 0⟩ := by decide
    have key : ¬ Function.Injective ![pt ⟨1, 0⟩, pt u, pt v, pt w] := by
      intro hi
      rcases h with h | h | h | h | h | h
      · exact absurd (hi (a₁ := 0) (a₂ := 1) (pt_eq hp hu h)) (by decide)
      · exact absurd (hi (a₁ := 0) (a₂ := 2) (pt_eq hp hv h)) (by decide)
      · exact absurd (hi (a₁ := 0) (a₂ := 3) (pt_eq hp hw h)) (by decide)
      · exact absurd (hi (a₁ := 1) (a₂ := 2) (pt_eq hu hv h)) (by decide)
      · exact absurd (hi (a₁ := 1) (a₂ := 3) (pt_eq hu hw h)) (by decide)
      · exact absurd (hi (a₁ := 2) (a₂ := 3) (pt_eq hv hw h)) (by decide)
    rw [(iVol_symmetry _).1 key, h0]; simp
  · have nz : ∀ {z : GaussianInt}, z ≠ 0 → GaussianInt.toComplex z ≠ 0 :=
      fun h => by rwa [Ne, GaussianInt.toComplex_eq_zero]
    have hi : ∀ e : ℤ, GaussianInt.toComplex ⟨0, e⟩ = e * Complex.I := fun e => by
      simp [GaussianInt.toComplex_def]
    have hbu := nz bu; have hbv := nz bv; have hbw := nz bw
    have e : pt ⟨1, 0⟩ = none := by simp [pt]
    rw [e, pt, pt, pt, if_neg bu, if_neg bv, if_neg bw]
    set a := GaussianInt.toComplex u.a / GaussianInt.toComplex u.b with ha
    set b := GaussianInt.toComplex v.a / GaussianInt.toComplex v.b with hb
    set c := GaussianInt.toComplex w.a / GaussianInt.toComplex w.b with hc
    have hab : a ≠ b := by
      intro h
      rw [ha, hb, div_eq_div_iff hbu hbv, ← map_mul, ← map_mul,
        GaussianInt.toComplex_inj] at h
      apply huv
      rw [dt]; linear_combination -h
    have hN : GaussianInt.toComplex (shN u v w) = (c - a) *
        (GaussianInt.toComplex u.b * GaussianInt.toComplex v.b * GaussianInt.toComplex w.b) := by
      rw [ha, hc, shN, dt]; simp only [map_mul, map_sub]; field_simp
    have hD : GaussianInt.toComplex (shD u v w) = (b - a) *
        (GaussianInt.toComplex u.b * GaussianInt.toComplex v.b * GaussianInt.toComplex w.b) := by
      rw [ha, hb, shD, dt]; simp only [map_mul, map_sub]; field_simp
    have hne := mul_ne_zero (mul_ne_zero hbu hbv) hbw
    obtain ⟨h1, h2, h3⟩ := iVol_infty_shape (w := c) hab
    have hchi : chi u v w = 0 ∨ chi u v w = 1 ∨ chi u v w = -1 := by
      rw [chi]; split_ifs <;> simp
    rcases h with ⟨hc0, h⟩ | ⟨h0, h⟩
    · have h' := congrArg GaussianInt.toComplex h
      rw [map_mul, hi, hN, hD, ← mul_assoc (_ * Complex.I)] at h'
      have h'' := mul_right_cancel₀ hne h'
      rcases hchi with hχ | hχ | hχ <;> rw [hχ] at h'' ⊢
      · exact absurd hχ hc0
      · rw [h1 (by rw [h'']; push_cast; ring)]; simp
      · rw [h2 (by rw [h'']; push_cast; ring)]; simp
    · have h' := congrArg GaussianInt.toComplex h
      rw [map_neg, hN, hD, ← neg_mul] at h'
      rw [h3 (mul_right_cancel₀ hne h'), h0]; simp

end QOU.HyperbolicVolume

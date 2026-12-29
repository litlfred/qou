import QOU.Core.ThermalReflectionPositivity

/-!
# QOU.Core.ThermalCircleNotLine: what separates the thermal circle from the Euclidean line

`QOU.Core.ThermalReflectionPositivity` proves reflection positivity on the Reeb thermal circle.  The
Osterwalder–Schrader axioms on `ℝ⁴` need it on a line.  Two facts, over an ordered commutative ring in
which `q` and every `q^n − 1`, `n > 0`, are units.

1. **Positivity passes to every realisation** (`realisation_nonneg`).  Suppose each test function `f`
   gives a finite sum `J f` of words in the half circle, and `τ` is a monotone map of the scalars with
   `τ 0 = 0`.  Then `τ ⟨Θ(J f), J f⟩ ≥ 0`.  So the inequality is not the missing step of the descent;
   the field map `J` is.
2. **The Reeb circle does not open into a line** (`haar_translation_not_contraction`).  On a line, a
   reflection-positive theory with bounded two-point functions has
   `⟨x, φ_u x⟩ ≤ ⟨x, x⟩` for translations `u` in the direction of the half line (Osterwalder–Schrader:
   the transfer operator is a contraction).  For the Haar state this fails for every `u ≠ 1`:
   `h(α* φ_u(α)) = u h(α* α)` and `h(δ* φ_u(δ)) = u⁻¹ h(δ* δ)`, and one of `u`, `u⁻¹` is larger
   than `1`.  Reeb weights of both signs occur, as they do in a state of finite temperature.
-/

set_option autoImplicit false

namespace QOU.Core.ThermalReflectionPositivity

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.SpinCorep
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

/-- **Positivity passes to a realisation** by field maps `J` and a monotone map `τ` of scalars. -/
theorem realisation_nonneg {G A R S X : Type*} [CommGroup G] [Ring A] [CommRing R] [LinearOrder R]
    [Zero S] [Preorder S] (Φ : ReflectedFlow G A) (h : A →+ R) {Half : List (G × A) → Prop}
    (H : Φ.ReflectionPositive h Half) (J : X → List (List (G × A))) (hJ : ∀ f, ∀ l ∈ J f, Half l)
    (τ : R → S) (hτ : Monotone τ) (h0 : τ 0 = 0) (f : X) : 0 ≤ τ (Φ.form h (J f) (J f)) :=
  h0 ▸ hτ (H (J f) (hJ f))

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- `h(α* φ_u(α)) = u h(α* α)`. -/
theorem haar_two_point_alpha (u : Kˣ) :
    haarState q (compactStar q (α q) * torusScaleAlgHom q u 1 (α q)) =
      (u : K) * haarState q (compactStar q (α q) * α q) := by
  have ha : torusScaleAlgHom q u 1 (α (R := K) q) = (u : K) • α q := by simp [torusScaleAlgHom]
  rw [ha, mul_smul_comm, map_smul, smul_eq_mul]

/-- `h(δ* φ_u(δ)) = u⁻¹ h(δ* δ)`. -/
theorem haar_two_point_delta (u : Kˣ) :
    haarState q (compactStar q (δ q) * torusScaleAlgHom q u 1 (δ q)) =
      ((u⁻¹ : Kˣ) : K) * haarState q (compactStar q (δ q) * δ q) := by
  have hd : torusScaleAlgHom q u 1 (δ (R := K) q) = ((u⁻¹ : Kˣ) : K) • δ q := by
    simp [torusScaleAlgHom]
  rw [hd, mul_smul_comm, map_smul, smul_eq_mul]

/-- `δ` is not zero. -/
theorem delta_ne_zero [Nontrivial K] : δ (R := K) q ≠ 0 := by
  intro h
  have h1 := congrArg (counit q) h
  simp at h1

/-- **No nontrivial Reeb translation is a contraction** for the Haar state. -/
theorem haar_translation_not_contraction [LinearOrder K] [IsStrictOrderedRing K]
    (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) {u : Kˣ} (hu0 : 0 < (u : K)) (hu : u ≠ 1) :
    ∃ x : OqSU2 K q, haarState q (compactStar q x * x) <
      haarState q (compactStar q x * torusScaleAlgHom q u 1 x) := by
  have huv : (u : K) * ((u⁻¹ : Kˣ) : K) = 1 := u.mul_inv
  rcases lt_trichotomy (u : K) 1 with h | h | h
  · refine ⟨δ q, ?_⟩
    rw [haar_two_point_delta]
    have hp := haarState_star_mul_self_pos q hq (delta_ne_zero q)
    have h1 : 1 < ((u⁻¹ : Kˣ) : K) := by
      by_contra hc
      have h2 := mul_le_mul_of_nonneg_left (not_lt.1 hc) hu0.le
      rw [huv, mul_one] at h2
      exact absurd h (not_lt.2 h2)
    exact lt_mul_of_one_lt_left hp h1
  · exact absurd (Units.ext h) hu
  · refine ⟨α q, ?_⟩
    rw [haar_two_point_alpha]
    exact lt_mul_of_one_lt_left (haarState_star_mul_self_pos q hq (alpha_ne_zero q)) h

end QOU.Core.ThermalReflectionPositivity

import QOU.BraidsAndKnots.ColourFlavourMirror

/-!
# Colour–flavour mirror: the row slice and a general eigen-tensor criterion (issue #9129)

`ColourFlavourMirror` proves the colour-singlet slice of quantum skew Howe duality at
`n = 3`: colour column `(1³)` pairs with flavour row `(3)`. This file proves the
opposite one-dimensional slice and the criterion behind both.

* `exterior_iff_of_eigen`: if a colour tensor `e` is an eigenvector of both colour
  braidings, `Ř₁₂ e = c₁ e` and `Ř₂₃ e = c₂ e`, with `c₁, c₂` units and some
  component a unit, then `e ⊗ f` is q-exterior iff `B₁ f = −c₁⁻¹ f` and `B₂ f = −c₂⁻¹ f`.
* `R12_top`, `R23_top`: the highest-weight colour tensor `e₀ ⊗ e₀ ⊗ e₀` spans colour row
  `(3)`, with eigenvalue `q` for both braidings.
* `top_exterior_iff`: so `e₀³ ⊗ f` is q-exterior iff its flavour part is totally
  q-antisymmetric, `B₁ f = −q⁻¹ f` and `B₂ f = −q⁻¹ f`: colour row `(3)` pairs with
  flavour column `(1³)`.

Together with `singlet_exterior_iff` this gives both one-dimensional slices of the pairing
`λ ↔ λ′`. The mixed shape `(2,1)` is two-dimensional on each side and is not covered here.

## Cited results

The general statement, that the q-exterior algebra of colour ⊗ flavour decomposes as
`⊕_λ V_λ ⊗ V_{λ′}` under `U_q(gl_m) × U_q(gl_n)`, is quantum skew Howe duality. It is cited,
not proved, because the library has no `U_q(gl_m)`-module category to state it in.
The Hecke involution `σ ↦ −σ⁻¹` used above is Jimbo's.

No numerical input enters any proof. Coefficients lie in an arbitrary commutative ring `K`, with
`c⁻¹` read as `Ring.inverse c`.
-/

-- Ref: [cautis-kamnitzer-morrison2014] S. Cautis, J. Kamnitzer, S. Morrison, Webs and quantum skew Howe duality, Math. Ann. 360 (2014). Cited result: quantum skew Howe duality (Thm 4.2.2 / §4).
-- Ref: [jimbo1986] M. Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation, Lett. Math. Phys. 11 (1986). The braiding `Ř` and its Hecke relation.
-- Ref: [letzter2001] G. Letzter, Coideal subalgebras and quantum symmetric pairs (the coideal route).
-- Ref: [kolb2014] S. Kolb, Quantum symmetric Kac–Moody pairs, Adv. Math. 267 (2014) (the coideal route).
-- Ref: [greenberg1964] O. W. Greenberg, Spin and unitary-spin independence in a paraquark model (colour antisymmetry).
-- Ref: [han-nambu1965] M. Y. Han, Y. Nambu, Three-triplet model with double SU(3) symmetry (colour antisymmetry).

namespace QOU.Braiding.ColourFlavourMirror

open QOU.Braiding.JimboGl3Singlet

variable {K : Type*} [CommRing K] {M : Type*} [AddCommGroup M] [Module K M]

/-- A colour tensor with a component that is a unit makes `f ↦ e ⊗ f` injective. -/
theorem pure_inj_of_ne {e : T3 K} {i j k : Fin 3} (he : IsUnit (e i j k)) {g h : M}
    (H : pure e g = pure e h) : g = h := by
  have := congrFun (congrFun (congrFun H i) j) k
  simp only [pure] at this
  exact he.smul_left_cancel.mp this

theorem X12_eigen (q : K) (B : M →ₗ[K] M) (e : T3 K) (c : K)
    (he : R12 q e = fun a b c' => c * e a b c') (f : M) :
    X12 q B (pure e f) = pure e (c • B f) := by
  funext a b d
  simp only [X12, RM12_pure, he, pure, map_smul, smul_smul]
  rw [mul_comm]

theorem X23_eigen (q : K) (B : M →ₗ[K] M) (e : T3 K) (c : K)
    (he : R23 q e = fun a b c' => c * e a b c') (f : M) :
    X23 q B (pure e f) = pure e (c • B f) := by
  funext a b d
  simp only [X23, RM23_pure, he, pure, map_smul, smul_smul]
  rw [mul_comm]

/-- One generator with colour eigenvalue `c`: `X (e ⊗ f) = −(e ⊗ f)` iff `B f = −c⁻¹ f`. -/
theorem eigen_neg_one_iff {e : T3 K} {i j k : Fin 3} (he : IsUnit (e i j k)) (c : K) (hc : IsUnit c)
    (B : M →ₗ[K] M) (f : M) :
    pure e (c • B f) = pure e (-f) ↔ B f = (-Ring.inverse c) • f := by
  constructor
  · intro H
    have h1 := pure_inj_of_ne he H
    have h2 : Ring.inverse c • (c • B f) = Ring.inverse c • (-f) := by rw [h1]
    rw [smul_smul, Ring.inverse_mul_cancel c hc, one_smul, smul_neg] at h2
    rw [h2, neg_smul]
  · intro H
    rw [H, smul_smul, mul_neg, Ring.mul_inverse_cancel c hc, neg_smul, one_smul]

/-- **Eigen-tensor criterion.** If `Ř₁₂ e = c₁ e` and `Ř₂₃ e = c₂ e` with `c₁, c₂` units and
some component of `e` a unit, then `e ⊗ f` is q-exterior iff `B₁ f = −c₁⁻¹ f` and `B₂ f = −c₂⁻¹ f`. -/
theorem exterior_iff_of_eigen (q : K) {e : T3 K} {i j k : Fin 3} (he : IsUnit (e i j k))
    (c₁ c₂ : K) (hc₁ : IsUnit c₁) (hc₂ : IsUnit c₂)
    (h₁ : R12 q e = fun a b c' => c₁ * e a b c') (h₂ : R23 q e = fun a b c' => c₂ * e a b c')
    (B₁ B₂ : M →ₗ[K] M) (f : M) :
    (X12 q B₁ (pure e f) = -pure e f ∧ X23 q B₂ (pure e f) = -pure e f)
      ↔ (B₁ f = (-Ring.inverse c₁) • f ∧ B₂ f = (-Ring.inverse c₂) • f) := by
  have hneg : -pure e f = pure e (-f) := by
    funext a b d; simp [pure]
  rw [X12_eigen q B₁ e c₁ h₁, X23_eigen q B₂ e c₂ h₂, hneg,
    eigen_neg_one_iff he c₁ hc₁, eigen_neg_one_iff he c₂ hc₂]

/-- The highest-weight colour tensor `e₀ ⊗ e₀ ⊗ e₀`, spanning colour row `(3)`. -/
def top : T3 K := fun a b c => if a = 0 ∧ b = 0 ∧ c = 0 then 1 else 0

theorem top_000 : (top : T3 K) 0 0 0 = 1 := by simp [top]

theorem R12_top (q : K) : R12 q (top : T3 K) = fun a b c => q * top a b c := by
  funext a b c
  simp only [R12, R, top]
  by_cases hab : a = b
  · subst hab; simp
  · simp only [hab, if_false]
    have h1 : ¬ (b = 0 ∧ a = 0 ∧ c = 0) := fun h => hab (h.2.1.trans h.1.symm)
    have h2 : ¬ (a = 0 ∧ b = 0 ∧ c = 0) := fun h => hab (h.1.trans h.2.1.symm)
    simp [h1, h2]

theorem R23_top (q : K) : R23 q (top : T3 K) = fun a b c => q * top a b c := by
  funext a b c
  simp only [R23, R, top]
  by_cases hbc : b = c
  · subst hbc; simp
  · simp only [hbc, if_false]
    have h1 : ¬ (a = 0 ∧ c = 0 ∧ b = 0) := fun h => hbc (h.2.2.trans h.2.1.symm)
    have h2 : ¬ (a = 0 ∧ b = 0 ∧ c = 0) := fun h => hbc (h.2.1.trans h.2.2.symm)
    simp [h1, h2]

/-- **Row slice of quantum skew Howe duality.** The state `e₀³ ⊗ f` (colour row `(3)`) is
q-exterior iff its flavour part is totally q-antisymmetric (flavour column `(1³)`). -/
theorem top_exterior_iff (q : K) (hq : IsUnit q) (B₁ B₂ : M →ₗ[K] M) (f : M) :
    (X12 q B₁ (pure (top : T3 K) f) = -pure (top : T3 K) f ∧ X23 q B₂ (pure (top : T3 K) f) = -pure (top : T3 K) f)
      ↔ (B₁ f = (-Ring.inverse q) • f ∧ B₂ f = (-Ring.inverse q) • f) :=
  exterior_iff_of_eigen q (i := 0) (j := 0) (k := 0) (by rw [top_000]; exact isUnit_one)
    q q hq hq (R12_top q) (R23_top q) B₁ B₂ f

end QOU.Braiding.ColourFlavourMirror

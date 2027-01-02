import QOU.MathlibExt.Hyperelliptic.BinaryForm

/-!
# Iterating an automorphism of `y² = F(x, z)`

An automorphism `σ` with `σ x = (a x + b)/(c x + d)` and `σ y = e y / (c x + d)^m` has
`σʲ x = (αx + β)/(γx + δ)` and `σʲ y = eʲ y / (γx + δ)^m`, where `[[α, β], [γ, δ]] = Mʲ`; the
action on points `(x, z, y) ↦ (a x + b z, c x + d z, e y)` iterates the same way.  So
`σ⁵ = 1` makes the fifth iterate of the action trivial, and an action that is trivial
fixes `x` and `y`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace RiemannRoch.Hyperelliptic

open BraidKnotOctonion.HyperellipticZ5

variable {k : Type*} [CommRing k] [IsDomain k]

/-- `Mʲ` for `M = [[a, b], [c, d]]`, as `(α, β, γ, δ)`. -/
def matPow (a b c d : k) : ℕ → k × k × k × k
  | 0 => (1, 0, 0, 1)
  | j + 1 =>
    let m := matPow a b c d j
    (a * m.1 + b * m.2.2.1, a * m.2.1 + b * m.2.2.2, c * m.1 + d * m.2.2.1,
      c * m.2.1 + d * m.2.2.2)

theorem det_matPow (a b c d : k) (j : ℕ) :
    (matPow a b c d j).1 * (matPow a b c d j).2.2.2
      - (matPow a b c d j).2.1 * (matPow a b c d j).2.2.1 = (a * d - b * c) ^ j := by
  induction j with
  | zero => simp [matPow]
  | succ j ih =>
    simp only [matPow, pow_succ]
    linear_combination (a * d - b * c) * ih

theorem act_iterate {F G : MvPolynomial (Fin 2) k} (φ : CurveIso F G) (j : ℕ)
    (v : k × k × k) :
    φ.act^[j] v = ((matPow φ.a φ.b φ.c φ.d j).1 * v.1 + (matPow φ.a φ.b φ.c φ.d j).2.1 * v.2.1,
      (matPow φ.a φ.b φ.c φ.d j).2.2.1 * v.1 + (matPow φ.a φ.b φ.c φ.d j).2.2.2 * v.2.1,
      φ.e ^ j * v.2.2) := by
  induction j with
  | zero => simp [matPow]
  | succ j ih =>
    rw [Function.iterate_succ_apply', ih]
    simp only [CurveIso.act, matPow, Prod.mk.injEq]
    refine ⟨by ring, by ring, by ring⟩

variable {F : Type*} [CommRing F] [IsDomain F] [Algebra k F]

/-- **The iterates of `σ`.** -/
theorem sigma_iterate (σ : F ≃ₐ[k] F) {x y : F} {a b c d e : k} (m : ℕ)
    (hq : algebraMap k F c * x + algebraMap k F d ≠ 0)
    (hx : σ x * (algebraMap k F c * x + algebraMap k F d) =
      algebraMap k F a * x + algebraMap k F b)
    (hy : σ y * (algebraMap k F c * x + algebraMap k F d) ^ m = algebraMap k F e * y) (j : ℕ) :
    let M := matPow a b c d j
    (σ ^ j) x * (algebraMap k F M.2.2.1 * x + algebraMap k F M.2.2.2) =
        algebraMap k F M.1 * x + algebraMap k F M.2.1 ∧
      (σ ^ j) y * (algebraMap k F M.2.2.1 * x + algebraMap k F M.2.2.2) ^ m =
        algebraMap k F e ^ j * y ∧
      algebraMap k F M.2.2.1 * x + algebraMap k F M.2.2.2 ≠ 0 := by
  induction j with
  | zero => simp [matPow]
  | succ j ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    set M := matPow a b c d j
    set s := (σ ^ j) x
    set P := algebraMap k F M.1 * x + algebraMap k F M.2.1
    set Q := algebraMap k F M.2.2.1 * x + algebraMap k F M.2.2.2
    have hx' := congrArg (σ ^ j) hx
    have hy' := congrArg (σ ^ j) hy
    simp only [map_mul, map_add, map_pow, AlgEquiv.commutes] at hx' hy'
    have hQ' : algebraMap k F (matPow a b c d (j + 1)).2.2.1 * x +
        algebraMap k F (matPow a b c d (j + 1)).2.2.2 =
          (algebraMap k F c * s + algebraMap k F d) * Q := by
      simp only [matPow, map_add, map_mul, M, Q]
      linear_combination -algebraMap k F c * h1
    have hc0 : algebraMap k F c * s + algebraMap k F d ≠ 0 := fun h0 =>
      hq ((σ ^ j).injective (by
        rw [map_add, map_mul, AlgEquiv.commutes, AlgEquiv.commutes, map_zero]
        exact h0))
    refine ⟨?_, ?_, ?_⟩
    · rw [hQ', pow_succ, AlgEquiv.mul_apply]
      simp only [matPow, map_add, map_mul]
      linear_combination Q * hx' + algebraMap k F a * h1
    · rw [hQ', pow_succ, AlgEquiv.mul_apply, mul_pow, ← mul_assoc, hy', mul_assoc, h2, pow_succ]
      ring
    · rw [hQ']; exact mul_ne_zero hc0 h3

open Polynomial in
/-- A relation `x (γx + δ) = αx + β` with `x` transcendental is `γ = β = 0`, `α = δ`. -/
theorem eq_of_transcendental {x : F} (htr : Transcendental k x) {α β γ δ : k}
    (h : x * (algebraMap k F γ * x + algebraMap k F δ) = algebraMap k F α * x + algebraMap k F β) :
    γ = 0 ∧ β = 0 ∧ α = δ := by
  have hp : aeval x (C γ * X ^ 2 + C (δ - α) * X - C β) = 0 := by
    simp only [map_sub, map_add, map_mul, aeval_C, aeval_X, map_pow]
    linear_combination h
  by_contra hne
  apply htr
  refine ⟨_, fun h0 => hne ?_, hp⟩
  have h2 := congrArg (coeff · 2) h0
  have h1 := congrArg (coeff · 1) h0
  have h0' := congrArg (coeff · 0) h0
  simp [coeff_X, coeff_C] at h2 h1 h0'
  exact ⟨h2, h0', by linear_combination -h1⟩

/-- **`σʲ = 1` makes `Mʲ` scalar**, `Mʲ = δ·1` with `eʲ = δ^m`. -/
theorem matPow_of_pow_eq_one [FaithfulSMul k F] (σ : F ≃ₐ[k] F) {x y : F} {a b c d e : k} (m : ℕ)
    (htr : Transcendental k x) (hy0 : y ≠ 0)
    (hq : algebraMap k F c * x + algebraMap k F d ≠ 0)
    (hx : σ x * (algebraMap k F c * x + algebraMap k F d) =
      algebraMap k F a * x + algebraMap k F b)
    (hy : σ y * (algebraMap k F c * x + algebraMap k F d) ^ m = algebraMap k F e * y) {j : ℕ}
    (hj : σ ^ j = 1) :
    (matPow a b c d j).2.1 = 0 ∧ (matPow a b c d j).2.2.1 = 0 ∧
      (matPow a b c d j).1 = (matPow a b c d j).2.2.2 ∧ (matPow a b c d j).2.2.2 ≠ 0 ∧
      e ^ j = (matPow a b c d j).2.2.2 ^ m := by
  obtain ⟨h1, h2, h3⟩ := sigma_iterate σ m hq hx hy j
  rw [hj, AlgEquiv.one_apply] at h1
  rw [hj, AlgEquiv.one_apply] at h2
  obtain ⟨hγ, hβ, hαδ⟩ := eq_of_transcendental htr h1
  rw [hγ, map_zero, zero_mul, zero_add] at h2 h3
  refine ⟨hβ, hγ, hαδ, fun h => h3 (by rw [h, map_zero]), ?_⟩
  apply FaithfulSMul.algebraMap_injective k F
  rw [map_pow, map_pow]
  exact mul_left_cancel₀ hy0 (by linear_combination -h2)

/-- **`σ⁵ = 1` makes the fifth iterate of the action trivial.** -/
theorem isTrivial_iterate [FaithfulSMul k F] (σ : F ≃ₐ[k] F) {x y : F} {G : MvPolynomial (Fin 2) k}
    (φ : CurveIso G G) (g : ℕ) (htr : Transcendental k x) (hy0 : y ≠ 0)
    (hq : algebraMap k F φ.c * x + algebraMap k F φ.d ≠ 0)
    (hx : σ x * (algebraMap k F φ.c * x + algebraMap k F φ.d) =
      algebraMap k F φ.a * x + algebraMap k F φ.b)
    (hy : σ y * (algebraMap k F φ.c * x + algebraMap k F φ.d) ^ (g + 1) =
      algebraMap k F φ.e * y) {j : ℕ} (hj : σ ^ j = 1) :
    IsTrivial g φ.act^[j] := by
  obtain ⟨hβ, hγ, hαδ, -, he⟩ := matPow_of_pow_eq_one σ (g + 1) htr hy0 hq hx hy hj
  have hdet := det_matPow φ.a φ.b φ.c φ.d j
  rw [hβ, hγ, hαδ, mul_zero, sub_zero] at hdet
  have hδu : IsUnit (matPow φ.a φ.b φ.c φ.d j).2.2.2 :=
    isUnit_of_mul_isUnit_left (hdet.symm ▸ φ.det_unit.pow j)
  refine ⟨_, hδu, fun x z y => ?_⟩
  rw [act_iterate, hβ, hγ, hαδ, he]
  simp

/-- **A trivial action fixes `x` and `y`.** -/
theorem fixes_of_isTrivial (σ : F ≃ₐ[k] F) {x y : F} {G : MvPolynomial (Fin 2) k}
    (φ : CurveIso G G) (g : ℕ)
    (hq : algebraMap k F φ.c * x + algebraMap k F φ.d ≠ 0)
    (hx : σ x * (algebraMap k F φ.c * x + algebraMap k F φ.d) =
      algebraMap k F φ.a * x + algebraMap k F φ.b)
    (hy : σ y * (algebraMap k F φ.c * x + algebraMap k F φ.d) ^ (g + 1) =
      algebraMap k F φ.e * y) (ht : IsTrivial g φ.act) : σ x = x ∧ σ y = y := by
  obtain ⟨l, -, hl⟩ := ht
  have h1 := hl 1 0 0
  have h2 := hl 0 1 0
  have h3 := hl 0 0 1
  simp only [CurveIso.act, Prod.mk.injEq] at h1 h2 h3
  have ha : φ.a = l := by simpa using h1.1
  have hc : φ.c = 0 := by simpa using h1.2.1
  have hb : φ.b = 0 := by simpa using h2.1
  have hd : φ.d = l := by simpa using h2.2.1
  have he : φ.e = l ^ (g + 1) := by simpa using h3.2.2
  rw [ha, hb, hc, hd, map_zero, zero_mul, zero_add, add_zero] at hx
  rw [hc, hd, he, map_zero, zero_mul, zero_add, map_pow] at hy
  rw [hc, hd, map_zero, zero_mul, zero_add] at hq
  exact ⟨mul_right_cancel₀ hq (by linear_combination hx),
    mul_right_cancel₀ (pow_ne_zero (g + 1) hq)
      (show σ y * _ ^ (g + 1) = y * _ ^ (g + 1) by linear_combination hy)⟩


end RiemannRoch.Hyperelliptic

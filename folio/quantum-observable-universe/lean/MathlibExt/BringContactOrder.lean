import MathlibExt.BringWeierstrassPoints

/-!
# Contact of order 4 with Bring's curve, along a power series

`BringWeierstrassPoints` finds the points of Bring's curve where some arc has contact of order 4
with a plane. Here the arc is given: it is a point `Z` of the curve with coordinates in a ring `O` with a
uniformiser `ϖ` and residue field `K`, such as the valuation ring of a place of the function field.

* `isArc_of_expansion`: the first four coefficients of `Z` in powers of `ϖ` are an arc on the curve;
* `contact_of_double`: if two coordinates of `p = Z(0)` are equal, with common value `c`, the plane
  `Σ (pₖ - c)² xₖ = 0` has contact of order 4 with every arc through `p`;
* `contact_iff`: some plane has contact of order 4 with `Z` exactly when two coordinates of `Z(0)`
  are equal.
-/

set_option autoImplicit false

namespace BringWeierstrassPoints

open Equiv Finset BringCyclicFixedPoints

variable {K : Type*} [CommRing K]

/-! ## Expansions in powers of a uniformiser -/

section Expansion

variable {O : Type*} [CommRing O]

/-- The coefficients of an expansion in powers of `ϖ` are determined modulo `ϖ⁴`. -/
theorem coefficients_eq_zero [IsDomain O] {κ : K →+* O} {ϖ : O} (hϖ : ϖ ≠ 0)
    (hκ : ∀ a b, κ a = ϖ * b → a = 0) {a b c d : K} {g : O}
    (h : κ a + κ b * ϖ + κ c * ϖ ^ 2 + κ d * ϖ ^ 3 + ϖ ^ 4 * g = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  have ha := hκ a (-(κ b + κ c * ϖ + κ d * ϖ ^ 2 + ϖ ^ 3 * g)) (by linear_combination h)
  rw [ha, map_zero] at h
  have hb := hκ b (-(κ c + κ d * ϖ + ϖ ^ 2 * g))
    (mul_left_cancel₀ hϖ (by linear_combination h))
  rw [hb, map_zero] at h
  have hc := hκ c (-(κ d + ϖ * g)) (mul_left_cancel₀ (pow_ne_zero 2 hϖ) (by linear_combination h))
  rw [hc, map_zero] at h
  exact ⟨ha, hb, hc, hκ d (-g) (mul_left_cancel₀ (pow_ne_zero 3 hϖ) (by linear_combination h))⟩

/-- A sum of expansions is the expansion with the sums of the coefficients. -/
theorem sum_expansion (κ : K →+* O) (ϖ : O) (a b c d : Fin 5 → K) (g : Fin 5 → O) :
    ∑ k, (κ (a k) + κ (b k) * ϖ + κ (c k) * ϖ ^ 2 + κ (d k) * ϖ ^ 3 + ϖ ^ 4 * g k) =
      κ (∑ k, a k) + κ (∑ k, b k) * ϖ + κ (∑ k, c k) * ϖ ^ 2 + κ (∑ k, d k) * ϖ ^ 3 +
        ϖ ^ 4 * ∑ k, g k := by
  simp only [sum_add_distrib, sum_mul, mul_sum, map_sum]

/-- The point with coordinates `pₖ + x₁ₖ ϖ + x₂ₖ ϖ² + x₃ₖ ϖ³ + Gₖ ϖ⁴`. -/
def expansion (κ : K →+* O) (ϖ : O) (p x₁ x₂ x₃ : Fin 5 → K) (G : Fin 5 → O) (k : Fin 5) : O :=
  κ (p k) + κ (x₁ k) * ϖ + κ (x₂ k) * ϖ ^ 2 + κ (x₃ k) * ϖ ^ 3 + ϖ ^ 4 * G k

/-- **The expansion of a point of the curve is an arc.** -/
theorem isArc_of_expansion [IsDomain O] [IsDomain K] (h6 : (6 : K) ≠ 0) {κ : K →+* O} {ϖ : O}
    (hϖ : ϖ ≠ 0) (hκ : ∀ a b, κ a = ϖ * b → a = 0) {p x₁ x₂ x₃ : Fin 5 → K} {G : Fin 5 → O}
    (h : OnBring (expansion κ ϖ p x₁ x₂ x₃ G)) : IsArc p x₁ x₂ x₃ := by
  obtain ⟨e1, e2, e3⟩ := h
  have h2 : (2 : K) ≠ 0 := fun h => h6 (by linear_combination 3 * h)
  have h3 : (3 : K) ≠ 0 := fun h => h6 (by linear_combination 2 * h)
  have q2 : ∀ k, expansion κ ϖ p x₁ x₂ x₃ G k ^ 2 = κ (p k ^ 2) + κ (2 * (p k * x₁ k)) * ϖ +
      κ (2 * (p k * x₂ k) + x₁ k ^ 2) * ϖ ^ 2 + κ (2 * (p k * x₃ k + x₁ k * x₂ k)) * ϖ ^ 3 +
      ϖ ^ 4 * (
        2 * κ (p k) * G k + 2 * κ (x₁ k) * κ (x₃ k) + 2 * κ (x₁ k) * G k * ϖ + κ (x₂
          k) ^ 2 + 2 * κ (x₂ k) * κ (x₃ k) * ϖ + 2 * κ (x₂ k) * G k * ϖ ^ 2 + κ (x₃
          k) ^ 2 * ϖ ^ 2 + 2 * κ (x₃ k) * G k * ϖ ^ 3 + G k ^ 2 * ϖ ^ 4) := by
    intro k
    simp only [expansion, map_add, map_mul, map_pow, map_ofNat]
    ring
  have q3 : ∀ k, expansion κ ϖ p x₁ x₂ x₃ G k ^ 3 = κ (p k ^ 3) + κ (3 * (p k ^ 2 * x₁ k)) * ϖ +
      κ (3 * (p k ^ 2 * x₂ k + p k * x₁ k ^ 2)) * ϖ ^ 2 +
      κ (3 * (p k ^ 2 * x₃ k) + 6 * (p k * x₁ k * x₂ k) + x₁ k ^ 3) * ϖ ^ 3 +
      ϖ ^ 4 * (
        3 * κ (p k) ^ 2 * G k + 6 * κ (p k) * κ (x₁ k) * κ (x₃ k) + 6 * κ (p k) * κ (x₁
          k) * G k * ϖ + 3 * κ (p k) * κ (x₂ k) ^ 2 + 6 * κ (p k) * κ (x₂ k) * κ (x₃ k)
          * ϖ + 6 * κ (p k) * κ (x₂ k) * G k * ϖ ^ 2 + 3 * κ (p k) * κ (x₃ k) ^ 2 *
          ϖ ^ 2 + 6 * κ (p k) * κ (x₃ k) * G k * ϖ ^ 3 + 3 * κ (p k) * G k ^ 2 * ϖ ^ 4 +
          3 * κ (x₁ k) ^ 2 * κ (x₂ k) + 3 * κ (x₁ k) ^ 2 * κ (x₃ k) * ϖ + 3 * κ (x₁
          k) ^ 2 * G k * ϖ ^ 2 + 3 * κ (x₁ k) * κ (x₂ k) ^ 2 * ϖ + 6 * κ (x₁ k) * κ (x₂
          k) * κ (x₃ k) * ϖ ^ 2 + 6 * κ (x₁ k) * κ (x₂ k) * G k * ϖ ^ 3 + 3 * κ (x₁ k) *
          κ (x₃ k) ^ 2 * ϖ ^ 3 + 6 * κ (x₁ k) * κ (x₃ k) * G k * ϖ ^ 4 + 3 * κ (x₁ k) *
          G k ^ 2 * ϖ ^ 5 + κ (x₂ k) ^ 3 * ϖ ^ 2 + 3 * κ (x₂ k) ^ 2 * κ (x₃ k) * ϖ ^ 3 +
          3 * κ (x₂ k) ^ 2 * G k * ϖ ^ 4 + 3 * κ (x₂ k) * κ (x₃ k) ^ 2 * ϖ ^ 4 + 6 * κ
          (x₂ k) * κ (x₃ k) * G k * ϖ ^ 5 + 3 * κ (x₂ k) * G k ^ 2 * ϖ ^ 6 + κ (x₃
          k) ^ 3 * ϖ ^ 5 + 3 * κ (x₃ k) ^ 2 * G k * ϖ ^ 6 + 3 * κ (x₃ k) * G k ^ 2 *
          ϖ ^ 7 + G k ^ 3 * ϖ ^ 8) := by
    intro k
    simp only [expansion, map_add, map_mul, map_pow, map_ofNat]
    ring
  rw [sum_congr rfl fun k _ => q2 k, sum_expansion] at e2
  rw [sum_congr rfl fun k _ => q3 k, sum_expansion] at e3
  simp only [expansion] at e1
  rw [sum_expansion] at e1
  obtain ⟨a0, a1, a2, a3⟩ := coefficients_eq_zero hϖ hκ e1
  obtain ⟨b0, b1, b2, b3⟩ := coefficients_eq_zero hϖ hκ e2
  obtain ⟨c0, c1, c2, c3⟩ := coefficients_eq_zero hϖ hκ e3
  rw [← mul_sum] at b1 b3 c1 c2
  exact ⟨⟨a0, b0, c0⟩, a1, a2, a3, (mul_eq_zero.1 b1).resolve_left h2, b2,
    (mul_eq_zero.1 b3).resolve_left h2, (mul_eq_zero.1 c1).resolve_left h3,
    (mul_eq_zero.1 c2).resolve_left h3, c3⟩

/-- A linear form on the expansion of a point. -/
theorem form_expansion (κ : K →+* O) (ϖ : O) (l p x₁ x₂ x₃ : Fin 5 → K) (G : Fin 5 → O) :
    ∑ k, κ (l k) * expansion κ ϖ p x₁ x₂ x₃ G k =
      κ (∑ k, l k * p k) + κ (∑ k, l k * x₁ k) * ϖ + κ (∑ k, l k * x₂ k) * ϖ ^ 2 +
        κ (∑ k, l k * x₃ k) * ϖ ^ 3 + ϖ ^ 4 * ∑ k, κ (l k) * G k := by
  rw [← sum_expansion]
  refine sum_congr rfl fun k _ => ?_
  simp only [expansion, map_mul]
  ring

/-- A linear form vanishes to order 4 at the point exactly when it has contact of order 4 with the
arc. -/
theorem form_contact [IsDomain O] {κ : K →+* O} {ϖ : O} (hϖ : ϖ ≠ 0)
    (hκ : ∀ a b, κ a = ϖ * b → a = 0) (l p x₁ x₂ x₃ : Fin 5 → K) (G : Fin 5 → O) :
    (∃ b, ∑ k, κ (l k) * expansion κ ϖ p x₁ x₂ x₃ G k = ϖ ^ 4 * b) ↔
      ∑ k, l k * p k = 0 ∧ ∑ k, l k * x₁ k = 0 ∧ ∑ k, l k * x₂ k = 0 ∧
        ∑ k, l k * x₃ k = 0 := by
  rw [form_expansion]
  constructor
  · rintro ⟨b, hb⟩
    exact coefficients_eq_zero hϖ hκ (g := ∑ k, κ (l k) * G k - b) (by linear_combination hb)
  · rintro ⟨h0, h1, h2, h3⟩
    exact ⟨∑ k, κ (l k) * G k, by rw [h0, h1, h2, h3, map_zero]; ring⟩

end Expansion

/-- The plane `Σ (pₖ - c)² xₖ = 0` at `[c : c : α : β : γ]`. -/
theorem contact_doublePoint [IsDomain K] (hK : ∀ x : K, x ≠ 0 → IsUnit x) (h30 : (30 : K) ≠ 0)
    {c α β γ : K} (h : IsRoots c α β γ) (hc : c ≠ 0) {x₁ x₂ x₃ : Fin 5 → K}
    (ha : IsArc (doublePoint c α β γ) x₁ x₂ x₃) :
    ∑ k, (doublePoint c α β γ k - c) ^ 2 * x₁ k = 0 ∧
      ∑ k, (doublePoint c α β γ k - c) ^ 2 * x₂ k = 0 ∧
      ∑ k, (doublePoint c α β γ k - c) ^ 2 * x₃ k = 0 := by
  have h2 : (2 : K) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h3 : (3 : K) ≠ 0 := fun h => h30 (by linear_combination 10 * h)
  have h10 : (10 : K) ≠ 0 := fun h => h30 (by linear_combination 3 * h)
  obtain ⟨n1, n2, n3⟩ := h.ne h10 hc
  obtain ⟨⟨s1, s2, s3⟩, a1, a2, a3, b1, b2, b3, c1, c2, c3⟩ := ha
  have hα : α ≠ 0 := by
    rintro rfl
    have := h.e3
    exact mul_ne_zero (mul_ne_zero h2 h2) (pow_ne_zero 3 hc) (by linear_combination this)
  have hne : (c - α) * (c - β) * (c - γ) ≠ 0 := by
    rw [h.eval]
    exact fun h0 => mul_ne_zero h10 (pow_ne_zero 3 hc) (by linear_combination h0)
  have nβ : c - β ≠ 0 := fun e => hne (by rw [e]; ring)
  have nγ : c - γ ≠ 0 := fun e => hne (by rw [e]; ring)
  obtain ⟨u, hu⟩ := isUnit_iff_exists_inv.1 (hK _ hα)
  simp only [Fin.sum_univ_five, doublePoint, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val] at s1 s2 s3 a1 a2 a3 b1 b2 b3 c1 c2 c3 ⊢
  -- the tangent vector is `(s, -s, 0, 0, 0) + t p`
  obtain ⟨t, ht⟩ : ∃ t, x₁ 2 = t * α := ⟨x₁ 2 * u, by linear_combination -x₁ 2 * hu⟩
  have hβ : x₁ 3 = t * β := by
    have e : ((β - c) * (β - γ)) * (x₁ 3 - t * β) = 0 := by
      linear_combination c1 - (c + γ) * b1 + c * γ * a1 - t * s3 + t * (c + γ) * s2 -
        t * c * γ * s1 - (α - c) * (α - γ) * ht
    exact sub_eq_zero.1 ((mul_eq_zero.1 e).resolve_left
      (mul_ne_zero (sub_ne_zero.2 (sub_ne_zero.1 nβ).symm) (sub_ne_zero.2 n3)))
  have hγ : x₁ 4 = t * γ := by
    have e : ((γ - c) * (γ - β)) * (x₁ 4 - t * γ) = 0 := by
      linear_combination c1 - (c + β) * b1 + c * β * a1 - t * s3 + t * (c + β) * s2 -
        t * c * β * s1 - (α - c) * (α - β) * ht
    exact sub_eq_zero.1 ((mul_eq_zero.1 e).resolve_left
      (mul_ne_zero (sub_ne_zero.2 (sub_ne_zero.1 nγ).symm) (sub_ne_zero.2 n3.symm)))
  obtain ⟨s, h0⟩ : ∃ s, x₁ 0 = s + t * c := ⟨x₁ 0 - t * c, by ring⟩
  have h1 : x₁ 1 = -s + t * c := by linear_combination a1 - h0 - ht - hβ - hγ - t * s1
  rw [ht, hβ, hγ, h0, h1] at b2 b3 c2 c3
  refine ⟨by linear_combination c1 - 2 * c * b1 + c ^ 2 * a1, ?_, ?_⟩
  · linear_combination c2 - c * b2 + c ^ 2 * a2 - t ^ 2 * s3 + c * t ^ 2 * s2
  · refine mul_left_cancel₀ h3 ?_
    linear_combination c3 - 6 * c * b3 + 3 * c ^ 2 * a3 - 6 * t * c2 + 3 * t * c * b2 +
      5 * t ^ 3 * s3 - 3 * t ^ 3 * c * s2

/-- **Planes with contact of order 4.** Along an arc with a tangent direction, some plane other than
the multiples of `Σ xₖ = 0` has contact of order 4 exactly when two coordinates of the point are
equal. -/
theorem contact_iff [IsDomain K] (hK : ∀ x : K, x ≠ 0 → IsUnit x) (h30 : (30 : K) ≠ 0)
    {p x₁ x₂ x₃ : Fin 5 → K} (hp : p ≠ 0) (h : IsArc p x₁ x₂ x₃)
    (hind : ∀ s t : K, (∀ k, s * p k + t * x₁ k = 0) → t = 0) :
    (∃ l : Fin 5 → K, (¬ ∃ m, ∀ k, l k = m) ∧ ∑ k, l k * p k = 0 ∧ ∑ k, l k * x₁ k = 0 ∧
      ∑ k, l k * x₂ k = 0 ∧ ∑ k, l k * x₃ k = 0) ↔ ∃ i j, i ≠ j ∧ p i = p j := by
  have h6 : (6 : K) ≠ 0 := fun h => h30 (by linear_combination 5 * h)
  have h10 : (10 : K) ≠ 0 := fun h => h30 (by linear_combination 3 * h)
  constructor
  · rintro ⟨l, hl, h0, h1, h2, h3⟩
    by_contra hne
    push_neg at hne
    exact hl (constant_of_contact h30 h
      (fun i j e => by_contra fun hij => hne i j hij e) hind h0 h1 h2 h3)
  · rintro ⟨i, j, hij, e⟩
    obtain ⟨τ, c, α, β, γ, hc, hR, hk⟩ := exists_doublePoint h6 hp h.base hij e
    have hτ := h.comp τ
    rw [funext hk] at hτ
    obtain ⟨g1, g2, g3⟩ := contact_doublePoint hK h30 hR hc hτ
    have hs : ∀ y : Fin 5 → K, ∑ k, (p k - c) ^ 2 * y k =
        ∑ k, (doublePoint c α β γ k - c) ^ 2 * y (τ k) := fun y => by
      rw [← Equiv.sum_comp τ]
      exact sum_congr rfl fun k _ => by rw [hk]
    refine ⟨fun k => (p k - c) ^ 2, ?_, ?_, (hs x₁).trans g1, (hs x₂).trans g2, (hs x₃).trans g3⟩
    · rintro ⟨m, hm⟩
      have m0 := hm (τ 0)
      have m2 := hm (τ 2)
      beta_reduce at m0 m2
      rw [hk] at m0 m2
      simp only [doublePoint, Matrix.cons_val_zero, Matrix.cons_val] at m0 m2
      have hα : α = c := sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1
        (by linear_combination m2 - m0))
      have he := hR.eval c
      rw [hα] at he
      exact mul_ne_zero h10 (pow_ne_zero 3 hc) (by linear_combination -he)
    · obtain ⟨s1, s2, s3⟩ := h.base
      calc ∑ k, (p k - c) ^ 2 * p k
          = ∑ k, p k ^ 3 - 2 * c * ∑ k, p k ^ 2 + c ^ 2 * ∑ k, p k := by
            rw [mul_sum, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
            exact sum_congr rfl fun k _ => by ring
        _ = 0 := by rw [s1, s2, s3]; ring

end BringWeierstrassPoints

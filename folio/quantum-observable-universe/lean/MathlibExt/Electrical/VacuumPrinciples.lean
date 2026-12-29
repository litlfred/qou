import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Subsemiring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.LinearCombination

/-!
# Vacuum forms of the classical network principles

Each classical positivity statement about a finite network splits into an identity that
holds over any commutative ring `R` and a positivity reading. Positivity is membership in a
cone `S ⊆ R` (a subsemiring), never an order on `R`:

* `tellegen`: Tellegen's power balance `∑ θ(x,y)(φx − φy) = 2 ∑ φ · div θ`.
* `thomson_split`: Thomson's energy split `E(I + η) = E(I) + E(η)` for a divergence-free `η`;
  `thomson_min`: if `S` holds the resistances and all squares, `E(I + η) − E(I) ∈ S`.
* `rayleigh_variation`: `R' − R = ½ ∑ (c − c') dφ dφ'`, stated doubled.
* `mean_value`, `maximum_principle`: at a harmonic vertex with `D_v` a unit,
  `φ v = ∑ (c v y / D_v) φ y`; if the weights lie in `S` and `M − φ y ∈ S` for all `y`, then
  `M − φ v ∈ S` (no order needed: `S` may be the semiring `ℕ[q, q⁻¹]`).
-/

namespace MathlibExt.Electrical.VacuumPrinciples

open Finset

variable {V R : Type*} [Fintype V] [CommRing R]

/-- Net outflow of an edge function. -/
def div (θ : V → V → R) (x : V) : R := ∑ y, θ x y

/-- Weighted Laplacian `(Δφ) x = ∑ c x y (φ x − φ y)`. -/
def lap (c : V → V → R) (φ : V → R) (x : V) : R := ∑ y, c x y * (φ x - φ y)

/-- Current `I x y = c x y (φ x − φ y)`. -/
def cur (c : V → V → R) (φ : V → R) (x y : V) : R := c x y * (φ x - φ y)

theorem div_cur (c : V → V → R) (φ : V → R) (x : V) : div (cur c φ) x = lap c φ x := rfl

/-- **Tellegen's theorem** (power balance), over any commutative ring. -/
theorem tellegen (θ : V → V → R) (hθ : ∀ x y, θ y x = -θ x y) (φ : V → R) :
    ∑ x, ∑ y, θ x y * (φ x - φ y) = 2 * ∑ x, φ x * div θ x := by
  have h2 : ∑ x, ∑ y, θ x y * φ y = -∑ x, ∑ y, θ x y * φ x := by
    rw [Finset.sum_comm]
    simp only [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun x _ => ?_
    rw [hθ]; ring
  simp only [mul_sub, Finset.sum_sub_distrib, h2, div, Finset.mul_sum]
  rw [sub_neg_eq_add, ← two_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  ring

/-- Kirchhoff's current law with no sources makes the power vanish. -/
theorem tellegen_closed (θ : V → V → R) (hθ : ∀ x y, θ y x = -θ x y) (hdiv : ∀ x, div θ x = 0)
    (φ : V → R) : ∑ x, ∑ y, θ x y * (φ x - φ y) = 0 := by
  rw [tellegen θ hθ φ]; simp [hdiv]

/-- Doubled flow energy `∑ r θ²` with edge resistances `r`. -/
def energy (r θ : V → V → R) : R := ∑ x, ∑ y, r x y * θ x y ^ 2

/-- **Thomson's energy split.** If `η` is divergence free, antisymmetric, and carried by edges
where `r c = 1`, then `E(I + η) = E(I) + E(η)` for the current `I` of any potential. -/
theorem thomson_split (c r : V → V → R) (φ : V → R) (η : V → V → R)
    (hη : ∀ x y, η y x = -η x y) (hdiv : ∀ x, div η x = 0)
    (hrc : ∀ x y, r x y * c x y * η x y = η x y) :
    energy r (fun x y => cur c φ x y + η x y) = energy r (cur c φ) + energy r η := by
  have cross : ∑ x, ∑ y, r x y * cur c φ x y * η x y = 0 := by
    have := tellegen_closed η hη hdiv φ
    rw [← this]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
    simp only [cur]
    linear_combination (φ x - φ y) * hrc x y
  unfold energy
  have e : ∀ x y, r x y * (cur c φ x y + η x y) ^ 2
      = r x y * cur c φ x y ^ 2 + r x y * η x y ^ 2 + 2 * (r x y * cur c φ x y * η x y) := by
    intro x y; ring
  simp only [e, Finset.sum_add_distrib, ← Finset.mul_sum, cross, mul_zero, add_zero]

/-- **Thomson's principle**, positivity reading: in a cone `S` that holds the resistances and
all squares, the energy of any other admissible flow exceeds that of the current by an
element of `S`. -/
theorem thomson_min (S : Subsemiring R) (hsq : ∀ a : R, a ^ 2 ∈ S) (c r : V → V → R)
    (hr : ∀ x y, r x y ∈ S) (φ : V → R) (η : V → V → R)
    (hη : ∀ x y, η y x = -η x y) (hdiv : ∀ x, div η x = 0)
    (hrc : ∀ x y, r x y * c x y * η x y = η x y) :
    energy r (fun x y => cur c φ x y + η x y) - energy r (cur c φ) ∈ S := by
  rw [thomson_split c r φ η hη hdiv hrc, add_sub_cancel_left]
  exact sum_mem fun x _ => sum_mem fun y _ => mul_mem (hr x y) (hsq _)

/-- **Rayleigh's variation formula.** For two symmetric conductances `c, c'` and potentials with
`Δ_c φ = J`, `Δ_{c'} φ' = J`, the change of the response `∑ φ J` is
`2 (∑ φ' J − ∑ φ J) = ∑ (c − c') dφ dφ'`. -/
theorem rayleigh_variation (c c' : V → V → R) (hc : ∀ x y, c y x = c x y)
    (hc' : ∀ x y, c' y x = c' x y) (φ φ' J : V → R)
    (hφ : ∀ x, lap c φ x = J x) (hφ' : ∀ x, lap c' φ' x = J x) :
    2 * (∑ x, φ' x * J x - ∑ x, φ x * J x)
      = ∑ x, ∑ y, (c x y - c' x y) * (φ x - φ y) * (φ' x - φ' y) := by
  have g1 : 2 * ∑ x, φ' x * J x = ∑ x, ∑ y, c x y * (φ x - φ y) * (φ' x - φ' y) := by
    have := tellegen (cur c φ) (fun x y => by simp only [cur]; rw [hc]; ring) φ'
    simp only [div_cur, hφ] at this
    rw [← this]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
    simp only [cur]
  have g2 : 2 * ∑ x, φ x * J x = ∑ x, ∑ y, c' x y * (φ x - φ y) * (φ' x - φ' y) := by
    have := tellegen (cur c' φ') (fun x y => by simp only [cur]; rw [hc']; ring) φ
    simp only [div_cur, hφ'] at this
    rw [← this]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
    simp only [cur]; ring
  rw [mul_sub, g1, g2, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun y _ => ?_
  ring

/-- **Mean-value principle.** At a harmonic vertex whose degree `D_v = ∑ c v y` has inverse `d`,
the potential is the weighted average `φ v = ∑ (c v y · d) φ y`, with weights summing to `1`. -/
theorem mean_value (c : V → V → R) (φ : V → R) (v : V) (d : R)
    (hd : (∑ y, c v y) * d = 1) (hv : lap c φ v = 0) :
    φ v = ∑ y, (c v y * d) * φ y ∧ ∑ y, c v y * d = 1 := by
  refine ⟨?_, by rw [← Finset.sum_mul]; exact hd⟩
  have h : (∑ y, c v y) * φ v = ∑ y, c v y * φ y := by
    have := hv; simp only [lap, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul] at this
    exact sub_eq_zero.mp this
  calc φ v = ((∑ y, c v y) * d) * φ v := by rw [hd, one_mul]
    _ = d * ((∑ y, c v y) * φ v) := by ring
    _ = ∑ y, (c v y * d) * φ y := by
      rw [h, Finset.mul_sum]; exact Finset.sum_congr rfl fun y _ => by ring

/-- **Maximum principle**, cone form. If the weights `c v y · d` lie in a cone `S` and
`M − φ y ∈ S` for every `y`, then `M − φ v ∈ S` at a harmonic vertex `v`. With `S` the image of
the semiring `ℕ[q, q⁻¹]`, no order on `R` is used. -/
theorem maximum_principle (S : Subsemiring R) (c : V → V → R) (φ : V → R) (v : V) (d M : R)
    (hd : (∑ y, c v y) * d = 1) (hv : lap c φ v = 0) (hw : ∀ y, c v y * d ∈ S)
    (hM : ∀ y, M - φ y ∈ S) : M - φ v ∈ S := by
  obtain ⟨hφ, hsum⟩ := mean_value c φ v d hd hv
  have : M - φ v = ∑ y, (c v y * d) * (M - φ y) := by
    rw [hφ]
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hsum, one_mul]
  rw [this]
  exact sum_mem fun y _ => mul_mem (hw y) (hM y)

/-- **The variational principles of a network over a commutative ring.** A cone `S` is a
subsemiring; no order is used.
1. Tellegen's theorem, and the vanishing of the total power without sources.
2. Thomson's principle: the energy splits, and the excess lies in a cone with the resistances and
   the squares.
3. Rayleigh's variation formula.
4. The mean-value property, and the maximum principle for a cone with the weights. -/
theorem vacuum_network_principles (c : V → V → R) (hc : ∀ x y, c y x = c x y) :
    (∀ θ : V → V → R, (∀ x y, θ y x = -θ x y) → ∀ φ : V → R,
      ∑ x, ∑ y, θ x y * (φ x - φ y) = 2 * ∑ x, φ x * div θ x ∧
      ((∀ x, div θ x = 0) → ∑ x, ∑ y, θ x y * (φ x - φ y) = 0)) ∧
    (∀ (r : V → V → R) (φ : V → R) (η : V → V → R), (∀ x y, η y x = -η x y) →
      (∀ x, div η x = 0) → (∀ x y, r x y * c x y * η x y = η x y) →
      energy r (fun x y => cur c φ x y + η x y) = energy r (cur c φ) + energy r η ∧
      ∀ S : Subsemiring R, (∀ a : R, a ^ 2 ∈ S) → (∀ x y, r x y ∈ S) →
        energy r (fun x y => cur c φ x y + η x y) - energy r (cur c φ) ∈ S) ∧
    (∀ c' : V → V → R, (∀ x y, c' y x = c' x y) → ∀ φ φ' J : V → R,
      (∀ x, lap c φ x = J x) → (∀ x, lap c' φ' x = J x) →
      2 * (∑ x, φ' x * J x - ∑ x, φ x * J x)
        = ∑ x, ∑ y, (c x y - c' x y) * (φ x - φ y) * (φ' x - φ' y)) ∧
    ∀ (φ : V → R) (v : V) (d : R), (∑ y, c v y) * d = 1 → lap c φ v = 0 →
      φ v = ∑ y, (c v y * d) * φ y ∧ ∑ y, c v y * d = 1 ∧
      ∀ (S : Subsemiring R) (M : R), (∀ y, c v y * d ∈ S) → (∀ y, M - φ y ∈ S) →
        M - φ v ∈ S :=
  ⟨fun θ hθ φ => ⟨tellegen θ hθ φ, fun h => tellegen_closed θ hθ h φ⟩,
    fun r φ η hη hdiv hrc => ⟨thomson_split c r φ η hη hdiv hrc, fun S hsq hr =>
      thomson_min S hsq c r hr φ η hη hdiv hrc⟩,
    fun c' hc' φ φ' J h h' => rayleigh_variation c c' hc hc' φ φ' J h h',
    fun φ v d hd hv => ⟨(mean_value c φ v d hd hv).1, (mean_value c φ v d hd hv).2,
      fun S M hw hM => maximum_principle S c φ v d M hd hv hw hM⟩⟩

end MathlibExt.Electrical.VacuumPrinciples

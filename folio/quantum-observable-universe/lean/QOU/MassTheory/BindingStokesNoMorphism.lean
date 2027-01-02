import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.RingTheory.Polynomial.ScaleRoots
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic

/-!
# The Stokes recurrence has no solution in a twist of the tensor square of the binding recurrence

Let `k` be the fraction field of an integral domain and `p ∈ k` a unit, `q = p²`.  Work over `k(t)`, `x = t² = q^m`, with the
automorphism `σ t = p t`, so `σ x = q x` is the shift `m ↦ m + 1`.

* The **binding module** `K` has a generator `e` with `[m+2]_q Φ²e = Φe + e`.
* The **Stokes module** `G` has a generator with `Φ²e = (2 - q x) Φe - e`.

A morphism from `G` to a `q`-difference module `M` is an element `u ∈ M` with
`Φ²u = (2 - q x) Φu - u`.

* `riccati`: `G` has no submodule of rank one: `σ(r) r = g r - 1` has no solution `r ∈ k(t)`, for
  any polynomial `g` of positive degree.
* `eq_zero_of_pure`: if `Φ = λ · V` with `V` invertible over the valuation ring at `t = ∞`
  (all slopes of `M` are equal), every solution `u ∈ M` is `0`.
* `binding_tensor_square`: every morphism from `G` to `K ⊗ K ⊗ χ` is zero, for every rank-one
  twist `χ`, the parity twist `(-1)^m` and the `q`-factorial `[m]_q!` included.

## Base ring (§7c)

`eq_zero_of_pure` and `eq_zero_of_gauge` hold over any commutative ring with a valuation that vanishes
only at `0`.  The recurrences themselves are `q`-difference modules over the field of rational
functions in `q^m` with constants in the fraction field `k` of an integral domain `A`, for example
`A = ℤ[p^{±1}]`; a field `A` is its own fraction field.  No order on `k`, nothing archimedean: the valuation is the degree in `t`.
-/

namespace QOU.MassTheory.BindingStokesNoMorphism

open Finset

section Pure

variable {F Γ ι : Type*} [CommRing F] [LinearOrderedCommGroupWithZero Γ] [Fintype ι]
  (v : Valuation F Γ)

/-- The sup norm of a vector. -/
def supNorm (u : ι → F) : Γ := univ.sup fun i => v (u i)

theorem le_supNorm (u : ι → F) (i : ι) : v (u i) ≤ supNorm v u :=
  le_sup (f := fun i => v (u i)) (mem_univ i)

theorem supNorm_le {u : ι → F} {c : Γ} (h : ∀ i, v (u i) ≤ c) : supNorm v u ≤ c :=
  Finset.sup_le fun i _ => h i

theorem supNorm_eq_zero (hv : ∀ a, v a = 0 → a = 0) {u : ι → F} (h : supNorm v u = 0) :
    u = 0 := by
  funext i
  exact hv _ (le_antisymm (h ▸ le_supNorm v u i) zero_le)

theorem supNorm_smul (c : F) (u : ι → F) : supNorm v (fun i => c * u i) = v c * supNorm v u := by
  rcases eq_or_ne (v c) 0 with hc | hv
  · rw [hc, zero_mul]
    exact le_antisymm (supNorm_le v fun i => by rw [map_mul, hc, zero_mul]) zero_le
  refine le_antisymm (supNorm_le v fun i => ?_) ?_
  · rw [map_mul]; exact mul_le_mul_right (le_supNorm v u i) _
  · rw [← le_inv_mul_iff₀ (zero_lt_iff.2 hv)]
    refine supNorm_le v fun i => ?_
    rw [le_inv_mul_iff₀ (zero_lt_iff.2 hv), ← map_mul]
    exact le_supNorm v (fun i => c * u i) i

theorem supNorm_apply_le {V : ι → ι → F} (hV : ∀ i j, v (V i j) ≤ 1) (u : ι → F) :
    supNorm v (fun i => ∑ j, V i j * u j) ≤ supNorm v u := by
  refine supNorm_le v fun i => v.map_sum_le fun j _ => ?_
  rw [map_mul]
  calc v (V i j) * v (u j) ≤ 1 * v (u j) := mul_le_mul_left (hV i j) _
    _ = v (u j) := one_mul _
    _ ≤ _ := le_supNorm v u j

/-- A map that is invertible over the valuation ring preserves the sup norm. -/
theorem supNorm_apply [DecidableEq ι] {V W : ι → ι → F} (hV : ∀ i j, v (V i j) ≤ 1)
    (hW : ∀ i j, v (W i j) ≤ 1) (hWV : ∀ i k, ∑ j, W i j * V j k = if i = k then 1 else 0)
    (u : ι → F) : supNorm v (fun i => ∑ j, V i j * u j) = supNorm v u := by
  refine le_antisymm (supNorm_apply_le v hV u) ?_
  have h := supNorm_apply_le v hW (fun i => ∑ j, V i j * u j)
  have e : (fun i => ∑ j, W i j * ∑ k, V j k * u k) = u := by
    funext i
    simp only [mul_sum, ← mul_assoc]
    rw [sum_comm]
    simp only [← sum_mul, hWV, ite_mul, one_mul, zero_mul, sum_ite_eq, mem_univ, ite_true]
  rwa [e] at h

variable (σ : F →+* F)

/-- The semilinear operator `Φ u = l · V σ(u)`. -/
def shiftOp (l : F) (V : ι → ι → F) (u : ι → F) : ι → F := fun i => l * ∑ j, V i j * σ (u j)

/-- The `2 × 2` minors of two vectors. -/
def minors (u w : ι → F) : ι × ι → F := fun a => u a.1 * w a.2 - u a.2 * w a.1

theorem minors_shiftOp (l : F) (V : ι → ι → F) (u w : ι → F) :
    minors (shiftOp σ l V u) (shiftOp σ l V w)
      = fun a => (l * l) * ∑ b : ι × ι, (V a.1 b.1 * V a.2 b.2) * σ (minors u w b) := by
  funext a
  have h1 : ∀ i j : ι, (∑ k, V i k * σ (u k)) * (∑ k, V j k * σ (w k))
      = ∑ b : ι × ι, (V i b.1 * V j b.2) * (σ (u b.1) * σ (w b.2)) := by
    intro i j
    rw [sum_mul_sum, ← univ_product_univ, sum_product]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
  have h2 : ∑ b : ι × ι, (V a.2 b.1 * V a.1 b.2) * (σ (u b.1) * σ (w b.2))
      = ∑ b : ι × ι, (V a.1 b.1 * V a.2 b.2) * (σ (u b.2) * σ (w b.1)) := by
    rw [← (Equiv.prodComm ι ι).sum_comp]
    refine sum_congr rfl fun b _ => ?_
    simp only [Equiv.prodComm_apply, Prod.fst_swap, Prod.snd_swap]
    ring
  calc minors (shiftOp σ l V u) (shiftOp σ l V w) a
      = (l * l) * ((∑ k, V a.1 k * σ (u k)) * (∑ k, V a.2 k * σ (w k))
          - (∑ k, V a.2 k * σ (u k)) * (∑ k, V a.1 k * σ (w k))) := by
        simp only [minors, shiftOp]; ring
    _ = _ := by
        rw [h1, h1, h2, ← sum_sub_distrib]
        congr 1
        exact sum_congr rfl fun b _ => by simp only [minors, map_sub, map_mul]; ring

/-- The tensor square of a map invertible over the valuation ring is invertible over it. -/
theorem tensor_integral [DecidableEq ι] {V W : ι → ι → F} (hV : ∀ i j, v (V i j) ≤ 1)
    (hW : ∀ i j, v (W i j) ≤ 1) (hWV : ∀ i k, ∑ j, W i j * V j k = if i = k then 1 else 0) :
    (∀ a b : ι × ι, v (V a.1 b.1 * V a.2 b.2) ≤ 1) ∧
    (∀ a b : ι × ι, v (W a.1 b.1 * W a.2 b.2) ≤ 1) ∧
    ∀ a c : ι × ι, ∑ b : ι × ι, (W a.1 b.1 * W a.2 b.2) * (V b.1 c.1 * V b.2 c.2)
        = if a = c then 1 else 0 := by
    have hVV : ∀ a b : ι × ι, v (V a.1 b.1 * V a.2 b.2) ≤ 1 := fun a b => by
      rw [map_mul]; exact mul_le_one' (hV _ _) (hV _ _)
    have hWW : ∀ a b : ι × ι, v (W a.1 b.1 * W a.2 b.2) ≤ 1 := fun a b => by
      rw [map_mul]; exact mul_le_one' (hW _ _) (hW _ _)
    have hWV2 : ∀ a c : ι × ι, ∑ b : ι × ι, (W a.1 b.1 * W a.2 b.2) * (V b.1 c.1 * V b.2 c.2)
        = if a = c then 1 else 0 := fun a c => by
      have : ∑ b : ι × ι, (W a.1 b.1 * W a.2 b.2) * (V b.1 c.1 * V b.2 c.2)
          = (∑ j, W a.1 j * V j c.1) * (∑ j, W a.2 j * V j c.2) := by
        rw [sum_mul_sum, ← univ_product_univ, sum_product]
        exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
      rw [this, hWV, hWV]
      by_cases h1 : a.1 = c.1 <;> by_cases h2 : a.2 = c.2 <;> simp [h1, h2, Prod.ext_iff]
    exact ⟨hVV, hWW, hWV2⟩

/-- **A module with one slope receives no morphism from `Φ² = g Φ - 1`**, when `g` has a pole at the
place `v` and that recurrence has no rank-one submodule. -/
theorem eq_zero_of_pure [DecidableEq ι] (hv : ∀ a, v a = 0 → a = 0) (hσ : ∀ a, v (σ a) = v a)
    {g : F} (hg : 1 < v g) (hric : ∀ P Q : F, σ P * P = g * P * σ Q - Q * σ Q → Q = 0) {l : F} {V W : ι → ι → F}
    (hV : ∀ i j, v (V i j) ≤ 1) (hW : ∀ i j, v (W i j) ≤ 1)
    (hWV : ∀ i k, ∑ j, W i j * V j k = if i = k then 1 else 0) {u : ι → F}
    (hu : ∀ i, shiftOp σ l V (shiftOp σ l V u) i = g * shiftOp σ l V u i - u i) : u = 0 := by
  have hσN : ∀ {κ : Type _} [Fintype κ] (y : κ → F), supNorm v (fun i => σ (y i)) = supNorm v y :=
    fun y => by simp only [supNorm, hσ]
  have hscale : ∀ y : ι → F, supNorm v (shiftOp σ l V y) = v l * supNorm v y := fun y => by
    have h := supNorm_smul v l (fun i => ∑ j, V i j * σ (y j))
    rw [supNorm_apply v hV hW hWV (fun j => σ (y j)), hσN y] at h
    exact h
  set w := minors u (shiftOp σ l V u) with hw
  by_contra hne
  have hN : supNorm v u ≠ 0 := fun h => hne (supNorm_eq_zero v hv h)
  by_cases hw0 : w = 0
  · -- the minors vanish: `u` spans a submodule of rank one
    refine hne (funext fun i => hric (shiftOp σ l V u i) (u i) ?_)
    have hru : ∀ j, u i * shiftOp σ l V u j = shiftOp σ l V u i * u j := fun j => by
      have h := congrFun hw0 (i, j)
      simp only [hw, minors, Pi.zero_apply] at h
      linear_combination h
    have hlin : ∀ (a : F) (y : ι → F), shiftOp σ l V (fun j => a * y j) i
        = σ a * shiftOp σ l V y i := fun a y => by
      simp only [shiftOp, map_mul, mul_sum]
      exact sum_congr rfl fun _ _ => by ring
    have h2 := congrArg (fun y => shiftOp σ l V y i) (funext hru)
    simp only [hlin] at h2
    linear_combination σ (u i) * hu i - h2
  · -- the minors are fixed by the exterior square, so `v l = 1`, and then `g` has no room
    have hfix : minors (shiftOp σ l V u) (shiftOp σ l V (shiftOp σ l V u)) = w := by
      funext a
      simp only [hw, minors, hu]; ring
    obtain ⟨hVV, hWW, hWV2⟩ := tensor_integral v hV hW hWV
    have hw2 : supNorm v w = v (l * l) * supNorm v w := by
      conv_lhs => rw [← hfix, minors_shiftOp, supNorm_smul,
        supNorm_apply v (V := fun a b : ι × ι => V a.1 b.1 * V a.2 b.2)
          (W := fun a b : ι × ι => W a.1 b.1 * W a.2 b.2) hVV hWW hWV2, hσN]
    have hNw : supNorm v w ≠ 0 := fun h => hw0 (supNorm_eq_zero v hv h)
    have hl1 : v l = 1 := by
      have h1 : v l * v l = 1 := by
        rw [map_mul] at hw2
        exact (mul_right_cancel₀ hNw (by rw [one_mul]; exact hw2)).symm
      exact (pow_eq_one_iff_of_nonneg zero_le two_ne_zero).1 (by rw [pow_two]; exact h1)
    have h1 : v g * supNorm v u ≤ supNorm v u := by
      have : v g * supNorm v u = supNorm v (fun i => g * shiftOp σ l V u i) := by
        rw [supNorm_smul, hscale, hl1, one_mul]
      rw [this]
      refine supNorm_le v fun i => ?_
      have e : g * shiftOp σ l V u i = shiftOp σ l V (shiftOp σ l V u) i + u i := by
        rw [hu i]; ring
      rw [e]
      refine v.map_add_le ?_ (le_supNorm v u i)
      refine (le_supNorm v _ i).trans ?_
      rw [hscale, hscale, hl1, one_mul, one_mul]
    have h2 : v g ≤ 1 := by
      by_contra h
      have h3 := mul_lt_mul_of_pos_right (not_le.1 h) (zero_lt_iff.2 hN)
      rw [one_mul] at h3
      exact absurd h1 (not_le.2 h3)
    exact absurd hg (not_lt.2 h2)

/-- The same after a diagonal change of basis `D`: `A σ(D) = D · l V`. -/
theorem eq_zero_of_gauge [DecidableEq ι] (hv : ∀ a, v a = 0 → a = 0) (hσ : ∀ a, v (σ a) = v a)
    {g : F} (hg : 1 < v g) (hric : ∀ P Q : F, σ P * P = g * P * σ Q - Q * σ Q → Q = 0)
    {V W A : ι → ι → F} {D D' : ι → F} {l χ : F}
    (hV : ∀ i j, v (V i j) ≤ 1) (hW : ∀ i j, v (W i j) ≤ 1)
    (hWV : ∀ i k, ∑ j, W i j * V j k = if i = k then 1 else 0) (hD : ∀ i, D i * D' i = 1)
    (hG : ∀ i j, χ * A i j * σ (D j) = D i * (l * V i j)) {u : ι → F}
    (hu : ∀ i, shiftOp σ χ A (shiftOp σ χ A u) i = g * shiftOp σ χ A u i - u i) : u = 0 := by
  have key : ∀ y : ι → F, shiftOp σ χ A (fun i => D i * y i) = fun i => D i * shiftOp σ l V y i := by
    intro y
    funext i
    simp only [shiftOp, mul_sum, map_mul]
    exact sum_congr rfl fun j _ => by linear_combination σ (y j) * hG i j
  have huD : u = fun i => D i * (D' i * u i) :=
    funext fun i => by rw [← mul_assoc, hD, one_mul]
  have h0 : (fun i => D' i * u i) = 0 := by
    refine eq_zero_of_pure v σ hv hσ hg hric (l := l) hV hW hWV fun i => ?_
    have h := hu i
    rw [huD, key, key] at h
    have hc : ∀ a b : F, D i * a = D i * b → a = b := fun a b e => by
      linear_combination D' i * e - (a - b) * hD i
    exact hc _ _ (by linear_combination h)
  rw [huD]
  funext i
  have := congrFun h0 i
  simp only [Pi.zero_apply] at this ⊢
  rw [this, mul_zero]

end Pure

/-! ## The recurrence has no rank-one submodule -/

section Riccati

open Polynomial

variable {A : Type*} [CommRing A] [IsDomain A]

/-- The field of constants: the fractions of the integral domain `A`. -/
local notation "k" => FractionRing A

/-- Polynomial form: `σP · P = g P σQ - Q σQ` has no coprime solution with `Q ≠ 0`. -/
theorem riccati_poly (s : k[X] ≃+* k[X]) (hs : ∀ P, (s P).natDegree = P.natDegree)
    {g P Q : k[X]} (hg : 0 < g.natDegree) (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (h : s P * P = g * P * s Q - Q * s Q) : False := by
  have hsQ : s Q ≠ 0 := fun h0 => hQ (s.injective (by rw [h0, map_zero]))
  have hP : P ≠ 0 := by
    rintro rfl
    rw [map_zero, zero_mul, mul_zero, zero_mul, zero_sub, eq_comm, neg_eq_zero, mul_eq_zero] at h
    exact h.elim hQ hsQ
  have h1 : P ∣ s Q := hPQ.dvd_of_dvd_mul_left ⟨g * s Q - s P, by linear_combination h⟩
  have hc : IsCoprime (s Q) (s P) := (hPQ.map s.toRingHom).symm
  have h2 : s Q ∣ P := hc.dvd_of_dvd_mul_left ⟨g * P - Q, by linear_combination h⟩
  obtain ⟨c, hc'⟩ := associated_of_dvd_dvd h1 h2
  have h3 : s P = g * (P * c) - Q * c := mul_right_cancel₀ hP (by
    rw [← hc'] at h; linear_combination h)
  have hcdeg : (c : k[X]).natDegree = 0 := natDegree_eq_zero_of_isUnit c.isUnit
  have dPc : (P * (c : k[X])).natDegree = P.natDegree := by
    rw [natDegree_mul hP c.ne_zero, hcdeg, add_zero]
  have dQ : Q.natDegree = P.natDegree := by rw [← hs Q, ← hc', dPc]
  have h4 : g * (P * c) = s P + Q * c := by rw [h3]; ring
  have h5 := congrArg natDegree h4
  rw [natDegree_mul (ne_zero_of_natDegree_gt hg) (mul_ne_zero hP c.ne_zero), dPc] at h5
  have h6 : (s P + Q * (c : k[X])).natDegree ≤ P.natDegree := by
    refine (natDegree_add_le _ _).trans (max_le (hs P).le ?_)
    rw [natDegree_mul hQ c.ne_zero, hcdeg, add_zero, dQ]
  omega

/-- The automorphism of `k(t)` induced by an automorphism of `k[t]`. -/
noncomputable def ratAut (s : k[X] ≃+* k[X]) : RatFunc k ≃+* RatFunc k :=
  IsFractionRing.ringEquivOfRingEquiv s

theorem ratAut_algebraMap (s : k[X] ≃+* k[X]) (P : k[X]) :
    ratAut s (algebraMap k[X] (RatFunc k) P) = algebraMap k[X] (RatFunc k) (s P) :=
  IsFractionRing.ringEquivOfRingEquiv_algebraMap s P

/-- **No rank-one submodule.**  For a polynomial `g` of positive degree, `σ(r) r = g r - 1` has no
solution in `k(t)`. -/
theorem riccati (s : k[X] ≃+* k[X]) (hs : ∀ P, (s P).natDegree = P.natDegree) {g : k[X]}
    (hg : 0 < g.natDegree) (r : RatFunc k) :
    ratAut s r * r ≠ algebraMap k[X] (RatFunc k) g * r - 1 := by
  intro h
  have hinj := IsFractionRing.injective k[X] (RatFunc k)
  have hQ : r.denom ≠ 0 := r.denom_ne_zero
  have hQ' : algebraMap k[X] (RatFunc k) r.denom ≠ 0 := fun h0 => hQ (hinj (by rw [h0, map_zero]))
  have hsQ' : algebraMap k[X] (RatFunc k) (s r.denom) ≠ 0 := fun h0 =>
    hQ (s.injective (hinj (by rw [h0, map_zero, map_zero])))
  have e1 : r * algebraMap k[X] (RatFunc k) r.denom = algebraMap k[X] (RatFunc k) r.num := by
    conv_lhs => rw [← RatFunc.num_div_denom r]
    rw [RatFunc.num_div_denom r]
    exact (div_eq_iff hQ').1 (RatFunc.num_div_denom r) |>.symm
  have e2 : ratAut s r * algebraMap k[X] (RatFunc k) (s r.denom)
      = algebraMap k[X] (RatFunc k) (s r.num) := by
    rw [← ratAut_algebraMap, ← ratAut_algebraMap, ← map_mul, e1]
  refine riccati_poly s hs hg (RatFunc.isCoprime_num_denom r) hQ (hinj ?_)
  simp only [map_mul, map_sub, ← e1, ← e2]
  linear_combination (algebraMap k[X] (RatFunc k) r.denom * algebraMap k[X] (RatFunc k) (s r.denom)) * h

/-- The same without a quotient: `σ(P) P = g P σ(Q) - Q σ(Q)` forces `Q = 0`. -/
theorem riccati_homogeneous (s : k[X] ≃+* k[X]) (hs : ∀ P, (s P).natDegree = P.natDegree)
    {g : k[X]} (hg : 0 < g.natDegree) (P Q : RatFunc k)
    (h : ratAut s P * P = algebraMap k[X] (RatFunc k) g * P * ratAut s Q - Q * ratAut s Q) :
    Q = 0 := by
  by_contra hQ
  have hsQ : ratAut s Q ≠ 0 := (map_ne_zero_iff _ (ratAut s).injective).2 hQ
  refine riccati s hs hg (P / Q) ?_
  have e : ratAut s (P / Q) * (P / Q) = (ratAut s P * P) / (ratAut s Q * Q) := by
    rw [map_div₀, div_mul_div_comm]
  rw [e, h, sub_div, mul_comm Q, div_self (mul_ne_zero hsQ hQ), mul_comm (ratAut s Q) Q,
    mul_div_mul_right _ _ hsQ, mul_div_assoc]

/-! ## The binding recurrence -/

open WithZero

variable [DecidableEq (RatFunc (FractionRing A))]

/-- The degree valuation on polynomials. -/
theorem infty_polynomial {P : k[X]} (h : P ≠ 0) :
    RatFunc.inftyValuation k (algebraMap k[X] (RatFunc k) P) = exp (P.natDegree : ℤ) :=
  (RatFunc.inftyValuation_apply k).trans (RatFunc.inftyValuation.polynomial k h)

/-- The automorphism `t ↦ p t` of `k[t]`. -/
noncomputable def scaleAut (p : kˣ) : k[X] ≃+* k[X] :=
  letI := p.invertible
  (algEquivCMulXAddC (p : k) 0).toRingEquiv

omit [IsDomain A] [DecidableEq (RatFunc (FractionRing A))] in
theorem scaleAut_apply (p : kˣ) (P : k[X]) : scaleAut p P = P.comp (C (p : k) * X) := by
  let _ := p.invertible
  change algEquivCMulXAddC (p : k) 0 P = _
  rw [algEquivCMulXAddC_apply, map_zero, add_zero, comp_eq_aeval]

omit [DecidableEq (RatFunc (FractionRing A))] in
theorem natDegree_scaleAut (p : kˣ) (P : k[X]) : (scaleAut p P).natDegree = P.natDegree := by
  rw [scaleAut_apply, natDegree_comp, natDegree_C_mul_X _ p.ne_zero, mul_one]

/-- The shift `m ↦ m + 1` on `k(t)`, `t² = q^m`, `p² = q`. -/
noncomputable def shift (p : kˣ) : RatFunc k →+* RatFunc k := (ratAut (scaleAut p)).toRingHom

omit [DecidableEq (RatFunc (FractionRing A))] in
theorem shift_X (p : kˣ) : shift p RatFunc.X = RatFunc.C (p : k) * RatFunc.X := by
  change ratAut (scaleAut p) RatFunc.X = _
  rw [← RatFunc.algebraMap_X, ratAut_algebraMap, scaleAut_apply, X_comp, map_mul,
    RatFunc.algebraMap_C]

theorem infty_shift (p : kˣ) (r : RatFunc k) :
    RatFunc.inftyValuation k (shift p r) = RatFunc.inftyValuation k r := by
  have hP : ∀ P : k[X], RatFunc.inftyValuation k (shift p (algebraMap k[X] (RatFunc k) P))
      = RatFunc.inftyValuation k (algebraMap k[X] (RatFunc k) P) := by
    intro P
    change RatFunc.inftyValuation k (ratAut (scaleAut p) _) = _
    rw [ratAut_algebraMap]
    rcases eq_or_ne P 0 with rfl | h
    · rw [map_zero]
    · rw [infty_polynomial h, infty_polynomial
        ((map_ne_zero_iff _ (scaleAut p).injective).2 h), natDegree_scaleAut]
  rw [← RatFunc.num_div_denom r, map_div₀, map_div₀, map_div₀, hP, hP]

/-- The balanced `q`-integer `[m+2]_q = (q^{m+2} - q^{-m-2}) / (q - q⁻¹)`, with `q = p²`, `q^m = t²`. -/
noncomputable def qIntShiftTwo (p : kˣ) : RatFunc k :=
  (RatFunc.C ((p : k) ^ 4) * RatFunc.X ^ 2 - (RatFunc.C ((p : k) ^ 4) * RatFunc.X ^ 2)⁻¹)
    / RatFunc.C ((p : k) ^ 2 - ((p : k) ^ 2)⁻¹)

/-- `Φ` on the binding module in the basis `e, Φ e`: `Φ(Φ e) = (Φ e + e) / [m+2]_q`. -/
noncomputable def bindingMat (p : kˣ) : Fin 2 → Fin 2 → RatFunc k :=
  ![![0, (qIntShiftTwo p)⁻¹], ![1, (qIntShiftTwo p)⁻¹]]

theorem infty_qIntShiftTwo {p : kˣ} (hp : (p : k) ^ 2 - ((p : k) ^ 2)⁻¹ ≠ 0) :
    RatFunc.inftyValuation k (qIntShiftTwo p) = exp 2 := by
  have h1 : RatFunc.inftyValuation k (RatFunc.C ((p : k) ^ 4) * RatFunc.X ^ 2) = exp 2 := by
    rw [map_mul, RatFunc.inftyValuation.C k (pow_ne_zero 4 p.ne_zero), one_mul, map_pow,
      RatFunc.inftyValuation.X, ← exp_nsmul]; rfl
  rw [qIntShiftTwo, map_div₀, RatFunc.inftyValuation.C k hp, div_one,
    Valuation.map_sub_eq_of_lt_left, h1]
  rw [map_inv₀, h1, ← exp_neg, exp_lt_exp]; decide

/-- **Every morphism from the Stokes recurrence to a rank-one twist of the tensor square of the
binding recurrence is zero.** -/
theorem binding_tensor_square {p : kˣ} (hp : (p : k) ^ 2 - ((p : k) ^ 2)⁻¹ ≠ 0) (χ : RatFunc k)
    {u : Fin 2 × Fin 2 → RatFunc k}
    (hu : ∀ a, shiftOp (shift p) χ (fun a b => bindingMat p a.1 b.1 * bindingMat p a.2 b.2)
        (shiftOp (shift p) χ (fun a b => bindingMat p a.1 b.1 * bindingMat p a.2 b.2) u) a
      = (2 - RatFunc.C ((p : k) ^ 2) * RatFunc.X ^ 2)
          * shiftOp (shift p) χ (fun a b => bindingMat p a.1 b.1 * bindingMat p a.2 b.2) u a
        - u a) : u = 0 := by
  have hc := infty_qIntShiftTwo hp
  set c := (qIntShiftTwo p)⁻¹ with hcdef
  have hvc : RatFunc.inftyValuation k c = exp (-2) := by rw [hcdef, map_inv₀, hc, ← exp_neg]
  have hc0 : c ≠ 0 := fun h => by rw [h, map_zero] at hvc; exact exp_ne_zero hvc.symm
  have hX : (RatFunc.X : RatFunc k) ≠ 0 := RatFunc.X_ne_zero
  have hpC : RatFunc.C (p : k) ≠ 0 := (_root_.map_ne_zero _).2 p.ne_zero
  set δ := c * RatFunc.X * (RatFunc.C (p : k) * RatFunc.X) with hδ
  have hδ0 : δ ≠ 0 := mul_ne_zero (mul_ne_zero hc0 hX) (mul_ne_zero hpC hX)
  have hvδ : RatFunc.inftyValuation k δ = 1 := by
    rw [hδ, map_mul, map_mul, map_mul, hvc, RatFunc.inftyValuation.X,
      RatFunc.inftyValuation.C k p.ne_zero, one_mul, ← exp_add, ← exp_add]; rfl
  have hvX : RatFunc.inftyValuation k (RatFunc.X : RatFunc k)⁻¹ ≤ 1 := by
    rw [map_inv₀, RatFunc.inftyValuation.X, ← exp_neg, ← exp_zero, exp_le_exp]; decide
  set V : Fin 2 → Fin 2 → RatFunc k := ![![0, δ], ![1, δ * RatFunc.X⁻¹]] with hVdef
  set W : Fin 2 → Fin 2 → RatFunc k := ![![-RatFunc.X⁻¹, 1], ![δ⁻¹, 0]] with hWdef
  have hV : ∀ i j, RatFunc.inftyValuation k (V i j) ≤ 1 := by
    intro i j
    fin_cases i <;> fin_cases j
    · change RatFunc.inftyValuation k 0 ≤ 1; rw [map_zero]; exact zero_le
    · exact hvδ.le
    · change RatFunc.inftyValuation k 1 ≤ 1; rw [map_one]
    · change RatFunc.inftyValuation k (δ * RatFunc.X⁻¹) ≤ 1
      rw [map_mul, hvδ, one_mul]; exact hvX
  have hW : ∀ i j, RatFunc.inftyValuation k (W i j) ≤ 1 := by
    intro i j
    fin_cases i <;> fin_cases j
    · change RatFunc.inftyValuation k (-RatFunc.X⁻¹) ≤ 1; rw [Valuation.map_neg]; exact hvX
    · change RatFunc.inftyValuation k 1 ≤ 1; rw [map_one]
    · change RatFunc.inftyValuation k δ⁻¹ ≤ 1; rw [map_inv₀, hvδ, inv_one]
    · change RatFunc.inftyValuation k 0 ≤ 1; rw [map_zero]; exact zero_le
  have hWV : ∀ i j, ∑ l, W i l * V l j = if i = j then 1 else 0 := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [hVdef, hWdef, Fin.sum_univ_two, hδ0, mul_comm]
  obtain ⟨h1, h2, h3⟩ := tensor_integral (RatFunc.inftyValuation k) hV hW hWV
  have hG1 : ∀ i j, bindingMat p i j * shift p ((![1, RatFunc.X] : Fin 2 → RatFunc k) j)
      = (![1, RatFunc.X] : Fin 2 → RatFunc k) i * (RatFunc.X⁻¹ * V i j) := by
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [bindingMat, hVdef, shift_X, hδ, ← hcdef, hX, mul_comm, mul_left_comm] <;> ring
  have hD : ∀ i, (![1, RatFunc.X] : Fin 2 → RatFunc k) i
      * (![1, RatFunc.X⁻¹] : Fin 2 → RatFunc k) i = 1 := by
    intro i; fin_cases i <;> simp [hX]
  have hgdeg : (2 - C ((p : k) ^ 2) * X ^ 2 : k[X]).natDegree = 2 := by
    have : (2 : k[X]) = C 2 := rfl
    rw [this, natDegree_sub_eq_right_of_natDegree_lt] <;>
      rw [natDegree_C_mul_X_pow _ _ (pow_ne_zero 2 p.ne_zero)]
    rw [natDegree_C]; exact Nat.zero_lt_two
  have hgmap : (2 - RatFunc.C ((p : k) ^ 2) * RatFunc.X ^ 2 : RatFunc k)
      = algebraMap k[X] (RatFunc k) (2 - C ((p : k) ^ 2) * X ^ 2) := by
    rw [map_sub, map_mul, map_pow (algebraMap k[X] (RatFunc k)), RatFunc.algebraMap_X,
      RatFunc.algebraMap_C, map_ofNat]
  refine eq_zero_of_gauge (RatFunc.inftyValuation k) (shift p)
    (fun _ h => (Valuation.zero_iff _).1 h) (infty_shift p) ?_ ?_
    (D := fun a => (![1, RatFunc.X] : Fin 2 → RatFunc k) a.1
      * (![1, RatFunc.X] : Fin 2 → RatFunc k) a.2)
    (D' := fun a => (![1, RatFunc.X⁻¹] : Fin 2 → RatFunc k) a.1
      * (![1, RatFunc.X⁻¹] : Fin 2 → RatFunc k) a.2)
    (l := χ * (RatFunc.X⁻¹ * RatFunc.X⁻¹)) h1 h2 h3 (fun a => by
      rw [mul_mul_mul_comm, hD, hD, one_mul])
    (fun a b => ?_) hu
  · rw [hgmap, infty_polynomial (ne_zero_of_natDegree_gt (n := 0)
      (by rw [hgdeg]; exact Nat.zero_lt_two)), hgdeg, ← exp_zero, exp_lt_exp]
    decide
  · rw [hgmap]
    exact riccati_homogeneous (scaleAut p) (natDegree_scaleAut p) (by rw [hgdeg]; exact Nat.zero_lt_two)
  · rw [map_mul]
    linear_combination (χ * bindingMat p a.1 b.1 * shift p ((![1, RatFunc.X] : Fin 2 → RatFunc k) b.1)) * hG1 a.2 b.2
      + (χ * ((![1, RatFunc.X] : Fin 2 → RatFunc k) a.2 * (RatFunc.X⁻¹ * V a.2 b.2))) * hG1 a.1 b.1

end Riccati

end QOU.MassTheory.BindingStokesNoMorphism

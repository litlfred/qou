/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import HeckeTemperleyLieb.AistonMorton.MurphyValue
import HeckeTemperleyLieb.FullTwistMurphy
import HeckeTemperleyLieb.SeminormalInequivalence
import Mathlib.Algebra.Polynomial.Laurent

/-!
# The full curl and the sum of the Murphy elements (Aiston-Morton, Theorems 5.5 and 5.7)

`K` is a commutative ring, `s`, `x`, `v` are units of `K`, and `H` is the Hecke algebra on `n + 1` strings.

* `aiston_morton_theorem_5_5`: the full curl `F` on `n + 1` strings acts on `e_λ` by
  `x^{(n+1)²} v^{-(n+1)} s^{n_λ}`, `n_λ = ∑ 2 (j - i)` over the cells `(i, j)` of `λ`. The full curl is the
  full twist of the framed generators `x g_i` with one curl `x v⁻¹` on every string.
* `aiston_morton_theorem_5_7`: the sum `M` of the Murphy elements is central, `M e_λ = m_λ e_λ` with
  `m_λ = ∑ s^{j-i} [j-i]`, and `m_λ` with the number of cells determines `λ` when the powers of `s²` are
  linearly independent over `ℤ`, as for the indeterminate of the Laurent polynomials
  (`linearIndependent_T`).

**Base ring (§7c).** Every commutative ring; no element `s - s⁻¹` is inverted. The source takes rational
functions of `s`, `x`, `v`.

## References

* A. K. Aiston, H. R. Morton, *Idempotents of Hecke algebras of type A* (1998), Theorems 5.5 and 5.7.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton

open QOU.BraidKnot QOU.Hecke.TwBasis Equiv Finset QOU.SchurWeyl

namespace RowStep

variable {H : Type*} [Ring H] {g : ℕ → H} {N : ℕ} {z : H}
variable (hz : ∀ k, Commute z (g k)) (hquad : ∀ k, k < N → g k * g k = z * g k + 1)
variable (hbraid : ∀ i, i + 1 < N → g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1))
variable (hfar : ∀ i j, i + 2 ≤ j → j < N → g i * g j = g j * g i)

include hz hquad in
theorem comm_pair (j : ℕ) (hj : j < N) :
    g j * (murphyAdd g j + murphyAdd g (j + 1)) = (murphyAdd g j + murphyAdd g (j + 1)) * g j := by
  have h1 := hquad j hj
  have h2 : Commute z (murphyAdd g j) := by
    clear h1 hj
    induction j with
    | zero => exact Commute.zero_right z
    | succ j ih => exact (((hz j).mul_right ih).mul_right (hz j)).add_right (hz j)
  rw [murphyAdd]
  set a := murphyAdd g j
  set b := g j
  calc b * (a + (b * a * b + b)) = b * a + (b * b) * a * b + b * b := by noncomm_ring
    _ = b * a + z * (b * a * b) + a * b + b * b := by rw [h1]; noncomm_ring
    _ = a * b + (b * a) * z * b + b * a + b * b := by
        rw [((hz j).mul_right h2).eq.symm]; noncomm_ring
    _ = a * b + b * a * (b * b) + b * b := by rw [h1]; noncomm_ring
    _ = (a + (b * a * b + b)) * b := by noncomm_ring

include hz hquad hbraid hfar in
theorem comm_high (j k : ℕ) (hk : j + 2 ≤ k) (hN : k ≤ N) :
    g j * murphyAdd g k = murphyAdd g k * g j := by
  induction k, hk using Nat.le_induction with
  | base =>
    have h1 := hbraid j (by omega)
    have h2 := hquad (j + 1) (by omega)
    have h3 := murphyAdd_comm hfar j (j + 1) le_rfl (by omega)
    rw [show murphyAdd g (j + 2)
      = g (j + 1) * (g j * murphyAdd g j * g j + g j) * g (j + 1) + g (j + 1) from rfl]
    have hz' := hz (j + 1)
    set a := g j
    set b := g (j + 1)
    set A := murphyAdd g j
    have e1 : a * (b * (a * A * a) * b) = b * (a * A * a) * b * a := by
      calc a * (b * (a * A * a) * b) = (a * b * a) * A * a * b := by noncomm_ring
        _ = b * a * (b * A) * a * b := by rw [h1]; noncomm_ring
        _ = b * a * A * (b * a * b) := by rw [← h3]; noncomm_ring
        _ = _ := by rw [← h1]; noncomm_ring
    have e2 : a * (b * a * b) + a * b = b * a * b * a + b * a := by
      calc a * (b * a * b) + a * b = (a * b * a) * b + a * b := by noncomm_ring
        _ = b * a * (b * b) + a * b := by rw [h1]; noncomm_ring
        _ = b * a * (z * b) + b * a + a * b := by rw [h2]; noncomm_ring
        _ = z * b * (a * b) + b * a + a * b := by
            have h4 : Commute z (b * a) := hz'.mul_right (hz j)
            rw [← mul_assoc (b * a), ← h4.eq]; noncomm_ring
        _ = (b * b) * (a * b) + b * a := by rw [h2]; noncomm_ring
        _ = b * (b * a * b) + b * a := by noncomm_ring
        _ = b * (a * b * a) + b * a := by rw [h1]
        _ = _ := by noncomm_ring
    calc a * (b * (a * A * a + a) * b + b)
        = a * (b * (a * A * a) * b) + (a * (b * a * b) + a * b) := by noncomm_ring
      _ = _ := by rw [e1, e2]; noncomm_ring
  | succ k hk ih =>
    have h1 := hfar j k hk (by omega)
    have h2 := ih (by omega)
    rw [murphyAdd]
    calc g j * (g k * murphyAdd g k * g k + g k)
        = (g j * g k) * murphyAdd g k * g k + g j * g k := by noncomm_ring
      _ = g k * (g j * murphyAdd g k) * g k + g k * g j := by rw [h1]; noncomm_ring
      _ = g k * murphyAdd g k * (g j * g k) + g k * g j := by rw [h2]; noncomm_ring
      _ = _ := by rw [h1]; noncomm_ring

include hz hquad hbraid hfar in
/-- The sum of the Murphy elements commutes with the generators. -/
theorem comm_sum (j : ℕ) (hj : j < N) :
    g j * ∑ k ∈ range (N + 1), murphyAdd g k = (∑ k ∈ range (N + 1), murphyAdd g k) * g j := by
  obtain ⟨m, rfl⟩ : ∃ m, N = j + 1 + m := ⟨N - (j + 1), by omega⟩
  have h1 : ∑ k ∈ range (j + 1 + m + 1), murphyAdd g k = ∑ k ∈ range j, murphyAdd g k
      + (murphyAdd g j + murphyAdd g (j + 1)) + ∑ k ∈ range m, murphyAdd g (j + 2 + k) := by
    rw [show j + 1 + m + 1 = j + 2 + m by ring, sum_range_add, sum_range_succ, sum_range_succ, add_assoc
      (∑ k ∈ range j, murphyAdd g k)]
  rw [h1, mul_add, mul_add, add_mul, add_mul, comm_pair hz hquad j hj, Finset.mul_sum, Finset.mul_sum,
    Finset.sum_mul, Finset.sum_mul]
  congr 1
  · congr 1
    exact sum_congr rfl fun k hk =>
      (murphyAdd_comm hfar k j (by have := mem_range.mp hk; omega) hj).symm
  · exact sum_congr rfl fun k hk =>
      comm_high hz hquad hbraid hfar j (j + 2 + k) (by omega) (by have := mem_range.mp hk; omega)

include hquad in
/-- The multiplicative Murphy element is `1 + z` times the additive one. -/
theorem murphy_eq (hz : ∀ k, Commute z (g k)) (k : ℕ) (hk : k ≤ N) :
    BraidMonoidTwist.murphy g k = 1 + z * murphyAdd g k := by
  induction k with
  | zero => rw [BraidMonoidTwist.murphy, murphyAdd, mul_zero, add_zero]
  | succ k ih =>
    rw [BraidMonoidTwist.murphy, ih (by omega), murphyAdd]
    have h1 := hquad k (by omega)
    calc g k * (1 + z * murphyAdd g k) * g k = g k * g k + (g k * z) * murphyAdd g k * g k := by
          noncomm_ring
      _ = _ := by rw [h1, ← (hz k).eq]; noncomm_ring

end RowStep

variable {K : Type*} [CommRing K] {n : ℕ} {lam mu : YoungDiagram} (s : Kˣ)

/-- The parameter `z = s - s⁻¹` in the Hecke algebra. -/
noncomputable def zH (n : ℕ) : QOU.Hecke.IwahoriHecke K (qs s) n :=
  algebraMap K _ ((s : K) - ((s⁻¹ : Kˣ) : K))

theorem zH_comm (a : QOU.Hecke.IwahoriHecke K (qs s) n) : Commute (zH s n) a := Algebra.commutes _ _

theorem br_quad' (i : ℕ) (hi : i < n) : br s n i * br s n i = zH s n * br s n i + 1 := by
  rw [br_quad s i hi, zH, Algebra.smul_def]

/-- The sum of a function of the content over the cells. -/
theorem sum_contentF {A : Type*} [AddCommMonoid A] (h : Specht.nOf lam = n + 1) (φ : ℤ → A) :
    ∑ x : Fin (n + 1), φ (contentF h x) = ∑ c ∈ lam.cells, φ ((c.2 : ℤ) - c.1) := by
  rw [← Finset.sum_coe_sort lam.cells]
  exact Fintype.sum_equiv (cellAt h) _ _ fun x => rfl

theorem prod_contentF {A : Type*} [CommMonoid A] (h : Specht.nOf lam = n + 1) (φ : ℤ → A) :
    ∏ x : Fin (n + 1), φ (contentF h x) = ∏ c ∈ lam.cells, φ ((c.2 : ℤ) - c.1) := by
  rw [← Finset.prod_coe_sort lam.cells]
  exact Fintype.prod_equiv (cellAt h) _ _ fun x => rfl

/-! ## The sum of the Murphy elements -/

/-- The sum `M` of the Murphy elements. -/
def murphySumH (n : ℕ) : QOU.Hecke.IwahoriHecke K (qs s) n :=
  ∑ k ∈ range (n + 1), RowStep.murphyAdd (br s n) k

/-- An element that commutes with the generators commutes with every `T_w`, and so is central. -/
theorem central_of_gen {a : QOU.Hecke.IwahoriHecke K (qs s) n}
    (ha : ∀ i, i < n → br s n i * a = a * br s n i) (b : QOU.Hecke.IwahoriHecke K (qs s) n) :
    a * b = b * a := by
  have hσ : ∀ i, QOU.Hecke.IwahoriHecke.σ K (qs s) n i * a = a * QOU.Hecke.IwahoriHecke.σ K (qs s) n i :=
    fun i => by
      have h1 := gen_eq s (n := n) i
      rw [gen_of_lt K _ i.isLt] at h1
      have h2 : QOU.Hecke.IwahoriHecke.σ K (qs s) n i = (s : K) • br s n i := h1
      rw [h2, smul_mul_assoc, mul_smul_comm, ha i i.isLt]
  have hT : ∀ w : Perm (Fin (n + 1)), a * Tw K (qs s) n w = Tw K (qs s) n w * a := fun w => by
    have hf : ∀ (ω : List (Fin n)) (c : QOU.Hecke.IwahoriHecke K (qs s) n), a * c = c * a →
        a * ω.foldl (fun c i => QOU.Hecke.IwahoriHecke.σ K (qs s) n i * c) c
          = ω.foldl (fun c i => QOU.Hecke.IwahoriHecke.σ K (qs s) n i * c) c * a := fun ω => by
      induction ω with
      | nil => exact fun c hc => hc
      | cons i ω ih =>
        intro c hc
        refine ih _ ?_
        rw [← mul_assoc, ← hσ, mul_assoc, hc, mul_assoc]
    exact hf _ 1 (by rw [mul_one, one_mul])
  induction b using sandwich_induction with
  | h0 => rw [mul_zero, zero_mul]
  | hadd b c hb hc => rw [mul_add, add_mul, hb, hc]
  | hsmul c b hb => rw [mul_smul_comm, smul_mul_assoc, hb]
  | hT w => exact hT w

theorem murphySumH_central (a : QOU.Hecke.IwahoriHecke K (qs s) n) :
    murphySumH s n * a = a * murphySumH s n :=
  central_of_gen s (fun i hi => RowStep.comm_sum (fun _ => zH_comm s _) (br_quad' s) (br_braid s)
    (br_far s) i hi) a

/-- `m_λ = ∑ s^{j-i} [j-i]` over the cells `(i, j)`. -/
def mLam (lam : YoungDiagram) : K := ∑ c ∈ lam.cells, contentVal s ((c.2 : ℤ) - c.1)

theorem central_mul_eLam (h : Specht.nOf lam = n + 1) {F : QOU.Hecke.IwahoriHecke K (qs s) n}
    (hF : ∀ a, F * a = a * F) {f : K}
    (hf : rowSum K (qs s) h * F - f • rowSum K (qs s) h ∈ annCol s h) :
    F * eLam K (qs s) h = f • eLam K (qs s) h := by
  have h1 := hf (Tw K (qs s) n (piLam h))
  rw [sub_mul, sub_mul, smul_mul_assoc, smul_mul_assoc, sub_eq_zero] at h1
  calc F * eLam K (qs s) h = rowSum K (qs s) h * F * Tw K (qs s) n (piLam h) * colSum K (qs s) h
      * Ring.inverse (Tw K (qs s) n (piLam h)) := by
        rw [eLam, ← mul_assoc, ← mul_assoc, ← mul_assoc, hF]
    _ = _ := by rw [h1, smul_mul_assoc, eLam]

theorem murphySumH_mul_eLam (h : Specht.nOf lam = n + 1) :
    murphySumH s n * eLam K (qs s) h = mLam s lam • eLam K (qs s) h := by
  refine central_mul_eLam s h (murphySumH_central s) ?_
  rw [murphySumH, mLam, ← sum_contentF h (contentVal s), Finset.sum_smul, Finset.mul_sum,
    ← Fin.sum_univ_eq_sum_range (fun k => rowSum K (qs s) h * RowStep.murphyAdd (br s n) k),
    ← Finset.sum_sub_distrib]
  exact Submodule.sum_mem _ fun x _ => rowSum_murphy_mem s h x

/-- `m_λ` and the number of cells determine `λ`. -/
theorem eq_of_mLam (hs : LinearIndependent ℤ fun k : ℤ => ((s ^ (2 * k) : Kˣ) : K))
    (h : lam.cells.card = mu.cells.card) (hm : mLam s lam = mLam s mu) : lam = mu := by
  have h1 : ∀ nu : YoungDiagram, ((s : K) - ((s⁻¹ : Kˣ) : K)) * mLam s nu + (nu.cells.card : K)
      = ∑ c ∈ nu.cells, ((s ^ (2 * ((c.2 : ℤ) - c.1)) : Kˣ) : K) := fun nu => by
    rw [mLam, Finset.mul_sum, sum_congr rfl fun c _ => sub_mul_contentVal s _, sum_sub_distrib,
      sum_const, nsmul_one, sub_add_cancel]
  have h2 : ∑ c ∈ lam.cells, ((s ^ (2 * ((c.2 : ℤ) - c.1)) : Kˣ) : K)
      = ∑ c ∈ mu.cells, ((s ^ (2 * ((c.2 : ℤ) - c.1)) : Kˣ) : K) := by
    rw [← h1, ← h1, hm, h]
  set F : YoungDiagram → (ℤ →₀ ℤ) := fun nu => ∑ c ∈ nu.cells, Finsupp.single ((c.2 : ℤ) - c.1) 1 with hF
  have h3 : ∀ nu, Finsupp.linearCombination ℤ (fun k : ℤ => ((s ^ (2 * k) : Kˣ) : K)) (F nu)
      = ∑ c ∈ nu.cells, ((s ^ (2 * ((c.2 : ℤ) - c.1)) : Kˣ) : K) := fun nu => by
    rw [hF, map_sum]
    exact sum_congr rfl fun c _ => by rw [Finsupp.linearCombination_single, one_smul]
  have h4 : F lam = F mu := hs (by rw [h3, h3, h2])
  refine youngDiagram_eq_of_contentCount_eq fun d => ?_
  have h5 := DFunLike.congr_fun h4 d
  simp only [hF, Finsupp.finset_sum_apply, Finsupp.single_apply, Finset.sum_boole, Nat.cast_inj] at h5
  exact h5

/-- The indeterminate of the Laurent polynomials over `ℤ` satisfies the hypothesis of `eq_of_mLam`. -/
theorem linearIndependent_T (t : (LaurentPolynomial ℤ)ˣ) (ht : (t : LaurentPolynomial ℤ) = LaurentPolynomial.T 1) :
    LinearIndependent ℤ fun k : ℤ => ((t ^ (2 * k) : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) := by
  have h1 : ∀ k : ℤ, ((t ^ k : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = LaurentPolynomial.T k := by
    intro k
    induction k using Int.induction_on with
    | zero => simp
    | succ k ih => rw [zpow_add_one, Units.val_mul, ih, ht, LaurentPolynomial.T_add]
    | pred k ih =>
      refine t.isUnit.mul_right_cancel ?_
      rw [← Units.val_mul, ← zpow_add_one, sub_add_cancel, ih, ht, ← LaurentPolynomial.T_add,
        sub_add_cancel]
  have h2 : LinearIndependent ℤ (Finsupp.basisSingleOne (R := ℤ) (ι := ℤ)) :=
    (Finsupp.basisSingleOne (R := ℤ) (ι := ℤ)).linearIndependent
  have h3 := h2.comp (fun k : ℤ => 2 * k) fun a b hab => by simpa using hab
  simp only [h1]
  have h4 := h3.map' (AddMonoidAlgebra.coeffLinearEquiv (R := ℤ) (S := ℤ) (M := ℤ)).symm.toLinearMap
    (LinearEquiv.ker _)
  refine (show ((AddMonoidAlgebra.coeffLinearEquiv (R := ℤ) (S := ℤ) (M := ℤ)).symm.toLinearMap ∘
      (⇑Finsupp.basisSingleOne ∘ fun k : ℤ => 2 * k)) = fun k : ℤ => LaurentPolynomial.T (2 * k) from ?_) ▸ h4
  funext k
  rfl

/-- **Aiston-Morton, Theorem 5.7.** The sum `M` of the Murphy elements is central in the Hecke algebra on
`n + 1` strings, and `M e_λ = m_λ e_λ` with `m_λ = ∑ s^{j-i} [j-i]`, where
`(s - s⁻¹) m_λ = ∑ (s^{2 (j-i)} - 1)`. If the powers of `s²` are linearly independent over `ℤ`, then `λ` is
determined by `m_λ` among the Young diagrams with the same number of cells.

Cited result: hecidem#theorem:5.7 -/
theorem aiston_morton_theorem_5_7 :
    (∀ a : QOU.Hecke.IwahoriHecke K (qs s) n, murphySumH s n * a = a * murphySumH s n) ∧
      (∀ h : Specht.nOf lam = n + 1, murphySumH s n * eLam K (qs s) h = mLam s lam • eLam K (qs s) h) ∧
      ((s : K) - ((s⁻¹ : Kˣ) : K)) * mLam s lam
        = ∑ c ∈ lam.cells, (((s ^ (2 * ((c.2 : ℤ) - c.1)) : Kˣ) : K) - 1) ∧
      (LinearIndependent ℤ (fun k : ℤ => ((s ^ (2 * k) : Kˣ) : K)) →
        lam.cells.card = mu.cells.card → mLam s lam = mLam s mu → lam = mu) :=
  ⟨murphySumH_central s, murphySumH_mul_eLam s, by
    rw [mLam, Finset.mul_sum]; exact sum_congr rfl fun c _ => sub_mul_contentVal s _,
    fun hs h hm => eq_of_mLam s hs h hm⟩

/-! ## The full curl -/

variable (x v : Kˣ)

/-- The framed generator `x g_i`. -/
def frBr (n i : ℕ) : QOU.Hecke.IwahoriHecke K (qs s) n := (x : K) • br s n i

/-- The skein relation `x⁻¹ σ - x σ⁻¹ = s - s⁻¹`, multiplied by `σ`. -/
theorem frBr_skein (i : ℕ) (hi : i < n) : ((x⁻¹ : Kˣ) : K) • (frBr s x n i * frBr s x n i)
    = ((s : K) - ((s⁻¹ : Kˣ) : K)) • frBr s x n i + (x : K) • 1 := by
  have hx : (x : K) * ((x⁻¹ : Kˣ) : K) = 1 := x.mul_inv
  rw [frBr, smul_mul_smul_comm, br_quad s i hi, smul_smul,
    show ((x⁻¹ : Kˣ) : K) * ((x : K) * x) = x by linear_combination (x : K) * hx, smul_add, smul_smul, smul_smul,
    mul_comm (x : K)]

/-- The full curl on `n + 1` strings: the full twist of the framed generators, with the curl `x v⁻¹` on
every string. -/
def fullCurl (n : ℕ) : QOU.Hecke.IwahoriHecke K (qs s) n :=
  (((x * v⁻¹) ^ (n + 1) : Kˣ) : K) • (BraidMonoidTwist.halfTwist (frBr s x n) (n + 1)
    * BraidMonoidTwist.halfTwist (frBr s x n) (n + 1))

theorem br_far' (i j : ℕ) (hij : j + 2 ≤ i) (hi : i < n) : br s n i * br s n j = br s n j * br s n i :=
  (br_far s j i hij hi).symm

theorem halfTwist_sq (g : ℕ → QOU.Hecke.IwahoriHecke K (qs s) n)
    (hbraid : ∀ i, i + 1 < n → g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1))
    (hfar : ∀ i j, j + 2 ≤ i → i < n → g i * g j = g j * g i) :
    BraidMonoidTwist.halfTwist g (n + 1) * BraidMonoidTwist.halfTwist g (n + 1)
      = BraidMonoidTwist.murphyProd g (n + 1) :=
  BraidMonoidTwist.halfTwist_sq_eq_murphy hbraid hfar (n + 1) le_rfl

theorem murphy_frBr (k : ℕ) : BraidMonoidTwist.murphy (frBr s x n) k
    = (x : K) ^ (2 * k) • BraidMonoidTwist.murphy (br s n) k := by
  induction k with
  | zero => rw [BraidMonoidTwist.murphy, BraidMonoidTwist.murphy, mul_zero, pow_zero, one_smul]
  | succ k ih =>
    rw [BraidMonoidTwist.murphy, ih, BraidMonoidTwist.murphy, frBr, smul_mul_smul_comm, smul_mul_smul_comm]
    congr 1; ring

theorem murphyProd_frBr (k : ℕ) : BraidMonoidTwist.murphyProd (frBr s x n) (k + 1)
    = (x : K) ^ (k * (k + 1)) • BraidMonoidTwist.murphyProd (br s n) (k + 1) := by
  induction k with
  | zero =>
    simp [BraidMonoidTwist.murphyProd, BraidMonoidTwist.murphy]
  | succ k ih =>
    rw [BraidMonoidTwist.murphyProd, ih, murphy_frBr, BraidMonoidTwist.murphyProd, smul_mul_smul_comm]
    congr 1; ring

theorem fullCurl_eq : fullCurl s x v n
    = (((x ^ (n + 1) ^ 2 * v⁻¹ ^ (n + 1) : Kˣ)) : K) • BraidMonoidTwist.murphyProd (br s n) (n + 1) := by
  rw [fullCurl, halfTwist_sq s _ (fun i hi => ?_) fun i j hij hj => ?_, murphyProd_frBr, smul_smul]
  · congr 1
    rw [← Units.val_pow_eq_pow_val, ← Units.val_mul]
    congr 1
    rw [mul_pow]
    have : (n + 1) ^ 2 = n + 1 + n * (n + 1) := by ring
    rw [this, pow_add x (n + 1) (n * (n + 1)), mul_right_comm]
  · simp only [frBr, smul_mul_smul_comm]; rw [br_braid s i hi]
  · simp only [frBr, smul_mul_smul_comm]; rw [br_far' s i j hij hj]

theorem rowSum_murphyProd_mem (h : Specht.nOf lam = n + 1) (k : ℕ) (hk : k ≤ n + 1) :
    rowSum K (qs s) h * BraidMonoidTwist.murphyProd (br s n) k
      - ((∏ i : Fin k, s ^ (2 * contentF h (Fin.castLE hk i)) : Kˣ) : K) • rowSum K (qs s) h
        ∈ annCol s h := by
  induction k with
  | zero =>
    simp only [BraidMonoidTwist.murphyProd, univ_eq_empty, prod_empty, Units.val_one, one_smul, mul_one, sub_self]
    exact (annCol s h).zero_mem
  | succ k ih =>
    have h1 := ih (by omega)
    set P := BraidMonoidTwist.murphyProd (br s n) k
    set X := rowSum K (qs s) h
    set y : Fin (n + 1) := ⟨k, by omega⟩ with hy
    rw [BraidMonoidTwist.murphyProd, RowStep.murphy_eq (br_quad' s) (fun k => zH_comm s _) k (by omega),
      Fin.prod_univ_castSucc]
    have h2 := rowSum_murphy_mem s h y
    have e1 : (Fin.castLE hk (Fin.last k)) = y := rfl
    have e2 : ∀ i : Fin k, Fin.castLE hk i.castSucc = Fin.castLE (by omega) i := fun i => rfl
    simp only [e1, e2]
    set a := ((∏ i : Fin k, s ^ (2 * contentF h (Fin.castLE (by omega : k ≤ n + 1) i)) : Kˣ) : K)
    rw [Units.val_mul]
    have h3 := sub_mul_contentVal s (contentF h y)
    have h4 : X * (P * (1 + zH s n * RowStep.murphyAdd (br s n) k))
        - (a * ((s ^ (2 * contentF h y) : Kˣ) : K)) • X
        = (X * P - a • X) * (1 + zH s n * RowStep.murphyAdd (br s n) k)
          + (a * ((s : K) - ((s⁻¹ : Kˣ) : K)))
            • (X * RowStep.murphyAdd (br s n) y - contentVal s (contentF h y) • X) := by
      have h5 : ((s ^ (2 * contentF h y) : Kˣ) : K)
          = ((s : K) - ((s⁻¹ : Kˣ) : K)) * contentVal s (contentF h y) + 1 := by rw [h3]; ring
      have h6 : zH s n * RowStep.murphyAdd (br s n) k
          = ((s : K) - ((s⁻¹ : Kˣ) : K)) • RowStep.murphyAdd (br s n) k := (Algebra.smul_def _ _).symm
      have h7 : (y : ℕ) = k := rfl
      rw [h5, h6, h7]
      simp only [mul_add, sub_mul, mul_one, mul_smul_comm, smul_mul_assoc, smul_smul, mul_assoc, smul_sub]
      module
    rw [h4]
    exact (annCol s h).add_mem (annCol_mul s h h1 _) ((annCol s h).smul_mem _ h2)

/-- `n_λ = ∑ 2 (j - i)` over the cells `(i, j)`. -/
def nLam (lam : YoungDiagram) : ℤ := ∑ c ∈ lam.cells, 2 * ((c.2 : ℤ) - c.1)

/-- An element that commutes with `g_j`, `j < k`, commutes with the Murphy element `L_k`. -/
theorem comm_murphy_of_gen {H : Type*} [Ring H] {g : ℕ → H} {a : H} {k : ℕ}
    (ha : ∀ j, j < k → g j * a = a * g j) :
    BraidMonoidTwist.murphy g k * a = a * BraidMonoidTwist.murphy g k := by
  induction k with
  | zero => rw [BraidMonoidTwist.murphy, one_mul, mul_one]
  | succ k ih =>
    have h1 := ih fun j hj => ha j (by omega)
    have h2 := ha k (by omega)
    rw [BraidMonoidTwist.murphy, mul_assoc, h2, ← mul_assoc, mul_assoc (g k), h1, ← mul_assoc, h2]
    simp only [mul_assoc]

theorem murphyProd_central (a : QOU.Hecke.IwahoriHecke K (qs s) n) :
    BraidMonoidTwist.murphyProd (br s n) (n + 1) * a = a * BraidMonoidTwist.murphyProd (br s n) (n + 1) := by
  refine central_of_gen s (fun i hi => ?_) a
  -- the product commutes with the generators, factor by factor or in pairs
  have hlow : ∀ k j, k + 1 ≤ j → j < n → br s n j * BraidMonoidTwist.murphyProd (br s n) (k + 1)
      = BraidMonoidTwist.murphyProd (br s n) (k + 1) * br s n j := fun k => by
    induction k with
    | zero =>
      intro j _ _
      simp [BraidMonoidTwist.murphyProd, BraidMonoidTwist.murphy]
    | succ k ih =>
      intro j hj hjn
      rw [BraidMonoidTwist.murphyProd, ← mul_assoc, ih j (by omega) hjn, mul_assoc,
        BraidMonoidTwist.murphy_comm_up (br_far' s) (k + 1) j hj hjn, mul_assoc]
  have hup : ∀ k, i + 2 ≤ k → k ≤ n + 1 → br s n i * BraidMonoidTwist.murphyProd (br s n) k
      = BraidMonoidTwist.murphyProd (br s n) k * br s n i := fun k hk => by
    induction k, hk using Nat.le_induction with
    | base =>
      intro _
      have h1 : br s n i * (BraidMonoidTwist.murphy (br s n) i * BraidMonoidTwist.murphy (br s n) (i + 1))
          = BraidMonoidTwist.murphy (br s n) i * BraidMonoidTwist.murphy (br s n) (i + 1) * br s n i := by
        have h3 : BraidMonoidTwist.murphy (br s n) i * BraidMonoidTwist.murphy (br s n) (i + 1)
            = BraidMonoidTwist.murphy (br s n) (i + 1) * BraidMonoidTwist.murphy (br s n) i :=
          comm_murphy_of_gen (fun j hj =>
            (BraidMonoidTwist.murphy_comm_down (br_braid s) (br_far' s) (i + 1) j (by omega) (by omega)))
        calc br s n i * (BraidMonoidTwist.murphy (br s n) i * BraidMonoidTwist.murphy (br s n) (i + 1))
            = BraidMonoidTwist.murphy (br s n) (i + 1) * BraidMonoidTwist.murphy (br s n) i * br s n i := by
              rw [BraidMonoidTwist.murphy]; simp only [mul_assoc]
          _ = _ := by rw [h3]
      have h2 : br s n i * BraidMonoidTwist.murphyProd (br s n) i
          = BraidMonoidTwist.murphyProd (br s n) i * br s n i := by
        rcases i with _ | i
        · simp [BraidMonoidTwist.murphyProd]
        · exact hlow i (i + 1) le_rfl hi
      calc br s n i * (BraidMonoidTwist.murphyProd (br s n) i * BraidMonoidTwist.murphy (br s n) i
            * BraidMonoidTwist.murphy (br s n) (i + 1))
          = (br s n i * BraidMonoidTwist.murphyProd (br s n) i) * (BraidMonoidTwist.murphy (br s n) i
            * BraidMonoidTwist.murphy (br s n) (i + 1)) := by simp only [mul_assoc]
        _ = BraidMonoidTwist.murphyProd (br s n) i * (br s n i * (BraidMonoidTwist.murphy (br s n) i
            * BraidMonoidTwist.murphy (br s n) (i + 1))) := by rw [h2, mul_assoc]
        _ = _ := by rw [h1]; simp only [BraidMonoidTwist.murphyProd, mul_assoc]
    | succ k hk ih =>
      intro hkn
      rw [BraidMonoidTwist.murphyProd, ← mul_assoc, ih (by omega), mul_assoc,
        BraidMonoidTwist.murphy_comm_down (br_braid s) (br_far' s) k i hk (by omega), mul_assoc]
  exact hup (n + 1) (by omega) le_rfl

/-- **Aiston-Morton, Theorem 5.5.** The full curl acts on `e_λ` by the framing factor
`f_λ = x^{|λ|²} v^{-|λ|} s^{n_λ}`.

Cited result: hecidem#theorem:5.5 -/
theorem aiston_morton_theorem_5_5 (h : Specht.nOf lam = n + 1) :
    fullCurl s x v n * eLam K (qs s) h
      = ((x ^ (n + 1) ^ 2 * v⁻¹ ^ (n + 1) * s ^ nLam lam : Kˣ) : K) • eLam K (qs s) h := by
  have h1 := rowSum_murphyProd_mem s h (n + 1) le_rfl
  have h2 : (∏ i : Fin (n + 1), s ^ (2 * contentF h (Fin.castLE le_rfl i)) : Kˣ) = s ^ nLam lam := by
    refine (prod_contentF h fun c => s ^ (2 * c)).trans ?_
    rw [nLam]
    induction lam.cells using Finset.cons_induction with
    | empty => rw [prod_empty, sum_empty, zpow_zero]
    | cons c S hc ih => rw [prod_cons, sum_cons, zpow_add, ih]
  rw [h2] at h1
  rw [fullCurl_eq, smul_mul_assoc, central_mul_eLam s h (murphyProd_central s) h1, smul_smul,
    ← Units.val_mul]

end QOU.BraidKnot.AistonMorton

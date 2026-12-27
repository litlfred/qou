import UGB.UnitalGroebner.Definitions
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Tactic.Abel

/-!
# Proposition 7 (`prop:s-polynomial-decomposition`)

Over any commutative ring `R` with unity and any `R`-algebra `A` free as an `R`-module on a
monomial basis `b : Module.Basis ι R A` equipped with a monomial ordering
(`UGB.UnitalGroebner.Defs.IsMonomialOrdering b`), let `f_0, …, f_n ∈ A` share leading monomial
`LM b (f_i) = α` and have unit leading coefficients `a_i = LC b (f_i) ∈ Rˣ`. Define the
`S`-polynomials

  `S_{i, j} := a_i⁻¹ • f_i - a_j⁻¹ • f_j`.

1. **Leading-coefficient cancellation (`lead_coeff_sum_eq_zero`)**: if the linear combination
   `f := ∑_{i=0}^n c_i • f_i` satisfies `LM b f < α`, then its `α`-coordinate vanishes, yielding
   the settled editorial-note-(b) cancellation identity `∑_{i=0}^n c_i * a_i = 0`.
2. **Abel summation by parts (`s_polynomial_abel_telescope`)**: in any `R`-module,
   `∑_{i=0}^n c_i • f_i = ∑_{k=0}^{n-1} (∑_{j ≤ k} c_j a_j) • S_{k, k+1} + (∑_{i=0}^n c_i a_i) • (a_n⁻¹ • f_n)`.
3. **Proposition 7 (`s_polynomial_decomposition`)**: combining (1) and (2) gives the exact
   `S`-polynomial decomposition `∑_{i=0}^n c_i • f_i = ∑_{k=0}^{n-1} (∑_{j ≤ k} c_j a_j) • S_{k, k+1}`.

-- Ref: [leitnerpawloski2004] F. Leitner, R. Pawloski, arXiv:math/0409565v2, §2, Proposition 7.
-/

set_option autoImplicit false

namespace UGB.UnitalGroebner.Prop7

open scoped BigOperators
open UGB.UnitalGroebner.Defs

/-- The `S`-polynomial `a_i⁻¹ f_i - a_j⁻¹ f_j` of two elements sharing a leading monomial with
unit leading coefficients `a_i, a_j ∈ Rˣ`. -/
def sPoly {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] {m : ℕ}
    (a : Fin m → Rˣ) (f : Fin m → A) (i j : Fin m) : A :=
  (↑(a i)⁻¹ : R) • f i - (↑(a j)⁻¹ : R) • f j

/-- Partial sum `∑_{j ≤ k} c_j a_j` of the weighted leading coefficients. -/
def partialLeadSum {R : Type*} [CommRing R] {n : ℕ}
    (c : Fin (n + 1) → R) (a : Fin (n + 1) → Rˣ) (k : Fin n) : R :=
  ∑ j : Fin (n + 1), if j.val ≤ k.val then c j * (a j : R) else 0

/-- **Summation-by-parts identity** underlying Proposition 7, before imposing `∑ c_i a_i = 0`. -/
theorem s_polynomial_abel_telescope {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] :
    ∀ (n : ℕ) (c : Fin (n + 1) → R) (a : Fin (n + 1) → Rˣ) (f : Fin (n + 1) → A),
      ∑ i : Fin (n + 1), c i • f i =
        (∑ k : Fin n,
          partialLeadSum c a k • sPoly a f k.castSucc k.succ) +
        (∑ i : Fin (n + 1), c i * (a i : R)) •
          ((↑(a (Fin.last n))⁻¹ : R) • f (Fin.last n)) := by
  intro n
  induction n with
  | zero =>
    intro c a f
    simp only [Fin.sum_univ_castSucc, Fin.sum_univ_zero, zero_add, smul_smul]
    rw [mul_assoc, (a (Fin.last 0)).mul_inv, mul_one]
  | succ n ih =>
    intro c a f
    rw [Fin.sum_univ_castSucc (f := fun i : Fin (n + 2) => c i • f i)]
    have hih := ih (fun i => c i.castSucc) (fun i => a i.castSucc) (fun i => f i.castSucc)
    rw [hih]
    rw [Fin.sum_univ_castSucc (f := fun k : Fin (n + 1) =>
      partialLeadSum c a k • sPoly a f k.castSucc k.succ)]
    have hpart_cast : ∀ k : Fin n,
        partialLeadSum (fun i : Fin (n + 1) => c i.castSucc)
          (fun i : Fin (n + 1) => a i.castSucc) k =
        partialLeadSum c a k.castSucc := by
      intro k
      unfold partialLeadSum
      rw [Fin.sum_univ_castSucc (n := n + 1)]
      have hlast : ¬ ((Fin.last (n + 1)).val ≤ k.castSucc.val) := by
        simp only [Fin.val_last, Fin.coe_castSucc]
        omega
      rw [if_neg hlast, add_zero]
      rfl
    have hspoly_cast : ∀ k : Fin n,
        sPoly (fun i : Fin (n + 1) => a i.castSucc)
          (fun i : Fin (n + 1) => f i.castSucc) k.castSucc k.succ =
        sPoly a f k.castSucc.castSucc k.castSucc.succ := by
      intro k
      rfl
    have hsum_eq :
        ∑ k : Fin n,
          partialLeadSum (fun i => c i.castSucc) (fun i => a i.castSucc) k •
            sPoly (fun i => a i.castSucc) (fun i => f i.castSucc) k.castSucc k.succ =
        ∑ k : Fin n,
          partialLeadSum c a k.castSucc • sPoly a f k.castSucc.castSucc k.castSucc.succ := by
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [hpart_cast k, hspoly_cast k]
    rw [hsum_eq]
    have hpart_last :
        partialLeadSum c a (Fin.last n) =
        ∑ i : Fin (n + 1), c i.castSucc * (a i.castSucc : R) := by
      unfold partialLeadSum
      rw [Fin.sum_univ_castSucc (n := n + 1)]
      have hlast : ¬ ((Fin.last (n + 1)).val ≤ (Fin.last n).val) := by
        simp only [Fin.val_last]
        omega
      rw [if_neg hlast, add_zero]
      refine Finset.sum_congr rfl fun j _ => ?_
      have hj : j.castSucc.val ≤ (Fin.last n).val := by
        simp only [Fin.coe_castSucc, Fin.val_last]
        omega
      rw [if_pos hj]
    rw [hpart_last]
    rw [Fin.sum_univ_castSucc (f := fun i : Fin (n + 2) => c i * (a i : R))]
    have hsucc : (Fin.last n).succ = Fin.last (n + 1) := by
      ext
      simp
    rw [hsucc]
    unfold sPoly
    simp only [smul_sub, smul_smul, add_mul, mul_assoc]
    rw [(a (Fin.last (n + 1))).mul_inv, mul_one, add_smul]
    abel

/-- If `LM b g < α`, the `α`-coordinate of `g` in the monomial basis `b` vanishes. -/
theorem repr_eq_zero_of_LM_lt {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A]
    [LinearOrder ι] (b : Module.Basis ι R A) {g : A} {α : ι}
    (h : LM b g < (α : WithBot ι)) :
    b.repr g α = 0 := by
  by_contra hne
  have hle : (α : WithBot ι) ≤ LM b g :=
    Finset.le_max (Finsupp.mem_support_iff.mpr hne)
  exact absurd (lt_of_le_of_lt hle h) (lt_irrefl _)

/-- **Leading-term cancellation (settled editorial note (b) of `prf:s-polynomial-decomposition`).**
If every `f_i` has leading monomial `α` and `LM b (∑ c_i • f_i) < α`, then
`∑ c_i * LC b (f_i) = 0`. -/
theorem lead_coeff_sum_eq_zero {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A]
    [LinearOrder ι] (b : Module.Basis ι R A) {n : ℕ} {α : ι}
    (c : Fin (n + 1) → R) (f : Fin (n + 1) → A)
    (hLM : ∀ i : Fin (n + 1), LM b (f i) = (α : WithBot ι))
    (hdrop : LM b (∑ i : Fin (n + 1), c i • f i) < (α : WithBot ι)) :
    ∑ i : Fin (n + 1), c i * LC b (f i) = 0 := by
  have hzero : b.repr (∑ i : Fin (n + 1), c i • f i) α = 0 :=
    repr_eq_zero_of_LM_lt b hdrop
  rw [map_sum, Finsupp.finset_sum_apply] at hzero
  rw [← hzero]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, Finsupp.smul_apply, smul_eq_mul]
  have hLC : LC b (f i) = b.repr (f i) α := by
    simp [LC, hLM i]
  rw [hLC]

/-- **Proposition 7 (`prop:s-polynomial-decomposition`).** Let `R` be a commutative ring with
unity, `A` an `R`-algebra free as an `R`-module on a monomial basis `b` equipped with an admissible
monomial ordering `IsMonomialOrdering b`, and `α` a basis monomial. If `f_0, …, f_n ∈ A` satisfy
`LM b (f_i) = α` with unit leading coefficients `a_i = LC b (f_i) ∈ Rˣ`, and if
`f := ∑ c_i • f_i` satisfies `LM b f < α`, then `f` decomposes as the `R`-linear combination
`∑_{k < n} (∑_{j ≤ k} c_j a_j) • S_{k, k+1}` of the `S`-polynomials `S_{i, j} = a_i⁻¹ f_i - a_j⁻¹ f_j`.

Cited result: arxiv-math-0409565v2#proposition:7 -/
theorem s_polynomial_decomposition {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A]
    [LinearOrder ι] (b : Module.Basis ι R A) (_hord : IsMonomialOrdering b)
    {n : ℕ} {α : ι} (c : Fin (n + 1) → R) (a : Fin (n + 1) → Rˣ) (f : Fin (n + 1) → A)
    (hLM : ∀ i : Fin (n + 1), LM b (f i) = (α : WithBot ι))
    (ha : ∀ i : Fin (n + 1), (a i : R) = LC b (f i))
    (hdrop : LM b (∑ i : Fin (n + 1), c i • f i) < (α : WithBot ι)) :
    ∑ i : Fin (n + 1), c i • f i =
      ∑ k : Fin n, partialLeadSum c a k • sPoly a f k.castSucc k.succ := by
  have hc_LC : ∑ i : Fin (n + 1), c i * LC b (f i) = 0 :=
    lead_coeff_sum_eq_zero b c f hLM hdrop
  have hc : ∑ i : Fin (n + 1), c i * (a i : R) = 0 := by
    rw [← hc_LC]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [ha i]
  rw [s_polynomial_abel_telescope n c a f, hc, zero_smul, add_zero]

end UGB.UnitalGroebner.Prop7

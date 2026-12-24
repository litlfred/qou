import BraidKnotOctonion.MatrixTits
import BraidKnotOctonion.RowsBaseChange

/-!
# The invariant form on polynomials in a matrix

`form` is the symmetric bilinear form on the polynomials in the entries of a matrix for which the monomials are orthogonal and `x^M` has the square `∏ (M_{cp})!`.

* `form_mE`: the operator `x_{ab}` of `𝔤𝔩_{m+1}` is adjoint to `x_{ba}`.
* `form_titsM`: the Tits lifts are isometries.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open Finset

variable {R : Type*} [CommRing R] {m n : ℕ}

/-- `∏ (M_{cp})!`. -/
def fac (M : Exps m n) : ℕ := ∏ c, ∏ p, (M c p).factorial

/-- The form with `⟨x^M, x^N⟩ = δ_{MN} ∏ (M_{cp})!`. -/
noncomputable def form (R : Type*) [CommRing R] (m n : ℕ) : MFock R m n →ₗ[R] MFock R m n →ₗ[R] R :=
  Finsupp.linearCombination R fun M => (fac M : R) • Finsupp.lapply M

theorem form_mon (M : Exps m n) (g : MFock R m n) : form R m n (Finsupp.single M 1) g = fac M * g M := by
  rw [form, Finsupp.linearCombination_single, one_smul]; rfl

theorem fac_inc (p : Fin (n + 1)) (a : Fin (m + 1)) (M : Exps m n) : fac (inc p a M) = (M a p + 1) * fac M := by
  have h : ∀ c l, (inc p a M c l).factorial = (if c = a ∧ l = p then M a p + 1 else 1) * (M c l).factorial := fun c l => by
    simp only [inc]
    split_ifs with h
    · obtain ⟨rfl, rfl⟩ := h; exact Nat.factorial_succ _
    · rw [one_mul]
  simp only [fac, h, prod_mul_distrib]
  congr 1
  rw [Finset.prod_eq_single a (fun c _ hc => Finset.prod_eq_one fun l _ => if_neg fun h => hc h.1) fun h => absurd (mem_univ _) h,
    Finset.prod_eq_single p (fun l _ hl => if_neg fun h => hl h.2) fun h => absurd (mem_univ _) h, if_pos ⟨rfl, rfl⟩]

theorem dec_inc_self (p : Fin (n + 1)) (a : Fin (m + 1)) (M : Exps m n) : dec p a (inc p a M) = M :=
  funext fun b => funext fun l => by simp only [dec, inc]; split_ifs <;> omega

/-- Multiplication by an entry is adjoint to the derivative. -/
theorem form_mX (p : Fin (n + 1)) (a : Fin (m + 1)) (f g : MFock R m n) : form R m n (mX R m n p a f) g = form R m n f (mD R m n p a g) := by
  have h : form R m n ∘ₗ mX R m n p a = (LinearMap.lcomp R R (mD R m n p a)) ∘ₗ form R m n := ext_M fun M => ext_M fun N => by
    change form R m n (mX R m n p a _) _ = form R m n _ (mD R m n p a _)
    rw [mX_mon, mD_mon, map_smul, form_mon, form_mon, Finsupp.single_apply, Finsupp.single_apply, fac_inc, smul_eq_mul]
    by_cases h1 : N = inc p a M
    · subst h1
      rw [if_pos rfl, dec_inc_self, if_pos rfl]
      simp [inc]
    · rw [if_neg h1, mul_zero]
      by_cases h2 : dec p a N = M
      · have h3 : N a p = 0 := by_contra fun h3 => h1 (by rw [← h2, inc_dec_self h3])
        rw [h3, Nat.cast_zero, zero_mul]
      · rw [if_neg h2, mul_zero, mul_zero]
  exact LinearMap.congr_fun (LinearMap.congr_fun h f) g

theorem form_comm (f g : MFock R m n) : form R m n f g = form R m n g f := by
  have h : form R m n = (form R m n).flip := ext_M fun M => ext_M fun N => by
    rw [LinearMap.flip_apply, form_mon, form_mon, Finsupp.single_apply, Finsupp.single_apply]
    by_cases h : M = N
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h), mul_zero, mul_zero]
  exact LinearMap.congr_fun (LinearMap.congr_fun h f) g

/-- `x_{ab}` is adjoint to `x_{ba}`. -/
theorem form_mE (a b : Fin (m + 1)) (f g : MFock R m n) : form R m n (mE R m n a b f) g = form R m n f (mE R m n b a g) := by
  rw [mE, mE, QOU.BraidsAndKnots.CasimirFlatness.columnOp, QOU.BraidsAndKnots.CasimirFlatness.columnOp]
  simp only [LinearMap.sum_apply, map_sum, Module.End.mul_apply]
  refine sum_congr rfl fun p _ => ?_
  rw [form_mX, form_comm, ← form_mX, form_comm]

/-- The Tits lifts are isometries. -/
theorem form_titsM (a b : Fin (m + 1)) (f g : MFock R m n) : form R m n (titsM R m n a b f) (titsM R m n a b g) = form R m n f g := by
  have h : (LinearMap.lcomp R R (titsM R m n a b)) ∘ₗ form R m n ∘ₗ titsM R m n a b = form R m n := ext_M fun M => ext_M fun N => by
    change form R m n (titsM R m n a b _) (titsM R m n a b _) = _
    rw [titsM_mon, titsM_mon, map_smul, map_smul, LinearMap.smul_apply, form_mon, form_mon, Finsupp.single_apply, Finsupp.single_apply, smul_smul, smul_eq_mul]
    by_cases h1 : N = M
    · subst h1
      rw [if_pos rfl, if_pos rfl, ← mul_pow, neg_one_mul, neg_neg, one_pow, one_mul]
      refine congrArg (fun x : ℕ => (x : R) * 1) ?_
      exact Equiv.prod_comp (Equiv.swap a b) fun c => ∏ p, (N c p).factorial
    · rw [if_neg h1, if_neg fun h => h1 (funext fun c => by have := congrFun h (Equiv.swap a b c); simpa using this), mul_zero, mul_zero, mul_zero]
  exact LinearMap.congr_fun (LinearMap.congr_fun h f) g

theorem compat_titsM {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (a b : Fin (m + 1)) :
    Compat φ (titsM A m n a b) (titsM B m n a b) := compat_of_mon fun M => by
  rw [titsM_mon, titsM_mon, cmap_smul, cmap_mon, map_pow, map_neg, map_one]

/-- The form on `rows ν` in coordinates. -/
theorem form_rows {ν : Fin (n + 1) → ℕ} {f : MFock R m n} (hf : f ∈ rows R m ν) (g : MFock R m n) :
    form R m n f g = ∑ M : rowSet m ν, (fac M.1 : R) * f M.1 * g M.1 := by
  have h1 : form R m n f g = f.sum fun M c => (fac M : R) * c * g M := by
    rw [form, Finsupp.linearCombination_apply, Finsupp.sum, LinearMap.sum_apply]
    refine sum_congr rfl fun M _ => ?_
    change f M * ((fac M : R) * g M) = _
    ring
  rw [h1, Finsupp.sum, ← Finset.sum_subtype (finite_rowSet (m := m) ν).toFinset (fun M => (finite_rowSet ν).mem_toFinset) fun M => (fac M : R) * f M * g M]
  refine sum_subset (fun M hM => (finite_rowSet ν).mem_toFinset.2 (hf hM)) fun M _ hM => ?_
  rw [Finsupp.notMem_support_iff] at hM
  rw [hM, mul_zero, zero_mul]

end QOU.SchurWeyl.MatrixFock

import QOU.MathlibExt.Stepanov.Taylor
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Stepanov's method: choosing the coefficients

Each Taylor coefficient `taylorCoeff g c L r ℓ` has degree `< J + K + L * m` when every
`r t j` has degree `< K` and `deg g ≤ m`. It is linear in `r`. So when
`d * J * K > L * (J + K + L * m)` some nonzero `r` makes all of them vanish
(`exists_taylorCoeff_eq_zero`).
-/

set_option autoImplicit false

open Polynomial Module

namespace Polynomial.Stepanov

variable {F : Type*} [Field F]

/-- Every coefficient (in the outer variable) has degree at most `e`. -/
def InnerDeg (Z : F[X][X]) (e : ℕ) : Prop := ∀ ℓ, (Z.coeff ℓ).natDegree ≤ e

theorem InnerDeg.mono {Z : F[X][X]} {e e' : ℕ} (h : InnerDeg Z e) (he : e ≤ e') :
    InnerDeg Z e' := fun ℓ => (h ℓ).trans he

theorem InnerDeg.add {A B : F[X][X]} {e : ℕ} (hA : InnerDeg A e) (hB : InnerDeg B e) :
    InnerDeg (A + B) e := fun ℓ => by
  rw [coeff_add]; exact natDegree_add_le_of_degree_le (hA ℓ) (hB ℓ)

theorem InnerDeg.sub {A B : F[X][X]} {e : ℕ} (hA : InnerDeg A e) (hB : InnerDeg B e) :
    InnerDeg (A - B) e := fun ℓ => by
  rw [coeff_sub]; exact (natDegree_sub_le_of_le (hA ℓ) (hB ℓ)).trans (max_self e).le

theorem innerDeg_sum {ι : Type*} (s : Finset ι) (A : ι → F[X][X]) {e : ℕ}
    (h : ∀ i ∈ s, InnerDeg (A i) e) : InnerDeg (∑ i ∈ s, A i) e := fun ℓ => by
  rw [finset_sum_coeff]
  exact natDegree_sum_le_of_forall_le _ _ fun i hi => h i hi ℓ

theorem InnerDeg.mul {A B : F[X][X]} {e₁ e₂ : ℕ} (hA : InnerDeg A e₁)
    (hB : InnerDeg B e₂) :
    InnerDeg (A * B) (e₁ + e₂) := fun ℓ => by
  rw [coeff_mul]
  exact natDegree_sum_le_of_forall_le _ _ fun x _ =>
    natDegree_mul_le.trans (add_le_add (hA _) (hB _))

theorem InnerDeg.pow {A : F[X][X]} {e : ℕ} (hA : InnerDeg A e) (n : ℕ) :
    InnerDeg (A ^ n) (n * e) := by
  induction n with
  | zero => intro ℓ; rw [pow_zero, coeff_one]; split_ifs <;> simp
  | succ k ih => rw [pow_succ, add_mul, one_mul]; exact ih.mul hA

theorem innerDeg_C (p : F[X]) : InnerDeg (C p) p.natDegree := fun ℓ => by
  rw [coeff_C]; split_ifs <;> simp

theorem innerDeg_X : InnerDeg (X : F[X][X]) 0 := fun ℓ => by
  rw [coeff_X]; split_ifs <;> simp

theorem innerDeg_shift (p : F[X]) : InnerDeg (shift p) p.natDegree := by
  conv => arg 1; rw [p.as_sum_range_C_mul_X_pow]
  simp only [map_sum, map_mul, map_pow]
  refine innerDeg_sum _ _ fun i hi => ?_
  have h1 : shift (C (p.coeff i)) = C (C (p.coeff i)) := by simp [shift_apply]
  have h2 : shift (X : F[X]) = C X + X := by simp [shift_apply]
  rw [h1, h2]
  have := ((innerDeg_C (C (p.coeff i))).mul (((innerDeg_C X).add
    (innerDeg_X.mono (Nat.zero_le _))).pow i))
  refine this.mono ?_
  rw [natDegree_C, natDegree_X, mul_one, zero_add]
  exact Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)

theorem innerDeg_trunc {g : F[X]} {m : ℕ} (hg : g.natDegree ≤ m) (L n : ℕ) :
    InnerDeg (trunc g L n) (L * m) := by
  refine innerDeg_sum _ _ fun k hk => ?_
  have hk := Finset.mem_range.1 hk
  have h1 : InnerDeg (C (C (n.choose k : F) * g ^ (L - 1 - k))) ((L - 1 - k) * m) :=
    (innerDeg_C _).mono ((natDegree_C_mul_le _ _).trans
      (natDegree_pow_le.trans (Nat.mul_le_mul_left _ hg)))
  have h2 : InnerDeg (shift g - C g) m :=
    ((innerDeg_shift g).sub (innerDeg_C g)).mono hg
  refine (h1.mul (h2.pow k)).mono ?_
  have : (L - 1 - k) * m + k * m = (L - 1) * m := by
    rw [← add_mul]; congr 1; omega
  rw [this]
  exact Nat.mul_le_mul_right m (Nat.sub_le L 1)

variable {d J : ℕ}

theorem natDegree_taylorCoeff_lt {g : F[X]} {m c L K : ℕ} (hK : 0 < K) (hg : g.natDegree ≤ m)
    (r : Fin d → Fin J → F[X]) (hr : ∀ t j, (r t j).degree < K) (ℓ : ℕ) :
    (taylorCoeff g c L r ℓ).natDegree < J + K + L * m := by
  have hr' : ∀ t j, (r t j).natDegree + 1 ≤ K := fun t j => by
    by_cases h0 : r t j = 0
    · rw [h0, natDegree_zero]; omega
    · have := hr t j
      rw [degree_eq_natDegree h0, Nat.cast_lt] at this
      omega
  refine Nat.lt_of_le_of_lt (natDegree_sum_le_of_forall_le _ (n := K - 1 + L * m + (J - 1)) _
    fun t _ => natDegree_sum_le_of_forall_le _ _ fun j _ => ?_) (by omega)
  refine natDegree_mul_le.trans (add_le_add (((innerDeg_shift (r t j)).mul
    (innerDeg_trunc hg L _) ℓ).trans (add_le_add_right ?_ _)) ((natDegree_X_pow_le _).trans ?_))
  · have := hr' t j; omega
  · have := j.2; omega

theorem taylorCoeff_mem {g : F[X]} {m c L K : ℕ} (hK : 0 < K) (hg : g.natDegree ≤ m)
    (r : Fin d → Fin J → F[X]) (hr : ∀ t j, (r t j).degree < K) (ℓ : ℕ) :
    taylorCoeff g c L r ℓ ∈ degreeLT F (J + K + L * m) :=
  mem_degreeLT.2 <| degree_le_natDegree.trans_lt
    (by exact_mod_cast natDegree_taylorCoeff_lt hK hg r hr ℓ)

/-- The Taylor coefficients as a linear map of the coefficient blocks. -/
noncomputable def taylorCoeffMap (g : F[X]) {m : ℕ} (hg : g.natDegree ≤ m) (c L K : ℕ)
    (hK : 0 < K) :
    (Fin d → Fin J → degreeLT F K) →ₗ[F] (Fin L → degreeLT F (J + K + L * m)) where
  toFun v ℓ := ⟨taylorCoeff g c L (fun t j => (v t j : F[X])) ℓ,
    taylorCoeff_mem hK hg _ (fun t j => mem_degreeLT.1 (v t j).2) ℓ⟩
  map_add' v w := by
    ext ℓ : 2
    simp [taylorCoeff, add_mul, Finset.sum_add_distrib]
  map_smul' a v := by
    ext ℓ : 2
    have hC : shift (C a) = C (C a) := by simp [shift_apply]
    simp [taylorCoeff, smul_eq_C_mul, Finset.mul_sum, mul_assoc, hC, coeff_C_mul]

theorem exists_taylorCoeff_eq_zero (g : F[X]) {m c L K : ℕ} (hK : 0 < K) (hg : g.natDegree ≤ m)
    (hdim : L * (J + K + L * m) < d * (J * K)) :
    ∃ r : Fin d → Fin J → F[X], (∀ t j, (r t j).degree < K) ∧ (∃ t j, r t j ≠ 0) ∧
      ∀ ℓ < L, taylorCoeff g c L r ℓ = 0 := by
  haveI : ∀ n, FiniteDimensional F (degreeLT F n) :=
    fun n => LinearEquiv.finiteDimensional (degreeLTEquiv F n).symm
  have hfr : ∀ n, finrank F (degreeLT F n) = n := fun n => by
    rw [(degreeLTEquiv F n).finrank_eq, Module.finrank_fin_fun]
  have h := LinearMap.ker_ne_bot_of_finrank_lt
      (f := taylorCoeffMap (d := d) (J := J) g hg c L K hK) (by
    simp only [Module.finrank_pi_fintype, hfr, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, smul_eq_mul]
    exact hdim)
  obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h
  refine ⟨fun t j => v t j, fun t j => mem_degreeLT.1 (v t j).2, ?_, fun ℓ hℓ => ?_⟩
  · by_contra hall
    push_neg at hall
    exact hv0 (_root_.funext fun t => _root_.funext fun j => Subtype.ext (hall t j))
  · have := congrArg (fun w => (w ⟨ℓ, hℓ⟩ : F[X])) (LinearMap.mem_ker.1 hv)
    simpa [taylorCoeffMap] using this

end Polynomial.Stepanov

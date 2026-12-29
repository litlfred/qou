import HeckeTemperleyLieb.HeckeMultiplicationRule

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The idempotent of the single row (Hadji–Morton 2009, Corollary 1.3)

Let `H_n` be the Hecke algebra on `n` strands with `(σ − q)(σ + q⁻¹) = 0`, over a commutative ring
in which `q` is a unit. With `w_π` the positive permutation braid of `π`, put

`a_n = ∑_{π ∈ S_n} q^{ℓ(π)} w_π` and `g_n = 1 + q σ_{n-1} + ⋯ + q^{n-1} σ_{n-1} ⋯ σ_1`.

* `rowSum_succ` (Lemma 1.1): `a_n = a_{n-1} g_n`;
* `rowSum_mul`, `mul_rowSum` (Lemma 1.2): `a_n h = φ(h) a_n = h a_n`, where `φ(σ_i) = q`;
* `isIdempotentElem_row`: `h_n = a_n / φ(a_n)` is idempotent;
* `corollary_1_3`: `q^{n-1} [n] h_n = h_{n-1} g_n`.

Here `n = m + 2`, and `Hecke R q qi m` is the algebra on `m + 1` strands. The only division is by
`φ(a_n)`, which is a hypothesis.

-- Ref: [hadji-morton-2009] R. J. Hadji, H. R. Morton, *A basis for the full Homfly skein of the
-- annulus*, arXiv:math/0408078, Lemmas 1.1, 1.2, Corollary 1.3.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HadjiMorton

open Finset Equiv HeckeInclusion HeckeCoset

variable {R : Type*} [CommRing R] {q qi : R}

/-- `a_{m+1} = ∑_π q^{ℓ(π)} w_π`. -/
noncomputable def rowSum (q qi : R) (m : ℕ) : Hecke R q qi m :=
  ∑ w : Perm (Fin (m + 1)), q ^ ninv w • stdElt m w

/-- `g_{m+2} = 1 + q σ_m + q² σ_m σ_{m-1} + ⋯`. -/
noncomputable def cosetSum (q qi : R) (m : ℕ) : Hecke R q qi (m + 1) :=
  ∑ j : Fin (m + 2), q ^ (j : ℕ) • descProd m j

/-- **Lemma 1.1.** `a_n = a_{n-1} g_n`. -/
theorem rowSum_succ (m : ℕ) :
    rowSum q qi (m + 1) = heckeIncl R q qi m (rowSum q qi m) * cosetSum q qi m := by
  have h : ∀ m, rowSum q qi m = ∑ p : cosetIndex m, q ^ cosetLen m p • cosetFam m p := fun m => by
    rw [rowSum, ← (permOfEquiv m).sum_comp]
    refine sum_congr rfl fun p _ => ?_
    rw [← stdWord_length, stdWord, stdElt, Equiv.symm_apply_apply, cosetWord_length]
  rw [h, h, map_sum, cosetSum, sum_mul_sum]
  refine (Fintype.sum_prod_type (α₁ := cosetIndex m) (α₂ := Fin (m + 2)) _).trans ?_
  refine sum_congr rfl fun p _ => sum_congr rfl fun j _ => ?_
  rw [cosetLen_succ, cosetFam_succ, map_smul, smul_mul_smul_comm, pow_add]

/-- The character `φ : σ_i ↦ q`. -/
noncomputable def phi (q qi : R) (m : ℕ) : Hecke R q qi m →ₐ[R] R :=
  Hecke.lift R q qi m (fun _ => q) (fun _ => by simp only [smul_eq_mul]; ring) (fun _ _ => rfl)
    (fun _ _ _ => rfl)

theorem phi_σ (m : ℕ) (i : Fin m) : phi q qi m (Hecke.σ R q qi m i) = q :=
  Hecke.lift_σ R q qi m _ _ _ _ i

theorem mul_adjT_mul_adjT {m : ℕ} (w : Perm (Fin (m + 1))) (i : Fin m) :
    w * adjT i * adjT i = w := by
  rw [mul_assoc, show adjT i * adjT i = 1 from swap_mul_self _ _, mul_one]

theorem adjT_mul_mul {m : ℕ} (w : Perm (Fin (m + 1))) (i : Fin m) :
    adjT i * (adjT i * w) = w := by
  rw [← mul_assoc, show adjT i * adjT i = 1 from swap_mul_self _ _, one_mul]

/-- The coefficients in `a_n σ_i = q a_n`. -/
theorem sum_mul_rule {A : Type*} [AddCommGroup A] [Module R A] (hqi : q * qi = 1) {m : ℕ}
    (T : Perm (Fin (m + 1)) → A) (e : Perm (Fin (m + 1)) → Perm (Fin (m + 1)))
    (he : ∀ w, e (e w) = w) (P : Perm (Fin (m + 1)) → Prop) [DecidablePred P]
    (hP : ∀ w, P (e w) ↔ ¬P w) (hl : ∀ w, P w → ninv (e w) = ninv w + 1) :
    ∑ w, q ^ ninv w • (if P w then T (e w) else (q - qi) • T w + (q * qi) • T (e w)) =
      q • ∑ w, q ^ ninv w • T w := by
  have h1 : ∀ w, q ^ ninv w • (if P w then T (e w) else (q - qi) • T w + (q * qi) • T (e w)) =
      q ^ ninv w • T (e w) + (if P w then 0 else (q ^ ninv w * (q - qi)) • T w) := fun w => by
    split_ifs
    · rw [add_zero]
    · rw [hqi, one_smul, smul_add, smul_smul, add_comm]
  simp only [h1]
  rw [sum_add_distrib, ← Equiv.sum_comp (Function.Involutive.toPerm e he)
    (fun w => q ^ ninv w • T (e w)), ← sum_add_distrib, smul_sum]
  refine sum_congr rfl fun w _ => ?_
  change q ^ ninv (e w) • T (e (e w)) + _ = _
  rw [he, smul_smul]
  by_cases hw : P w
  · rw [if_pos hw, add_zero, hl w hw, pow_succ']
  · have h2 := hl (e w) ((hP w).2 hw)
    rw [he] at h2
    rw [if_neg hw, ← add_smul, h2, pow_succ]
    congr 1
    linear_combination -(q ^ ninv (e w)) * hqi

theorem rowSum_mul_σ (hqi : q * qi = 1) (m : ℕ) (i : Fin m) :
    rowSum q qi m * Hecke.σ R q qi m i = q • rowSum q qi m := by
  rw [rowSum, sum_mul]
  simp only [smul_mul_assoc, stdElt_mul_σ]
  refine sum_mul_rule hqi (stdElt m) (· * adjT i) (fun w => mul_adjT_mul_adjT w i)
    (fun w => w i.castSucc < w i.succ) (fun w => ?_) fun w hw => ninv_mul_adjT_of_lt w i hw
  have h : w i.castSucc ≠ w i.succ := w.injective.ne (Fin.castSucc_lt_succ (i := i)).ne
  simp only [Perm.mul_apply, adjT, swap_apply_left, swap_apply_right, not_lt]
  exact ⟨le_of_lt, fun h' => lt_of_le_of_ne h' h.symm⟩

theorem σ_mul_rowSum (hqi : q * qi = 1) (m : ℕ) (i : Fin m) :
    Hecke.σ R q qi m i * rowSum q qi m = q • rowSum q qi m := by
  rw [rowSum, mul_sum]
  simp only [mul_smul_comm, σ_mul_stdElt]
  refine sum_mul_rule hqi (stdElt m) (adjT i * ·) (fun w => adjT_mul_mul w i)
    (fun w => w⁻¹ i.castSucc < w⁻¹ i.succ) (fun w => ?_) fun w hw => ninv_adjT_mul_of_lt w i hw
  have h : w⁻¹ i.castSucc ≠ w⁻¹ i.succ := w⁻¹.injective.ne (Fin.castSucc_lt_succ (i := i)).ne
  have hs : (adjT i)⁻¹ = adjT i := swap_inv _ _
  have h1 : adjT i i.castSucc = i.succ := swap_apply_left _ _
  have h2 : adjT i i.succ = i.castSucc := swap_apply_right _ _
  simp only [mul_inv_rev, hs, Perm.mul_apply, h1, h2, not_lt]
  exact ⟨le_of_lt, fun h' => lt_of_le_of_ne h' h.symm⟩

/-- **Lemma 1.2**, on the right: `a_n h = φ(h) a_n`. -/
theorem rowSum_mul (hqi : q * qi = 1) (m : ℕ) (h : Hecke R q qi m) :
    rowSum q qi m * h = phi q qi m h • rowSum q qi m := by
  have hx : h ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi m)) := by
    rw [adjoin_range_σ_eq_top R q qi m]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [rowSum_mul_σ hqi, phi_σ]
  | algebraMap r => rw [AlgHom.commutes, Algebra.algebraMap_self_apply,
      Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]
  | add y z _ _ hy hz => rw [mul_add, hy, hz, map_add, add_smul]
  | mul y z _ _ hy hz => rw [← mul_assoc, hy, smul_mul_assoc, hz, map_mul, smul_smul]

/-- **Lemma 1.2**, on the left: `h a_n = φ(h) a_n`. -/
theorem mul_rowSum (hqi : q * qi = 1) (m : ℕ) (h : Hecke R q qi m) :
    h * rowSum q qi m = phi q qi m h • rowSum q qi m := by
  have hx : h ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi m)) := by
    rw [adjoin_range_σ_eq_top R q qi m]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [σ_mul_rowSum hqi, phi_σ]
  | algebraMap r => rw [AlgHom.commutes, Algebra.algebraMap_self_apply,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  | add y z _ _ hy hz => rw [add_mul, hy, hz, map_add, add_smul]
  | mul y z _ _ hy hz => rw [mul_assoc, hz, mul_smul_comm, hy, map_mul, smul_smul, mul_comm]

/-- `h_n = a_n / φ(a_n)`, where `u` is the inverse of `φ(a_n)`. -/
noncomputable def row (q qi : R) (m : ℕ) (u : R) : Hecke R q qi m := u • rowSum q qi m

theorem isIdempotentElem_row (hqi : q * qi = 1) (m : ℕ) {u : R}
    (hu : phi q qi m (rowSum q qi m) * u = 1) : IsIdempotentElem (row q qi m u) := by
  rw [IsIdempotentElem, row, smul_mul_smul_comm, rowSum_mul hqi, smul_smul]
  congr 1
  linear_combination u * hu

/-- The balanced quantum integer `[k] = q^{k-1} + q^{k-3} + ⋯ + q^{1-k}`. -/
def qInt (q qi : R) (k : ℕ) : R := ∑ j ∈ range k, q ^ (k - 1 - j) * qi ^ j

theorem sub_mul_qInt (k : ℕ) : (q - qi) * qInt q qi k = q ^ k - qi ^ k := by
  rw [qInt, ← (Commute.all q qi).geom_sum₂_mul, mul_comm]
  congr 1
  rw [← sum_range_reflect]
  refine sum_congr rfl fun j hj => ?_
  have := mem_range.1 hj
  rw [show k - 1 - (k - 1 - j) = j by omega]

theorem phi_descProd (m j : ℕ) : phi q qi (m + 1) (descProd m j) = q ^ j := by
  induction j with
  | zero => simp [descProd]
  | succ j ih => rw [descProd_succ, map_mul, ih, phi_σ, pow_succ]

theorem pow_mul_pow_inv (hqi : q * qi = 1) (j : ℕ) : q ^ j * qi ^ j = 1 := by
  rw [← mul_pow, hqi, one_pow]

/-- `φ(g_n) = q^{n-1} [n]`. -/
theorem phi_cosetSum (hqi : q * qi = 1) (m : ℕ) :
    phi q qi (m + 1) (cosetSum q qi m) = q ^ (m + 1) * qInt q qi (m + 2) := by
  rw [cosetSum, map_sum, qInt, mul_sum, ← Fin.sum_univ_eq_sum_range
    (fun j => q ^ (m + 1) * (q ^ (m + 2 - 1 - j) * qi ^ j)), ← Equiv.sum_comp Fin.revPerm]
  refine sum_congr rfl fun j _ => ?_
  have hj : (j : ℕ) ≤ m + 1 := by omega
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hj
  rw [map_smul, phi_descProd, smul_eq_mul, Fin.revPerm_apply, Fin.val_rev,
    show m + 2 - (j + 1 : ℕ) = k by omega, show m + 2 - 1 - (j : ℕ) = k by omega, hk, pow_add]
  linear_combination -(q ^ k * q ^ k) * pow_mul_pow_inv hqi j

theorem phi_incl (m : ℕ) (h : Hecke R q qi m) :
    phi q qi (m + 1) (heckeIncl R q qi m h) = phi q qi m h := by
  have hx : h ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi m)) := by
    rw [adjoin_range_σ_eq_top R q qi m]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [heckeIncl_σ, phi_σ, phi_σ]
  | algebraMap r => simp only [AlgHom.commutes]
  | add y z _ _ hy hz => simp only [map_add, hy, hz]
  | mul y z _ _ hy hz => simp only [map_mul, hy, hz]

/-- **Hadji–Morton 2009, Corollary 1.3.** Let `q` be a unit of a commutative ring in which
`φ(a_{n-1})` and `φ(a_n)` are invertible, `n = m + 2`, and let `h_n = a_n / φ(a_n)`. Then `h_n` is
idempotent and
`q^{n-1} [n] h_n = h_{n-1} g_n`.
Ref: [hadji-morton-2009] Corollary 1.3.
Cited result: arxiv-math-0408078v2#corollary:1.3 -/
theorem corollary_1_3 (hqi : q * qi = 1) (m : ℕ) {u v : R}
    (hu : phi q qi m (rowSum q qi m) * u = 1)
    (hv : phi q qi (m + 1) (rowSum q qi (m + 1)) * v = 1) :
    IsIdempotentElem (row q qi (m + 1) v) ∧
      (q ^ (m + 1) * qInt q qi (m + 2)) • row q qi (m + 1) v =
        heckeIncl R q qi m (row q qi m u) * cosetSum q qi m := by
  refine ⟨isIdempotentElem_row hqi _ hv, ?_⟩
  rw [rowSum_succ, map_mul, phi_incl, phi_cosetSum hqi] at hv
  rw [row, row, map_smul, smul_mul_assoc, ← rowSum_succ, smul_smul]
  congr 1
  linear_combination u * hv - q ^ (m + 1) * qInt q qi (m + 2) * v * hu

end QOU.SchurWeyl.HadjiMorton

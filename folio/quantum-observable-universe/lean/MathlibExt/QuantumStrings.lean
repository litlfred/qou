/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Module.Submodule.Map
import Mathlib.Data.Finsupp.Basic
import MathlibExt.QuantumWeightTensor

/-!
# String decompositions for quantum `sl₂` over a commutative ring

`R` is a commutative ring, `q ∈ Rˣ`, and `M` an `R`-module with operators `E`, `F` and submodules `W m`, `m ∈ ℤ`,
such that `E` raises and `F` lowers the weight by `2` and `E F − F E = [m]` on `W m` (`Sl2`). There is no finiteness
condition on `M`.

* `strings_unique`: if no `[n]`, `n ≥ 1`, kills a nonzero vector of `M`, a vector of weight `m` has at most one
  expression `Σ Fⁿ uₙ` with `uₙ` of weight `m + 2n`, `E uₙ = 0`, and `uₙ = 0` for `n + m < 0`.
* `strings_exist`: if every `[n]`, `n ≥ 1`, is a unit and `E`, `F` are locally nilpotent, it has one.
* `pow_F_eq_zero_iff`: under these conditions `Fⁿ u = 0` if and only if `n + m < 0` or `u = 0`, for `u` of weight
  `m + 2n` with `E u = 0`. So the last condition says that `uₙ = 0` whenever `Fⁿ uₙ = 0`.

## References
- [kashiwara1991] M. Kashiwara, *On crystal bases of the `q`-analogue of universal enveloping algebras*, §2.2
-/

set_option autoImplicit false

namespace QuantumStrings

open QuantumWeight QuantumWeight.QWt UqSl2Mod Finset

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

theorem qIntZ_neg' (q : Rˣ) (m : ℤ) : qIntZ q (-m) = -qIntZ q m := by
  obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
  · rw [qIntZ_neg_natCast, qIntZ_natCast]
  · rw [neg_neg, qIntZ_neg_natCast, qIntZ_natCast, neg_neg]

/-- Operators of quantum `sl₂` on a module, with weights. -/
structure Sl2 (q : Rˣ) (M : Type*) [AddCommGroup M] [Module R M] where
  E : M →ₗ[R] M
  F : M →ₗ[R] M
  W : ℤ → Submodule R M
  E_mem : ∀ {m x}, x ∈ W m → E x ∈ W (m + 2)
  F_mem : ∀ {m x}, x ∈ W m → F x ∈ W (m - 2)
  E_F : ∀ {m x}, x ∈ W m → E (F x) = F (E x) + qIntZ q m • x

namespace Sl2

variable {q : Rˣ} (S : Sl2 q M)

/-- Exchange of `E` and `F`. -/
def swap : Sl2 q M where
  E := S.F
  F := S.E
  W := fun m => S.W (-m)
  E_mem := fun {m x} h => by
    have := S.F_mem h; rwa [show -m - 2 = -(m + 2) by ring] at this
  F_mem := fun {m x} h => by
    have := S.E_mem h; rwa [show -m + 2 = -(m - 2) by ring] at this
  E_F := fun {m x} h => by
    rw [S.E_F h, qIntZ_neg', neg_smul, neg_add_cancel_right]

theorem E_pow_mem {m : ℤ} {x : M} (h : x ∈ S.W m) (n : ℕ) : (S.E ^ n) x ∈ S.W (m + 2 * n) := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply]
    have := S.E_mem ih
    rwa [show m + 2 * (n : ℤ) + 2 = m + 2 * ((n + 1 : ℕ) : ℤ) by push_cast; ring] at this

theorem F_pow_mem {m : ℤ} {x : M} (h : x ∈ S.W m) (n : ℕ) : (S.F ^ n) x ∈ S.W (m - 2 * n) := by
  have := S.swap.E_pow_mem (m := -m) (x := x) (by change x ∈ S.W (- -m); rwa [neg_neg]) n
  change (S.F ^ n) x ∈ S.W (-(-m + 2 * n)) at this
  rwa [show -(-m + 2 * (n : ℤ)) = m - 2 * n by ring] at this

theorem bracket (q : Rˣ) (n : ℕ) (m : ℤ) : qInt q (n + 1) * qIntZ q (m - n) + qIntZ q (m - 2 * n - 2) =
    qInt q (n + 2) * qIntZ q (m - n - 1) := by
  have h1 := qIntZ_succ q ((n + 1 : ℕ) : ℤ)
  have h2 := qIntZ_add q (m - n - 1) (-((n + 1 : ℕ) : ℤ))
  have h3 := qIntZ_add q (m - n - 1) 1
  have h4 := sub_mul_qIntZ q ((n + 1 : ℕ) : ℤ)
  have h6 : qIntZ q 1 = 1 := by simp [qIntZ]
  rw [show m - (n : ℤ) - 1 + -((n + 1 : ℕ) : ℤ) = m - 2 * n - 2 by push_cast; ring, qIntZ_neg'] at h2
  rw [show m - (n : ℤ) - 1 + 1 = m - n by ring, h6, zpow_one] at h3
  rw [show ((n + 1 : ℕ) : ℤ) + 1 = ((n + 2 : ℕ) : ℤ) by push_cast; ring] at h1
  rw [← qIntZ_natCast, ← qIntZ_natCast, ← h2, ← h3, h1]
  linear_combination (qIntZ q (m - (n : ℤ) - 1)) * h4

/-- `E Fⁿ⁺¹ x = [n+1][m−n] Fⁿ x` for a highest-weight vector `x`. -/
theorem E_F_pow {m : ℤ} {x : M} (h : x ∈ S.W m) (hE : S.E x = 0) (n : ℕ) :
    S.E ((S.F ^ (n + 1)) x) = (qInt q (n + 1) * qIntZ q (m - n)) • (S.F ^ n) x := by
  induction n with
  | zero => simp [S.E_F h, hE]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, S.E_F (S.F_pow_mem h (n + 1)), ih, map_smul, ← Module.End.mul_apply,
      ← pow_succ', ← add_smul]
    congr 1
    have := bracket q n m
    push_cast
    rw [show m - 2 * ((n : ℤ) + 1) = m - 2 * n - 2 by ring, this]
    rw [show m - (n : ℤ) - 1 = m - (n + 1) by ring]

/-- `∏_{k<a} [b+k+1][m−b−k]`. -/
def coef (q : Rˣ) (m : ℤ) (b a : ℕ) : R := ∏ k ∈ range a, (qInt q (b + k + 1) * qIntZ q (m - b - k))

theorem E_pow_F_pow {m : ℤ} {x : M} (h : x ∈ S.W m) (hE : S.E x = 0) (b a : ℕ) :
    (S.E ^ a) ((S.F ^ (b + a)) x) = coef q m b a • (S.F ^ b) x := by
  induction a with
  | zero => simp [coef]
  | succ a ih =>
    rw [pow_succ, Module.End.mul_apply, ← add_assoc, S.E_F_pow h hE, map_smul, ih, smul_smul, coef, coef,
      prod_range_succ, mul_comm]
    congr 3; push_cast; ring

theorem E_pow_F_pow_of_lt {m : ℤ} {x : M} (h : x ∈ S.W m) (hE : S.E x = 0) {n a : ℕ} (hn : n < a) :
    (S.E ^ a) ((S.F ^ n) x) = 0 := by
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt hn
  have h1 := S.E_pow_F_pow h hE 0 n
  rw [zero_add, pow_zero, Module.End.one_apply] at h1
  rw [show n + c + 1 = (c + 1) + n by ring, pow_add, Module.End.mul_apply, h1, map_smul, pow_succ,
    Module.End.mul_apply, hE, map_zero, smul_zero]

/-- No `[n]`, `n ≥ 1`, kills a nonzero vector. -/
def Regular (q : Rˣ) (M : Type*) [AddCommGroup M] [Module R M] : Prop :=
  ∀ n : ℕ, 0 < n → ∀ x : M, qInt q n • x = 0 → x = 0

/-- Every `[n]`, `n ≥ 1`, is a unit. -/
def Units' (q : Rˣ) : Prop := ∀ n : ℕ, 0 < n → IsUnit (qInt q n)

theorem Units'.regular (h : Units' q) : Regular q M := fun n hn _ hx => (h n hn).smul_eq_zero.1 hx

theorem Regular.int (h : Regular q M) {m : ℤ} (hm : m ≠ 0) {x : M} (hx : qIntZ q m • x = 0) : x = 0 := by
  obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
  · rw [qIntZ_natCast] at hx; exact h n (by omega) x hx
  · rw [qIntZ_neg_natCast, neg_smul, neg_eq_zero] at hx; exact h n (by omega) x hx

theorem Regular.coef (h : Regular q M) {m : ℤ} {b a : ℕ} (hm : (b : ℤ) + a ≤ m) {x : M}
    (hx : coef q m b a • x = 0) : x = 0 := by
  induction a generalizing x with
  | zero => simpa [Sl2.coef] using hx
  | succ a ih =>
    rw [Sl2.coef, prod_range_succ, mul_smul] at hx
    have h1 := ih (by push_cast at hm; omega) hx
    rw [mul_smul] at h1
    exact h.int (by push_cast at hm; omega) (h _ (Nat.succ_pos _) _ h1)

theorem Units'.int (h : Units' q) {m : ℤ} (hm : m ≠ 0) : IsUnit (qIntZ q m) := by
  obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
  · rw [qIntZ_natCast]; exact h n (by omega)
  · rw [qIntZ_neg_natCast]; exact (h n (by omega)).neg

theorem Units'.coef (h : Units' q) {m : ℤ} {b a : ℕ} (hm : (b : ℤ) + a ≤ m) : IsUnit (coef q m b a) := by
  induction a with
  | zero => exact isUnit_one
  | succ a ih =>
    rw [Sl2.coef, prod_range_succ]
    exact (ih (by push_cast at hm; omega)).mul ((h _ (Nat.succ_pos _)).mul (h.int (by push_cast at hm; omega)))

/-- A highest-weight vector `x` of weight `m` killed by a power of `F` is killed by `Fⁿ` for `n > m`. -/
theorem F_pow_eq_zero (h : Regular q M) {m : ℤ} {x : M} (hx : x ∈ S.W m) (hE : S.E x = 0) {k : ℕ}
    (hk : (S.F ^ k) x = 0) {n : ℕ} (hn : m < n) : (S.F ^ n) x = 0 := by
  rcases le_total k n with hkn | hkn
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hkn
    rw [pow_add, Module.End.mul_apply, hk, map_zero]
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hkn
    clear hkn
    induction j with
    | zero => exact hk
    | succ j ih =>
      refine ih ?_
      have h1 := S.E_F_pow hx hE (n + j)
      rw [show n + j + 1 = n + (j + 1) by ring, hk, map_zero, eq_comm, mul_smul] at h1
      exact h.int (by push_cast; omega) (h _ (by omega) _ h1)

/-- A family `u` is the string family of `v`, of weight `m`: `v = Σ Fⁿ uₙ`, with `uₙ` of weight `m + 2n`, `E uₙ = 0`,
and `uₙ = 0` for `n + m < 0`. -/
structure IsStrings (m : ℤ) (u : ℕ →₀ M) (v : M) : Prop where
  mem : ∀ n : ℕ, u n ∈ S.W (m + 2 * n)
  highest : ∀ n : ℕ, S.E (u n) = 0
  zero : ∀ n : ℕ, (n : ℤ) + m < 0 → u n = 0
  sum : (u.sum fun n x => (S.F ^ n) x) = v

variable {S}

theorem IsStrings.nil (m : ℤ) : S.IsStrings m 0 0 :=
  ⟨fun _ => Submodule.zero_mem _, fun _ => map_zero _, fun _ _ => rfl, Finsupp.sum_zero_index⟩

theorem IsStrings.add {m : ℤ} {u u' : ℕ →₀ M} {v v' : M} (h : S.IsStrings m u v) (h' : S.IsStrings m u' v') :
    S.IsStrings m (u + u') (v + v') where
  mem n := Submodule.add_mem _ (h.mem n) (h'.mem n)
  highest n := by rw [Finsupp.add_apply, map_add, h.highest, h'.highest, add_zero]
  zero n hn := by rw [Finsupp.add_apply, h.zero n hn, h'.zero n hn, add_zero]
  sum := by rw [Finsupp.sum_add_index' (fun n => map_zero _) fun n => map_add _, h.sum, h'.sum]

theorem IsStrings.smul {m : ℤ} {u : ℕ →₀ M} {v : M} (h : S.IsStrings m u v) (r : R) :
    S.IsStrings m (r • u) (r • v) where
  mem n := Submodule.smul_mem _ _ (h.mem n)
  highest n := by rw [Finsupp.smul_apply, map_smul, h.highest, smul_zero]
  zero n hn := by rw [Finsupp.smul_apply, h.zero n hn, smul_zero]
  sum := by
    rw [Finsupp.sum_smul_index' fun n => map_zero _, ← h.sum, Finsupp.smul_sum]
    exact Finsupp.sum_congr fun n _ => map_smul _ _ _

theorem IsStrings.single {m : ℤ} {n : ℕ} (hn : 0 ≤ (n : ℤ) + m) {x : M} (hx : x ∈ S.W (m + 2 * n)) (hE : S.E x = 0) :
    S.IsStrings m (Finsupp.single n x) ((S.F ^ n) x) where
  mem k := by
    by_cases h : k = n
    · subst h; rwa [Finsupp.single_eq_same]
    · rw [Finsupp.single_eq_of_ne h]; exact Submodule.zero_mem _
  highest k := by
    by_cases h : k = n
    · subst h; rwa [Finsupp.single_eq_same]
    · rw [Finsupp.single_eq_of_ne h, map_zero]
  zero k hk := Finsupp.single_eq_of_ne (by rintro rfl; omega)
  sum := Finsupp.sum_single_index (map_zero _)

/-- `Eᴺ Fᴺ x = c x`, with `c` acting injectively if `N ≤ μ`. -/
theorem eq_zero_of_E_pow_F_pow (h : Regular q M) {μ : ℤ} {x : M} (hx : x ∈ S.W μ) (hE : S.E x = 0) {N : ℕ}
    (hN : (N : ℤ) ≤ μ) (h0 : (S.E ^ N) ((S.F ^ N) x) = 0) : x = 0 := by
  have h1 := S.E_pow_F_pow hx hE 0 N
  rw [zero_add, pow_zero, Module.End.one_apply] at h1
  exact h.coef (by push_cast; omega) (h1.symm.trans h0)

/-- **Uniqueness of the string decomposition.** -/
theorem IsStrings.eq_zero (h : Regular q M) {m : ℤ} : ∀ (N : ℕ) {u : ℕ →₀ M}, S.IsStrings m u 0 →
    (∀ n, N ≤ n → u n = 0) → u = 0 := by
  intro N
  induction N with
  | zero => exact fun _ hN => Finsupp.ext fun n => hN n (Nat.zero_le _)
  | succ N ih =>
    intro u hu hN
    refine ih hu fun n hn => ?_
    rcases hn.eq_or_lt with rfl | hn
    · by_cases hm : (N : ℤ) + m < 0
      · exact hu.zero N hm
      · refine eq_zero_of_E_pow_F_pow h (hu.mem N) (hu.highest N) (N := N) (by omega) ?_
        have h1 := congrArg (S.E ^ N) hu.sum
        rw [map_zero, Finsupp.sum, map_sum, sum_eq_single N] at h1
        · exact h1
        · intro k hk hkN
          rcases lt_or_gt_of_ne hkN with h2 | h2
          · exact S.E_pow_F_pow_of_lt (hu.mem k) (hu.highest k) h2
          · exact absurd (hN k h2) (Finsupp.mem_support_iff.1 hk)
        · intro hk; rw [Finsupp.notMem_support_iff.1 hk, map_zero, map_zero]
    · exact hN n hn

theorem strings_unique (h : Regular q M) {m : ℤ} {u u' : ℕ →₀ M} {v : M} (hu : S.IsStrings m u v)
    (hu' : S.IsStrings m u' v) : u = u' := by
  have h1 := hu.add (hu'.smul (-1))
  rw [neg_one_smul R v, add_neg_cancel, neg_one_smul R u'] at h1
  refine eq_of_sub_eq_zero ((sub_eq_add_neg _ _).trans (h1.eq_zero h ((u + -u').support.sup id + 1) fun n hn => ?_))
  by_contra hne
  have := le_sup (f := id) (Finsupp.mem_support_iff.2 hne)
  simp only [id] at this
  omega

/-- Existence for `m ≥ 0`: no condition on `F`. -/
theorem strings_exist_nonneg (h : Units' q) {m : ℤ} (hm : 0 ≤ m) : ∀ (N : ℕ) {v : M}, v ∈ S.W m →
    (S.E ^ N) v = 0 → ∃ u, S.IsStrings m u v := by
  intro N
  induction N with
  | zero => intro v _ h0; rw [pow_zero, Module.End.one_apply] at h0; subst h0; exact ⟨0, .nil m⟩
  | succ N ih =>
    intro v hv h0
    obtain ⟨c, hc⟩ := h.coef (m := m + 2 * N) (b := 0) (a := N) (by push_cast; omega)
    set w := ((c⁻¹ : Rˣ) : R) • (S.E ^ N) v with hw
    have hwm : w ∈ S.W (m + 2 * N) := Submodule.smul_mem _ _ (S.E_pow_mem hv N)
    have hwE : S.E w = 0 := by
      rw [hw, map_smul, ← Module.End.mul_apply, ← pow_succ', h0, smul_zero]
    have h1 := S.E_pow_F_pow hwm hwE 0 N
    rw [zero_add, pow_zero, Module.End.one_apply, ← hc, hw, smul_smul, Units.mul_inv, one_smul, ← hw] at h1
    have h2 := S.F_pow_mem hwm N
    rw [add_sub_cancel_right] at h2
    obtain ⟨u, hu⟩ := ih (Submodule.sub_mem _ hv h2) (by rw [map_sub, h1, sub_self])
    have h3 := hu.add (IsStrings.single (m := m) (n := N) (by omega) hwm hwE)
    rw [sub_add_cancel] at h3
    exact ⟨_, h3⟩

theorem exists_finset_sum {ι : Type*} (s : Finset ι) {m : ℤ} (f : ι → M) (h : ∀ i ∈ s, ∃ u, S.IsStrings m u (f i)) :
    ∃ u, S.IsStrings m u (∑ i ∈ s, f i) := by
  refine sum_induction f (fun v => ∃ u, S.IsStrings m u v) ?_ ⟨0, .nil m⟩ h
  rintro a b ⟨u, hu⟩ ⟨u', hu'⟩; exact ⟨_, hu.add hu'⟩

/-- **Existence of the string decomposition.** -/
theorem strings_exist (h : Units' q) {m : ℤ} {v : M} (hv : v ∈ S.W m) (hE : ∀ x, ∃ N, (S.E ^ N) x = 0)
    (hF : ∀ x, ∃ N, (S.F ^ N) x = 0) : ∃ u, S.IsStrings m u v := by
  rcases le_total 0 m with hm | hm
  · obtain ⟨N, hN⟩ := hE v
    exact strings_exist_nonneg h hm N hv hN
  -- for `m ≤ 0`, decompose along `E` first, and reverse each string
  obtain ⟨p, rfl⟩ := Int.exists_eq_neg_ofNat hm
  obtain ⟨N, hN⟩ := hF v
  obtain ⟨w, hw⟩ := strings_exist_nonneg (S := S.swap) h (m := p) (by omega) N (v := v) hv hN
  rw [← hw.sum]
  refine exists_finset_sum _ _ fun n _ => ?_
  -- `w n` is a lowest-weight vector of weight `−ν`, `ν = p + 2n`
  have hwm := hw.mem n
  have hwF : S.F (w n) = 0 := hw.highest n
  obtain ⟨c, hc⟩ := h.coef (m := (p : ℤ) + 2 * n) (b := n) (a := n + p) (by push_cast; omega)
  have h1 := S.swap.E_pow_F_pow hwm hwF n (n + p)
  change (S.F ^ (n + p)) ((S.E ^ (n + (n + p))) (w n)) = _ • (S.E ^ n) (w n) at h1
  obtain ⟨k, hk⟩ := hE (w n)
  have h2 : (S.E ^ (n + (n + p) + 1)) (w n) = 0 :=
    S.swap.F_pow_eq_zero h.regular hwm hwF (k := k) hk (by push_cast; omega)
  have h3 : (S.E ^ (n + (n + p))) (w n) ∈ S.W (-(p : ℤ) + 2 * ((n + p : ℕ) : ℤ)) := by
    have := S.E_pow_mem (m := -((p : ℤ) + 2 * n)) hwm (n + (n + p))
    rwa [show -((p : ℤ) + 2 * n) + 2 * ((n + (n + p) : ℕ) : ℤ) = -(p : ℤ) + 2 * ((n + p : ℕ) : ℤ) by
      push_cast; ring] at this
  have h4 := (IsStrings.single (S := S) (m := -(p : ℤ)) (n := n + p) (by push_cast; omega) h3
    (by rw [← Module.End.mul_apply, ← pow_succ', h2])).smul ((c⁻¹ : Rˣ) : R)
  rw [h1, ← hc, smul_smul, Units.inv_mul, one_smul] at h4
  exact ⟨_, h4⟩

/-- The condition `uₙ = 0` for `n + m < 0` says that `uₙ = 0` whenever `Fⁿ uₙ = 0`. -/
theorem pow_F_eq_zero_iff (h : Regular q M) (hF : ∀ x, ∃ N, (S.F ^ N) x = 0) {m : ℤ} {n : ℕ} {x : M}
    (hx : x ∈ S.W (m + 2 * n)) (hE : S.E x = 0) : (S.F ^ n) x = 0 ↔ (n : ℤ) + m < 0 ∨ x = 0 := by
  constructor
  · intro h0
    by_cases hm : (n : ℤ) + m < 0
    · exact Or.inl hm
    · exact Or.inr (eq_zero_of_E_pow_F_pow h hx hE (N := n) (by omega) (by rw [h0, map_zero]))
  · rintro (hm | rfl)
    · obtain ⟨k, hk⟩ := hF x
      exact S.F_pow_eq_zero h hx hE hk (by omega)
    · exact map_zero _

end Sl2

end QuantumStrings

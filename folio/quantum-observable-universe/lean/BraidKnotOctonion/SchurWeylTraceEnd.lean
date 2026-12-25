/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.SchurWeylTrace

/-!
# The Schur–Weyl trace split on `V^{⊗r}`, on operators

The operator form of `SchurWeylTrace`, with no coordinate matrices: `V^{⊗(n+1)}` is the free
module `(Fin (n + 1) → Fin 2) → R` on words, and every operator is a `Module.End`.

* `opE M` is the operator with kernel `M : ι → ι → R`, `(opE M v) a = Σ_b M a b · v b`;
  `opE_mul` composes kernels. `EmE = opE (Em q n)` and `FmE = opE (fmK q n)` are the raising
  and lowering operators of `U_q(sl₂)`.
* `EmE_mul_FmE_sub`: `[E, F]` is the diagonal operator with entries `Dg`, the signed quantum
  integers of `SchurWeylTrace.Dg_eq`.
* `Em_injE`: `E` is injective on the weight-`m` vectors with `2m < r`.

-- Ref: [jimbo1986] Jimbo, *Lett. Math. Phys.* 11 (1986); [kassel1995] Kassel, *Quantum
-- Groups*, GTM 155, Ch. VI–VII
-/

namespace QOU.Archimedean.SchurWeylTrace

open QOU.Archimedean.RossoJonesGeneral

variable {R : Type*} [CommRing R] {q : R}

/-! ## Operators from kernels -/

section Kernel

variable {ι : Type*} [Fintype ι]

/-- The operator with kernel `M`: `(opE M v) a = Σ_b M a b · v b`. -/
noncomputable def opE (M : ι → ι → R) : Module.End R (ι → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem opE_apply (M : ι → ι → R) (v : ι → R) (a : ι) : opE M v a = ∑ b, M a b * v b := by
  simp [opE, LinearMap.sum_apply]

/-- Kernels compose. -/
theorem opE_mul (M N : ι → ι → R) :
    opE M * opE N = opE fun a c => ∑ b, M a b * N b c := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [Module.End.mul_apply, opE_apply, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun b _ => by ring

theorem opE_sub (M N : ι → ι → R) : opE M - opE N = opE (M - N) := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [LinearMap.sub_apply, Pi.sub_apply, opE_apply, sub_mul, Finset.sum_sub_distrib]

end Kernel

/-! ## `E`, `F` and `[E, F]` -/

/-- The kernel of the lowering operator `F = Σ_k K⁻¹ ⊗ ⋯ ⊗ K⁻¹ ⊗ f_k`, `f : 1 ↦ 0`. -/
noncomputable def fmK (q : R) (n : ℕ) (a b : Fin (n + 1) → Fin 2) : R :=
  ∑ k, if b k = 1 then (if a = Function.update b k 0 then psi q k b else 0) else 0

/-- The raising operator `E` of `U_q(sl₂)` on `V^{⊗(n+1)}`. -/
noncomputable def EmE (q : R) (n : ℕ) : Module.End R ((Fin (n + 1) → Fin 2) → R) :=
  opE fun a b => Em q n a b

/-- The lowering operator `F` of `U_q(sl₂)` on `V^{⊗(n+1)}`. -/
noncomputable def FmE (q : R) (n : ℕ) : Module.End R ((Fin (n + 1) → Fin 2) → R) :=
  opE (fmK q n)

/-- The diagonal operator with entries `Dg`. -/
noncomputable def DgE (q : R) (n : ℕ) : Module.End R ((Fin (n + 1) → Fin 2) → R) :=
  opE fun a b => if a = b then Dg q b else 0

theorem DgE_apply (q : R) {n : ℕ} (v : (Fin (n + 1) → Fin 2) → R) (a : Fin (n + 1) → Fin 2) :
    DgE q n v a = Dg q a * v a := by
  rw [DgE, opE_apply, Finset.sum_eq_single a]
  · simp
  · intro b _ hb; simp [Ne.symm hb]
  · intro h; exact absurd (Finset.mem_univ a) h

/-- `X · E` column by column, for any kernel `X`. -/
theorem sum_mul_Em (q : R) {n : ℕ} (X : (Fin (n + 1) → Fin 2) → (Fin (n + 1) → Fin 2) → R)
    (a b : Fin (n + 1) → Fin 2) :
    ∑ c, X a c * Em q n c b
      = ∑ k, if b k = 0 then X a (Function.update b k 1) * phiN q k b else 0 := by
  simp only [Em_apply', Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  by_cases hk : b k = 0
  · simp only [hk, if_true, mul_ite, mul_zero]
    rw [Finset.sum_ite_eq' Finset.univ, if_pos (Finset.mem_univ _)]
  · simp [hk]

/-- `X · F` column by column, for any kernel `X`. -/
theorem sum_mul_fmK (q : R) {n : ℕ} (X : (Fin (n + 1) → Fin 2) → (Fin (n + 1) → Fin 2) → R)
    (a b : Fin (n + 1) → Fin 2) :
    ∑ c, X a c * fmK q n c b
      = ∑ k, if b k = 1 then X a (Function.update b k 0) * psi q k b else 0 := by
  simp only [fmK, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  by_cases hk : b k = 1
  · simp only [hk, if_true, mul_ite, mul_zero]
    rw [Finset.sum_ite_eq' Finset.univ, if_pos (Finset.mem_univ _)]
  · simp [hk]

/-- **`[E, F]` is diagonal**, with entries `Dg`. -/
theorem EmE_mul_FmE_sub (hq : IsUnit q) (n : ℕ) :
    EmE q n * FmE q n - FmE q n * EmE q n = DgE q n := by
  rw [EmE, FmE, DgE, opE_mul, opE_mul, opE_sub]
  congr 1
  funext a b
  simp only [Pi.sub_apply]
  rw [sum_mul_fmK, sum_mul_Em]
  simp only [Em_apply', fmK]
  -- both sides as double sums over (k, l): k the F-site, l the E-site
  set A : Fin (n + 1) → Fin (n + 1) → R := fun k l =>
    if b k = 1 then (if Function.update b k 0 l = 0 then
      (if a = Function.update (Function.update b k 0) l 1 then
        phiN q l (Function.update b k 0) * psi q k b else 0) else 0) else 0 with hA
  set B : Fin (n + 1) → Fin (n + 1) → R := fun k l =>
    if b l = 0 then (if Function.update b l 1 k = 1 then
      (if a = Function.update (Function.update b l 1) k 0 then
        psi q k (Function.update b l 1) * phiN q l b else 0) else 0) else 0 with hB
  have hEF : (∑ k, if b k = 1 then
      (∑ l, if Function.update b k 0 l = 0 then
        (if a = Function.update (Function.update b k 0) l 1 then
          phiN q l (Function.update b k 0) else 0) else 0) * psi q k b else 0)
      = ∑ k, ∑ l, A k l := by
    refine Finset.sum_congr rfl fun k _ => ?_
    by_cases hk : b k = 1
    · simp only [hA, hk, if_true, Finset.sum_mul]
      refine Finset.sum_congr rfl fun l _ => ?_
      split_ifs <;> ring
    · simp [hA, hk]
  have hFE : (∑ l, if b l = 0 then
      (∑ k, if Function.update b l 1 k = 1 then
        (if a = Function.update (Function.update b l 1) k 0 then
          psi q k (Function.update b l 1) else 0) else 0) * phiN q l b else 0)
      = ∑ k, ∑ l, B k l := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun l _ => ?_
    by_cases hl : b l = 0
    · simp only [hB, hl, if_true, Finset.sum_mul]
      refine Finset.sum_congr rfl fun k _ => ?_
      split_ifs <;> ring
    · simp [hB, hl]
  rw [hEF, hFE]
  simp only [← Finset.sum_sub_distrib]
  have hoff : ∀ k l, l ≠ k → A k l = B k l := by
    intro k l hlk
    have hkl : k ≠ l := Ne.symm hlk
    simp only [hA, hB, Function.update_of_ne hlk, Function.update_of_ne hkl,
      Function.update_comm hkl]
    by_cases hk : b k = 1
    · by_cases hl : b l = 0
      · simp only [hk, hl, if_true]
        split_ifs
        · exact weight_swap hq b k l hkl hk hl
        · rfl
      · simp [hk, hl]
    · simp [hk]
  have hdiag : ∀ k, ∑ l, (A k l - B k l) = A k k - B k k := by
    intro k
    rw [Finset.sum_eq_single k]
    · intro l _ hlk; rw [hoff k l hlk, sub_self]
    · intro h; exact absurd (Finset.mem_univ k) h
  simp only [hdiag]
  have hkk : ∀ k, A k k - B k k
      = if a = b then (if b k = 1 then 1 else -1) * (psi q k b * phiN q k b) else 0 := by
    intro k
    have h10 : ((1 : Fin 2) = 0) ↔ False := by decide
    have h01 : ((0 : Fin 2) = 1) ↔ False := by decide
    simp only [hA, hB, Function.update_self, Function.update_idem, phiN_update_self,
      psi_update_self]
    by_cases hk : b k = 1
    · have hk0 : b k ≠ 0 := by rw [hk]; decide
      simp only [hk, h10, if_true, if_false, sub_zero]
      rw [Function.update_eq_self_iff.mpr hk.symm]
      split_ifs <;> ring
    · have hk0 : b k = 0 := by
        rcases Fin.exists_fin_two.mp ⟨b k, rfl⟩ with h | h
        · exact h
        · exact absurd h hk
      simp only [hk0, h01, if_true, if_false, zero_sub]
      rw [Function.update_eq_self_iff.mpr hk0.symm]
      split_ifs <;> ring
  simp only [hkk]
  by_cases hab : a = b
  · subst hab; simp [Dg]
  · simp [hab]

/-! ## Weights and injectivity of `E` -/

theorem EmE_apply (q : R) {n : ℕ} (v : (Fin (n + 1) → Fin 2) → R) (a : Fin (n + 1) → Fin 2) :
    EmE q n v a = ∑ b, Em q n a b * v b := opE_apply _ _ _

theorem FmE_apply (q : R) {n : ℕ} (v : (Fin (n + 1) → Fin 2) → R) (a : Fin (n + 1) → Fin 2) :
    FmE q n v a = ∑ b, fmK q n a b * v b := opE_apply _ _ _

theorem fmK_weight (q : R) {n : ℕ} (a b : Fin (n + 1) → Fin 2) (h : fmK q n a b ≠ 0) :
    ones a + 1 = ones b := by
  rw [fmK] at h
  obtain ⟨k, -, hk⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  by_cases hb : b k = 1
  · rw [if_pos hb] at hk
    by_cases ha : a = Function.update b k 0
    · subst ha
      have h0 : Function.update b k 0 k = 0 := Function.update_self _ _ _
      have := ones_update (Function.update b k 0) k h0
      rwa [Function.update_idem, Function.update_eq_self_iff.mpr hb.symm, eq_comm] at this
    · rw [if_neg ha] at hk; exact absurd rfl hk
  · rw [if_neg hb] at hk; exact absurd rfl hk

theorem supp_EmE {n m : ℕ} (q : R) {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp m v) :
    Supp (m + 1) (EmE q n v) := by
  intro a ha
  rw [EmE_apply]
  refine Finset.sum_eq_zero fun b _ => ?_
  by_cases hb : ones b = m
  · have : Em q n a b = 0 := by
      by_contra h; exact ha (by rw [Em_weight q a b h, hb])
    rw [this, zero_mul]
  · rw [hv b hb, mul_zero]

theorem supp_FmE {n m : ℕ} (q : R) {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp (m + 1) v) :
    Supp m (FmE q n v) := by
  intro a ha
  rw [FmE_apply]
  refine Finset.sum_eq_zero fun b _ => ?_
  by_cases hb : ones b = m + 1
  · have : fmK q n a b = 0 := by
      by_contra h; exact ha (by have := fmK_weight q a b h; omega)
    rw [this, zero_mul]
  · rw [hv b hb, mul_zero]

theorem FmE_supp_zero {n : ℕ} (q : R) {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp 0 v) :
    FmE q n v = 0 := by
  funext a
  rw [FmE_apply, Pi.zero_apply]
  refine Finset.sum_eq_zero fun b _ => ?_
  by_cases h : fmK q n a b = 0
  · rw [h, zero_mul]
  · have := fmK_weight q a b h
    rw [hv b (by omega), mul_zero]

theorem DgE_supp (hq : IsUnit q) {n m : ℕ} {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp m v) :
    DgE q n v = sq q m (n + 1 - m) • v := by
  funext b
  rw [DgE_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hb : ones b = m
  · rw [Dg_eq hq, hb]
  · rw [hv b hb, mul_zero, mul_zero]

theorem EmE_FmE_apply (hq : IsUnit q) {n : ℕ} (v : (Fin (n + 1) → Fin 2) → R) :
    EmE q n (FmE q n v) = FmE q n (EmE q n v) + DgE q n v := by
  rw [← EmE_mul_FmE_sub hq n, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply]
  abel

/-- **`E` is injective on the lower half**: a weight-`m` vector with `2m < r` killed by `E`
is zero (`r = n + 1`, `[k]` not a zero divisor for `k ≤ r`). -/
theorem Em_injE (hq : IsUnit q) {n m : ℕ} (hqn : QIntRegular q (n + 1)) (hm : 2 * m < n + 1)
    {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp m v) (hE : EmE q n v = 0) : v = 0 := by
  set w : ℕ → (Fin (n + 1) → Fin 2) → R := fun j => (fun u => FmE q n u)^[j] v with hw
  have wsucc : ∀ j, w (j + 1) = FmE q n (w j) := fun j => Function.iterate_succ_apply' _ _ _
  have hsupp : ∀ j, j ≤ m → Supp (m - j) (w j) := by
    intro j
    induction j with
    | zero => intro _; simpa [hw] using hv
    | succ j ih =>
      intro hj
      rw [wsucc]
      have := ih (by omega)
      rw [show m - j = (m - (j + 1)) + 1 by omega] at this
      exact supp_FmE q this
  set D := n + 1 - 2 * m with hD
  have hc : ∀ j, j ≤ m → EmE q n (w (j + 1))
      = (-∑ i ∈ Finset.range (j + 1), qn q (D + 2 * i)) • w j := by
    intro j
    induction j with
    | zero =>
      intro _
      rw [wsucc, EmE_FmE_apply hq, show w 0 = v from rfl, hE, map_zero, zero_add,
        DgE_supp hq hv]
      congr 1
      simp only [sq]
      rw [if_neg (by omega), show n + 1 - m - m = D by omega]
      simp
    | succ j ih =>
      intro hj
      rw [wsucc (j + 1), EmE_FmE_apply hq, ih (by omega), map_smul, ← wsucc,
        DgE_supp hq (hsupp (j + 1) hj), ← add_smul]
      congr 1
      rw [Finset.sum_range_succ _ (j + 1)]
      simp only [sq]
      rw [if_neg (by omega), show n + 1 - (m - (j + 1)) - (m - (j + 1)) = D + 2 * (j + 1) by omega]
      ring
  have hcne : ∀ j, j ≤ m → (-∑ i ∈ Finset.range (j + 1), qn q (D + 2 * i)) ∈ nonZeroDivisors R := by
    intro j hj
    rw [sum_qn q hq D (by omega) (j + 1)]
    exact neg_mem_regular (mul_mem (hqn _ (by omega) (by omega)) (hqn _ (by omega) (by omega)))
  have htop : w (m + 1) = 0 := by
    rw [wsucc]
    have := hsupp m le_rfl
    rw [Nat.sub_self] at this
    exact FmE_supp_zero q this
  have hdown : ∀ t, t ≤ m + 1 → w (m + 1 - t) = 0 := by
    intro t
    induction t with
    | zero => intro _; simpa using htop
    | succ t ih =>
      intro ht
      have h1 := hc (m - t) (by omega)
      have hz : w (m - t + 1) = 0 := by
        rw [show m - t + 1 = m + 1 - t by omega]; exact ih (by omega)
      rw [hz, map_zero] at h1
      have h2 := eq_zero_of_smul (hcne (m - t) (by omega)) h1.symm
      rwa [show m + 1 - (t + 1) = m - t by omega]
  have := hdown (m + 1) le_rfl
  rwa [Nat.sub_self] at this


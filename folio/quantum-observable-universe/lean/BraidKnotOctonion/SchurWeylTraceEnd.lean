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
open QOU.IwahoriHecke.TensorMarkovModel (zD markov_cox_eq_quantumTrace')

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


/-! ## Entries of an operator; rectangular kernels -/

section Ent

variable {ι κ μ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]

/-- The `(a, b)` entry of an operator in the standard basis: the `a`-coordinate of `X e_b`. -/
def ent (X : Module.End R (ι → R)) (a b : ι) : R := X (Pi.single b 1) a

theorem apply_eq_sum_ent (X : Module.End R (ι → R)) (v : ι → R) (a : ι) :
    X v a = ∑ b, ent X a b * v b := by
  conv_lhs => rw [show v = ∑ b, v b • (Pi.single b 1 : ι → R) from by
    funext x; simp [Finset.sum_apply, Pi.single_apply]]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, ent, mul_comm]

theorem ent_mul (X Y : Module.End R (ι → R)) (a c : ι) :
    ent (X * Y) a c = ∑ b, ent X a b * ent Y b c := by
  rw [ent, Module.End.mul_apply, apply_eq_sum_ent]; rfl

theorem ent_opE (M : ι → ι → R) : ent (opE M) = M := by
  funext a c
  rw [ent, opE_apply, Finset.sum_eq_single c]
  · simp
  · intro b _ hb; simp [Pi.single_apply, hb]
  · intro h; exact absurd (Finset.mem_univ c) h

omit [Fintype ι] in
theorem ent_one (a b : ι) : ent (1 : Module.End R (ι → R)) a b = if a = b then 1 else 0 := by
  simp [ent, Pi.single_apply]

omit [DecidableEq ι] in
/-- The linear map with rectangular kernel `M`: `(opR M v) a = Σ_b M a b · v b`. -/
noncomputable def opR (M : κ → ι → R) : (ι → R) →ₗ[R] (κ → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

omit [DecidableEq ι] [Fintype κ] in
theorem opR_apply (M : κ → ι → R) (v : ι → R) (a : κ) : opR M v a = ∑ b, M a b * v b := by
  simp [opR, LinearMap.sum_apply]

omit [DecidableEq ι] in
theorem opR_comp [Fintype μ] (M : μ → κ → R) (N : κ → ι → R) :
    opR M ∘ₗ opR N = opR fun a c => ∑ b, M a b * N b c := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [LinearMap.comp_apply, opR_apply, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun b _ => by ring

theorem trace_opR (M : ι → ι → R) : LinearMap.trace R (ι → R) (opR M) = ∑ a, M a a := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R ι)]
  change ∑ a, LinearMap.toMatrix (Pi.basisFun R ι) (Pi.basisFun R ι) (opR M) a a = _
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [LinearMap.toMatrix_apply, Pi.basisFun_repr, Pi.basisFun_apply, opR_apply,
    Finset.sum_eq_single a]
  · simp
  · intro b _ hb; simp [Pi.single_apply, hb]
  · intro h; exact absurd (Finset.mem_univ a) h

end Ent

/-! ## Weight-space blocks; `E` is surjective on the upper half -/

/-- `X` preserves the weight (the number of ones). -/
def WPE {n : ℕ} (X : Module.End R ((Fin (n + 1) → Fin 2) → R)) : Prop :=
  ∀ a b, ent X a b ≠ 0 → ones a = ones b

/-- The weight-`m` block of `X`. -/
noncomputable def XlE {n : ℕ} (X : Module.End R ((Fin (n + 1) → Fin 2) → R)) (m : ℕ) :
    (St n m → R) →ₗ[R] (St n m → R) :=
  opR fun a b : St n m => ent X a.1 b.1

/-- `E` from weight `m` to weight `m + 1`. -/
noncomputable def ElE (q : R) (n m : ℕ) : (St n m → R) →ₗ[R] (St n (m + 1) → R) :=
  opR fun (a : St n (m + 1)) (b : St n m) => Em q n a.1 b.1

theorem ElE_comp_XlE {n : ℕ} (q : R) {X : Module.End R ((Fin (n + 1) → Fin 2) → R)}
    (hX : WPE X) (hc : X * EmE q n = EmE q n * X) (m : ℕ) :
    ElE q n m ∘ₗ XlE X m = XlE X (m + 1) ∘ₗ ElE q n m := by
  rw [ElE, XlE, XlE, opR_comp, opR_comp]
  congr 1
  funext a b
  have h := congrArg (fun Y => ent Y a.1 b.1) hc
  simp only [ent_mul, EmE, ent_opE] at h
  rw [← sum_over_weight (fun v => Em q n a.1 v * ent X v b.1) m fun v hv => by
      by_cases h0 : ent X v b.1 = 0
      · simp [h0]
      · exact absurd (by rw [hX v b.1 h0, b.2]) hv,
    ← sum_over_weight (fun v => ent X a.1 v * Em q n v b.1) (m + 1) fun v hv => by
      by_cases h0 : Em q n v b.1 = 0
      · simp [h0]
      · exact absurd (by rw [Em_weight q v b.1 h0, b.2]) hv, h]

theorem ker_ElE_inv {n : ℕ} (q : R) {X : Module.End R ((Fin (n + 1) → Fin 2) → R)}
    (hX : WPE X) (hc : X * EmE q n = EmE q n * X) (m : ℕ) :
    ∀ v ∈ LinearMap.ker (ElE q n m), XlE X m v ∈ LinearMap.ker (ElE q n m) := by
  intro v hv
  rw [LinearMap.mem_ker] at hv ⊢
  rw [← LinearMap.comp_apply, ElE_comp_XlE q hX hc, LinearMap.comp_apply, hv, map_zero]

/-- **The standard module** `W_{r,j}`, `r = n + 1`: the vectors of weight `r − j` killed by
`E` (the highest-weight vectors of the summand `L_{r−2j}` of `V^{⊗r}`). -/
noncomputable def WmodE (q : R) (n j : ℕ) : Submodule R (St n (n + 1 - j) → R) :=
  LinearMap.ker (ElE q n (n + 1 - j))

/-- The trace of `X` on the kernel of `E` at weight `m`. -/
noncomputable def trKE (q : R) {n : ℕ} (X : Module.End R ((Fin (n + 1) → Fin 2) → R))
    (hX : WPE X) (hc : X * EmE q n = EmE q n * X) (m : ℕ) : R :=
  LinearMap.trace R (LinearMap.ker (ElE q n m)) ((XlE X m).restrict (ker_ElE_inv q hX hc m))

/-- `E` is injective from weight `m` when `2m < r`. -/
theorem ElE_inj (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (m : ℕ) (hm : 2 * m < n + 1) :
    Function.Injective (ElE q n m) := by
  rw [← LinearMap.ker_eq_bot, eq_bot_iff]
  intro u hu
  rw [LinearMap.mem_ker] at hu
  rw [Submodule.mem_bot]
  set v : (Fin (n + 1) → Fin 2) → R := fun c => if h : ones c = m then u ⟨c, h⟩ else 0 with hv
  have hsv : Supp m v := fun c hc => by simp only [hv]; rw [dif_neg hc]
  have hEv : EmE q n v = 0 := by
    funext a
    by_cases ha : ones a = m + 1
    · have h0 := congrFun hu ⟨a, ha⟩
      simp only [ElE, opR_apply, EmE_apply, Pi.zero_apply] at h0 ⊢
      rw [← h0, sum_over_weight _ m (fun c hc => by simp [hv, hc])]
      refine Finset.sum_congr rfl fun c _ => ?_
      simp only [hv]; rw [dif_pos c.2]
    · exact supp_EmE q hsv a ha
  have hv0 := Em_injE hq hqn hm hsv hEv
  funext y
  have := congrFun hv0 y.1
  simp only [hv, y.2, dif_pos, Pi.zero_apply] at this
  exact this


/-- `E^k` from weight `m` to weight `m + k`. -/
noncomputable def EcE (q : R) (n m : ℕ) : (k : ℕ) → ((St n m → R) →ₗ[R] (St n (m + k) → R))
  | 0 => LinearMap.id
  | k + 1 => ElE q n (m + k) ∘ₗ EcE q n m k

theorem EcE_comp_XlE {n : ℕ} (q : R) {X : Module.End R ((Fin (n + 1) → Fin 2) → R)}
    (hX : WPE X) (hc : X * EmE q n = EmE q n * X) (m : ℕ) :
    ∀ k, EcE q n m k ∘ₗ XlE X m = XlE X (m + k) ∘ₗ EcE q n m k
  | 0 => by simp [EcE]
  | k + 1 => by
    rw [EcE, LinearMap.comp_assoc, EcE_comp_XlE q hX hc m k, ← LinearMap.comp_assoc,
      ElE_comp_XlE q hX hc, LinearMap.comp_assoc]
    rfl

/-- `E^k` on vectors. -/
noncomputable def EpowE (q : R) (n k : ℕ) (v : (Fin (n + 1) → Fin 2) → R) :
    (Fin (n + 1) → Fin 2) → R :=
  (fun u => EmE q n u)^[k] v

theorem EpowE_succ (q : R) (n k : ℕ) (v : (Fin (n + 1) → Fin 2) → R) :
    EpowE q n (k + 1) v = EmE q n (EpowE q n k v) := Function.iterate_succ_apply' _ _ _

theorem supp_EpowE (q : R) {n m : ℕ} {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp m v) :
    ∀ k, Supp (m + k) (EpowE q n k v)
  | 0 => hv
  | k + 1 => by rw [EpowE_succ]; exact supp_EmE q (supp_EpowE q hv k)

theorem DgE_supp' (hq : IsUnit q) {n m : ℕ} {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp m v) :
    DgE q n v = qZ q (2 * (m : ℤ) - ((n : ℤ) + 1)) • v := by
  by_cases hm : m ≤ n + 1
  · rw [DgE_supp hq hv, sq_eq_qZ]
    congr 2
    push_cast [Nat.cast_sub hm]; ring
  · have : v = 0 := funext fun b => hv b (by have := ones_le' b; omega)
    subst this; simp

/-- `E^{j+1} F v = F E^{j+1} v + (Σ_{i ≤ j} [2(m+i) − r]) E^j v` for `v` of weight `m`. -/
theorem EpowE_FmE (hq : IsUnit q) {n m : ℕ} {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp m v) :
    ∀ j, EpowE q n (j + 1) (FmE q n v)
      = FmE q n (EpowE q n (j + 1) v)
        + (∑ i ∈ Finset.range (j + 1), qZ q (2 * (m : ℤ) - ((n : ℤ) + 1) + 2 * i)) • EpowE q n j v
  | 0 => by
    rw [EpowE_succ, show EpowE q n 0 (FmE q n v) = FmE q n v from rfl, EmE_FmE_apply hq,
      DgE_supp' hq hv, EpowE_succ, show EpowE q n 0 v = v from rfl]
    simp
  | j + 1 => by
    rw [EpowE_succ, EpowE_FmE hq hv j, map_add, EmE_FmE_apply hq, map_smul,
      DgE_supp' hq (supp_EpowE q hv (j + 1)), ← EpowE_succ, ← EpowE_succ, add_assoc, ← add_smul,
      Finset.sum_range_succ _ (j + 1), add_comm (qZ q _)]
    congr 3
    push_cast; ring_nf

/-- **`E^k` is injective on `V_m` when `2m + k ≤ r`.** -/
theorem EpowE_inj (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) :
    ∀ m k, 2 * m + k ≤ n + 1 → ∀ v : (Fin (n + 1) → Fin 2) → R, Supp m v →
      EpowE q n k v = 0 → v = 0 := by
  intro m
  induction m with
  | zero =>
    intro k
    induction k with
    | zero => intro _ v _ h; exact h
    | succ k ihk =>
      intro hk v hv h
      have hF : FmE q n v = 0 := FmE_supp_zero q hv
      have := EpowE_FmE hq hv k
      rw [hF, h, map_zero, zero_add, sum_qZ hq] at this
      have hE : EpowE q n (k + 1) (0 : (Fin (n + 1) → Fin 2) → R) = 0 := by
        clear this; generalize k + 1 = t; induction t with
        | zero => rfl
        | succ t iht => rw [EpowE_succ, iht, map_zero]
      rw [hE] at this
      have hc : qn q (k + 1) * qZ q (2 * ((0 : ℕ) : ℤ) - ((n : ℤ) + 1) + ((k + 1 : ℕ) : ℤ) - 1) ∈
          nonZeroDivisors R := by
        rw [show 2 * ((0 : ℕ) : ℤ) - ((n : ℤ) + 1) + ((k + 1 : ℕ) : ℤ) - 1
          = -((n + 1 - k : ℕ) : ℤ) by push_cast [Nat.cast_sub (show k ≤ n + 1 by omega)]; ring,
          qZ_neg_nat]
        exact mul_mem (hqn _ (by omega) (by omega))
          (neg_mem_regular (hqn _ (by omega) (by omega)))
      exact ihk (by omega) v hv (eq_zero_of_smul hc this.symm)
  | succ m ihm =>
    intro k
    induction k with
    | zero => intro _ v _ h; exact h
    | succ k ihk =>
      intro hk v hv h
      have hFs : Supp m (FmE q n v) := supp_FmE q hv
      have hF : FmE q n v = 0 := by
        refine ihm (k + 2) (by omega) _ hFs ?_
        rw [EpowE_FmE hq hv (k + 1), EpowE_succ q n (k + 1), h, map_zero,
          map_zero, smul_zero, add_zero]
      have := EpowE_FmE hq hv k
      have hE : EpowE q n (k + 1) (0 : (Fin (n + 1) → Fin 2) → R) = 0 := by
        clear this; generalize k + 1 = t; induction t with
        | zero => rfl
        | succ t iht => rw [EpowE_succ, iht, map_zero]
      rw [hF, h, map_zero, zero_add, sum_qZ hq, hE] at this
      have hc : qn q (k + 1) * qZ q (2 * ((m + 1 : ℕ) : ℤ) - ((n : ℤ) + 1) + ((k + 1 : ℕ) : ℤ) - 1)
          ∈ nonZeroDivisors R := by
        rw [show 2 * ((m + 1 : ℕ) : ℤ) - ((n : ℤ) + 1) + ((k + 1 : ℕ) : ℤ) - 1
          = -((n + 1 - 2 * (m + 1) - k : ℕ) : ℤ) by
            push_cast [Nat.cast_sub (show k ≤ n + 1 - 2 * (m + 1) by omega),
              Nat.cast_sub (show 2 * (m + 1) ≤ n + 1 by omega)]; ring,
          qZ_neg_nat]
        exact mul_mem (hqn _ (by omega) (by omega))
          (neg_mem_regular (hqn _ (by omega) (by omega)))
      exact ihk (by omega) v hv (eq_zero_of_smul hc this.symm)

theorem ext0_ElE (q : R) {n m : ℕ} (u : St n m → R) :
    ext0 (m + 1) (ElE q n m u) = EmE q n (ext0 m u) := by
  funext a
  by_cases ha : ones a = m + 1
  · simp only [ext0, ha, dif_pos, ElE, opR_apply, EmE_apply]
    rw [sum_over_weight (fun c => Em q n a c * (if h : ones c = m then u ⟨c, h⟩ else 0)) m
      (fun c hc => by simp [hc])]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [dif_pos c.2]
  · rw [supp_EmE q (supp_ext0 u) a ha]
    simp only [ext0]; rw [dif_neg ha]

theorem ext0_EcE (q : R) {n m : ℕ} (u : St n m → R) :
    ∀ k, ext0 (m + k) (EcE q n m k u) = EpowE q n k (ext0 m u)
  | 0 => rfl
  | k + 1 => by
    rw [EcE, LinearMap.comp_apply]
    show ext0 (m + k + 1) (ElE q n (m + k) (EcE q n m k u)) = _
    rw [ext0_ElE, ext0_EcE q u k, ← EpowE_succ]

theorem EcE_inj (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (m k : ℕ)
    (h : 2 * m + k ≤ n + 1) : Function.Injective (EcE q n m k) := by
  rw [← LinearMap.ker_eq_bot, eq_bot_iff]
  intro u hu
  rw [LinearMap.mem_ker] at hu
  rw [Submodule.mem_bot]
  apply ext0_eq_zero
  refine EpowE_inj hq hqn m k h _ (supp_ext0 u) ?_
  rw [← ext0_EcE, hu]
  funext c; simp [ext0]

theorem trace_XlE_empty {n : ℕ} (X : Module.End R ((Fin (n + 1) → Fin 2) → R))
    (m : ℕ) (hm : n + 1 < m) : LinearMap.trace R _ (XlE X m) = 0 := by
  rw [XlE, trace_opR]
  exact Finset.sum_eq_zero fun i _ => absurd i.2 (by have := ones_le' i.1; omega)

section Field

variable {𝕜 : Type*} [Field 𝕜]

/-- **`E` is surjective on the upper half**: from weight `m` onto weight `m + 1` when
`r ≤ 2m + 1`. -/
theorem ElE_surj {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (m : ℕ)
    (hm : n + 1 ≤ 2 * m + 1) : Function.Surjective (ElE q n m) := by
  by_cases hmn : n + 1 < m + 1
  · intro y
    refine ⟨0, funext fun x => ?_⟩
    exact absurd x.2 (by have := ones_le' x.1; omega)
  -- the transposed kernel is injective
  have hinj : Function.Injective
      (opR fun (b : St n m) (a : St n (m + 1)) => Em q n a.1 b.1) := by
    rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro u hu
    rw [LinearMap.mem_ker] at hu
    rw [Submodule.mem_bot]
    set v : (Fin (n + 1) → Fin 2) → 𝕜 :=
      fun c => if h : ones (cmp c) = m + 1 then u ⟨cmp c, h⟩ else 0 with hv
    have hsv : Supp (n - m) v := by
      intro c hc
      have := ones_cmp c
      simp only [hv]
      rw [dif_neg (by omega)]
    have hEv : EmE (Ring.inverse q) n v = 0 := by
      funext a
      by_cases ha : ones a = n - m + 1
      · have hx : ones (cmp a) = m := by have := ones_cmp a; omega
        have h0 := congrFun hu ⟨cmp a, hx⟩
        rw [opR_apply, Pi.zero_apply] at h0
        rw [EmE_apply, Pi.zero_apply, ← h0]
        have e : ∀ c, Em (Ring.inverse q) n a c * v c
            = (fun y => Em q n y (cmp a) * (if h : ones y = m + 1 then u ⟨y, h⟩ else 0))
                (cmp c) := by
          intro c
          simp only [hv, Em_transpose hq (cmp a) (cmp c), cmp_cmp]
        rw [Finset.sum_congr rfl fun c _ => e c,
          Fintype.sum_equiv (Function.Involutive.toPerm cmp cmp_cmp)
            (fun c => (fun y => Em q n y (cmp a) *
              (if h : ones y = m + 1 then u ⟨y, h⟩ else 0)) (cmp c))
            (fun y => Em q n y (cmp a) * (if h : ones y = m + 1 then u ⟨y, h⟩ else 0))
            (fun c => rfl)]
        rw [sum_over_weight _ (m + 1) (fun y hy => by simp [hy])]
        refine Finset.sum_congr rfl fun y _ => ?_
        rw [dif_pos y.2]
      · exact supp_EmE (Ring.inverse q) hsv a ha
    have hqn' : QIntRegular (Ring.inverse q) (n + 1) := fun k h1 h2 => by
      rw [qn_inv hq]; exact hqn k h1 h2
    have hv0 := Em_injE hq.ringInverse hqn' (by omega) hsv hEv
    funext y
    have := congrFun hv0 (cmp y.1)
    simp only [hv, cmp_cmp, y.2, dif_pos, Pi.zero_apply] at this
    exact this
  -- rank of the transpose
  have hrank : Module.finrank 𝕜 (LinearMap.range (ElE q n m))
      = Module.finrank 𝕜 (St n (m + 1) → 𝕜) := by
    have h1 := (LinearMap.toMatrix' (ElE q n m)).rank_transpose
    have hT : (LinearMap.toMatrix' (ElE q n m)).transpose.mulVecLin
        = opR fun (b : St n m) (a : St n (m + 1)) => Em q n a.1 b.1 := by
      refine LinearMap.ext fun w => funext fun b => ?_
      change ∑ x, LinearMap.toMatrix' (ElE q n m) x b * w x = _
      simp [LinearMap.toMatrix'_apply, ElE, opR_apply, Pi.single_apply]
    have hM : (LinearMap.toMatrix' (ElE q n m)).mulVecLin = ElE q n m :=
      LinearMap.ext fun w => LinearMap.toMatrix'_mulVec _ w
    change Module.finrank 𝕜 (LinearMap.range
        (LinearMap.toMatrix' (ElE q n m)).transpose.mulVecLin)
      = Module.finrank 𝕜 (LinearMap.range (LinearMap.toMatrix' (ElE q n m)).mulVecLin) at h1
    rw [hT, hM, LinearMap.finrank_range_of_inj hinj] at h1
    exact h1.symm
  rw [← LinearMap.range_eq_top]
  exact Submodule.eq_top_of_finrank_eq hrank


/-- **One step of the split**: on the upper half, the weight-`m` trace is the trace on the
kernel of `E` plus the weight-`(m+1)` trace. -/
theorem trace_stepE {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    {X : Module.End 𝕜 ((Fin (n + 1) → Fin 2) → 𝕜)} (hX : WPE X)
    (hc : X * EmE q n = EmE q n * X) (m : ℕ) (hm : n + 1 ≤ 2 * m + 1) :
    LinearMap.trace _ _ (XlE X m) = trKE q X hX hc m + LinearMap.trace _ _ (XlE X (m + 1)) := by
  exact trace_eq_trace_ker_add (XlE X m) (XlE X (m + 1)) (ElE q n m) (ElE_surj hq hqn m hm)
    (ElE_comp_XlE q hX hc m) (ker_ElE_inv q hX hc m)

/-! ## 8. The trace split -/


/-- **The split on the upper half.** For `s ≤ r` with `r ≤ 2(r − s) + 1`,
`T_{r−s}(X) = Σ_{j ≤ s} tr(X | ker E at weight r − j)`. -/
theorem trace_upperE {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    {X : Module.End 𝕜 ((Fin (n + 1) → Fin 2) → 𝕜)} (hX : WPE X)
    (hc : X * EmE q n = EmE q n * X) :
    ∀ s, s ≤ n + 1 → n + 1 ≤ 2 * (n + 1 - s) + 1 →
      LinearMap.trace _ _ (XlE X (n + 1 - s))
        = ∑ j ∈ Finset.range (s + 1), trKE q X hX hc (n + 1 - j) := by
  intro s
  induction s with
  | zero =>
    intro _ _
    rw [Nat.sub_zero, trace_stepE hq hqn hX hc (n + 1) (by omega),
      trace_XlE_empty X (n + 1 + 1) (by omega)]
    simp
  | succ s ih =>
    intro hs hm
    rw [trace_stepE hq hqn hX hc (n + 1 - (s + 1)) hm,
      show n + 1 - (s + 1) + 1 = n + 1 - s by omega, ih (by omega) (by omega),
      Finset.sum_range_succ _ (s + 1)]
    ring


/-- `E^{r−2m} : V_m → V_{r−m}` is bijective for `2m ≤ r`. -/
theorem EcE_bij {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (m : ℕ) (hm : 2 * m ≤ n + 1) :
    Function.Bijective (EcE q n m (n + 1 - 2 * m)) := by
  have hinj := EcE_inj hq hqn m (n + 1 - 2 * m) (by omega)
  have hdim : Module.finrank 𝕜 (St n m → 𝕜)
      = Module.finrank 𝕜 (St n (m + (n + 1 - 2 * m)) → 𝕜) := by
    rw [Module.finrank_fintype_fun_eq_card, Module.finrank_fintype_fun_eq_card, card_St, card_St,
      show m + (n + 1 - 2 * m) = n + 1 - m by omega, Nat.choose_symm (by omega)]
  exact ⟨hinj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mp hinj⟩

/-- **The lower half is isomorphic to the upper half**: `T_m(X) = T_{r−m}(X)` for `2m < r`. -/
theorem trace_lowerE {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    {X : Module.End 𝕜 ((Fin (n + 1) → Fin 2) → 𝕜)} (hX : WPE X)
    (hc : X * EmE q n = EmE q n * X) (m : ℕ) (hm : 2 * m < n + 1) :
    LinearMap.trace _ _ (XlE X m) = LinearMap.trace _ _ (XlE X (n + 1 - m)) := by
  set k := n + 1 - 2 * m with hk
  have hbij : Function.Bijective (EcE q n m k) := EcE_bij hq hqn m (by omega)
  set e := LinearEquiv.ofBijective (EcE q n m k) hbij
  have hconj : e.conj (XlE X m) = XlE X (m + k) := by
    apply LinearMap.ext; intro y
    obtain ⟨x, rfl⟩ := e.surjective y
    rw [LinearEquiv.conj_apply]
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply]
    show EcE q n m k (XlE X m x) = XlE X (m + k) (EcE q n m k x)
    rw [← LinearMap.comp_apply, EcE_comp_XlE q hX hc m k, LinearMap.comp_apply]
  have h := LinearMap.trace_conj' (XlE X m) e
  rw [hconj] at h
  rw [← h, show m + k = n + 1 - m by omega]

/-- **The Schur–Weyl trace split** (`r = n + 1`, `[k]_q ≠ 0` for `1 ≤ k ≤ r`). For every
weight-preserving `X` commuting with `E`,
`tr(X | V_m) = Σ_{j ≤ min(m, r − m)} tr(X | W_{r,j})`, `W_{r,j} = ker E ∩ V_{r−j}`. -/
theorem trace_splitE {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    {X : Module.End 𝕜 ((Fin (n + 1) → Fin 2) → 𝕜)} (hX : WPE X)
    (hc : X * EmE q n = EmE q n * X) (m : ℕ) (hm : m ≤ n + 1) :
    LinearMap.trace _ _ (XlE X m) = ∑ j ∈ Finset.range (min m (n + 1 - m) + 1), trKE q X hX hc (n + 1 - j) := by
  rcases Nat.lt_or_ge (2 * m) (n + 1) with h | h
  · rw [trace_lowerE hq hqn hX hc m h, min_eq_left (by omega)]
    have := trace_upperE hq hqn hX hc m (by omega) (by omega)
    exact this
  · rw [min_eq_right (by omega)]
    have := trace_upperE hq hqn hX hc (n + 1 - m) (by omega) (by omega)
    rwa [show n + 1 - (n + 1 - m) = m by omega] at this


end Field

/-! ## The weight-space trace -/

/-- The trace of `X` on the weight space of states with `m` ones. -/
noncomputable def TE {n : ℕ} (X : Module.End R ((Fin (n + 1) → Fin 2) → R)) (m : ℕ) : R :=
  ∑ u ∈ Finset.univ.filter (fun u : Fin (n + 1) → Fin 2 => ones u = m), ent X u u

theorem TE_eq_trace {n : ℕ} (X : Module.End R ((Fin (n + 1) → Fin 2) → R)) (m : ℕ) :
    TE X m = LinearMap.trace R _ (XlE X m) := by
  rw [TE, XlE, trace_opR]
  exact Finset.sum_subtype _ (by simp) (fun u => ent X u u)

/-- On an operator with kernel `M`, `TE` is the weight-space trace `T` of `RossoJonesGeneral`. -/
theorem TE_opE {n : ℕ} (M : (Fin (n + 1) → Fin 2) → (Fin (n + 1) → Fin 2) → R) (m : ℕ) :
    TE (opE M) m = T M m := by
  rw [TE, ent_opE]; rfl

theorem WPE_opE_iff {n : ℕ} (M : (Fin (n + 1) → Fin 2) → (Fin (n + 1) → Fin 2) → R) :
    WPE (opE M) ↔ WP M := by
  rw [WPE, ent_opE]; rfl

/-! ## The torus braid `γ` on the standard modules `W_{r,j}` -/

/-- The torus braid `γ = σ₀ ⋯ σ_{n−1}` on `V^{⊗(n+1)}`, as an operator. -/
noncomputable def gamE (q : R) (n : ℕ) : Module.End R ((Fin (n + 1) → Fin 2) → R) :=
  opE fun a b => gam q n a b

theorem gamE_pow (q : R) (n : ℕ) :
    ∀ p, gamE q n ^ p = opE fun a b => (gam q n ^ p) a b
  | 0 => by
    refine LinearMap.ext fun v => funext fun a => ?_
    rw [pow_zero, Module.End.one_apply, opE_apply, pow_zero, Finset.sum_eq_single a]
    · simp
    · intro b _ hb; simp [Ne.symm hb]
    · intro h; exact absurd (Finset.mem_univ a) h
  | p + 1 => by
    rw [pow_succ, gamE_pow q n p, gamE, opE_mul, pow_succ]
    rfl

theorem WPE_gamE_pow (q : R) (n p : ℕ) : WPE (gamE q n ^ p) := by
  rw [gamE_pow, WPE_opE_iff]; exact WP_pow (WP_gam q n) p

/-- **`γ^p` commutes with `E`.** -/
theorem gamE_pow_comm_EmE (hq : IsUnit q) (n p : ℕ) :
    gamE q n ^ p * EmE q n = EmE q n * gamE q n ^ p := by
  rw [gamE_pow, EmE, opE_mul, opE_mul]
  congr 1
  funext a c
  exact congrFun (congrFun (gam_pow_comm_Em hq n p) a) c

/-- **`γ^p` on the standard module `W_{r,j}`** (`r = n + 1`): the restriction of the weight-
`(r − j)` block of `γ^p` to `ker E`. -/
noncomputable def gamWE (hq : IsUnit q) (n p j : ℕ) : Module.End R (WmodE q n j) :=
  (XlE (gamE q n ^ p) (n + 1 - j)).restrict
    (ker_ElE_inv q (WPE_gamE_pow q n p) (gamE_pow_comm_EmE hq n p) (n + 1 - j))

section Field

variable {𝕜 : Type*} [Field 𝕜]

/-- **Schur–Weyl for the torus braid.** Each weight-space trace of `γ^p` is the sum of the
traces of `γ^p` on the standard modules `W_{r,j}` with `j ≤ min(m, r − m)`. -/
theorem TE_gamE_pow_split {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    (p m : ℕ) (hm : m ≤ n + 1) :
    TE (gamE q n ^ p) m = ∑ j ∈ Finset.range (min m (n + 1 - m) + 1),
      LinearMap.trace 𝕜 (WmodE q n j) (gamWE hq n p j) := by
  rw [TE_eq_trace, trace_splitE hq hqn (WPE_gamE_pow q n p) (gamE_pow_comm_EmE hq n p) m hm]
  rfl

/-- **The quantum trace of `γ^p` over the standard modules**:
`Σ_m q^{2m} T_m(γ^p) = Σ_{2j ≤ r} (Σ_{m=j}^{r−j} q^{2m}) · tr(γ^p | W_{r,j})`; the left side is
`tr(W γ^p)` (`RossoJonesGeneral.trace_W_eq_sum_T`). -/
theorem qtrace_gamE_pow_split {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    (p : ℕ) :
    ∑ m ∈ Finset.range (n + 1 + 1), (q ^ 2) ^ m * TE (gamE q n ^ p) m
      = ∑ j ∈ Finset.range ((n + 1) / 2 + 1),
          (∑ m ∈ Finset.Icc j (n + 1 - j), (q ^ 2) ^ m) *
            LinearMap.trace 𝕜 (WmodE q n j) (gamWE hq n p j) := by
  rw [Finset.sum_congr rfl fun m hm => by
    rw [TE_gamE_pow_split hq hqn p m (by simpa [Nat.lt_succ_iff] using hm), Finset.mul_sum]]
  simp only [Finset.sum_mul]
  refine Finset.sum_comm' fun m j => ?_
  simp only [Finset.mem_range, Finset.mem_Icc, Nat.lt_succ_iff, le_min_iff]
  omega

end Field

/-! ## The full twist `γ^r` is a scalar on each `W_{r,j}` -/

theorem opE_add {ι : Type*} [Fintype ι] (M N : ι → ι → R) : opE M + opE N = opE (M + N) := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [LinearMap.add_apply, Pi.add_apply, opE_apply, add_mul, Finset.sum_add_distrib]

/-- The weighted rotation `ρ` as an operator. -/
noncomputable def rhoE (q : R) (n : ℕ) : Module.End R ((Fin (n + 1) → Fin 2) → R) :=
  opE fun a b => rho q n a b

/-- The weighted rotation `ρ'` as an operator. -/
noncomputable def rho'E (q : R) (n : ℕ) : Module.End R ((Fin (n + 1) → Fin 2) → R) :=
  opE fun a b => rho' q n a b

/-- The operator `K` with `γ = ρ + E K`. -/
noncomputable def KmE (q : R) (n : ℕ) : Module.End R ((Fin (n + 1) → Fin 2) → R) :=
  opE fun a b => Km q n a b

theorem gamE_eq_rhoE_add (hq : IsUnit q) (n : ℕ) : gamE q n = rhoE q n + EmE q n * KmE q n := by
  rw [gamE, rhoE, EmE, KmE, opE_mul, opE_add, gam_eq_rho_add hq n]; rfl

theorem rhoE_mul_EmE (hq : IsUnit q) (n : ℕ) : rhoE q n * EmE q n = EmE q n * rho'E q n := by
  have h := rho_mul_Em hq n
  rw [rhoE, rho'E, EmE, opE_mul, opE_mul]
  congr 1

theorem KmE_mul_EmE (hq : IsUnit q) (n : ℕ) : KmE q n * EmE q n = gamE q n - rho'E q n := by
  have h := Km_mul_Em hq n
  rw [KmE, EmE, gamE, rho'E, opE_mul, opE_sub]
  congr 1

theorem rhoE_pow (q : R) (n : ℕ) :
    ∀ p, rhoE q n ^ p = opE fun a b => (rho q n ^ p) a b
  | 0 => by
    refine LinearMap.ext fun v => funext fun a => ?_
    rw [pow_zero, Module.End.one_apply, opE_apply, pow_zero, Finset.sum_eq_single a]
    · simp
    · intro b _ hb; simp [Ne.symm hb]
    · intro h; exact absurd (Finset.mem_univ a) h
  | p + 1 => by
    rw [pow_succ, rhoE_pow q n p, rhoE, opE_mul, pow_succ]
    rfl

/-- **`ρ^r` is the scalar `twistScalar` on weight `j`.** -/
theorem rhoE_pow_apply (q : R) {n j : ℕ} {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp j v) :
    (rhoE q n ^ (n + 1)) v = twistScalar q n j • v := by
  funext a
  rw [rhoE_pow, opE_apply, rho_eq_wRot, Pi.smul_apply, smul_eq_mul]
  simp only [wRot, rotMat_pow_apply, rot_iterate_self, ite_mul, zero_mul]
  rw [Finset.sum_ite_eq Finset.univ a, if_pos (Finset.mem_univ _)]
  by_cases ha : ones a = j
  · have hP := prod_wRot_weights (fun j => q ^ (n - j))
      (fun j => q ^ (j - 1) * Ring.inverse q ^ 2) (n + 1) a
    simp only at hP
    rw [hP]
    have hS : lastOnes (n + 1) a = ones a := by
      have := lastOnes_mul a (rot_iterate_self a)
      exact Nat.eq_of_mul_eq_mul_left (Nat.succ_pos n) this
    rw [hS, ha, twistScalar]
  · rw [hv a ha, mul_zero, mul_zero]

theorem prj_EmE (q : R) {n : ℕ} (m : ℕ) (y : (Fin (n + 1) → Fin 2) → R) :
    prj (m + 1) (EmE q n y) = EmE q n (prj m y) := by
  funext a
  unfold prj
  split_ifs with ha
  · simp only [EmE_apply]
    refine Finset.sum_congr rfl fun b _ => ?_
    by_cases hE : Em q n a b = 0
    · simp [hE]
    · have := Em_weight q a b hE
      rw [if_pos (by omega)]
  · exact (supp_EmE q (supp_prj m y) a ha).symm

theorem prj_zero_EmE (q : R) {n : ℕ} (y : (Fin (n + 1) → Fin 2) → R) :
    prj 0 (EmE q n y) = 0 := by
  funext a
  unfold prj
  split_ifs with ha
  · simp only [EmE_apply, Pi.zero_apply]
    refine Finset.sum_eq_zero fun b _ => ?_
    by_cases hE : Em q n a b = 0
    · rw [hE, zero_mul]
    · have := Em_weight q a b hE; omega
  · rfl

theorem supp_WPE {n m : ℕ} {X : Module.End R ((Fin (n + 1) → Fin 2) → R)}
    (hX : WPE X) {v : (Fin (n + 1) → Fin 2) → R} (hv : Supp m v) : Supp m (X v) := by
  intro a ha
  rw [apply_eq_sum_ent]
  refine Finset.sum_eq_zero fun b _ => ?_
  by_cases hX0 : ent X a b = 0
  · rw [hX0, zero_mul]
  · rw [hv b (by rw [← hX a b hX0]; exact ha), mul_zero]

theorem EpowE_eq (q : R) {n : ℕ} (k : ℕ) (x : (Fin (n + 1) → Fin 2) → R) :
    EpowE q n k x = (EmE q n ^ k) x := by
  induction k with
  | zero => rfl
  | succ k ih => rw [EpowE_succ, ih, pow_succ', Module.End.mul_apply]

theorem EpowE_EmE (q : R) {n : ℕ} (k : ℕ) (x : (Fin (n + 1) → Fin 2) → R) :
    EpowE q n k (EmE q n x) = EpowE q n (k + 1) x := by
  rw [EpowE_eq, EpowE_eq, pow_succ, Module.End.mul_apply]

theorem EpowE_comm {n : ℕ} (q : R) {X : Module.End R ((Fin (n + 1) → Fin 2) → R)}
    (hc : X * EmE q n = EmE q n * X) (k : ℕ) (x : (Fin (n + 1) → Fin 2) → R) :
    EpowE q n k (X x) = X (EpowE q n k x) := by
  rw [EpowE_eq, EpowE_eq, ← Module.End.mul_apply, ← Module.End.mul_apply,
    ((Commute.pow_left hc.symm k)).eq]

/-- The full twist on highest-weight vectors that are in the image of `E^{r−2j}`. -/
theorem fullTwistE_of_range (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (j : ℕ)
    (hj : 2 * j ≤ n + 1) {w : (Fin (n + 1) → Fin 2) → R} (hw : Supp (n + 1 - j) w)
    (hE : EmE q n w = 0)
    (hr : ∃ u, EcE q n j (n + 1 - 2 * j) u = fun y : St n (j + (n + 1 - 2 * j)) => w y.1) :
    (gamE q n ^ (n + 1)) w = twistScalar q n j • w := by
  set k := n + 1 - 2 * j with hk
  have hwk : Supp (j + k) w := by rwa [show j + k = n + 1 - j by omega]
  obtain ⟨u, hu⟩ := hr
  set v := ext0 j u with hvdef
  have hsv : Supp j v := supp_ext0 u
  have hvw : EpowE q n k v = w := by
    rw [hvdef, ← ext0_EcE, hu]
    funext c
    simp only [ext0]
    split_ifs with h
    · rfl
    · exact (hwk c h).symm
  obtain ⟨kp, hA, -⟩ := pow_decomp (gamE q n) (rhoE q n) (rho'E q n) (EmE q n) (KmE q n)
    (gamE_eq_rhoE_add hq n) (rhoE_mul_EmE hq n) (KmE_mul_EmE hq n) (n + 1)
  have hGv : (gamE q n ^ (n + 1)) v = twistScalar q n j • v + EmE q n (kp v) := by
    rw [hA, LinearMap.add_apply, rhoE_pow_apply q hsv, Module.End.mul_apply]
  have hGsupp : Supp j ((gamE q n ^ (n + 1)) v) := supp_WPE (WPE_gamE_pow q n (n + 1)) hsv
  have key : ∃ y : (Fin (n + 1) → Fin 2) → R, (j = 0 → y = 0) ∧
      (∀ i, j = i + 1 → Supp i y) ∧
        (gamE q n ^ (n + 1)) v = twistScalar q n j • v + EmE q n y := by
    have hp := congrArg (prj j) hGv
    rw [prj_of_supp hGsupp, prj_add, prj_smul, prj_of_supp hsv] at hp
    rcases Nat.eq_zero_or_pos j with h0 | hpos
    · refine ⟨0, fun _ => rfl, fun i hi => by omega, ?_⟩
      rw [hp, h0, prj_zero_EmE, LinearMap.map_zero]
    · obtain ⟨i, hi⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      refine ⟨prj i (kp v), fun h => by omega, fun i' hi' => ?_, ?_⟩
      · rw [show i' = i by omega]; exact supp_prj i _
      · rw [hp, hi, prj_EmE]
  obtain ⟨y, hy0, hyS, hGvy⟩ := key
  have h1 : (gamE q n ^ (n + 1)) w = twistScalar q n j • w + EpowE q n (k + 1) y := by
    rw [← hvw, ← EpowE_comm q (gamE_pow_comm_EmE hq n (n + 1)) k v, hGvy, EpowE_eq, EpowE_eq,
      EpowE_eq, map_add, LinearMap.map_smul, pow_succ, Module.End.mul_apply]
  have h2 : EpowE q n (k + 2) y = 0 := by
    have h3 := congrArg (fun x => EmE q n x) h1
    simp only at h3
    rw [map_add, ← EpowE_succ, LinearMap.map_smul, hE, smul_zero, zero_add,
      ← Module.End.mul_apply, ← gamE_pow_comm_EmE hq n (n + 1), Module.End.mul_apply, hE,
      LinearMap.map_zero] at h3
    exact h3.symm
  have hy : y = 0 := by
    rcases Nat.eq_zero_or_pos j with h0 | hpos
    · exact hy0 h0
    · obtain ⟨i, hi⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      exact EpowE_inj hq hqn i (k + 2) (by omega) y (hyS i hi) h2
  rw [h1, hy, EpowE_eq, LinearMap.map_zero, add_zero]

/-- **The full twist on highest-weight vectors.** If `w` has weight `r − j` (`2j ≤ r`) and
`E w = 0`, then `γ^r w = twistScalar · w`. Over a ring `E^{r−2j}` need not be onto, but some
multiple `c w`, with `c` not a zero divisor, is in its image, and `c` cancels. -/
theorem fullTwistE (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (j : ℕ)
    (hj : 2 * j ≤ n + 1) {w : (Fin (n + 1) → Fin 2) → R} (hw : Supp (n + 1 - j) w)
    (hE : EmE q n w = 0) : (gamE q n ^ (n + 1)) w = twistScalar q n j • w := by
  obtain ⟨c, hc, hr⟩ := MathlibExt.exists_regular_smul_mem_range
    (by rw [card_St, card_St, show j + (n + 1 - 2 * j) = n + 1 - j by omega,
      Nat.choose_symm (by omega)])
    (EcE q n j (n + 1 - 2 * j)) (EcE_inj hq hqn j _ (by omega))
  have h := fullTwistE_of_range hq hqn j hj (w := c • w)
    (fun b hb => by rw [Pi.smul_apply, hw b hb, smul_zero])
    (by rw [LinearMap.map_smul, hE, smul_zero]) (hr fun y => w y.1)
  rw [LinearMap.map_smul, smul_comm, ← sub_eq_zero, ← smul_sub] at h
  exact sub_eq_zero.mp (eq_zero_of_smul hc h)

theorem fullTwistE_pow (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (j : ℕ)
    (hj : 2 * j ≤ n + 1) {w : (Fin (n + 1) → Fin 2) → R} (hw : Supp (n + 1 - j) w)
    (hE : EmE q n w = 0) :
    ∀ t, (gamE q n ^ ((n + 1) * t)) w = twistScalar q n j ^ t • w
  | 0 => by simp
  | t + 1 => by
    rw [show (n + 1) * (t + 1) = (n + 1) * t + (n + 1) by ring, pow_add, Module.End.mul_apply,
      fullTwistE hq hqn j hj hw hE, LinearMap.map_smul,
      fullTwistE_pow hq hqn j hj hw hE t, smul_smul, pow_succ, mul_comm]

theorem ext0_XlE {n : ℕ} {X : Module.End R ((Fin (n + 1) → Fin 2) → R)} (hX : WPE X)
    (m : ℕ) (u : St n m → R) : ext0 m (XlE X m u) = X (ext0 m u) := by
  funext a
  by_cases ha : ones a = m
  · rw [apply_eq_sum_ent]
    simp only [ext0, ha, dif_pos, XlE, opR_apply]
    rw [sum_over_weight (fun c => ent X a c * (if h : ones c = m then u ⟨c, h⟩ else 0)) m
      (fun c hc => by simp [hc])]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [dif_pos c.2]
  · rw [supp_WPE hX (supp_ext0 u) a ha]
    simp only [ext0]; rw [dif_neg ha]

/-- **The full twist on the standard module `W_{r,j}`** (`2j ≤ r`): `γ^{rt}` acts on `W_{r,j}`
as the scalar `(q^{r(r−1) − 2j(r−j+1)})^t` (`twistScalar`). -/
theorem gamWE_fullTwist (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (j t : ℕ)
    (hj : 2 * j ≤ n + 1) :
    gamWE hq n ((n + 1) * t) j = twistScalar q n j ^ t • LinearMap.id := by
  apply LinearMap.ext
  rintro ⟨u, hu⟩
  apply Subtype.ext
  rw [gamWE, LinearMap.restrict_apply, LinearMap.smul_apply, LinearMap.id_apply,
    Submodule.coe_smul]
  apply ext0_inj
  rw [ext0_XlE (WPE_gamE_pow q n _), ext0_smul]
  have hE : EmE q n (ext0 (n + 1 - j) u) = 0 := by
    rw [← ext0_ElE]
    have : ElE q n (n + 1 - j) u = 0 := hu
    rw [this]; funext c; simp [ext0]
  exact fullTwistE_pow hq hqn j hj (supp_ext0 u) hE t

/-! ## Dimensions of the standard modules, and the per-module Rosso–Jones formula -/

theorem WPE_one {n : ℕ} : WPE (1 : Module.End R ((Fin (n + 1) → Fin 2) → R)) := by
  intro a b h
  rw [ent_one] at h
  split_ifs at h with hab
  · rw [hab]
  · exact absurd rfl h

theorem XlE_one {n : ℕ} (m : ℕ) :
    XlE (1 : Module.End R ((Fin (n + 1) → Fin 2) → R)) m = LinearMap.id := by
  refine LinearMap.ext fun u => funext fun a => ?_
  rw [XlE, opR_apply, LinearMap.id_apply, Finset.sum_eq_single a]
  · rw [ent_one, if_pos rfl, one_mul]
  · intro b _ hb
    rw [ent_one, if_neg fun h => hb (Subtype.ext h).symm, zero_mul]
  · intro h; exact absurd (Finset.mem_univ a) h

/-- The `q`-weighted weight-space trace `Σ_m q^{2m} T_m(X)`: the quantum trace `tr(W X)` of
`RossoJonesGeneral.trace_W_eq_sum_T`, written on operators. -/
noncomputable def qtrE {n : ℕ} (q : R) (X : Module.End R ((Fin (n + 1) → Fin 2) → R)) : R :=
  ∑ m ∈ Finset.range (n + 1 + 1), (q ^ 2) ^ m * TE X m

/-- The coordinate bridge: `qtrE q γ^p` is the quantum trace `tr(W γ^p)`. -/
theorem qtrE_gamE_pow (q : R) (n p : ℕ) :
    qtrE q (gamE q n ^ p) = (QOU.IwahoriHecke.TensorMarkovModel.W q (n + 1) * gam q n ^ p).trace := by
  rw [trace_W_eq_sum_T, qtrE]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [gamE_pow, TE_opE]

section Field

variable {𝕜 : Type*} [Field 𝕜]

theorem trKE_one (q : 𝕜) {n : ℕ} (m : ℕ) :
    trKE q (n := n) 1 WPE_one (by rw [one_mul, mul_one]) m
      = Module.finrank 𝕜 (LinearMap.ker (ElE q n m)) := by
  rw [trKE]
  have : (XlE (1 : Module.End 𝕜 ((Fin (n + 1) → Fin 2) → 𝕜)) m).restrict
      (ker_ElE_inv q WPE_one (by rw [one_mul, mul_one]) m) = LinearMap.id := by
    apply LinearMap.ext; intro u; apply Subtype.ext
    show XlE (1 : Module.End 𝕜 ((Fin (n + 1) → Fin 2) → 𝕜)) m u.1 = u.1
    rw [XlE_one]; rfl
  rw [this, LinearMap.trace_id]

/-- `C(r, m) = Σ_{j ≤ min(m, r−m)} dim W_{r,j}`. -/
theorem choose_eq_sum_dimE {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    (m : ℕ) (hm : m ≤ n + 1) :
    ((n + 1).choose m : 𝕜) = ∑ j ∈ Finset.range (min m (n + 1 - m) + 1),
      (Module.finrank 𝕜 (WmodE q n j) : 𝕜) := by
  have h := trace_splitE hq hqn WPE_one (by rw [one_mul, mul_one]) m hm
  rw [XlE_one, LinearMap.trace_id, Module.finrank_fintype_fun_eq_card, card_St] at h
  rw [h]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [trKE_one]; rfl

/-- **The dimension of the standard module**: `dim W_{r,j} = C(r, j) − C(r, j − 1)` for
`2j ≤ r` (`C(r, −1) = 0`). -/
theorem finrank_WmodE {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) [CharZero 𝕜]
    (j : ℕ) (hj : 2 * j ≤ n + 1) :
    Module.finrank 𝕜 (WmodE q n j) + (if j = 0 then 0 else (n + 1).choose (j - 1))
      = (n + 1).choose j := by
  have h1 := choose_eq_sum_dimE hq hqn j (by omega)
  rw [min_eq_left (by omega), Finset.sum_range_succ] at h1
  rcases Nat.eq_zero_or_pos j with h0 | hpos
  · subst h0
    simp only [Finset.range_zero, Finset.sum_empty, zero_add] at h1
    simp only [if_true, add_zero]
    exact_mod_cast h1.symm
  · have h2 := choose_eq_sum_dimE hq hqn (j - 1) (by omega)
    rw [min_eq_left (by omega), show j - 1 + 1 = j by omega] at h2
    rw [← h2] at h1
    rw [if_neg (by omega)]
    exact_mod_cast (by rw [h1]; ring : ((Module.finrank 𝕜 (WmodE q n j) : 𝕜)
      + ((n + 1).choose (j - 1) : 𝕜)) = ((n + 1).choose j : 𝕜))

/-- **Rosso–Jones per standard module, for the full twists `γ^{rt}`.**
`tr(W γ^{rt}) = Σ_{2j ≤ r} (Σ_{m=j}^{r−j} q^{2m}) · (q^{r(r−1)−2j(r−j+1)})^t · dim W_{r,j}`. -/
theorem qtrE_fullTwist {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (t : ℕ) :
    qtrE q (gamE q n ^ ((n + 1) * t))
      = ∑ j ∈ Finset.range ((n + 1) / 2 + 1),
          (∑ m ∈ Finset.Icc j (n + 1 - j), (q ^ 2) ^ m) *
            (twistScalar q n j ^ t * (Module.finrank 𝕜 (WmodE q n j) : 𝕜)) := by
  rw [qtrE, qtrace_gamE_pow_split hq hqn]
  refine Finset.sum_congr rfl fun j hj => ?_
  have hj' : 2 * j ≤ n + 1 := by
    have := Finset.mem_range.mp hj; omega
  rw [gamWE_fullTwist hq hqn j t hj', map_smul, LinearMap.trace_id, smul_eq_mul]

/-- **The same for every Markov trace with `z_D`**: on any Hecke family, `n ≤ N`,
`(q² + 1)^r t(Δ^{2t}) = Σ_{2j ≤ r} (Σ_{m=j}^{r−j} q^{2m}) · s_j^t · dim W_{r,j}`,
`Δ² = (s₀ ⋯ s_{n−1})^{n+1}` the full twist. -/
theorem markov_fullTwistE {q : 𝕜} (hq : IsUnit q) (hq1 : IsUnit (q ^ 2 + 1)) {n : ℕ}
    (hqn : QIntRegular q (n + 1))
    {B : Type*} [Ring B] [Algebra 𝕜 B] {N : ℕ} {s : ℕ → B}
    (hs : QOU.IwahoriHecke.JonesNormalForm.HeckeFamily N (q - Ring.inverse q) 1 s)
    (tr : B →ₗ[𝕜] 𝕜)
    (ht1 : tr 1 = 1) (hcyc : ∀ x y : B, tr (x * y) = tr (y * x))
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin 𝕜 (s '' Set.Iio k), tr (x * s k) = zD q * tr x)
    (hn : n ≤ N) (t : ℕ) :
    (q ^ 2 + 1) ^ (n + 1) * tr (QOU.IwahoriHecke.JonesNormalForm.cox s n ^ ((n + 1) * t))
      = ∑ j ∈ Finset.range ((n + 1) / 2 + 1),
          (∑ m ∈ Finset.Icc j (n + 1 - j), (q ^ 2) ^ m) *
            (twistScalar q n j ^ t * (Module.finrank 𝕜 (WmodE q n j) : 𝕜)) := by
  rw [markov_cox_eq_quantumTrace' hq hq1 hs tr ht1 hcyc hmark hn, ← gam,
    ← qtrE_gamE_pow, qtrE_fullTwist hq hqn t]
  exact Ring.mul_inverse_cancel_left _ _ (hq1.pow _)

/-- **`tr(γ^p | W_{r,j})` for every `p`** (`2j ≤ r`): `q^{np}` on `W_{r,0}`, and
`T_j(ρ^p) − T_{j−1}(ρ'^p)` on `W_{r,j}`, `j ≥ 1`, with the periodic-state closed forms `rhoTr`,
`rho'Tr` of `RossoJonesTorusLink`. No coprimality. -/
theorem trace_gamWE {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) (p j : ℕ)
    (hj : 2 * j ≤ n + 1) :
    LinearMap.trace 𝕜 (WmodE q n j) (gamWE hq n p j)
      = if j = 0 then q ^ (n * p) else rhoTr q n p j - rho'Tr q n p (j - 1) := by
  have hT : ∀ m, TE (gamE q n ^ p) m = T (gam q n ^ p) m := fun m => by rw [gamE_pow, TE_opE]
  rcases Nat.eq_zero_or_pos j with h0 | hpos
  · subst h0
    have h := TE_gamE_pow_split hq hqn p 0 (by omega)
    rw [Nat.zero_min, zero_add, Finset.sum_range_one, hT, T_zero] at h
    rw [if_pos rfl, h]
  · obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
    have h1 := TE_gamE_pow_split hq hqn p (i + 1) (by omega)
    have h2 := TE_gamE_pow_split hq hqn p i (by omega)
    rw [min_eq_left (by omega), Finset.sum_range_succ, hT] at h1
    rw [min_eq_left (by omega), hT] at h2
    rw [if_neg (by omega), Nat.add_sub_cancel, ← T_rho_pow, ← T_rho'_pow]
    have h3 := T_gam_succ hq n p i
    rw [← h2] at h1
    linear_combination h1.symm + h3

/-- **Rosso–Jones per standard module, for every torus link `T(r, p)`**:
`tr(W γ^p) = Σ_{2j ≤ r} (Σ_{m=j}^{r−j} q^{2m}) · tr(γ^p | W_{r,j})`, with `tr(γ^p | W_{r,j})`
given by `trace_gamWE`. -/
theorem qtrE_gamE_pow_explicit {q : 𝕜} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    (p : ℕ) :
    qtrE q (gamE q n ^ p)
      = ∑ j ∈ Finset.range ((n + 1) / 2 + 1),
          (∑ m ∈ Finset.Icc j (n + 1 - j), (q ^ 2) ^ m) *
            (if j = 0 then q ^ (n * p) else rhoTr q n p j - rho'Tr q n p (j - 1)) := by
  rw [qtrE, qtrace_gamE_pow_split hq hqn]
  refine Finset.sum_congr rfl fun j hj => ?_
  have hj' : 2 * j ≤ n + 1 := by have := Finset.mem_range.mp hj; omega
  rw [trace_gamWE hq hqn p j hj']

/-- The same for every Markov trace with `z_D`, on any Hecke family. -/
theorem markov_gam_pow_explicitE {q : 𝕜} (hq : IsUnit q) (hq1 : IsUnit (q ^ 2 + 1)) {n : ℕ}
    (hqn : QIntRegular q (n + 1))
    {B : Type*} [Ring B] [Algebra 𝕜 B] {N : ℕ} {s : ℕ → B}
    (hs : QOU.IwahoriHecke.JonesNormalForm.HeckeFamily N (q - Ring.inverse q) 1 s)
    (tr : B →ₗ[𝕜] 𝕜)
    (ht1 : tr 1 = 1) (hcyc : ∀ x y : B, tr (x * y) = tr (y * x))
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin 𝕜 (s '' Set.Iio k), tr (x * s k) = zD q * tr x)
    (hn : n ≤ N) (p : ℕ) :
    (q ^ 2 + 1) ^ (n + 1) * tr (QOU.IwahoriHecke.JonesNormalForm.cox s n ^ p)
      = ∑ j ∈ Finset.range ((n + 1) / 2 + 1),
          (∑ m ∈ Finset.Icc j (n + 1 - j), (q ^ 2) ^ m) *
            (if j = 0 then q ^ (n * p) else rhoTr q n p j - rho'Tr q n p (j - 1)) := by
  rw [markov_cox_eq_quantumTrace' hq hq1 hs tr ht1 hcyc hmark hn, ← gam,
    ← qtrE_gamE_pow, qtrE_gamE_pow_explicit hq hqn p]
  exact Ring.mul_inverse_cancel_left _ _ (hq1.pow _)

end Field

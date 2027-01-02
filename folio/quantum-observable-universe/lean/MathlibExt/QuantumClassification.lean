import MathlibExt.QuantumFundamentalModules

/-!
# Classification of the simple weight modules of `U_q(𝔰𝔩_{n+1})`

Let `K` be a commutative ring and `q ∈ Kˣ` with `[m]_{q_i}` a unit for all integers `m ≠ 0`.

* `dominant_of_generic`: in a weight module with finitely many weights, the weight of a nonzero
  vector killed by all `E_i` is dominant.
* `isHighest_of_isSimple`: a simple weight module, not zero, is a highest-weight module, and its
  highest weight is dominant.

Together with existence (`exists_highest`) and simplicity this gives for `U_q(𝔰𝔩_{n+1})` that the
simple weight modules are the `L_q(λ)`, one for each dominant weight `λ` (`classification`). The
hypotheses are proved in `MathlibExt/QuantumGenericTypeA.lean` for a transcendental number `q`.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

universe u

namespace QuantumWeight

namespace QWt

open UqSl2Mod

/-- `[n+1] [m−n] = [n] [m−n+1] + [m−2n]`, for the action of `E F^{n+1}`. -/
lemma _root_.QuantumWeight.qIntZ_step {A : Type*} [CommRing A] (q : Aˣ) (m : ℤ) (n : ℕ) :
    qIntZ q (n + 1) * qIntZ q (m - n) + qIntZ q (m - 2 * (n + 1 : ℕ))
      = qIntZ q (n + 1 + 1) * qIntZ q (m - (n + 1 : ℕ)) := by
  have h1 := qIntZ_succ q (n + 1)
  have h2 := qIntZ_add q (m - (n + 1 : ℕ)) (-((n : ℤ) + 1))
  have h3 := qIntZ_add q (m - (n + 1 : ℕ)) 1
  have h4 := sub_mul_qIntZ q ((n : ℤ) + 1)
  have h5 : qIntZ q (-((n : ℤ) + 1)) = -qIntZ q ((n : ℤ) + 1) := by
    rw [show ((n : ℤ) + 1) = ((n + 1 : ℕ) : ℤ) by push_cast; rfl, qIntZ_neg_natCast,
      qIntZ_natCast]
  have h6 : qIntZ q 1 = 1 := by simp [qIntZ]
  rw [show m - ((n + 1 : ℕ) : ℤ) + -((n : ℤ) + 1) = m - 2 * (n + 1 : ℕ) by push_cast; ring, h5] at h2
  rw [show m - ((n + 1 : ℕ) : ℤ) + 1 = m - n by push_cast; ring, h6, zpow_one] at h3
  rw [← h2, ← h3, h1]
  linear_combination (qIntZ q (m - ((n + 1 : ℕ) : ℤ))) * h4

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {K : Type u} [CommRing K] {q : Kˣ}

/-- If `E_i v = 0` and `v` has weight `λ`, then `F_i^n v ≠ 0` as long as `λ_i ∉ {0, …, n − 1}`: the
number `[n+1] [λ_i − n]` in `E_i F_i^{n+1} v = [n+1] [λ_i − n] F_i^n v` is a unit. -/
lemma word_replicate_ne_zero {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} {lam : I → ℤ} {v : M} (ha : ∀ i, a i i = 2)
    (hq : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (q ^ d i) m)) (hv : ρ.P lam v = v) {i : I}
    (hE : ρ.E i v = 0) (h0 : v ≠ 0) :
    ∀ n : ℕ, (∀ m : ℕ, m < n → lam i ≠ m) → ρ.word v (List.replicate n i) ≠ 0 := by
  have hwt : ∀ n : ℕ, wtOf a lam (List.replicate n i) i = lam i - 2 * n := by
    intro n
    induction n with
    | zero => simp [wtOf]
    | succ n ih =>
      rw [List.replicate_succ, wtOf, Pi.sub_apply, ih, root, ha]; push_cast; ring
  have hEF : ∀ n : ℕ, ρ.E i (ρ.word v (List.replicate (n + 1) i))
      = (qIntZ (q ^ d i) (n + 1) * qIntZ (q ^ d i) (lam i - n)) •
        ρ.word v (List.replicate n i) := by
    intro n
    induction n with
    | zero =>
      have := E_F_word hv i i []
      rw [if_pos rfl] at this
      change ρ.E i (ρ.F i (ρ.word v [])) = _
      rw [this]
      change ρ.F i (ρ.E i v) + _ = _
      rw [hE, map_zero, zero_add]
      simp [wtOf, qIntZ]
      by_cases hl : 0 ≤ lam i <;> simp [hl, neg_smul]
    | succ n ih =>
      have := E_F_word hv i i (List.replicate (n + 1) i)
      rw [if_pos rfl, ih, map_smul, hwt] at this
      change ρ.E i (ρ.F i (ρ.word v (List.replicate (n + 1) i))) = _
      rw [this]
      change _ • ρ.word v (List.replicate (n + 1) i) + _ = _
      rw [← add_smul, qIntZ_step]
      push_cast; rfl
  intro n
  induction n with
  | zero => exact fun _ => h0
  | succ n ih =>
    intro hn h
    have h1 := hEF n
    rw [h, map_zero] at h1
    have hu : IsUnit (qIntZ (q ^ d i) (n + 1) * qIntZ (q ^ d i) (lam i - n)) :=
      (hq i _ (by omega)).mul (hq i _ (sub_ne_zero.mpr (hn n (by omega))))
    have hzero : ρ.word v (List.replicate n i) = 0 := by
      have h2 := congrArg (fun x => Ring.inverse (qIntZ (q ^ d i) (n + 1) *
        qIntZ (q ^ d i) (lam i - n)) • x) h1.symm
      simpa [smul_smul, Ring.inverse_mul_cancel _ hu] using h2
    exact ih (fun m hm => hn m (by omega)) hzero

/-- Weights of vectors killed by all `E_i` are dominant, if every `[m]_{q_i}` with `m ≠ 0` is a
unit. -/
lemma dominant_of_generic {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} {lam : I → ℤ} {v : M} {ht : (I → ℤ) →+ ℤ}
    (hht : ∀ i, 0 < ht (root a i)) (ha : ∀ i, a i i = 2)
    (hq : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (q ^ d i) m))
    (hv : ρ.P lam v = v) (hE : ∀ i, ρ.E i v = 0) (h0 : v ≠ 0) (i : I) : 0 ≤ lam i := by
  by_contra hneg
  have hne : ∀ n : ℕ, ρ.word v (List.replicate n i) ≠ 0 := fun n =>
    word_replicate_ne_zero ha hq hv (hE i) h0 n fun m _ => by omega
  obtain ⟨B, hB⟩ := (ρ.S.image fun ν => -ht ν).exists_le
  have h1 := hB _ (Finset.mem_image_of_mem (fun ν => -ht ν)
    (mem_S (P_word hv _) (hne (ht lam + B + 1).toNat)))
  have h2 := ht_wtOf (lam := lam) hht (List.replicate (ht lam + B + 1).toNat i)
  rw [List.length_replicate] at h2
  omega

/-- A nonzero simple weight module is a highest-weight module with dominant highest weight. -/
theorem isHighest_of_isSimple {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
    (ha : ∀ i, a i i = 2) (hq : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (q ^ d i) m)) (hs : ρ.IsSimple)
    {x : M} (hx : x ≠ 0) : ∃ (lam : I → ℕ) (v : M), v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v := by
  have htop : (⊤ : Submodule K M) ≠ ⊥ := fun h =>
    hx ((Submodule.mem_bot K).mp (h ▸ Submodule.mem_top))
  obtain ⟨μ, w, -, hw0, hw, hE⟩ := exists_primitive (ρ := ρ) (L := ⊤) hht
    ⟨fun _ _ _ => Submodule.mem_top, fun _ _ _ => Submodule.mem_top,
      fun _ _ _ => Submodule.mem_top⟩ htop
  have hdom := dominant_of_generic hht ha hq hw hE hw0
  have hμ : (fun i => ((μ i).toNat : ℤ)) = μ := funext fun i => Int.toNat_of_nonneg (hdom i)
  refine ⟨fun i => (μ i).toNat, w, hw0, ?_⟩
  rw [hμ]
  exact ⟨hw, hE, (hs _ (stable_span ρ hw hE)).resolve_left fun h =>
    hw0 ((Submodule.mem_bot K).mp (h ▸ Submodule.subset_span ⟨[], rfl⟩))⟩

/-- A nonzero simple weight module of `U_q(𝔰𝔩_{n+1})` is a highest-weight module for exactly one
dominant weight, if `[m]` is a unit for `m ≠ 0`. -/
theorem existsUnique_highest {n : ℕ} (hq : ∀ m : ℤ, m ≠ 0 → IsUnit (qIntZ q m))
    {V : Type*} [AddCommGroup V] [Module K V] [Nontrivial V]
    (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End K V)) (hs : ρ.IsSimple) :
    ∃! lam : Fin n → ℕ, ∃ v, v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v := by
  obtain ⟨x, hx⟩ := exists_ne (0 : V)
  obtain ⟨lam, v, hv0, hv⟩ := isHighest_of_isSimple htA_pos cartanA_diag
    (fun i m hm => by rw [pow_one]; exact hq m hm) hs hx
  refine ⟨lam, ⟨v, hv0, hv⟩, ?_⟩
  rintro lam' ⟨v', hv0', hv'⟩
  obtain ⟨l, hl⟩ := exists_word hv' hv.P_v hv0
  obtain ⟨l', hl'⟩ := exists_word hv hv'.P_v hv0'
  have h2 := ht_wtOf (lam := fun i => (lam' i : ℤ)) htA_pos l
  have h3 := ht_wtOf (lam := fun i => (lam i : ℤ)) htA_pos l'
  rw [← hl] at h2
  rw [← hl'] at h3
  have h4 : l' = [] := List.eq_nil_of_length_eq_zero (by omega)
  rw [h4, wtOf] at hl'
  exact funext fun i => by exact_mod_cast congrFun hl' i

/-- **Classification for `U_q(𝔰𝔩_{n+1})`**, when highest-weight modules are simple and `[m]` is a
unit for `m ≠ 0`.
1. For every dominant `λ` there is a finitely generated simple module of highest weight `λ`.
2. Every nonzero simple weight module is a highest-weight module, for exactly one dominant `λ`. -/
theorem classification [Nontrivial K] {n : ℕ}
    (hS : ∀ (lam : Fin n → ℤ) (L : Type u) [AddCommGroup L] [Module K L]
      (τ : QWt q (cartanA n) (fun _ => 1) (Module.End K L)) (x : L),
      τ.IsHighest lam x → τ.IsSimple)
    (hq : ∀ m : ℤ, m ≠ 0 → IsUnit (qIntZ q m)) :
    (∀ lam : Fin n → ℕ, ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module K V)
      (_ : Module.Finite K V) (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End K V)) (v : V),
      v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v ∧ ρ.IsSimple) ∧
    (∀ (V : Type u) [AddCommGroup V] [Module K V] [Nontrivial V]
      (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End K V)), ρ.IsSimple →
      ∃! lam : Fin n → ℕ, ∃ v, v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v) := by
  constructor
  · intro lam
    obtain ⟨V, i1, i2, i3, ρ, v, hv0, hv⟩ := exists_highest q lam
    exact ⟨V, i1, i2, i3, ρ, v, hv0, hv, hS _ _ _ _ hv⟩
  · intro V _ _ _ ρ hs
    exact existsUnique_highest hq ρ hs

end QWt

end QuantumWeight

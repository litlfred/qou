import MathlibExt.QuantumFundamentalModules

/-!
# Classification of the simple weight modules of `U_q(𝔰𝔩_{n+1})`

Let `K` be a field and `q ∈ Kˣ` with `[m]_{q_i} ≠ 0` for all integers `m ≠ 0`.

* `dominant_of_generic`: in a weight module with finitely many weights, the weight of a nonzero
  vector killed by all `E_i` is dominant.
* `isHighest_of_isSimple`: a simple weight module, not zero, is a highest-weight module, and its
  highest weight is dominant.

Together with existence (`exists_highest`), simplicity and uniqueness, this gives for
`U_q(𝔰𝔩_{n+1})`, with `q` that specialises to `1` in characteristic `0` (`classification_typeA`):
the finite-dimensional simple weight modules are the `L_q(λ)`, one for each dominant weight `λ`.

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
  {K : Type u} [Field K] {q : Kˣ}

/-- Weights of vectors killed by all `E_i` are dominant, if no `[m]_{q_i}` with `m ≠ 0` is zero. -/
lemma dominant_of_generic {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} {lam : I → ℤ} {v : M} {ht : (I → ℤ) →+ ℤ}
    (hht : ∀ i, 0 < ht (root a i)) (ha : ∀ i, a i i = 2)
    (hq : ∀ i (m : ℤ), m ≠ 0 → qIntZ (q ^ d i) m ≠ 0)
    (hv : ρ.P lam v = v) (hE : ∀ i, ρ.E i v = 0) (h0 : v ≠ 0) (i : I) : 0 ≤ lam i := by
  by_contra hneg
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
    | succ n ih =>
      have := E_F_word hv i i (List.replicate (n + 1) i)
      rw [if_pos rfl, ih, map_smul, hwt] at this
      change ρ.E i (ρ.F i (ρ.word v (List.replicate (n + 1) i))) = _
      rw [this]
      change _ • ρ.word v (List.replicate (n + 1) i) + _ = _
      rw [← add_smul, qIntZ_step]
      push_cast; rfl
  have hne : ∀ n : ℕ, ρ.word v (List.replicate n i) ≠ 0 := by
    intro n
    induction n with
    | zero => exact h0
    | succ n ih =>
      intro h
      have h1 := hEF n
      rw [h, map_zero, eq_comm, smul_eq_zero] at h1
      refine h1.elim (fun h2 => ?_) ih
      rcases mul_eq_zero.mp h2 with h3 | h3
      · exact hq i _ (by omega) h3
      · exact hq i _ (by omega) h3
  obtain ⟨B, hB⟩ := (ρ.S.image fun ν => -ht ν).exists_le
  have h1 := hB _ (Finset.mem_image_of_mem (fun ν => -ht ν)
    (mem_S (P_word hv _) (hne (ht lam + B + 1).toNat)))
  have h2 := ht_wtOf (lam := lam) hht (List.replicate (ht lam + B + 1).toNat i)
  rw [List.length_replicate] at h2
  dsimp only at h1
  omega

/-- A nonzero simple weight module is a highest-weight module with dominant highest weight. -/
theorem isHighest_of_isSimple {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
    (ha : ∀ i, a i i = 2) (hq : ∀ i (m : ℤ), m ≠ 0 → qIntZ (q ^ d i) m ≠ 0) (hs : ρ.IsSimple)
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

/-- **Classification for `U_q(𝔰𝔩_{n+1})`.** Let `K` be the field of fractions of a principal ideal
domain `A` in which `q` is a unit, and `k` a field of characteristic `0` that is an `A`-algebra in
which `q` becomes `1`.
1. For every dominant `λ` there is a finite-dimensional simple module of highest weight `λ`.
2. Every nonzero simple weight module is a highest-weight module, for exactly one dominant `λ`. -/
theorem classification_typeA {n : ℕ} {A : Type u} [CommRing A] [IsDomain A]
    [IsPrincipalIdealRing A] {q : Aˣ} [Algebra A K] [IsFractionRing A K]
    (k : Type u) [Field k] [CharZero k] [Algebra A k]
    (hq : Units.map (algebraMap A k).toMonoidHom q = 1) :
    (∀ lam : Fin n → ℕ, ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module K V)
      (_ : FiniteDimensional K V)
      (ρ : QWt (Units.map (algebraMap A K).toMonoidHom q) (cartanA n) (fun _ => 1)
        (Module.End K V)) (v : V),
      v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v ∧ ρ.IsSimple) ∧
    (∀ (V : Type u) [AddCommGroup V] [Module K V] [Nontrivial V]
      (ρ : QWt (Units.map (algebraMap A K).toMonoidHom q) (cartanA n) (fun _ => 1)
        (Module.End K V)), ρ.IsSimple →
      ∃! lam : Fin n → ℕ, ∃ v, v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v) := by
  have hht : ∀ i, 0 < htA n (root (cartanA n) i) := fun i => by rw [htA_root]; norm_num
  constructor
  · intro lam
    obtain ⟨V, i1, i2, i3, ρ, v, hv0, hv⟩ :=
      exists_highest (Units.map (algebraMap A K).toMonoidHom q) lam
    exact ⟨V, i1, i2, i3, ρ, v, hv0, hv, isSimple_quantum_typeA k hq hv⟩
  · intro V _ _ _ ρ hs
    obtain ⟨x, hx⟩ := exists_ne (0 : V)
    have hgen : ∀ (i : Fin n) (m : ℤ), m ≠ 0 →
        qIntZ ((Units.map (algebraMap A K).toMonoidHom q) ^ ((fun _ => 1 : Fin n → ℕ) i)) m ≠ 0 := by
      intro i m hm h
      rw [pow_one, ← map_qIntZ, map_eq_zero_iff _ (IsFractionRing.injective A K)] at h
      have h1 := congrArg (algebraMap A k) h
      rw [map_qIntZ, hq, qIntZ_one, map_zero, Int.cast_eq_zero] at h1
      exact hm h1
    obtain ⟨lam, v, hv0, hv⟩ := isHighest_of_isSimple hht cartanA_diag hgen hs hx
    refine ⟨lam, ⟨v, hv0, hv⟩, ?_⟩
    rintro lam' ⟨v', hv0', hv'⟩
    have h1 := finrank_prim_highest hht hv hv0 hs (fun i => (lam' i : ℤ))
    by_contra hne
    rw [if_neg fun h => hne (funext fun i => by exact_mod_cast congrFun h i)] at h1
    haveI := hv.finiteDimensional hht
    rw [Submodule.finrank_eq_zero] at h1
    exact hv0' ((Submodule.mem_bot K).mp (h1 ▸ (mem_prim ρ).mpr ⟨hv'.P_v, hv'.E_v⟩))

end QWt

end QuantumWeight

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgeRotate

set_option autoImplicit false

/-!
# Renaming the strands does not change the closure

For a bijection `τ` of the strands, `relV τ V` gives strand `p` the pass of `τ p`, and the
conjugate `τ⁻¹ * σ * τ` is the matching strand permutation. The pieces are those of `V`, so they
still never meet. The component of the renamed closure through `r` is the component of the old
closure through `τ r`; this point lies on the cycle of some representative `ρ`, at `σ ^ m ρ`, so
the component is the one of `ρ` started `m M` vertices later. The two closures are one
relabelling apart.

## What is a DEFINITION here

* `Bridge.cycRep σ p` — the least point of the cycle of `σ` through `p`.
* `Bridge.cyc σ p` — the index of the cycle of `σ` through `p`.
* `Bridge.relShift σ τ a` — the least number of passes from the representative of cycle `a`
  to the start of the matching renamed component (a finite search, `Nat.find`).
* `Bridge.relV τ V` — the passes renamed by `τ`.

## What is a THEOREM here

* `Bridge.passInjective_relV` — the renamed passes still never meet.
* `Bridge.deltaEquiv_passClosure_relV` — **renaming the strands by `τ` and conjugating the
  permutation gives a Δ-equivalent closure.**

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GenBraid (period period_pos pow_period reps repOf repOf_mem)

variable {E : Type*} [AddCommGroup E] [Module ℝ E] {n : ℕ}

namespace Bridge

/-! ## Cycles -/

lemma pow_mod_period (σ : Equiv.Perm (Fin n)) (r : Fin n) (m : ℕ) :
    (σ ^ (m % period σ r)) r = (σ ^ m) r := by
  have := Function.iterate_mod_minimalPeriod_eq (f := σ) (x := r) (n := m)
  simpa only [Equiv.Perm.iterate_eq_pow, period] using this

lemma repOf_inj_of_sameCycle (σ : Equiv.Perm (Fin n)) {a b : Fin (reps σ).card}
    (h : σ.SameCycle (repOf σ a) (repOf σ b)) : a = b := by
  have ha := repOf_mem σ a
  have hb := repOf_mem σ b
  simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
  exact ((reps σ).orderEmbOfFin rfl).injective (le_antisymm (ha _ h) (hb _ h.symm))

/-- The least point of the cycle of `σ` through `p`. -/
noncomputable def cycRep (σ : Equiv.Perm (Fin n)) (p : Fin n) : Fin n :=
  (Finset.univ.filter fun s => σ.SameCycle p s).min' ⟨p, by simp [Equiv.Perm.SameCycle.refl]⟩

lemma sameCycle_cycRep (σ : Equiv.Perm (Fin n)) (p : Fin n) : σ.SameCycle p (cycRep σ p) := by
  have hmem := Finset.min'_mem (Finset.univ.filter fun s => σ.SameCycle p s)
    ⟨p, by simp [Equiv.Perm.SameCycle.refl]⟩
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hmem
  exact hmem

lemma cycRep_mem (σ : Equiv.Perm (Fin n)) (p : Fin n) : cycRep σ p ∈ reps σ := by
  simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and]
  intro s hs
  apply Finset.min'_le
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact (sameCycle_cycRep σ p).trans hs

/-- The index of the cycle of `σ` through `p`: the position of its least point among the
representatives. -/
noncomputable def cyc (σ : Equiv.Perm (Fin n)) (p : Fin n) : Fin (reps σ).card :=
  ((reps σ).orderIsoOfFin rfl).symm ⟨cycRep σ p, cycRep_mem σ p⟩

lemma repOf_cyc (σ : Equiv.Perm (Fin n)) (p : Fin n) : repOf σ (cyc σ p) = cycRep σ p := by
  unfold repOf cyc
  rw [← Finset.coe_orderIsoOfFin_apply, OrderIso.apply_symm_apply]

lemma cyc_spec (σ : Equiv.Perm (Fin n)) (p : Fin n) : σ.SameCycle (repOf σ (cyc σ p)) p := by
  rw [repOf_cyc]; exact (sameCycle_cycRep σ p).symm

lemma cyc_repOf (σ : Equiv.Perm (Fin n)) (a : Fin (reps σ).card) : cyc σ (repOf σ a) = a :=
  repOf_inj_of_sameCycle σ (cyc_spec σ _)

lemma cyc_eq (σ : Equiv.Perm (Fin n)) {p q : Fin n} (h : σ.SameCycle p q) : cyc σ p = cyc σ q :=
  repOf_inj_of_sameCycle σ ((cyc_spec σ p).trans (h.trans (cyc_spec σ q).symm))

/-! ## Renaming -/

/-- **The passes renamed by `τ`**: strand `p` runs along the pass of `τ p`. -/
def relV (τ : Equiv.Perm (Fin n)) (V : Fin n → ℕ → E) (p : Fin n) (k : ℕ) : E := V (τ p) k

variable {M : ℕ} {σ : Equiv.Perm (Fin n)} {V : Fin n → ℕ → E}

lemma conj_apply (τ : Equiv.Perm (Fin n)) (p : Fin n) : τ ((τ⁻¹ * σ * τ) p) = σ (τ p) := by
  simp [Equiv.Perm.mul_apply]

lemma conj_pow_apply (τ : Equiv.Perm (Fin n)) (m : ℕ) (p : Fin n) :
    τ (((τ⁻¹ * σ * τ) ^ m) p) = (σ ^ m) (τ p) := by
  induction m generalizing p with
  | zero => rfl
  | succ m ih => rw [pow_succ', Equiv.Perm.mul_apply, conj_apply, ih, pow_succ',
      Equiv.Perm.mul_apply]

lemma passPiece_relV (τ : Equiv.Perm (Fin n)) (p : Fin n) (k : ℕ) (u : ℝ) :
    passPiece M (τ⁻¹ * σ * τ) (relV τ V) p k u = passPiece M σ V (τ p) k u := by
  unfold passPiece passNext relV
  rw [conj_apply]

/-- **The renamed passes never meet.** -/
theorem passInjective_relV (τ : Equiv.Perm (Fin n)) (h : PassInjective M σ V) :
    PassInjective M (τ⁻¹ * σ * τ) (relV τ V) := by
  intro p p' k k' u u' hk hk' hu hu' he
  rw [passPiece_relV, passPiece_relV] at he
  obtain ⟨e, rfl, rfl⟩ := h _ _ _ _ _ _ hk hk' hu hu' he
  exact ⟨τ.injective e, rfl, rfl⟩

lemma period_conj (τ : Equiv.Perm (Fin n)) (r : Fin n) :
    period (τ⁻¹ * σ * τ) r = period σ (τ r) := by
  unfold period
  rw [Function.minimalPeriod_eq_minimalPeriod_iff]
  intro m
  unfold Function.IsPeriodicPt Function.IsFixedPt
  rw [Equiv.Perm.iterate_eq_pow, Equiv.Perm.iterate_eq_pow, ← conj_pow_apply τ m r]
  exact τ.injective.eq_iff.symm

lemma sameCycle_conj_iff (τ : Equiv.Perm (Fin n)) (x y : Fin n) :
    (τ⁻¹ * σ * τ).SameCycle x y ↔ σ.SameCycle (τ x) (τ y) := by
  have := Equiv.Perm.sameCycle_conj (g := τ⁻¹) (f := σ) (x := x) (y := y)
  simpa using this

/-- The cycle map between the two closures. -/
noncomputable def cycMap (σ τ : Equiv.Perm (Fin n)) (a : Fin (reps σ).card) :
    Fin (reps (τ⁻¹ * σ * τ)).card :=
  cyc _ (τ⁻¹ (repOf σ a))

lemma cycMap_bijective (τ : Equiv.Perm (Fin n)) : Function.Bijective (cycMap σ τ) := by
  constructor
  · intro a b hab
    have h1 := cyc_spec (τ⁻¹ * σ * τ) (τ⁻¹ (repOf σ a))
    have h2 := cyc_spec (τ⁻¹ * σ * τ) (τ⁻¹ (repOf σ b))
    unfold cycMap at hab
    rw [hab] at h1
    have h3 := (sameCycle_conj_iff τ _ _).1 (h1.symm.trans h2)
    simp only [Equiv.Perm.inv_def, Equiv.apply_symm_apply] at h3
    exact repOf_inj_of_sameCycle σ h3
  · intro b
    refine ⟨cyc σ (τ (repOf _ b)), ?_⟩
    unfold cycMap
    have h1 := cyc_spec σ (τ (repOf (τ⁻¹ * σ * τ) b))
    have h2 : (τ⁻¹ * σ * τ).SameCycle (τ⁻¹ (repOf σ (cyc σ (τ (repOf _ b))))) (repOf _ b) := by
      rw [sameCycle_conj_iff]; simpa using h1
    rw [cyc_eq _ h2, cyc_repOf]

lemma exists_pow_relV (τ : Equiv.Perm (Fin n)) (a : Fin (reps σ).card) :
    ∃ m, (σ ^ m) (repOf σ a) = τ (repOf (τ⁻¹ * σ * τ) (cycMap σ τ a)) := by
  have hs : σ.SameCycle (repOf σ a) (τ (repOf (τ⁻¹ * σ * τ) (cycMap σ τ a))) := by
    have := cyc_spec (τ⁻¹ * σ * τ) (τ⁻¹ (repOf σ a))
    rw [sameCycle_conj_iff] at this
    simpa [cycMap] using this.symm
  exact hs.exists_nat_pow_eq

/-- The number of passes from the representative of cycle `a` to the image of the matching
representative of the renamed closure: the least such number, found by a finite search. -/
noncomputable def relShift (σ τ : Equiv.Perm (Fin n)) (a : Fin (reps σ).card) : ℕ :=
  Nat.find (exists_pow_relV (σ := σ) τ a)

lemma passComp_relV (hM : 3 ≤ M) (τ : Equiv.Perm (Fin n)) (a : Fin (reps σ).card) :
    passComp M (τ⁻¹ * σ * τ) (relV τ V) (repOf _ (cycMap σ τ a)) =
      (passComp M σ V (repOf σ a)).rotateBy (relShift σ τ a * M) := by
  set r' := repOf (τ⁻¹ * σ * τ) (cycMap σ τ a)
  obtain ⟨m0, hm0⟩ := exists_pow_relV (σ := σ) τ a
  set ρ := repOf σ a
  set P := period σ ρ
  have hP := period_pos σ ρ
  set m := relShift σ τ a
  have hm : (σ ^ m) ρ = τ r' := Nat.find_spec (exists_pow_relV (σ := σ) τ a)
  have hmP : m < P := lt_of_le_of_lt
    (Nat.find_min' (exists_pow_relV (σ := σ) τ a) (show (σ ^ (m0 % P)) ρ = τ r' by
      rw [pow_mod_period, hm0])) (Nat.mod_lt _ hP)
  have hper : period σ (τ r') = P := by
    rw [← hm]
    unfold period
    have hx : ρ ∈ Function.periodicPts σ :=
      Function.minimalPeriod_pos_iff_mem_periodicPts.1 hP
    have := Function.minimalPeriod_apply_iterate hx m
    rwa [Equiv.Perm.iterate_eq_pow] at this
  refine passComp_eq_rotateBy M hM σ _ V _ ρ r' (by rw [period_conj, hper]) _
    fun i hi => ?_
  have hM0 : 0 < M := by omega
  obtain ⟨q, c, hc, rfl⟩ : ∃ q c, c < M ∧ i = q * M + c :=
    ⟨i / M, i % M, Nat.mod_lt _ hM0, by rw [Nat.mul_comm]; exact (Nat.div_add_mod i M).symm⟩
  have hdm : ∀ t, (t * M + c) / M = t ∧ (t * M + c) % M = c := fun t =>
    ⟨by rw [Nat.mul_comm, Nat.mul_add_div hM0, Nat.div_eq_of_lt hc, Nat.add_zero],
     by rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hc]⟩
  have hi' : q * M + c < P * M := hi
  have hq : q < P := by
    by_contra hq; push_neg at hq
    have := Nat.mul_le_mul_right M hq; omega
  have hx : (q * M + c + m * M) % (P * M) = ((q + m) % P) * M + c := by
    rw [show q * M + c + m * M = (q + m) * M + c by rw [Nat.add_mul]; omega]
    by_cases h : q + m < P
    · have := Nat.mul_le_mul_right M (show q + m + 1 ≤ P by omega)
      rw [Nat.add_mul] at this
      rw [Nat.mod_eq_of_lt h, Nat.mod_eq_of_lt (by omega)]
    · obtain ⟨t, ht⟩ : ∃ t, q + m = t + P := ⟨q + m - P, by omega⟩
      have htP : t < P := by omega
      have := Nat.mul_le_mul_right M (show t + 1 ≤ P by omega)
      rw [Nat.add_mul] at this
      rw [ht, Nat.add_mod_right, Nat.mod_eq_of_lt htP, Nat.add_mul, Nat.add_right_comm,
        Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
  rw [hx, (hdm q).1, (hdm q).2, (hdm _).1, (hdm _).2, pow_mod_period]
  show V (τ (((τ⁻¹ * σ * τ) ^ q) r')) c = _
  rw [conj_pow_apply, ← hm, ← Equiv.Perm.mul_apply, ← pow_add, Nat.add_comm]

/-- **Renaming the strands by `τ` and conjugating the permutation gives a Δ-equivalent
closure.** -/
theorem deltaEquiv_passClosure_relV (hM : 3 ≤ M) (τ : Equiv.Perm (Fin n))
    (h : PassInjective M σ V) :
    DeltaEquiv (passClosure M σ V hM h)
      (passClosure M (τ⁻¹ * σ * τ) (relV τ V) hM (passInjective_relV τ h)) :=
  Relation.EqvGen.rel _ _ (Move.relabel _ _ (Equiv.ofBijective _ (cycMap_bijective τ))
    (fun a => relShift σ τ a * M) fun a => passComp_relV hM τ a)

end Bridge

end QOU.MathlibExt.PL

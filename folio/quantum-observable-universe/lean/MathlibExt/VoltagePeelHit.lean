import MathlibExt.VoltageRebase

/-!
# `QOU.RiemannSurface.VoltageMonodromy` — cycles, hits and values through the peel

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2e.

For the peeled system at `a` (with `b = τ⁻¹ a`): a `T`- or `M`-cycle of the original system
either is the merge of the peeled cycles through `a` and `b`, or is a peeled cycle away from
both. This file states how `hit` and `val` change in each case, and moves the `T`-value along the
merged `T`-cycle.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.RiemannSurface.VoltageMonodromy

open Equiv QOU.RiemannSurface.VoltageLift QOU.RiemannSurface.CombinatorialMapQuotient
open QOU.MathlibExt.HypermapEuler (compRel compRel_of_mem rs rt rr)

section Cyc

variable {G E : Type*} [Group G] [DecidableEq E] [Fintype E] {a b : E} {w : E → G}
  {p p₁ : Perm E} {ν ν₁ : E → G}

theorem sc_merge (hX : Peel a b w p₁ ν₁ p ν) (hab : ¬ p₁.SameCycle a b) {e z : E}
    (he : p₁.SameCycle e a ∨ p₁.SameCycle e b) :
    p.SameCycle z e ↔ p₁.SameCycle z a ∨ p₁.SameCycle z b := by
  rw [sameCycle_peel_iff hX hab z e]
  constructor
  · rintro (h | ⟨h, -⟩)
    · rcases he with he | he
      · exact Or.inl (h.trans he)
      · exact Or.inr (h.trans he)
    · exact h
  · intro h; exact Or.inr ⟨h, he⟩

theorem sc_far (hX : Peel a b w p₁ ν₁ p ν) (hab : ¬ p₁.SameCycle a b) {e z : E}
    (he : ¬ (p₁.SameCycle e a ∨ p₁.SameCycle e b)) : p.SameCycle z e ↔ p₁.SameCycle z e := by
  rw [sameCycle_peel_iff hX hab z e]
  exact ⟨fun h => h.resolve_right (fun h' => he h'.2), Or.inl⟩

end Cyc

namespace Sys

variable {G E : Type*} [Group G] [Fintype E] [DecidableEq E] {s : Sys G E} {a : E}

theorem base_peel (ha : s.τ a ≠ a) (j : Tag) (hj : j ≠ .P) :
    Peel a (s.pb a) (s.pw a) ((s.peel a).base j) ((s.peel a).vol j) (s.base j) (s.vol j) := by
  cases j
  · exact absurd rfl hj
  · exact peelT' ha
  · exact peelM' ha

theorem hit_P (e : E) (q : Tag × Lift G E) : s.hit .P e q = (s.peel a).hit .P e q := rfl

theorem hit_merge (ha : s.τ a ≠ a) {j : Tag} (hj : j ≠ .P)
    (hab : ¬ ((s.peel a).base j).SameCycle a (s.pb a)) {e : E}
    (he : ((s.peel a).base j).SameCycle e a ∨ ((s.peel a).base j).SameCycle e (s.pb a))
    (q : Tag × Lift G E) :
    s.hit j e q = true ↔ (s.peel a).hit j a q = true ∨ (s.peel a).hit j (s.pb a) q = true := by
  simp only [hit, decide_eq_true_eq]
  rw [sc_merge (base_peel ha j hj) hab he]
  tauto

theorem hit_far (ha : s.τ a ≠ a) {j : Tag} (hj : j ≠ .P)
    (hab : ¬ ((s.peel a).base j).SameCycle a (s.pb a)) {e : E}
    (he : ¬ (((s.peel a).base j).SameCycle e a ∨ ((s.peel a).base j).SameCycle e (s.pb a)))
    (q : Tag × Lift G E) : s.hit j e q = (s.peel a).hit j e q := by
  simp only [hit]
  congr 1
  apply propext
  rw [sc_far (base_peel ha j hj) hab he]

/-- Off `a`, one step of `T₁` stays in the `T`-orbit, so it keeps the `T`-value. -/
theorem ymonT_T1 (ha : s.τ a ≠ a) (z : Lift G E) (hz : z.2 ≠ a) :
    ymon s.τ s.ν₁ ((s.peel a).lift .T z) = ymon s.τ s.ν₁ z := by
  have hT : ∀ y, ymon s.τ s.ν₁ (s.lift .T y) = ymon s.τ s.ν₁ y := fun y => ymon_liftPerm _ _ y
  by_cases hb : z.2 = s.pb a
  · have h1 : s.lift .T z = s.tl a z := by rw [eq_sheet z, hb, T_sheet_b ha]
    have h2 : (s.peel a).lift .T z = s.lift .T (s.lift .T z) := by
      rw [h1, lift_T_eq ha, Perm.mul_apply, ← Perm.mul_apply (s.tl a), tl_mul_self ha,
        Perm.one_apply]
    rw [h2, hT, hT]
  · have h2 : (s.peel a).lift .T z = s.lift .T z := by
      rw [lift_T_eq ha, Perm.mul_apply, tl_off ha z hz hb]
    rw [h2, hT]

theorem ymonT_T1_pow (ha : s.τ a ≠ a) (z : Lift G E) (hz : ¬ (s.peel a).τ.SameCycle z.2 a)
    (n : ℕ) : ymon s.τ s.ν₁ (((s.peel a).lift .T ^ n) z) = ymon s.τ s.ν₁ z := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ', Perm.mul_apply, ymonT_T1 ha]
    · exact ih
    · rw [(s.peel a).lift_pow_snd]
      intro h
      exact hz ⟨n, by rw [zpow_natCast]; exact h⟩

/-- On the peeled `T`-cycle of `b`, the `T`-value is unchanged. -/
theorem val_T_of_b (ha : s.τ a ≠ a) (z : Lift G E) (hz : (s.peel a).τ.SameCycle z.2 (s.pb a)) :
    s.val (.T, z) = (s.peel a).val (.T, z) := by
  have hna : ¬ (s.peel a).τ.SameCycle z.2 a :=
    fun h => not_sameCycle_peel ha (h.symm.trans hz)
  obtain ⟨n, hn⟩ := hz.exists_nat_pow_eq
  set z' := ((s.peel a).lift .T ^ n) z
  have hz' : z' = sheet z'.1 (s.pb a) := Prod.ext rfl (by
    rw [sheet_snd, (s.peel a).lift_pow_snd]; exact hn)
  have h1 : s.val (.T, z) = s.val (.T, z') := (ymonT_T1_pow ha z hna n).symm
  have h2 : (s.peel a).val (.T, z) = (s.peel a).val (.T, z') :=
    ((s.peel a).val_lift_pow .T n z).symm
  rw [h1, h2, hz']
  exact ymonT_b ha _

/-- Values away from the cycles through `a` and `b` are unchanged; the `T`-value on the peeled
cycle of `b` too. -/
theorem val_eq_peel (ha : s.τ a ≠ a) (q : Tag × Lift G E)
    (hT : q.1 = .T → ¬ (s.peel a).τ.SameCycle q.2.2 a)
    (hM : q.1 = .M → ¬ ((s.peel a).base .M).SameCycle q.2.2 a ∧
      ¬ ((s.peel a).base .M).SameCycle q.2.2 (s.pb a)) :
    s.val q = (s.peel a).val q := by
  obtain ⟨j, x⟩ := q
  cases j
  · rfl
  · by_cases hb : (s.peel a).τ.SameCycle x.2 (s.pb a)
    · exact val_T_of_b ha x hb
    · exact ymon_peel_far (isSwap ha) (peelT' ha) x (hT rfl) hb
  · exact congrArg (·⁻¹) (ymon_peel_far (isSwap ha) (peelM' ha) x (hM rfl).1 (hM rfl).2)

/-- `T⁻¹` carries `(u, a)` to `(u c, b)`. -/
theorem Tinv_sheet_a (ha : s.τ a ≠ a) (u : G) :
    (s.lift .T)⁻¹ (sheet u a) = sheet (u * s.pc a) (s.pb a) := by
  rw [lift_T_eq ha, mul_inv_rev, tl_inv ha, Perm.mul_apply]
  have : ((s.peel a).lift .T)⁻¹ (sheet u a) = sheet u a :=
    Perm.inv_eq_iff_eq.mpr (T1_sheet_a u).symm
  rw [this, tl_sheet_a ha]

end Sys

end QOU.RiemannSurface.VoltageMonodromy

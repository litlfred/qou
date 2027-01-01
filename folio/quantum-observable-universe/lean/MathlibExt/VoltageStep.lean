import MathlibExt.VoltageGood

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `VoltageGraph` — the peeled system

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2e.

For a system `s` and a dart `a` moved by `τ`, put `b = τ⁻¹ a` and `c = (ν₁ b)⁻¹`. The *peeled*
system `s.peel a` has `τ₁ = τ · swap a b` (which fixes `a`) and the voltage that makes
`T₁ = T · t`, where `t` is the lift of `swap a b` carrying `c` from `a` to `b`. With this `c` the
fixed dart `a` of `τ₁` carries the trivial voltage, and `T = T₁ · t`, `M = M₁ · t`.

This file proves the facts every case of the step uses, and the step for a base point outside
the component of `a` (`good_far`).

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace VoltageGraph

open Equiv VoltageLift CombinatorialMapQuotient
open Hypermap (compRel compRel_of_mem rs rt rr)

/-! ## 1. Cycles away from the swapped darts -/

section Far

variable {α : Type*} [DecidableEq α] [Finite α]

theorem pow_mul_swap_apply_of_far {p : Perm α} {a b z : α} (ha : ¬ p.SameCycle z a)
    (hb : ¬ p.SameCycle z b) (n : ℕ) : ((p * swap a b) ^ n) z = (p ^ n) z := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hna : (p ^ n) z ≠ a := fun h => ha ⟨n, by rw [zpow_natCast]; exact h⟩
    have hnb : (p ^ n) z ≠ b := fun h => hb ⟨n, by rw [zpow_natCast]; exact h⟩
    rw [pow_succ', Perm.mul_apply, ih, Perm.mul_apply, swap_apply_of_ne_of_ne hna hnb,
      ← Perm.mul_apply, ← pow_succ']

/-- Cycles that avoid `a` and `b` are the same for `p` and `p · swap a b`. -/
theorem sameCycle_mul_swap_iff_of_far {p : Perm α} {a b z : α} (ha : ¬ p.SameCycle z a)
    (hb : ¬ p.SameCycle z b) (z' : α) : (p * swap a b).SameCycle z z' ↔ p.SameCycle z z' := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
    rw [pow_mul_swap_apply_of_far ha hb] at hn
    exact ⟨n, by rw [zpow_natCast]; exact hn⟩
  · intro h
    obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
    rw [← pow_mul_swap_apply_of_far ha hb] at hn
    exact ⟨n, by rw [zpow_natCast]; exact hn⟩

end Far

/-! ## 2. The peeled system -/

namespace Sys

variable {G E : Type*} [Group G] [Fintype E] [DecidableEq E] (s : Sys G E) (a : E)

/-- `b = τ⁻¹ a`. -/
def pb : E := s.τ⁻¹ a

/-- `c = (ν₁ b)⁻¹`. -/
def pc : G := (s.ν₁ (s.pb a))⁻¹

/-- The voltage of the lifted swap. -/
def pw (e : E) : G := if e = a then s.pc a else if e = s.pb a then (s.pc a)⁻¹ else 1

/-- The peeled system. -/
def peel : Sys G E where
  σ := s.σ
  τ := s.τ * swap a (s.pb a)
  ν₀ := s.ν₀
  ν₁ := fun e => s.pw a e * s.ν₁ (swap a (s.pb a) e)

/-- The lifted swap. -/
def tl : Perm (Lift G E) := liftPerm (swap a (s.pb a)) (s.pw a)

variable {s a}

theorem tau_pb : s.τ (s.pb a) = a := by simp [pb]

theorem pb_ne (ha : s.τ a ≠ a) : a ≠ s.pb a := by
  intro h
  apply ha
  conv_lhs => rw [h]
  exact tau_pb

theorem isSwap (ha : s.τ a ≠ a) : IsSwapVoltage a (s.pb a) (s.pc a) (s.pw a) := by
  have hne := pb_ne ha
  refine ⟨hne, by simp [pw], by simp [pw, Ne.symm hne], fun e hea heb => by simp [pw, hea, heb]⟩

theorem peel_σ : (s.peel a).σ = s.σ := rfl
theorem peel_τ : (s.peel a).τ = s.τ * swap a (s.pb a) := rfl

theorem peel_τ_a : (s.peel a).τ a = a := by
  simp [peel_τ, tau_pb]

theorem tau_eq : s.τ = (s.peel a).τ * swap a (s.pb a) := by
  rw [peel_τ, mul_assoc, swap_mul_self, mul_one]

theorem sm_eq : s.σ * s.τ = ((s.peel a).σ * (s.peel a).τ) * swap a (s.pb a) := by
  rw [peel_σ, peel_τ, mul_assoc, mul_assoc, swap_mul_self, mul_one]

theorem peel_ν₁_a : (s.peel a).ν₁ a = 1 := by
  simp [peel, pw, pc]

theorem peel_lift_P : (s.peel a).lift .P = s.lift .P := rfl

/-- `T · t = T₁`. -/
theorem peelT : Peel a (s.pb a) (s.pw a) s.τ s.ν₁ (s.peel a).τ (s.peel a).ν₁ :=
  liftPerm_mul _ _ _ _

/-- `T₁ · t = T`. -/
theorem peelT' (ha : s.τ a ≠ a) :
    Peel a (s.pb a) (s.pw a) (s.peel a).τ (s.peel a).ν₁ s.τ s.ν₁ :=
  peelT.symm (isSwap ha)

theorem lift_T_eq (ha : s.τ a ≠ a) : s.lift .T = (s.peel a).lift .T * s.tl a :=
  Eq.symm (peelT' ha)

theorem lift_T1_eq : (s.peel a).lift .T = s.lift .T * s.tl a :=
  Eq.symm peelT

/-- `M · t = M₁`. -/
theorem peelM :
    Peel a (s.pb a) (s.pw a) (s.base .M) (s.vol .M) ((s.peel a).base .M) ((s.peel a).vol .M) := by
  change s.lift .M * s.tl a = (s.peel a).lift .M
  rw [lift_M, lift_M, peel_lift_P, mul_assoc]
  exact congrArg (s.lift .P * ·) peelT

/-- `M₁ · t = M`. -/
theorem peelM' (ha : s.τ a ≠ a) :
    Peel a (s.pb a) (s.pw a) ((s.peel a).base .M) ((s.peel a).vol .M) (s.base .M) (s.vol .M) :=
  peelM.symm (isSwap ha)

theorem tl_mul_self (ha : s.τ a ≠ a) : s.tl a * s.tl a = 1 := t_mul_self (isSwap ha)

theorem tl_inv (ha : s.τ a ≠ a) : (s.tl a)⁻¹ = s.tl a :=
  inv_eq_of_mul_eq_one_right (tl_mul_self ha)

theorem tl_sheet_a (ha : s.τ a ≠ a) (u : G) : s.tl a (sheet u a) = sheet (u * s.pc a) (s.pb a) :=
  t_sheet_a (isSwap ha) u

theorem tl_sheet_b (ha : s.τ a ≠ a) (u : G) :
    s.tl a (sheet u (s.pb a)) = sheet (u * (s.pc a)⁻¹) a :=
  t_sheet_b (isSwap ha) u

theorem tl_off (ha : s.τ a ≠ a) (x : Lift G E) (hxa : x.2 ≠ a) (hxb : x.2 ≠ s.pb a) :
    s.tl a x = x := t_off (isSwap ha) x hxa hxb

/-- Over `b`, `t` and `T` agree. -/
theorem T_sheet_b (ha : s.τ a ≠ a) (u : G) : s.lift .T (sheet u (s.pb a)) = s.tl a (sheet u (s.pb a)) := by
  rw [tl_sheet_b ha]
  refine Lift.ext' ?_ ?_
  · simp [lift, base, vol, pc, sheet]
  · simp [lift, base, sheet, tau_pb]

theorem T1_sheet_a (u : G) : (s.peel a).lift .T (sheet u a) = sheet u a := by
  refine Lift.ext' ?_ ?_
  · change u * (s.peel a).ν₁ a = u
    rw [peel_ν₁_a, mul_one]
  · exact peel_τ_a

theorem pow_peel_a (n : ℕ) : ((s.peel a).τ ^ n) a = a := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Perm.mul_apply, ih, peel_τ_a]

theorem not_sameCycle_peel (ha : s.τ a ≠ a) : ¬ (s.peel a).τ.SameCycle a (s.pb a) := by
  intro h
  obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
  exact pb_ne ha ((pow_peel_a n).symm.trans hn)

theorem sameCycle_peel_a_iff {z : E} : (s.peel a).τ.SameCycle z a ↔ z = a := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := h.symm.exists_nat_pow_eq
    exact hn.symm.trans (pow_peel_a n)
  · rintro rfl; rfl

theorem mon_peel_a : mon (s.peel a).τ (s.peel a).ν₁ a = 1 := by
  have hp : Function.minimalPeriod (s.peel a).τ a = 1 :=
    Function.minimalPeriod_eq_one_iff_isFixedPt.mpr peel_τ_a
  simp [mon, hp, walk_succ, peel_ν₁_a]

theorem ymon_peel_a (u : G) : ymon (s.peel a).τ (s.peel a).ν₁ (sheet u a) = 1 := by
  rw [ymon_sheet, mon_peel_a, mul_one, mul_inv_cancel]

/-- The `T`-monodromy over `b` is unchanged by the peel. -/
theorem ymonT_b (ha : s.τ a ≠ a) (v : G) :
    ymon s.τ s.ν₁ (sheet v (s.pb a)) = ymon (s.peel a).τ (s.peel a).ν₁ (sheet v (s.pb a)) := by
  have h1 := ymon_liftPerm s.τ s.ν₁ (sheet v (s.pb a))
  change ymon s.τ s.ν₁ (s.lift .T (sheet v (s.pb a))) = _ at h1
  rw [T_sheet_b ha, tl_sheet_b ha, ymon_peel (isSwap ha) (peelT' ha) (not_sameCycle_peel ha),
    ymon_peel_a, mul_one, inv_mul_cancel_right] at h1
  exact h1.symm

/-! ## 3. Transfer from the peeled system -/

/-- Each generator of the peeled group moves within orbits of the original group. -/
theorem reach_peel (ha : s.τ a ≠ a) {x y : Lift G E} (h : Reach (s.peel a).H x y) :
    Reach s.H x y := by
  refine s.reach_of_gen ?_ h
  rintro γ (rfl | rfl) x
  · exact Reach.of_mem (s.lift_mem .P) x
  · rw [eq_sheet x]
    by_cases hxa : x.2 = a
    · rw [hxa, T1_sheet_a]; exact Reach.refl _ _
    by_cases hxb : x.2 = s.pb a
    · rw [hxb]
      have h1 : (s.peel a).lift .T (sheet x.1 (s.pb a)) =
          s.lift .T (s.lift .T (sheet x.1 (s.pb a))) := by
        rw [lift_T1_eq, Perm.mul_apply, ← T_sheet_b ha]
      rw [h1]
      exact (Reach.of_mem (s.lift_mem .T) _).trans (Reach.of_mem (s.lift_mem .T) _)
    · have : (s.peel a).lift .T (sheet x.1 x.2) = s.lift .T (sheet x.1 x.2) := by
        rw [lift_T1_eq, Perm.mul_apply, ← eq_sheet x, tl_off ha _ hxa hxb]
      rw [this]
      exact Reach.of_mem (s.lift_mem .T) _

theorem comp_peel_le (ha : s.τ a ≠ a) {z w : E} (h : (s.peel a).comp z w) : s.comp z w := by
  obtain ⟨g, hg⟩ := (s.peel a).exists_reach_of_comp h
  exact s.comp_of_reach (reach_peel ha hg)

theorem comp_a_b : s.comp a (s.pb a) := by
  have := compRel_of_mem (s.base_mem_closure .T) (s.pb a)
  change s.comp (s.pb a) (s.τ (s.pb a)) at this
  rw [tau_pb] at this
  exact rs this

/-- Components after the peel: the components of `a` and `b` join. -/
theorem comp_iff (z w : E) : s.comp z w ↔ (s.peel a).comp z w ∨
    (((s.peel a).comp z a ∨ (s.peel a).comp z (s.pb a)) ∧
      ((s.peel a).comp w a ∨ (s.peel a).comp w (s.pb a))) := by
  have := compRel_mul_swap_iff s.σ (s.peel a).τ (a := a) (b := s.pb a) peel_τ_a z w
  rw [← tau_eq] at this
  exact this

/-- Away from the component of `a`, the components agree. -/
theorem comp_iff_of_far (ha : s.τ a ≠ a) {z : E} (hz : ¬ s.comp z a) (w : E) :
    s.comp z w ↔ (s.peel a).comp z w := by
  rw [comp_iff]
  refine ⟨fun h => h.resolve_right ?_, Or.inl⟩
  rintro ⟨h1 | h1, -⟩
  · exact hz (comp_peel_le ha h1)
  · exact hz (rt (comp_peel_le ha h1) (rs comp_a_b))

/-! ## 4. Holonomy bound through the peel -/

theorem hol_le_peel (ha : s.τ a ≠ a) {e₀ : E} (K : Subgroup G) (Ω : Set (Lift G E))
    (h0 : sheet 1 e₀ ∈ Ω)
    (hΩ : ∀ γ ∈ (s.peel a).H, ∀ z ∈ Ω, γ z ∈ Ω)
    (ht : ∀ z ∈ Ω, s.tl a z ∈ Ω) (hfib : ∀ g, sheet g e₀ ∈ Ω → g ∈ K) :
    hol s.H s.H_le e₀ ≤ K := by
  refine hol_le_of_invariant s.H_le (S := {s.lift .P, s.lift .T}) le_rfl Ω K h0 ?_ hfib
  have hP := (s.peel a).lift_mem .P
  have hT := (s.peel a).lift_mem .T
  rintro γ (rfl | rfl) z hz
  · rw [← peel_lift_P]
    exact ⟨hΩ _ hP z hz, hΩ _ ((s.peel a).H.inv_mem hP) z hz⟩
  · rw [lift_T_eq ha, mul_inv_rev, tl_inv ha, Perm.mul_apply, Perm.mul_apply]
    exact ⟨hΩ _ hT _ (ht z hz), ht _ (hΩ _ ((s.peel a).H.inv_mem hT) z hz)⟩

theorem sat_invariant {K : Subgroup G} {z₀ : Lift G E} :
    ∀ γ ∈ (s.peel a).H, ∀ z ∈ Sat K (s.peel a).H z₀, γ z ∈ Sat K (s.peel a).H z₀ :=
  fun _ hγ _ hz => Sat.apply (s.peel a).H_le hz hγ

theorem comp_of_sat {K : Subgroup G} {e₀ : E} {g₀ : G} {z : Lift G E}
    (hz : z ∈ Sat K (s.peel a).H (sheet g₀ e₀)) : (s.peel a).comp e₀ z.2 := by
  obtain ⟨g, -, hr⟩ := hz
  exact (s.peel a).comp_of_reach hr

/-- The fibre bound for `Sat K H₁ (1, e₀)` from a holonomy bound. -/
theorem sat_fibre {K : Subgroup G} {e₀ : E} (hK : hol (s.peel a).H (s.peel a).H_le e₀ ≤ K)
    {z z' : Lift G E} (hz : z ∈ Sat K (s.peel a).H (sheet 1 e₀))
    (hz' : z' ∈ Sat K (s.peel a).H (sheet 1 e₀)) (he : z.2 = z'.2) : z'.1 * z.1⁻¹ ∈ K :=
  Sat.fibre (fibre_of_hol (s.peel a).H_le (fun h hh => by simpa using hK hh)) hz hz' he

/-! ## 5. The far case -/

/-- **Far case.** If `e₀` is not in the component of `a`, a good list for the peeled system is
good for the original one. -/
theorem good_far (ha : s.τ a ≠ a) {e₀ : E} (hfar : ¬ s.comp e₀ a) {L : List (Tag × Lift G E)}
    (hL : (s.peel a).Good e₀ L) : s.Good e₀ L := by
  obtain ⟨hreach, hcov, hprod, hhol⟩ := hL
  have hne : ∀ q ∈ L, ¬ (s.peel a).comp q.2.2 a ∧ ¬ (s.peel a).comp q.2.2 (s.pb a) := by
    intro q hq
    have hq' : (s.peel a).comp e₀ q.2.2 := (s.peel a).comp_of_reach (hreach q hq)
    refine ⟨fun h => hfar (comp_peel_le ha (rt hq' h)), fun h => hfar ?_⟩
    exact rt (comp_peel_le ha (rt hq' h)) (rs comp_a_b)
  -- base permutations agree on these cycles
  have hcyc : ∀ q ∈ L, ∀ j : Tag, ∀ e, (s.base j).SameCycle q.2.2 e ↔
      ((s.peel a).base j).SameCycle q.2.2 e := by
    intro q hq j e
    have h1 := (hne q hq).1
    have h2 := (hne q hq).2
    cases j
    · rfl
    · change s.τ.SameCycle _ _ ↔ _
      rw [tau_eq]
      exact sameCycle_mul_swap_iff_of_far (fun h => h1 ((s.peel a).comp_of_sameCycle .T h))
        (fun h => h2 ((s.peel a).comp_of_sameCycle .T h)) e
    · change (s.σ * s.τ).SameCycle _ _ ↔ _
      rw [sm_eq]
      exact sameCycle_mul_swap_iff_of_far (fun h => h1 ((s.peel a).comp_of_sameCycle .M h))
        (fun h => h2 ((s.peel a).comp_of_sameCycle .M h)) e
  have hval : ∀ q ∈ L, s.val q = (s.peel a).val q := by
    intro q hq
    obtain ⟨j, x⟩ := q
    have h1 := (hne _ hq).1
    have h2 := (hne _ hq).2
    cases j
    · rfl
    · exact ymon_peel_far (isSwap ha) (peelT' ha) x
        (fun h => h1 ((s.peel a).comp_of_sameCycle .T h))
        (fun h => h2 ((s.peel a).comp_of_sameCycle .T h))
    · exact congrArg (·⁻¹) (ymon_peel_far (isSwap ha) (peelM' ha) x
        (fun h => h1 ((s.peel a).comp_of_sameCycle .M h))
        (fun h => h2 ((s.peel a).comp_of_sameCycle .M h)))
  have hmapv : L.map s.val = L.map (s.peel a).val := List.map_congr_left hval
  have hset : {g | ∃ q ∈ L, s.val q = g} = {g | ∃ q ∈ L, (s.peel a).val q = g} := by
    ext g
    exact ⟨fun ⟨q, hq, h⟩ => ⟨q, hq, (hval q hq) ▸ h⟩,
      fun ⟨q, hq, h⟩ => ⟨q, hq, (hval q hq).symm ▸ h⟩⟩
  refine ⟨fun q hq => reach_peel ha (hreach q hq), ?_, ?_, ?_⟩
  · intro j e he
    rw [← hcov j e ((comp_iff_of_far ha hfar e).mp he)]
    refine List.countP_congr (fun q hq => ?_)
    simp only [hit, decide_eq_true_eq]
    rw [hcyc q hq j e]
  · rw [hmapv]; exact hprod
  · rw [hset]
    set K := Subgroup.closure {g | ∃ q ∈ L, (s.peel a).val q = g}
    refine hol_le_peel ha K (Sat K (s.peel a).H (sheet 1 e₀)) (Sat.of_reach (Reach.refl _ _))
      sat_invariant ?_ ?_
    · intro z hz
      have hc := comp_of_sat hz
      rw [tl_off ha z (fun h => hfar (comp_peel_le ha (h ▸ hc)))
        (fun h => hfar (rt (comp_peel_le ha (h ▸ hc)) (rs comp_a_b)))]
      exact hz
    · intro g hg
      simpa using sat_fibre hhol (Sat.of_reach (Reach.refl _ _)) hg rfl

end Sys

end VoltageGraph

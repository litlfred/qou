import MathlibExt.VoltageJoin

/-!
# `VoltageGraph` — the step when the `M`-cycle splits

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2e.

Peel at `a` (with `b = τ⁻¹ a`). If `a` and `b` lie in one `M₁`-cycle of the peeled system, then
`M = M₁ · (a b)` splits that cycle in two, while the `T`-cycle of `b` absorbs the fixed dart `a`.
A good list at `a` for the peeled system gives a good list at `a` for the original one
(`good_split`): the `M`-entry over `a` is replaced by the two entries over `a` and over `b`,
whose values multiply to the old one (`ymon_peel`).

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace VoltageGraph

open Equiv VoltageLift CombinatorialMapQuotient
open Hypermap (compRel compRel_of_mem rs rt rr)

section Cyc

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- Multiplying by the transposition of two darts of one cycle separates them. -/
theorem not_sameCycle_mul_swap {p : Perm α} {a b : α} (hne : a ≠ b) (h : p.SameCycle a b) :
    ¬ (p * swap a b).SameCycle a b := by
  rw [mul_swap_eq_swap_mul]
  intro hr
  have hpne : p a ≠ p b := fun h' => hne (p.injective h')
  have hpc : p.SameCycle (p a) (p b) := by
    rw [Perm.sameCycle_apply_left, Perm.sameCycle_apply_right]; exact h
  apply Hypermap.not_sameCycle_swap_mul_of_sameCycle hpne hpc
  have ha' : (swap (p a) (p b) * p) a = p b := by simp
  have hb' : (swap (p a) (p b) * p) b = p a := by simp
  have := (Perm.sameCycle_apply_left.mpr (Perm.sameCycle_apply_right.mpr hr))
  rw [ha', hb'] at this
  exact this.symm

end Cyc

namespace Sys

variable {G E : Type*} [Group G] [Fintype E] [DecidableEq E] {s : Sys G E} {a : E}

/-- **Split step.** -/
theorem good_split (ha : s.τ a ≠ a) (hMab : ((s.peel a).base .M).SameCycle a (s.pb a))
    {La : List (Tag × Lift G E)} (hLa : (s.peel a).Good a La) : ∃ N, s.Good a N := by
  have hne := pb_ne ha
  have hMeq : s.base .M = (s.peel a).base .M * swap a (s.pb a) := (peelM' ha).eq.1
  have hMs : ¬ (s.base .M).SameCycle a (s.pb a) := by
    rw [hMeq]; exact not_sameCycle_mul_swap hne hMab
  have hcab : (s.peel a).comp a (s.pb a) := (s.peel a).comp_of_sameCycle .M hMab
  have hscM := sameCycle_peel_iff (peelM (s := s) (a := a)) hMs
  -- `M₁`-cycles in terms of `M`-cycles
  have hM_M1 : ∀ z z', (s.base .M).SameCycle z z' → ((s.peel a).base .M).SameCycle z z' :=
    fun z z' h => (hscM z z').mpr (Or.inl h)
  -- the `M`-entry and the `T`-entry over `a`
  obtain ⟨xM, hxM, hxMc⟩ := (s.peel a).exists_hit hLa .M (rr _ a)
  obtain ⟨La', u, hLa', hmA, -, -⟩ := (s.peel a).good_rebase_to hLa hxM hxMc
  obtain ⟨xT, hxT, hxTc⟩ := (s.peel a).exists_hit hLa' .T (rr _ a)
  have hxTa : xT.2 = a := sameCycle_peel_a_iff.mp hxTc
  have hvT : (s.peel a).val (.T, xT) = 1 := by
    rw [eq_sheet xT, hxTa, val_T]; exact ymon_peel_a _
  obtain ⟨A₁, A₂, hA⟩ := List.append_of_mem hmA
  have hxT' : (Tag.T, xT) ∈ A₂ ++ A₁ := by
    rw [hA] at hxT
    simp only [List.mem_append, List.mem_cons] at hxT ⊢
    rcases hxT with h | h | h
    · exact Or.inr h
    · exact absurd h (by simp)
    · exact Or.inl h
  obtain ⟨C₁, C₂, hC⟩ := List.append_of_mem hxT'
  set m : Tag × Lift G E := (Tag.M, sheet u a) with hm_def
  set mb : Tag × Lift G E := (Tag.M, sheet (u * s.pc a) (s.pb a)) with hmb_def
  have hpA : La'.Perm (m :: (Tag.T, xT) :: (C₁ ++ C₂)) := by
    rw [hA]
    refine List.perm_middle.trans (List.Perm.cons _ ?_)
    exact List.perm_append_comm.trans (by rw [hC]; exact List.perm_middle)
  have hCmem : ∀ q ∈ C₁ ++ C₂, q ∈ La' := fun q hq =>
    hpA.symm.subset (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hq))
  have hcA : ∀ p : Tag × Lift G E → Bool, List.countP p La' =
      List.countP p (C₁ ++ C₂) + (if p (Tag.T, xT) = true then 1 else 0) +
        (if p m = true then 1 else 0) := by
    intro p; rw [hpA.countP_eq, List.countP_cons, List.countP_cons]
  have hmMa : (s.peel a).hit .M a m = true := by
    simp only [hit, decide_eq_true_eq, hm_def, true_and]; exact Perm.SameCycle.refl _ _
  have hxTTa : (s.peel a).hit .T a (Tag.T, xT) = true := by
    simp only [hit, decide_eq_true_eq, true_and]; exact hxTc
  have tagM : ∀ (t : Sys G E) (i : Tag) (e : E) (x : Lift G E), i ≠ .M → t.hit i e (Tag.M, x) = false :=
    fun t i e x hi => by simp only [hit, decide_eq_false_iff_not, not_and]; exact fun h => absurd h.symm hi
  have tagT : ∀ (t : Sys G E) (i : Tag) (e : E) (x : Lift G E), i ≠ .T → t.hit i e (Tag.T, x) = false :=
    fun t i e x hi => by simp only [hit, decide_eq_false_iff_not, not_and]; exact fun h => absurd h.symm hi
  have hCTa : ∀ q ∈ C₁ ++ C₂, ¬ (s.peel a).hit .T a q = true := by
    have h1 := hLa'.2.1 .T a (rr _ a)
    rw [hcA, if_pos hxTTa, if_neg (by rw [tagM _ _ _ _ (by decide)]; simp)] at h1
    exact List.countP_eq_zero.mp (by omega)
  have hCMa : ∀ q ∈ C₁ ++ C₂, ¬ (s.peel a).hit .M a q = true := by
    have h1 := hLa'.2.1 .M a (rr _ a)
    rw [hcA, if_pos hmMa, if_neg (by rw [tagT _ _ _ _ (by decide)]; simp)] at h1
    exact List.countP_eq_zero.mp (by omega)
  -- values
  have hR : ∀ q ∈ C₁ ++ C₂, s.val q = (s.peel a).val q := by
    intro q hq
    refine val_eq_peel ha q (fun hq1 h => hCTa q hq (by simp only [hit, decide_eq_true_eq]; exact ⟨hq1, h⟩))
      (fun hq1 => ⟨fun h => hCMa q hq (by simp only [hit, decide_eq_true_eq]; exact ⟨hq1, h⟩),
        fun h => hCMa q hq (by simp only [hit, decide_eq_true_eq]; exact ⟨hq1, h.trans hMab.symm⟩)⟩)
  have hvm : (s.peel a).val m = s.val m * s.val mb := by
    show (ymon ((s.peel a).base .M) ((s.peel a).vol .M) (sheet u a))⁻¹ = _
    rw [ymon_peel (isSwap ha) peelM hMs u, mul_inv_rev]
    rfl
  have eA : (s.peel a).val m * ((C₁ ++ C₂).map (s.peel a).val).prod = 1 := by
    have e2 := hLa'.2.2.1
    rw [hA] at e2
    simp only [List.map_append, List.map_cons, List.prod_append, List.prod_cons] at e2
    have e3 := mul_rot e2
    have e1 : ((A₂ ++ A₁).map (s.peel a).val).prod = ((C₁ ++ C₂).map (s.peel a).val).prod := by
      rw [hC]; simp [List.map_append, List.prod_append, hvT]
    rw [← e1, List.map_append, List.prod_append]
    exact e3
  -- reachability
  have r1 : Reach s.H (sheet 1 a) (sheet u a) := reach_peel ha (hLa'.1 _ hmA)
  have r2 : Reach s.H (sheet u a) (sheet (u * s.pc a) (s.pb a)) :=
    ⟨(s.lift .T)⁻¹, s.H.inv_mem (s.lift_mem .T), Tinv_sheet_a ha u⟩
  have hcomp : ∀ e, s.comp a e → (s.peel a).comp a e := by
    intro e he
    rcases (comp_iff a e).mp he with h | ⟨-, h | h⟩
    · exact h
    · exact rs h
    · exact rt hcab (rs h)
  refine ⟨m :: mb :: (C₁ ++ C₂), ?_, ?_, ?_, ?_⟩
  · -- reachability
    intro q hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact r1
    rcases List.mem_cons.mp hq with rfl | hq
    · exact r1.trans r2
    · exact reach_peel ha (hLa'.1 q (hCmem q hq))
  · -- coverage
    intro j e he
    have hae := hcomp e he
    have hcN : ∀ p : Tag × Lift G E → Bool, List.countP p (m :: mb :: (C₁ ++ C₂)) =
        List.countP p (C₁ ++ C₂) + (if p mb = true then 1 else 0) +
          (if p m = true then 1 else 0) := by
      intro p; rw [List.countP_cons, List.countP_cons]
    have hA1 := hLa'.2.1 j e hae
    rw [hcA] at hA1
    cases j with
    | P =>
      rw [hcN]
      have e1 : s.hit .P e = (s.peel a).hit .P e := rfl
      rw [e1, tagM _ _ _ _ (by decide), tagM _ _ _ _ (by decide)]
      rw [tagM _ _ _ _ (by decide), tagT _ _ _ _ (by decide)] at hA1
      simpa using hA1
    | T =>
      rw [hcN, tagM _ _ _ _ (by decide), tagM _ _ _ _ (by decide)]
      rw [tagM _ _ _ _ (by decide)] at hA1
      have hab : ¬ ((s.peel a).base .T).SameCycle a (s.pb a) := not_sameCycle_peel ha
      by_cases hm : ((s.peel a).base .T).SameCycle e a ∨ ((s.peel a).base .T).SameCycle e (s.pb a)
      · rw [List.countP_congr (p := s.hit .T e)
          (q := fun q => (s.peel a).hit .T a q || (s.peel a).hit .T (s.pb a) q)
          (fun q _ => by rw [Bool.or_eq_true]; exact hit_merge ha (by decide) hab hm q)]
        have hB1 := hLa'.2.1 .T (s.pb a) hcab
        rw [hcA, tagM _ _ _ _ (by decide)] at hB1
        have hxTb : (s.peel a).hit .T (s.pb a) (Tag.T, xT) = false := by
          simp only [hit, decide_eq_false_iff_not, not_and]
          intro _ h; rw [hxTa] at h; exact hab h
        rw [hxTb] at hB1
        have hCeq : List.countP (fun q => (s.peel a).hit .T a q || (s.peel a).hit .T (s.pb a) q)
            (C₁ ++ C₂) = List.countP ((s.peel a).hit .T (s.pb a)) (C₁ ++ C₂) := by
          refine List.countP_congr (fun q hq => ?_)
          rw [Bool.or_eq_true]
          exact ⟨fun hh => hh.resolve_left (hCTa q hq), Or.inr⟩
        rw [hCeq]
        simpa using hB1
      · rw [funext (hit_far ha (j := .T) (by decide) hab hm)]
        have hxTe : (s.peel a).hit .T e (Tag.T, xT) = false := by
          simp only [hit, decide_eq_false_iff_not, not_and]
          intro _ h; rw [hxTa] at h; exact hm (Or.inl h.symm)
        rw [hxTe] at hA1
        simpa using hA1
    | M =>
      rw [hcN]
      by_cases hbig : ((s.peel a).base .M).SameCycle e a
      · -- `e` on the split cycle: exactly one of the two new entries hits
        have hC0 : List.countP (s.hit .M e) (C₁ ++ C₂) = 0 := by
          refine List.countP_eq_zero.mpr (fun q hq hh => hCMa q hq ?_)
          simp only [hit, decide_eq_true_eq] at hh ⊢
          exact ⟨hh.1, (hM_M1 _ _ hh.2).trans hbig⟩
        have hor : (s.base .M).SameCycle e a ∨ (s.base .M).SameCycle e (s.pb a) := by
          rcases (hscM e a).mp hbig with h | ⟨h, -⟩
          · exact Or.inl h
          · exact h
        rw [hC0]
        rcases hor with h | h
        · have h1 : s.hit .M e mb = false := by
            simp only [hit, decide_eq_false_iff_not, not_and, hmb_def, sheet_snd]
            exact fun _ h' => hMs (h.symm.trans h'.symm)
          have h2 : s.hit .M e m = true := by
            simp only [hit, decide_eq_true_eq, hm_def, sheet_snd, true_and]
            exact h.symm
          rw [h1, h2]; rfl
        · have h1 : s.hit .M e mb = true := by
            simp only [hit, decide_eq_true_eq, hmb_def, sheet_snd, true_and]
            exact h.symm
          have h2 : s.hit .M e m = false := by
            simp only [hit, decide_eq_false_iff_not, not_and, hm_def, sheet_snd]
            exact fun _ h' => hMs (h'.trans h)
          rw [h1, h2]; rfl
      · -- `e` away from it
        have hfe : s.hit .M e = (s.peel a).hit .M e := by
          funext q
          simp only [hit]
          congr 1
          apply propext
          refine and_congr_right (fun _ => ?_)
          rw [hscM]
          refine ⟨Or.inl, fun h => h.resolve_right ?_⟩
          rintro ⟨-, h | h⟩
          · exact hbig (hM_M1 _ _ h)
          · exact hbig ((hM_M1 _ _ h).trans hMab.symm)
        rw [hfe]
        have h1 : (s.peel a).hit .M e m = false := by
          simp only [hit, decide_eq_false_iff_not, not_and, hm_def, sheet_snd]
          exact fun _ h => hbig h.symm
        have h2 : (s.peel a).hit .M e mb = false := by
          simp only [hit, decide_eq_false_iff_not, not_and, hmb_def, sheet_snd]
          exact fun _ h => hbig (h.symm.trans hMab.symm)
        rw [h1, h2]
        rw [h1, tagT _ _ _ _ (by decide)] at hA1
        simpa using hA1
  · -- product one
    rw [List.map_cons, List.map_cons, List.prod_cons, List.prod_cons, List.map_congr_left hR,
      ← mul_assoc, ← hvm]
    exact eA
  · -- holonomy
    set K := Subgroup.closure {g | ∃ q ∈ m :: mb :: (C₁ ++ C₂), s.val q = g} with hK
    have memC : ∀ q ∈ C₁ ++ C₂, (s.peel a).val q ∈ K := fun q hq => by
      rw [← hR q hq]
      exact Subgroup.subset_closure ⟨q, List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hq), rfl⟩
    have hmK : s.val m ∈ K := Subgroup.subset_closure ⟨m, List.mem_cons_self .., rfl⟩
    have hmbK : s.val mb ∈ K :=
      Subgroup.subset_closure ⟨mb, List.mem_cons_of_mem _ (List.mem_cons_self ..), rfl⟩
    have holA : hol (s.peel a).H (s.peel a).H_le a ≤ K := by
      refine hLa'.2.2.2.trans ((Subgroup.closure_le _).mpr ?_)
      rintro g ⟨q, hq, rfl⟩
      rcases List.mem_cons.mp (hpA.subset hq) with rfl | hq
      · rw [hvm]; exact K.mul_mem hmK hmbK
      rcases List.mem_cons.mp hq with rfl | hq
      · rw [hvT]; exact K.one_mem
      · exact memC q hq
    have fibA := fun {z z' : Lift G E} => sat_fibre (s := s) (a := a) holA (z := z) (z' := z')
    have pAu : sheet u a ∈ Sat K (s.peel a).H (sheet 1 a) := Sat.of_reach (hLa'.1 _ hmA)
    -- the sheet over `b` lies in the saturation: go once round the `M`-cycle of `b`
    have pBuc : sheet (u * s.pc a) (s.pb a) ∈ Sat K (s.peel a).H (sheet 1 a) := by
      have hpow := pow_period_peel (isSwap ha) (peelM' ha) hMs u
      have hin : (liftPerm ((s.peel a).base .M) ((s.peel a).vol .M) ^
          Function.minimalPeriod (s.base .M) (s.pb a)) (sheet u a) ∈
            Sat K (s.peel a).H (sheet 1 a) :=
        sat_invariant _ ((s.peel a).H.pow_mem ((s.peel a).lift_mem .M) _) _ pAu
      rw [← hpow] at hin
      have hsm := liftPerm_pow_period_smul (p := s.base .M) (ν := s.vol .M)
        (sheet (u * s.pc a) (s.pb a))
      rw [sheet_snd] at hsm
      rw [hsm] at hin
      have hy : ymon (s.base .M) (s.vol .M) (sheet (u * s.pc a) (s.pb a)) = (s.val mb)⁻¹ := by
        show _ = ((ymon (s.base .M) (s.vol .M) (sheet (u * s.pc a) (s.pb a)))⁻¹)⁻¹
        rw [inv_inv]
      rw [hy] at hin
      have := Sat.smul hin hmbK
      rwa [smul_inv_smul] at this
    refine hol_le_peel ha K (Sat K (s.peel a).H (sheet 1 a))
      (Sat.of_reach (Reach.refl _ _)) sat_invariant ?_ ?_
    · intro z hz
      by_cases hza : z.2 = a
      · have hg := fibA pAu hz (by simp [hza])
        rw [eq_sheet z, hza, tl_sheet_a ha]
        have := Sat.smul pBuc hg
        rwa [smul_sheet, sheet_fst, show z.1 * u⁻¹ * (u * s.pc a) = z.1 * s.pc a by group] at this
      by_cases hzb : z.2 = s.pb a
      · have hg := fibA pBuc hz (by simp [hzb])
        rw [eq_sheet z, hzb, tl_sheet_b ha]
        have := Sat.smul pAu hg
        rwa [smul_sheet, sheet_fst, show z.1 * (u * s.pc a)⁻¹ * u = z.1 * (s.pc a)⁻¹ by group] at this
      · rw [tl_off ha z hza hzb]; exact hz
    · intro g hg
      simpa using fibA (Sat.of_reach (Reach.refl _ _)) hg rfl

end Sys

end VoltageGraph

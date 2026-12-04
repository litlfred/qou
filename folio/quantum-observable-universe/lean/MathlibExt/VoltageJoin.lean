import MathlibExt.VoltagePeelHit

/-!
# `QOU.RiemannSurface.VoltageMonodromy` — the step when two components join

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2e.

Peel at `a` (with `b = τ⁻¹ a`). If `a` and `b` lie in different components of the peeled system,
the original component of `a` is their union: the `T`-cycle of `b` absorbs the fixed dart `a`,
and the `M`-cycles of `a` and `b` merge. Good lists at `a` and at `b` for the peeled system give
a good list at `a` for the original one (`good_join`).

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.RiemannSurface.VoltageMonodromy

open Equiv QOU.RiemannSurface.VoltageLift QOU.RiemannSurface.CombinatorialMapQuotient
open QOU.MathlibExt.HypermapEuler (compRel compRel_of_mem rs rt rr)

theorem mul_rot {G : Type*} [Group G] {x y z : G} (h : x * (y * z) = 1) : y * (z * x) = 1 := by
  calc y * (z * x) = x⁻¹ * (x * (y * z)) * x := by group
    _ = 1 := by rw [h]; group

namespace Sys

variable {G E : Type*} [Group G] [Fintype E] [DecidableEq E] {s : Sys G E} {a : E}

theorem hitcomp (t : Sys G E) (j : Tag) (e : E) (q : Tag × Lift G E) (h : t.hit j e q = true) :
    t.comp q.2.2 e := by
  simp only [hit, decide_eq_true_eq] at h
  exact t.comp_of_sameCycle j h.2

/-- **Join step.** -/
theorem good_join (ha : s.τ a ≠ a) (hsep : ¬ (s.peel a).comp a (s.pb a))
    {La Lb : List (Tag × Lift G E)} (hLa : (s.peel a).Good a La)
    (hLb : (s.peel a).Good (s.pb a) Lb) : ∃ N, s.Good a N := by
  classical
  have hsep' : ∀ j, ¬ ((s.peel a).base j).SameCycle a (s.pb a) :=
    fun j h => hsep ((s.peel a).comp_of_sameCycle j h)
  -- side `a`: the `M`-entry at a sheet over `a`, and the `T`-entry over `a`
  obtain ⟨xM, hxM, hxMc⟩ := (s.peel a).exists_hit hLa .M (rr _ a)
  obtain ⟨La', u, hLa', hmA, -, -⟩ := (s.peel a).good_rebase_to hLa hxM hxMc
  obtain ⟨xT, hxT, hxTc⟩ := (s.peel a).exists_hit hLa' .T (rr _ a)
  have hxTa : xT.2 = a := sameCycle_peel_a_iff.mp hxTc
  have hvT : (s.peel a).val (.T, xT) = 1 := by
    rw [eq_sheet xT, hxTa, val_T]; exact ymon_peel_a _
  -- side `b`: the `M`-entry at a sheet over `b`
  obtain ⟨yM, hyM, hyMc⟩ := (s.peel a).exists_hit hLb .M (rr _ (s.pb a))
  obtain ⟨Lb', v, hLb', hmB, -, -⟩ := (s.peel a).good_rebase_to hLb hyM hyMc
  -- conjugate side `b` so its `M`-entry sits at `t (u, a)`
  obtain ⟨k, hk⟩ : ∃ k : G, k = u * s.pc a * v⁻¹ := ⟨_, rfl⟩
  have hkv : k * v = u * s.pc a := by rw [hk]; group
  set f : Tag × Lift G E → Tag × Lift G E := fun q => (q.1, k • q.2) with hf
  have hmB3 : (Tag.M, sheet (u * s.pc a) (s.pb a)) ∈ Lb'.map f :=
    List.mem_map.mpr ⟨_, hmB, by simp [hf, smul_sheet, hkv]⟩
  -- the splits
  obtain ⟨A₁, A₂, hA⟩ := List.append_of_mem hmA
  have hxT' : (Tag.T, xT) ∈ A₂ ++ A₁ := by
    rw [hA] at hxT
    simp only [List.mem_append, List.mem_cons] at hxT ⊢
    rcases hxT with h | h | h
    · exact Or.inr h
    · exact absurd h (by simp)
    · exact Or.inl h
  obtain ⟨C₁, C₂, hC⟩ := List.append_of_mem hxT'
  obtain ⟨B₁, B₂, hB⟩ := List.append_of_mem hmB3
  set m : Tag × Lift G E := (Tag.M, sheet u a) with hm_def
  set mb : Tag × Lift G E := (Tag.M, sheet (u * s.pc a) (s.pb a)) with hmb_def
  have hpA : La'.Perm (m :: (Tag.T, xT) :: (C₁ ++ C₂)) := by
    rw [hA]
    refine List.perm_middle.trans (List.Perm.cons _ ?_)
    exact List.perm_append_comm.trans (by rw [hC]; exact List.perm_middle)
  have hpB : (Lb'.map f).Perm (mb :: (B₂ ++ B₁)) := by
    rw [hB]
    exact List.perm_middle.trans (List.Perm.cons _ List.perm_append_comm)
  have hCmem : ∀ q ∈ C₁ ++ C₂, q ∈ La' := fun q hq =>
    hpA.symm.subset (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hq))
  have hBmem : ∀ q ∈ B₂ ++ B₁, ∃ q₀ ∈ Lb', q = f q₀ := fun q hq => by
    obtain ⟨q₀, hq₀, rfl⟩ := List.mem_map.mp (hpB.symm.subset (List.mem_cons_of_mem _ hq))
    exact ⟨q₀, hq₀, rfl⟩
  have hcA : ∀ p : Tag × Lift G E → Bool, List.countP p La' =
      List.countP p (C₁ ++ C₂) + (if p (Tag.T, xT) = true then 1 else 0) +
        (if p m = true then 1 else 0) := by
    intro p; rw [hpA.countP_eq, List.countP_cons, List.countP_cons]
  have hcB : ∀ p : Tag × Lift G E → Bool, List.countP p (Lb'.map f) =
      List.countP p (B₂ ++ B₁) + (if p mb = true then 1 else 0) := by
    intro p; rw [hpB.countP_eq, List.countP_cons]
  have hcBmap : ∀ i e, List.countP ((s.peel a).hit i e) (Lb'.map f) =
      List.countP ((s.peel a).hit i e) Lb' := by
    intro i e
    rw [List.countP_map]
    rfl
  have hCcomp : ∀ q ∈ C₁ ++ C₂, (s.peel a).comp a q.2.2 := fun q hq =>
    (s.peel a).comp_of_reach (hLa'.1 q (hCmem q hq))
  have hBcomp : ∀ q ∈ B₂ ++ B₁, (s.peel a).comp (s.pb a) q.2.2 := fun q hq => by
    obtain ⟨q₀, hq₀, rfl⟩ := hBmem q hq
    exact (s.peel a).comp_of_reach (hLb'.1 q₀ hq₀)
  -- the special entries hit only what they should
  have hmMa : (s.peel a).hit .M a m = true := by
    simp only [hit, decide_eq_true_eq, hm_def, true_and]; exact Perm.SameCycle.refl _ _
  have hmbMb : (s.peel a).hit .M (s.pb a) mb = true := by
    simp only [hit, decide_eq_true_eq, hmb_def, true_and]; exact Perm.SameCycle.refl _ _
  have hxTTa : (s.peel a).hit .T a (Tag.T, xT) = true := by
    simp only [hit, decide_eq_true_eq, true_and]; exact hxTc
  have tagM : ∀ (i : Tag) (e : E) (x : Lift G E), i ≠ .M → (s.peel a).hit i e (Tag.M, x) = false :=
    fun i e x hi => by simp only [hit, decide_eq_false_iff_not, not_and]; exact fun h => absurd h.symm hi
  have tagT : ∀ (i : Tag) (e : E) (x : Lift G E), i ≠ .T → (s.peel a).hit i e (Tag.T, x) = false :=
    fun i e x hi => by simp only [hit, decide_eq_false_iff_not, not_and]; exact fun h => absurd h.symm hi
  have hCTa : ∀ q ∈ C₁ ++ C₂, ¬ (s.peel a).hit .T a q = true := by
    have h1 := hLa'.2.1 .T a (rr _ a)
    rw [hcA, if_pos hxTTa, if_neg (by rw [tagM _ _ _ (by decide)]; simp)] at h1
    exact List.countP_eq_zero.mp (by omega)
  have hCMa : ∀ q ∈ C₁ ++ C₂, ¬ (s.peel a).hit .M a q = true := by
    have h1 := hLa'.2.1 .M a (rr _ a)
    rw [hcA, if_pos hmMa, if_neg (by rw [tagT _ _ _ (by decide)]; simp)] at h1
    exact List.countP_eq_zero.mp (by omega)
  have hBMb : ∀ q ∈ B₂ ++ B₁, ¬ (s.peel a).hit .M (s.pb a) q = true := by
    have h1 := hLb'.2.1 .M (s.pb a) (rr _ _)
    rw [← hcBmap, hcB, if_pos hmbMb] at h1
    exact List.countP_eq_zero.mp (by omega)
  have hBTb : List.countP ((s.peel a).hit .T (s.pb a)) (B₂ ++ B₁) = 1 := by
    have h1 := hLb'.2.1 .T (s.pb a) (rr _ _)
    rw [← hcBmap, hcB, if_neg (by rw [tagM _ _ _ (by decide)]; simp)] at h1
    omega
  -- values
  have hR : ∀ q ∈ (B₂ ++ B₁) ++ (C₁ ++ C₂), s.val q = (s.peel a).val q := by
    intro q hq
    rcases List.mem_append.mp hq with hq | hq
    · refine val_eq_peel ha q (fun _ h => hsep (rs (rt (hBcomp q hq) ((s.peel a).comp_of_sameCycle .T h))))
        (fun hq1 => ⟨fun h => hsep (rs (rt (hBcomp q hq) ((s.peel a).comp_of_sameCycle .M h))),
          fun h => hBMb q hq (by simp only [hit, decide_eq_true_eq]; exact ⟨hq1, h⟩)⟩)
    · refine val_eq_peel ha q (fun hq1 h => hCTa q hq (by simp only [hit, decide_eq_true_eq]; exact ⟨hq1, h⟩))
        (fun hq1 => ⟨fun h => hCMa q hq (by simp only [hit, decide_eq_true_eq]; exact ⟨hq1, h⟩),
          fun h => hsep (rt (hCcomp q hq) ((s.peel a).comp_of_sameCycle .M h))⟩)
  have hvm : s.val m = (s.peel a).val m * (s.peel a).val mb := by
    show (ymon (s.base .M) (s.vol .M) (sheet u a))⁻¹ = _
    rw [ymon_peel (isSwap ha) (peelM' ha) (hsep' .M) u, mul_inv_rev]
    rfl
  -- products
  have eA : (s.peel a).val m * ((C₁ ++ C₂).map (s.peel a).val).prod = 1 := by
    have e2 := hLa'.2.2.1
    rw [hA] at e2
    simp only [List.map_append, List.map_cons, List.prod_append, List.prod_cons] at e2
    have e3 := mul_rot e2
    have e1 : ((A₂ ++ A₁).map (s.peel a).val).prod = ((C₁ ++ C₂).map (s.peel a).val).prod := by
      rw [hC]; simp [List.map_append, List.prod_append, hvT]
    rw [← e1, List.map_append, List.prod_append]
    exact e3
  have hprodB : ((Lb'.map f).map (s.peel a).val).prod = 1 := by
    have : ((s.peel a).val ∘ f) = (MulAut.conj k) ∘ (s.peel a).val := by
      funext q
      simp only [Function.comp, MulAut.conj_apply, hf]
      exact (s.peel a).val_smul k q
    rw [List.map_map, this, ← List.map_map, ← map_list_prod, hLb'.2.2.1, map_one]
  have eB : (s.peel a).val mb * ((B₂ ++ B₁).map (s.peel a).val).prod = 1 := by
    have e2 := hprodB
    rw [hB] at e2
    simp only [List.map_append, List.map_cons, List.prod_append, List.prod_cons] at e2
    rw [List.map_append, List.prod_append]
    exact mul_rot e2
  -- reachability of the base of side `b`
  have r1 : Reach s.H (sheet 1 a) (sheet u a) := reach_peel ha (hLa'.1 _ hmA)
  have r2 : Reach s.H (sheet u a) (sheet (u * s.pc a) (s.pb a)) :=
    ⟨(s.lift .T)⁻¹, s.H.inv_mem (s.lift_mem .T), Tinv_sheet_a ha u⟩
  have r3 : Reach (s.peel a).H (sheet k (s.pb a)) (sheet (u * s.pc a) (s.pb a)) := by
    have := (hLb'.1 _ hmB).smul (s.peel a).H_le k
    rwa [smul_sheet, smul_sheet, mul_one, hkv] at this
  have hkb : Reach s.H (sheet 1 a) (sheet k (s.pb a)) := r1.trans (r2.trans (reach_peel ha r3).symm)
  refine ⟨m :: ((B₂ ++ B₁) ++ (C₁ ++ C₂)), ?_, ?_, ?_, ?_⟩
  · -- reachability
    intro q hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact r1
    rcases List.mem_append.mp hq with hq | hq
    · obtain ⟨q₀, hq₀, rfl⟩ := hBmem q hq
      have := (hLb'.1 q₀ hq₀).smul (s.peel a).H_le k
      rw [smul_sheet, mul_one] at this
      exact hkb.trans (reach_peel ha this)
    · exact reach_peel ha (hLa'.1 q (hCmem q hq))
  · -- coverage
    intro j e he
    have he' : (s.peel a).comp a e ∨ (s.peel a).comp (s.pb a) e := by
      rcases (comp_iff a e).mp he with h | ⟨-, h⟩
      · exact Or.inl h
      · rcases h with h | h
        · exact Or.inl (rs h)
        · exact Or.inr (rs h)
    have hcN : ∀ p : Tag × Lift G E → Bool, List.countP p (m :: ((B₂ ++ B₁) ++ (C₁ ++ C₂))) =
        List.countP p (B₂ ++ B₁) + List.countP p (C₁ ++ C₂) + (if p m = true then 1 else 0) := by
      intro p; rw [List.countP_cons, List.countP_append]
    have hfar : (s.peel a).hit j e m = false → (s.peel a).hit j e (Tag.T, xT) = false →
        (s.peel a).hit j e mb = false →
        List.countP ((s.peel a).hit j e) (m :: ((B₂ ++ B₁) ++ (C₁ ++ C₂))) = 1 := by
      intro h1 h2 h3
      rw [hcN, h1]
      rcases he' with hae | hbe
      · have hB0 : List.countP ((s.peel a).hit j e) (B₂ ++ B₁) = 0 := List.countP_eq_zero.mpr
          (fun q hq hh => hsep (rt hae (rs (rt (hBcomp q hq) (hitcomp _ j e q hh)))))
        have hA1 := hLa'.2.1 j e hae
        rw [hcA, h1, h2] at hA1
        simp only [Bool.false_eq_true, if_false, add_zero] at hA1
        rw [hB0, hA1]; rfl
      · have hC0 : List.countP ((s.peel a).hit j e) (C₁ ++ C₂) = 0 := List.countP_eq_zero.mpr
          (fun q hq hh => hsep (rt (rt (hCcomp q hq) (hitcomp _ j e q hh)) (rs hbe)))
        have hB1 := hLb'.2.1 j e hbe
        rw [← hcBmap, hcB, h3] at hB1
        simp only [Bool.false_eq_true, if_false, add_zero] at hB1
        rw [hC0, hB1]; rfl
    by_cases hjP : j = .P
    · subst hjP
      exact hfar (tagM _ _ _ (by decide)) (tagT _ _ _ (by decide)) (tagM _ _ _ (by decide))
    by_cases hm : ((s.peel a).base j).SameCycle e a ∨ ((s.peel a).base j).SameCycle e (s.pb a)
    · -- the merged cycle
      rw [List.countP_congr (p := s.hit j e)
        (q := fun q => (s.peel a).hit j a q || (s.peel a).hit j (s.pb a) q)
        (fun q _ => by rw [Bool.or_eq_true]; exact hit_merge ha hjP (hsep' j) hm q), hcN]
      have hC0 : List.countP (fun q => (s.peel a).hit j a q || (s.peel a).hit j (s.pb a) q)
          (C₁ ++ C₂) = 0 := by
        refine List.countP_eq_zero.mpr (fun q hq hh => ?_)
        rw [Bool.or_eq_true] at hh
        rcases hh with hh | hh
        · cases j
          · exact hjP rfl
          · exact hCTa q hq hh
          · exact hCMa q hq hh
        · exact hsep (rt (hCcomp q hq) (hitcomp _ j _ q hh))
      have hBeq : List.countP (fun q => (s.peel a).hit j a q || (s.peel a).hit j (s.pb a) q)
          (B₂ ++ B₁) = List.countP ((s.peel a).hit j (s.pb a)) (B₂ ++ B₁) := by
        refine List.countP_congr (fun q hq => ?_)
        rw [Bool.or_eq_true]
        refine ⟨fun hh => hh.resolve_left (fun h' => hsep (rs (rt (hBcomp q hq)
          (hitcomp _ j _ q h')))), Or.inr⟩
      rw [hC0, hBeq]
      cases j
      · exact absurd rfl hjP
      · rw [hBTb, tagM _ _ _ (by decide), tagM _ _ _ (by decide)]; rfl
      · rw [List.countP_eq_zero.mpr hBMb, hmMa]; rfl
    · -- a cycle away from `a` and `b`
      have hfe : s.hit j e = (s.peel a).hit j e := funext (hit_far ha hjP (hsep' j) hm)
      rw [hfe]
      refine hfar ?_ ?_ ?_
      · by_cases hjM : j = .M
        · subst hjM
          simp only [hit, decide_eq_false_iff_not, not_and]
          exact fun _ h => hm (Or.inl h.symm)
        · exact tagM _ _ _ hjM
      · by_cases hjT : j = .T
        · subst hjT
          simp only [hit, decide_eq_false_iff_not, not_and]
          intro _ h
          rw [hxTa] at h
          exact hm (Or.inl h.symm)
        · exact tagT _ _ _ hjT
      · by_cases hjM : j = .M
        · subst hjM
          simp only [hit, decide_eq_false_iff_not, not_and]
          exact fun _ h => hm (Or.inr h.symm)
        · exact tagM _ _ _ hjM
  · -- product one
    rw [List.map_cons, List.prod_cons, hvm, List.map_congr_left hR, List.map_append,
      List.prod_append]
    calc (s.peel a).val m * (s.peel a).val mb *
          (((B₂ ++ B₁).map (s.peel a).val).prod * ((C₁ ++ C₂).map (s.peel a).val).prod)
        = (s.peel a).val m * ((s.peel a).val mb * ((B₂ ++ B₁).map (s.peel a).val).prod) *
          ((C₁ ++ C₂).map (s.peel a).val).prod := by group
      _ = 1 := by rw [eB, mul_one, eA]
  · -- holonomy
    set K := Subgroup.closure {g | ∃ q ∈ m :: ((B₂ ++ B₁) ++ (C₁ ++ C₂)), s.val q = g} with hK
    have memR : ∀ q ∈ (B₂ ++ B₁) ++ (C₁ ++ C₂), (s.peel a).val q ∈ K := fun q hq => by
      rw [← hR q hq]
      exact Subgroup.subset_closure ⟨q, List.mem_cons_of_mem _ hq, rfl⟩
    have prodK : ∀ l : List (Tag × Lift G E), (∀ q ∈ l, q ∈ (B₂ ++ B₁) ++ (C₁ ++ C₂)) →
        (l.map (s.peel a).val).prod ∈ K := fun l hl =>
      K.list_prod_mem (fun g hg => by
        obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hg
        exact memR q (hl q hq))
    have hmAK : (s.peel a).val m ∈ K := by
      rw [eq_inv_of_mul_eq_one_left eA]
      exact K.inv_mem (prodK _ (fun q hq => List.mem_append_right _ hq))
    have hmBK : (s.peel a).val mb ∈ K := by
      rw [eq_inv_of_mul_eq_one_left eB]
      exact K.inv_mem (prodK _ (fun q hq => List.mem_append_left _ hq))
    have holA : hol (s.peel a).H (s.peel a).H_le a ≤ K := by
      refine hLa'.2.2.2.trans ((Subgroup.closure_le _).mpr ?_)
      rintro g ⟨q, hq, rfl⟩
      rcases List.mem_cons.mp (hpA.subset hq) with rfl | hq
      · exact hmAK
      rcases List.mem_cons.mp hq with rfl | hq
      · rw [hvT]; exact K.one_mem
      · exact memR q (List.mem_append_right _ hq)
    have holB : ∀ h ∈ hol (s.peel a).H (s.peel a).H_le (s.pb a), k * h * k⁻¹ ∈ K := by
      have hle : Subgroup.closure {g | ∃ q ∈ Lb', (s.peel a).val q = g} ≤
          K.comap (MulAut.conj k).toMonoidHom := by
        refine (Subgroup.closure_le _).mpr ?_
        rintro g ⟨q, hq, rfl⟩
        show (MulAut.conj k) ((s.peel a).val q) ∈ K
        rw [MulAut.conj_apply, ← (s.peel a).val_smul k q]
        have hfq : f q ∈ Lb'.map f := List.mem_map_of_mem hq
        rcases List.mem_cons.mp (hpB.subset hfq) with h | h
        · rw [show (q.1, k • q.2) = mb from h]; exact hmBK
        · exact memR _ (List.mem_append_left _ h)
      intro h hh
      have := hle (hLb'.2.2.2 hh)
      simpa [MulAut.conj_apply] using this
    have fibA := fun {z z' : Lift G E} => sat_fibre (s := s) (a := a) holA (z := z) (z' := z')
    have fibB : ∀ {z z' : Lift G E}, z ∈ Sat K (s.peel a).H (sheet k (s.pb a)) →
        z' ∈ Sat K (s.peel a).H (sheet k (s.pb a)) → z.2 = z'.2 → z'.1 * z.1⁻¹ ∈ K :=
      fun hz hz' he => Sat.fibre (fibre_of_hol (s.peel a).H_le holB) hz hz' he
    have pAu : sheet u a ∈ Sat K (s.peel a).H (sheet 1 a) := Sat.of_reach (hLa'.1 _ hmA)
    have pBuc : sheet (u * s.pc a) (s.pb a) ∈ Sat K (s.peel a).H (sheet k (s.pb a)) :=
      Sat.of_reach r3
    refine hol_le_peel ha K (Sat K (s.peel a).H (sheet 1 a) ∪ Sat K (s.peel a).H (sheet k (s.pb a)))
      (Or.inl (Sat.of_reach (Reach.refl _ _))) ?_ ?_ ?_
    · rintro γ hγ z (hz | hz)
      · exact Or.inl (sat_invariant γ hγ z hz)
      · exact Or.inr (sat_invariant γ hγ z hz)
    · intro z hz
      by_cases hza : z.2 = a
      · have hzA : z ∈ Sat K (s.peel a).H (sheet 1 a) := by
          refine hz.resolve_right (fun h => hsep (rs ?_))
          have := comp_of_sat h
          rwa [hza] at this
        have hg := fibA pAu hzA (by simp [hza])
        rw [eq_sheet z, hza, tl_sheet_a ha]
        right
        have := Sat.smul pBuc hg
        rwa [smul_sheet, sheet_fst, show z.1 * u⁻¹ * (u * s.pc a) = z.1 * s.pc a by group] at this
      by_cases hzb : z.2 = s.pb a
      · have hzB : z ∈ Sat K (s.peel a).H (sheet k (s.pb a)) := by
          refine hz.resolve_left (fun h => hsep ?_)
          have := comp_of_sat h
          rwa [hzb] at this
        have hg := fibB pBuc hzB (by simp [hzb])
        rw [eq_sheet z, hzb, tl_sheet_b ha]
        left
        have := Sat.smul pAu hg
        rwa [smul_sheet, sheet_fst, show z.1 * (u * s.pc a)⁻¹ * u = z.1 * (s.pc a)⁻¹ by group] at this
      · rw [tl_off ha z hza hzb]; exact hz
    · intro g hg
      rcases hg with h | h
      · simpa using fibA (Sat.of_reach (Reach.refl _ _)) h rfl
      · exact absurd (rs (comp_of_sat h)) hsep

end Sys

end QOU.RiemannSurface.VoltageMonodromy

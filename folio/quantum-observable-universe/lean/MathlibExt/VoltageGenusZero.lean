import MathlibExt.VoltageGenus

/-!
# `QOU.RiemannSurface.VoltageMonodromy` — the genus-0 product-one theorem

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2e.

* `good_base`: if `τ = 1`, the component of `e₀` is one `σ`-cycle, and the entries
  `T` at `P^i (1, e₀)` (`i <` the period), `P` at `(1, e₀)` and `M` at `(1, e₀)` form a good list:
  going once round the `M`-cycle telescopes (`ymon_M = (∏ T-values) · ymon_P`).
* `good_of_G0`: every genus-0 system has a good list at every dart. Induction on
  `|E| − #cycles(τ)`, peeling at a dart `τ` moves; the far, join and split steps cover all cases
  (`peel_G0` rules out the rest).

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.RiemannSurface.VoltageMonodromy

open Equiv QOU.RiemannSurface.VoltageLift QOU.RiemannSurface.CombinatorialMapQuotient
open QOU.MathlibExt.HypermapEuler (compRel compRel_of_mem rs rt rr numCycles numComp)

theorem countP_eq_one_of_unique {β : Type*} {p : β → Bool} {l : List β} (hl : l.Nodup) {i : β}
    (hi : i ∈ l) (hpi : p i = true) (hu : ∀ j ∈ l, p j = true → j = i) : l.countP p = 1 := by
  induction l with
  | nil => exact absurd hi List.not_mem_nil
  | cons x l ih =>
    rw [List.countP_cons]
    rcases List.nodup_cons.mp hl with ⟨hx, hl'⟩
    by_cases hxi : x = i
    · subst hxi
      rw [if_pos hpi, List.countP_eq_zero.mpr (fun j hj hpj => hx (hu j (List.mem_cons_of_mem _ hj) hpj ▸ hj))]
    · have hpx : ¬ p x = true := fun h => hxi (hu x (List.mem_cons_self ..) h)
      rw [if_neg hpx, ih hl' ((List.mem_cons.mp hi).resolve_left (Ne.symm hxi))
        (fun j hj => hu j (List.mem_cons_of_mem _ hj))]

namespace Sys

variable {G E : Type*} [Group G] [Fintype E] [DecidableEq E] {s : Sys G E}

theorem lift_smul (j : Tag) (g : G) (x : Lift G E) : s.lift j (g • x) = g • s.lift j x :=
  s.H_le (s.lift_mem j) g x

/-- **Base case**: `τ = 1`. -/
theorem good_base (hτ : s.τ = 1) (e₀ : E) : ∃ L, s.Good e₀ L := by
  classical
  set x₀ : Lift G E := sheet 1 e₀ with hx₀
  set P := s.lift .P with hP
  set n := Function.minimalPeriod s.σ e₀ with hn
  have npos : 0 < n := minimalPeriod_pos' s.σ e₀
  set t : ℕ → G := fun i => s.val (.T, (P ^ i) x₀) with ht
  set m : G := s.val (.P, x₀) with hm
  have hPsnd : ∀ i, ((P ^ i) x₀).2 = (s.σ ^ i) e₀ := fun i => by
    rw [hP]; show ((liftPerm s.σ s.ν₀ ^ i) x₀).2 = _
    rw [liftPerm_pow_apply]; rfl
  -- `T` acts on each sheet by its value
  have hTy : ∀ y : Lift G E, s.lift .T y = s.val (.T, y) • y := by
    intro y
    have hper : Function.minimalPeriod s.τ y.2 = 1 := by
      rw [hτ, Perm.coe_one, Function.minimalPeriod_id]
    have := liftPerm_pow_period_smul (p := s.τ) (ν := s.ν₁) y
    rw [hper, pow_one] at this
    exact this
  have hTinv : ∀ y : Lift G E, (s.lift .T)⁻¹ y = (s.val (.T, y))⁻¹ • y := by
    intro y
    rw [Perm.inv_eq_iff_eq, lift_smul, hTy, smul_smul, inv_mul_cancel, one_smul]
  have hPn : (P ^ n) x₀ = m • x₀ := liftPerm_pow_period_smul (p := s.σ) (ν := s.ν₀) x₀
  have hPpow : ∀ (i : ℕ) (g : G), P ((g • (P ^ i) x₀)) = g • (P ^ (i + 1)) x₀ := by
    intro i g
    rw [hP, lift_smul, ← hP, pow_succ', Perm.mul_apply]
  -- the `M`-walk telescopes
  set prodT : ℕ → G := fun k => ((List.range k).map t).prod with hprodT
  have hMpow : ∀ k, (s.lift .M ^ k) x₀ = prodT k • (P ^ k) x₀ := by
    intro k
    induction k with
    | zero => simp [hprodT]
    | succ k ih =>
      rw [pow_succ', Perm.mul_apply, ih, lift_smul, s.lift_M, Perm.mul_apply, hTy, ← hP,
        lift_smul, smul_smul, ← Perm.mul_apply, ← pow_succ']
      simp only [hprodT, List.range_succ, List.map_append, List.prod_append, List.map_cons,
        List.map_nil, List.prod_cons, List.prod_nil, mul_one, ht]
      rfl
  have hMn : s.val (.M, x₀) = (prodT n * m)⁻¹ := by
    have h1 := liftPerm_pow_period_smul (p := s.σ * s.τ) (ν := s.vol .M) x₀
    have hper : Function.minimalPeriod (s.σ * s.τ) x₀.2 = n := by rw [hτ, mul_one]; rfl
    rw [hper] at h1
    have h2 := hMpow n
    rw [hPn, smul_smul] at h2
    have h3 : s.lift .M = liftPerm (s.σ * s.τ) (s.vol .M) := rfl
    rw [← h3, h2] at h1
    have h4 := congrArg Prod.fst h1
    simp only [smul_fst, hx₀, sheet_fst, mul_one] at h4
    show (ymon (s.σ * s.τ) (s.vol .M) x₀)⁻¹ = _
    rw [← h4]
  -- the list
  set LT := (List.range n).map (fun i => (Tag.T, (P ^ i) x₀)) with hLT
  refine ⟨LT ++ [(Tag.P, x₀), (Tag.M, x₀)], ?_, ?_, ?_, ?_⟩
  · -- reachability
    intro q hq
    rcases List.mem_append.mp hq with hq | hq
    · obtain ⟨i, -, rfl⟩ := List.mem_map.mp hq
      exact ⟨P ^ i, s.H.pow_mem (s.lift_mem .P) i, rfl⟩
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
      rcases hq with rfl | rfl <;> exact Reach.refl _ _
  · -- coverage
    intro j e he
    have he' : s.σ.SameCycle e₀ e := by
      have h1 : compRel s.σ 1 e₀ e := by rw [← hτ]; exact he
      have hs : s.σ ∈ QOU.MathlibExt.HypermapEuler.stab
          (Quotient.mk (Perm.SameCycle.setoid s.σ)) := fun u =>
        (Quotient.sound ((Perm.sameCycle_apply_right).mpr (Perm.SameCycle.refl _ u))).symm
      exact Quotient.exact (QOU.MathlibExt.HypermapEuler.compRel_of_stab hs (one_mem _) h1)
    rw [List.countP_append]
    cases j with
    | P =>
      have h0 : LT.countP (s.hit .P e) = 0 := by
        refine List.countP_eq_zero.mpr (fun q hq => ?_)
        obtain ⟨i, -, rfl⟩ := List.mem_map.mp hq
        simp [hit]
      rw [h0, List.countP_cons, List.countP_cons, List.countP_nil]
      have h1 : s.hit .P e (Tag.P, x₀) = true := by
        simp only [hit, decide_eq_true_eq, true_and]; exact he'
      have h2 : s.hit .P e (Tag.M, x₀) = false := by
        simp only [hit, decide_eq_false_iff_not, not_and]; exact fun h => absurd h (by decide)
      rw [h1, h2]; rfl
    | M =>
      have h0 : LT.countP (s.hit .M e) = 0 := by
        refine List.countP_eq_zero.mpr (fun q hq => ?_)
        obtain ⟨i, -, rfl⟩ := List.mem_map.mp hq
        simp [hit]
      rw [h0]
      have : (s.base .M).SameCycle x₀.2 e := by
        show (s.σ * s.τ).SameCycle e₀ e
        rw [hτ, mul_one]; exact he'
      simp [hit, this]
    | T =>
      have h0 : [(Tag.P, x₀), (Tag.M, x₀)].countP (s.hit .T e) = 0 := by simp [hit]
      rw [h0, add_zero, hLT, List.countP_map]
      obtain ⟨k, hk⟩ := he'.exists_nat_pow_eq
      have hit_iff : ∀ i, ((s.hit .T e) ∘ fun i => (Tag.T, (P ^ i) x₀)) i = true ↔
          (s.σ ^ i) e₀ = e := by
        intro i
        simp only [Function.comp, hit, decide_eq_true_eq, true_and, base, hPsnd]
        rw [hτ, Perm.sameCycle_one]
      have hinj : ∀ i < n, ∀ j < n, (s.σ ^ i) e₀ = (s.σ ^ j) e₀ → i = j := by
        intro i hi j hj h
        rw [pow_apply_eq_iterate, pow_apply_eq_iterate] at h
        exact Function.iterate_injOn_Iio_minimalPeriod hi hj h
      refine countP_eq_one_of_unique List.nodup_range (i := k % n)
        (List.mem_range.mpr (Nat.mod_lt _ npos)) ?_ ?_
      · rw [hit_iff, pow_apply_eq_iterate, Function.iterate_mod_minimalPeriod_eq,
          ← pow_apply_eq_iterate, hk]
      · intro j hj hpj
        rw [hit_iff] at hpj
        refine hinj j (List.mem_range.mp hj) _ (Nat.mod_lt _ npos) ?_
        rw [hpj, pow_apply_eq_iterate, Function.iterate_mod_minimalPeriod_eq,
          ← pow_apply_eq_iterate, hk]
  · -- product one
    rw [List.map_append, List.prod_append]
    have : (LT.map s.val).prod = prodT n := by
      rw [hLT, List.map_map]; rfl
    rw [this]
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, hMn]
    rw [← hm]; group
  · -- holonomy
    set K := Subgroup.closure {g | ∃ q ∈ LT ++ [(Tag.P, x₀), (Tag.M, x₀)], s.val q = g} with hK
    have tK : ∀ i < n, t i ∈ K := fun i hi => Subgroup.subset_closure
      ⟨(Tag.T, (P ^ i) x₀), List.mem_append_left _ (List.mem_map.mpr ⟨i, List.mem_range.mpr hi, rfl⟩), rfl⟩
    have mK : m ∈ K := Subgroup.subset_closure
      ⟨(Tag.P, x₀), List.mem_append_right _ (by simp), rfl⟩
    set Ω : Set (Lift G E) := {z | ∃ k ∈ K, ∃ i < n, z = k • (P ^ i) x₀} with hΩ
    refine hol_le_of_invariant s.H_le (S := {s.lift .P, s.lift .T}) le_rfl Ω K
      ⟨1, K.one_mem, 0, npos, by rw [pow_zero, one_smul]; rfl⟩ ?_ ?_
    · rintro γ (rfl | rfl) z ⟨k, hk, i, hi, rfl⟩
      · refine ⟨?_, ?_⟩
        · rw [← hP, hPpow]
          by_cases hi1 : i + 1 < n
          · exact ⟨k, hk, i + 1, hi1, rfl⟩
          · have : i + 1 = n := by omega
            rw [this, hPn, smul_smul]
            exact ⟨k * m, K.mul_mem hk mK, 0, npos, by simp⟩
        · rw [← hP]
          rcases Nat.eq_zero_or_pos i with rfl | hipos
          · refine ⟨k * m⁻¹, K.mul_mem hk (K.inv_mem mK), n - 1, by omega, ?_⟩
            rw [Perm.inv_eq_iff_eq, hPpow, Nat.sub_add_cancel npos, hPn, smul_smul,
              inv_mul_cancel_right, pow_zero]; rfl
          · refine ⟨k, hk, i - 1, by omega, ?_⟩
            rw [Perm.inv_eq_iff_eq, hPpow, Nat.sub_add_cancel hipos]
      · refine ⟨?_, ?_⟩
        · rw [lift_smul, hTy, smul_smul]
          exact ⟨k * t i, K.mul_mem hk (tK i hi), i, hi, rfl⟩
        · refine ⟨k * (t i)⁻¹, K.mul_mem hk (K.inv_mem (tK i hi)), i, hi, ?_⟩
          rw [Perm.inv_eq_iff_eq, lift_smul, hTy, smul_smul,
            show k * (t i)⁻¹ * s.val (Tag.T, (P ^ i) x₀) = k from inv_mul_cancel_right k (t i)]
    · rintro g ⟨k, hk, i, hi, hz⟩
      have h2 := congrArg Prod.snd hz
      simp only [sheet_snd, smul_snd, hPsnd] at h2
      have hi0 : i = 0 := by
        have := Function.iterate_injOn_Iio_minimalPeriod (f := s.σ) (x := e₀)
          (show i ∈ Set.Iio n from hi) (show 0 ∈ Set.Iio n from npos)
          (by show (⇑s.σ)^[i] e₀ = (⇑s.σ)^[0] e₀; rw [← pow_apply_eq_iterate]; simpa using h2.symm)
        exact this
      subst hi0
      have h1 := congrArg Prod.fst hz
      simp only [sheet_fst, smul_fst, pow_zero, Perm.one_apply, hx₀, mul_one] at h1
      rw [h1]; exact hk

/-- **Genus-0 induction.** Every genus-0 system has a good list at every dart. -/
theorem good_of_G0 (s : Sys G E) (hs : s.G0) (e₀ : E) : ∃ L, s.Good e₀ L := by
  classical
  suffices H : ∀ k, ∀ s : Sys G E, Nat.card E - numCycles s.τ = k → s.G0 →
      ∀ e₀, ∃ L, s.Good e₀ L from H _ s rfl hs e₀
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro s hk hs e₀
  by_cases hτ : s.τ = 1
  · exact good_base hτ e₀
  obtain ⟨a, ha⟩ : ∃ a, s.τ a ≠ a := by
    by_contra hc
    push_neg at hc
    exact hτ (Perm.ext hc)
  have IH : ∀ e, ∃ L, (s.peel a).Good e L :=
    ih _ (hk ▸ measure_peel ha) (s.peel a) rfl (peel_G0 ha hs).1
  by_cases hfar : s.comp e₀ a
  · have hgood : ∃ N, s.Good a N := by
      obtain ⟨La, hLa⟩ := IH a
      by_cases hc : (s.peel a).comp a (s.pb a)
      · exact good_split ha ((peel_G0 ha hs).2 hc) hLa
      · obtain ⟨Lb, hLb⟩ := IH (s.pb a)
        exact good_join ha hc hLa hLb
    obtain ⟨N, hN⟩ := hgood
    exact s.good_of_compRel hN (rs hfar)
  · obtain ⟨L, hL⟩ := IH e₀
    exact ⟨L, good_far ha hfar hL⟩

/-- **The genus-0 product-one theorem.** On a genus-0 hypermap with voltages, there is one entry
per `σ`-, `τ`- and `σ τ`-cycle of the component of `e₀`, each value a local monodromy at a sheet
reachable from `(1, e₀)`, the values multiply to `1` in some order, and they generate the
holonomy group at `e₀`. -/
theorem genus0_product_one (s : Sys G E) (hs : s.G0) (e₀ : E) :
    ∃ L : List (Tag × Lift G E),
      (∀ q ∈ L, Reach s.H (sheet 1 e₀) q.2) ∧
      (∀ j e, s.comp e₀ e → L.countP (s.hit j e) = 1) ∧
      (L.map s.val).prod = 1 ∧
      hol s.H s.H_le e₀ = Subgroup.closure {g | ∃ q ∈ L, s.val q = g} := by
  obtain ⟨L, hL⟩ := s.good_of_G0 hs e₀
  exact ⟨L, hL.1, hL.2.1, hL.2.2.1, s.hol_eq_closure hL⟩

end Sys

end QOU.RiemannSurface.VoltageMonodromy

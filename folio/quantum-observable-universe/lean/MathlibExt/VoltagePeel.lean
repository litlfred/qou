import MathlibExt.VoltageMerge
import MathlibExt.HypermapEuler

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `VoltageGraph` — one peel step of a voltage lift

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2d.

The reduction behind the genus-0 product-one relation follows the induction that proves the
Euler relation (`Hypermap.euler`): it removes one transposition from `τ` at a time,
`τ = τ₁ · swap a b` with `b = τ⁻¹ a`. On the lifted darts this is `T = T₁ · t` with `t` the lift of
`swap a b` carrying the voltage `c` from `a` to `b`. This file collects what one such step does.

## What is proved (sorry-free)

* `sameCycle_mul_swap_iff`: the cycles of `p · swap a b`, when `a, b` lie in different `p`-cycles,
  are those of `p` with the two cycles of `a` and `b` joined.
* `compRel_mul_swap_iff`: the same for the components of `⟨σ, τ₁ · swap a b⟩` when `τ₁ a = a`.
* For a lift `X = X₁ · t` (`Peel`): the based monodromy of a merged cycle (`ymon_peel`), of an
  untouched cycle (`ymon_peel_far`), and the cycle-walk identity `pow_period_peel` that closes the
  loop created by `t`.
* `hol_le_of_invariant`: a holonomy bound from an invariant set of lifted darts, and the
  saturated sets `Sat` it is applied to.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace VoltageGraph

open Equiv VoltageLift CombinatorialMapQuotient
open Hypermap (key key_of_rel key_of_not_rel key_eq_mk_of_rel key_swap_mul
  stab eq_of_sameCycle compRel compRel_of_stab compRel_of_mem rs rt rr
  sameCycle_swap_mul_of_not)

/-! ## 1. Joining two classes -/

section Join

variable {α : Type*} [DecidableEq α]

/-- `key` is constant on `r`-classes. -/
theorem key_congr {r : Setoid α} {a b z z' : α} (h : r z z') : key r a b z = key r a b z' := by
  by_cases hz : r z b
  · rw [key_of_rel hz, key_of_rel (rt (rs h) hz)]
  · have hz' : ¬ r z' b := fun h' => hz (rt h h')
    rw [key_of_not_rel hz, key_of_not_rel hz']
    exact Quotient.sound h

/-- If `r ≤ r'`, `r' a b` and `r'` only joins the classes of `a` and `b`, then `r'` is `r` with
those two classes joined. -/
theorem rel_iff_of_key {r r' : Setoid α} {a b : α} (hle : ∀ z w, r z w → r' z w)
    (hab : r' a b) (hkey : ∀ z w, r' z w → key r a b z = key r a b w) (z w : α) :
    r' z w ↔ r z w ∨ ((r z a ∨ r z b) ∧ (r w a ∨ r w b)) := by
  constructor
  · intro h
    have hk := hkey z w h
    by_cases hz : r z b
    · by_cases hw : r w b
      · exact Or.inr ⟨Or.inr hz, Or.inr hw⟩
      · rw [key_of_rel hz, key_of_not_rel hw] at hk
        exact Or.inr ⟨Or.inr hz, Or.inl (rs (Quotient.exact hk))⟩
    · by_cases hw : r w b
      · rw [key_of_not_rel hz, key_of_rel hw] at hk
        exact Or.inr ⟨Or.inl (Quotient.exact hk), Or.inr hw⟩
      · rw [key_of_not_rel hz, key_of_not_rel hw] at hk
        exact Or.inl (Quotient.exact hk)
  · rintro (h | ⟨hz, hw⟩)
    · exact hle z w h
    · have hz' : r' z a := by
        rcases hz with hz | hz
        · exact hle _ _ hz
        · exact rt (hle _ _ hz) (rs hab)
      have hw' : r' w a := by
        rcases hw with hw | hw
        · exact hle _ _ hw
        · exact rt (hle _ _ hw) (rs hab)
      exact rt hz' (rs hw')

variable [Fintype α]

/-- **Cycles after a merge.** -/
theorem sameCycle_mul_swap_iff {p : Perm α} {a b : α} (h : ¬ p.SameCycle a b) (z w : α) :
    (p * swap a b).SameCycle z w ↔ p.SameCycle z w ∨
      ((p.SameCycle z a ∨ p.SameCycle z b) ∧ (p.SameCycle w a ∨ p.SameCycle w b)) := by
  have hq : p * swap a b = swap (p a) (p b) * p := mul_swap_eq_swap_mul p a b
  have h' : ¬ p.SameCycle (p a) (p b) := by
    rwa [Perm.sameCycle_apply_left, Perm.sameCycle_apply_right]
  have hab' : (swap (p a) (p b) * p).SameCycle (p a) (p b) := sameCycle_swap_mul_of_not h'
  set r := Perm.SameCycle.setoid p
  set r' := Perm.SameCycle.setoid (swap (p a) (p b) * p)
  have hstab : p ∈ stab (Quotient.mk r') := by
    intro u
    have := key_swap_mul (r := r') (a := p a) (b := p b) (swap (p a) (p b) * p)
      (fun u => (Perm.sameCycle_apply_right).mpr (Perm.SameCycle.refl _ u)) u
    rw [swap_mul_self_mul, key_eq_mk_of_rel hab', key_eq_mk_of_rel hab'] at this
    exact this
  have hle : ∀ z w, r z w → r' z w := fun z w hzw => Quotient.exact (eq_of_sameCycle hstab hzw)
  have hkst : swap (p a) (p b) * p ∈ stab (key r (p a) (p b)) :=
    fun u => key_swap_mul (r := r) p
      (fun u => (Perm.sameCycle_apply_right).mpr (Perm.SameCycle.refl _ u)) u
  have := rel_iff_of_key (r := r) (r' := r') hle hab' (fun z w hzw => eq_of_sameCycle hkst hzw) z w
  rw [hq]
  change r' z w ↔ _
  rw [this]
  change p.SameCycle z w ∨ ((p.SameCycle z (p a) ∨ p.SameCycle z (p b)) ∧
    (p.SameCycle w (p a) ∨ p.SameCycle w (p b))) ↔ _
  simp only [Perm.sameCycle_apply_right]

/-- **Components after a peel.** If `τ₁ a = a`, the components of `⟨σ, τ₁ · swap a b⟩` are those of
`⟨σ, τ₁⟩` with the components of `a` and `b` joined. -/
theorem compRel_mul_swap_iff (σ τ₁ : Perm α) {a b : α} (ha : τ₁ a = a) (z w : α) :
    compRel σ (τ₁ * swap a b) z w ↔ compRel σ τ₁ z w ∨
      ((compRel σ τ₁ z a ∨ compRel σ τ₁ z b) ∧ (compRel σ τ₁ w a ∨ compRel σ τ₁ w b)) := by
  set τ := τ₁ * swap a b
  set r := compRel σ τ₁
  set r' := compRel σ τ
  have hσ : σ ∈ Subgroup.closure ({σ, τ} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hτ : τ ∈ Subgroup.closure ({σ, τ} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hσ₁ : σ ∈ Subgroup.closure ({σ, τ₁} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hτ₁ : τ₁ ∈ Subgroup.closure ({σ, τ₁} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hτb : τ b = a := by simp [τ, ha]
  have hab : r' a b := rs (by rw [← hτb]; exact compRel_of_mem hτ b)
  -- `r ≤ r'`
  have hstep : ∀ u, r' u (τ₁ u) := by
    intro u
    by_cases hua : u = a
    · subst hua; rw [ha]
    by_cases hub : u = b
    · subst hub
      have : τ₁ u = τ a := by simp [τ]
      rw [this]
      exact rt (rs hab) (compRel_of_mem hτ a)
    · have : τ₁ u = τ u := by simp [τ, swap_apply_of_ne_of_ne hua hub]
      rw [this]; exact compRel_of_mem hτ u
  have hle : ∀ z w, r z w → r' z w := by
    intro z w hzw
    have h1 : σ ∈ stab (Quotient.mk r') := fun u => (Quotient.sound (compRel_of_mem hσ u)).symm
    have h2 : τ₁ ∈ stab (Quotient.mk r') := fun u => (Quotient.sound (hstep u)).symm
    exact Quotient.exact (compRel_of_stab h1 h2 hzw)
  -- `r'` only joins the classes of `a` and `b`
  have hkey : ∀ z w, r' z w → key r a b z = key r a b w := by
    have k1 : σ ∈ stab (key r a b) := fun u => key_congr (rs (compRel_of_mem hσ₁ u))
    have k2 : τ ∈ stab (key r a b) := by
      intro u
      have hq : τ = swap a (τ₁ b) * τ₁ := by
        rw [show τ = τ₁ * swap a b from rfl, mul_swap_eq_swap_mul, ha]
      rw [hq, Perm.mul_apply]
      by_cases hu : τ₁ u = a
      · rw [hu, swap_apply_left]
        have hua : r u a := by rw [← hu]; exact compRel_of_mem hτ₁ u
        rw [key_congr (r := r) (a := a) (b := b) (rs (compRel_of_mem hτ₁ b)),
          key_of_rel (rr _ b), key_congr hua]
        by_cases hab' : r a b
        · rw [key_of_rel hab']
        · rw [key_of_not_rel hab']
      by_cases hu' : τ₁ u = τ₁ b
      · rw [hu', swap_apply_right, τ₁.injective hu', key_of_rel (rr _ b)]
        by_cases hab' : r a b
        · rw [key_of_rel hab']
        · rw [key_of_not_rel hab']
      · rw [swap_apply_of_ne_of_ne hu hu']
        exact key_congr (rs (compRel_of_mem hτ₁ u))
    exact fun z w hzw => compRel_of_stab k1 k2 hzw
  exact rel_iff_of_key hle hab hkey z w

end Join

/-! ## 2. Lifts of a transposition -/

section Peel

variable {G E : Type*} [Group G]

/-- Lifts are determined by their base permutation and voltage. -/
theorem liftPerm_inj {p p' : Perm E} {ν ν' : E → G} (h : liftPerm p ν = liftPerm p' ν') :
    p = p' ∧ ν = ν' := by
  have h1 : ∀ e, ((1 : G) * ν e, p e) = ((1 : G) * ν' e, p' e) := fun e => by
    have := congrArg (fun f : Perm (Lift G E) => f ((1, e) : Lift G E)) h
    exact this
  refine ⟨Equiv.ext fun e => (Prod.ext_iff.mp (h1 e)).2, funext fun e => ?_⟩
  have := (Prod.ext_iff.mp (h1 e)).1
  simpa using this

variable [DecidableEq E] {a b : E} {c : G} {w : E → G}

/-- The voltage of the lift of `swap a b` carrying `c` from `a` to `b`. -/
def IsSwapVoltage (a b : E) (c : G) (w : E → G) : Prop :=
  a ≠ b ∧ w a = c ∧ w b = c⁻¹ ∧ ∀ e, e ≠ a → e ≠ b → w e = 1

theorem t_sheet_a (hw : IsSwapVoltage a b c w) (u : G) :
    liftPerm (swap a b) w (sheet u a) = sheet (u * c) b := by
  refine Lift.ext' ?_ ?_
  · simp [sheet, hw.2.1]
  · simp [sheet]

theorem t_sheet_b (hw : IsSwapVoltage a b c w) (u : G) :
    liftPerm (swap a b) w (sheet u b) = sheet (u * c⁻¹) a := by
  refine Lift.ext' ?_ ?_
  · simp [sheet, hw.2.2.1]
  · simp [sheet]

theorem t_off (hw : IsSwapVoltage a b c w) (x : Lift G E) (ha : x.2 ≠ a) (hb : x.2 ≠ b) :
    liftPerm (swap a b) w x = x := by
  refine Lift.ext' ?_ ?_
  · simp [hw.2.2.2 _ ha hb]
  · simp [swap_apply_of_ne_of_ne ha hb]

theorem t_mul_self (hw : IsSwapVoltage a b c w) :
    liftPerm (swap a b) w * liftPerm (swap a b) w = 1 := by
  refine Equiv.ext fun x => ?_
  rw [Perm.mul_apply, Perm.one_apply, eq_sheet x]
  by_cases ha : x.2 = a
  · rw [ha, t_sheet_a hw, t_sheet_b hw, mul_inv_cancel_right]
  by_cases hb : x.2 = b
  · rw [hb, t_sheet_b hw, t_sheet_a hw, inv_mul_cancel_right]
  · rw [← eq_sheet x, t_off hw x ha hb, t_off hw x ha hb]

variable {p p₁ : Perm E} {ν ν₁ : E → G}

/-- `X = X₁ · t`: the lift `X` is the lift `X₁` followed... composed with the lifted swap. -/
def Peel (a b : E) (w : E → G) (p₁ : Perm E) (ν₁ : E → G) (p : Perm E) (ν : E → G) : Prop :=
  liftPerm p₁ ν₁ * liftPerm (swap a b) w = liftPerm p ν

theorem Peel.eq (hX : Peel a b w p₁ ν₁ p ν) :
    p = p₁ * swap a b ∧ ν = fun e => w e * ν₁ (swap a b e) :=
  liftPerm_inj (hX.symm.trans (liftPerm_mul p₁ (swap a b) ν₁ w))

theorem Peel.symm (hw : IsSwapVoltage a b c w) (hX : Peel a b w p₁ ν₁ p ν) :
    Peel a b w p ν p₁ ν₁ := by
  unfold Peel at *
  rw [← hX, mul_assoc, t_mul_self hw, mul_one]

theorem Peel.apply_off (hX : Peel a b w p₁ ν₁ p ν) (hw : IsSwapVoltage a b c w)
    (x : Lift G E) (ha : x.2 ≠ a) (hb : x.2 ≠ b) : liftPerm p ν x = liftPerm p₁ ν₁ x := by
  rw [← hX, Perm.mul_apply, t_off hw x ha hb]

theorem Peel.base_off (hX : Peel a b w p₁ ν₁ p ν) {e : E} (ha : e ≠ a) (hb : e ≠ b) :
    p e = p₁ e := by
  obtain ⟨rfl, -⟩ := hX.eq
  simp [swap_apply_of_ne_of_ne ha hb]

variable [Fintype E]

/-- **Merged cycle.** -/
theorem ymon_peel (hw : IsSwapVoltage a b c w) (hX : Peel a b w p₁ ν₁ p ν)
    (h : ¬ p₁.SameCycle a b) (u : G) :
    ymon p ν (sheet u a) = ymon p₁ ν₁ (sheet (u * c) b) * ymon p₁ ν₁ (sheet u a) := by
  obtain ⟨rfl, rfl⟩ := hX.eq
  exact ymon_merge p₁ ν₁ w h c hw.2.1 hw.2.2.1 hw.2.2.2 u

theorem sameCycle_peel_iff (hX : Peel a b w p₁ ν₁ p ν) (h : ¬ p₁.SameCycle a b) (z z' : E) :
    p.SameCycle z z' ↔ p₁.SameCycle z z' ∨
      ((p₁.SameCycle z a ∨ p₁.SameCycle z b) ∧ (p₁.SameCycle z' a ∨ p₁.SameCycle z' b)) := by
  obtain ⟨rfl, -⟩ := hX.eq
  exact sameCycle_mul_swap_iff h z z'

/-- **Untouched cycles.** -/
theorem ymon_peel_far (hw : IsSwapVoltage a b c w) (hX : Peel a b w p₁ ν₁ p ν) (x : Lift G E)
    (ha : ¬ p₁.SameCycle x.2 a) (hb : ¬ p₁.SameCycle x.2 b) : ymon p ν x = ymon p₁ ν₁ x := by
  obtain ⟨rfl, rfl⟩ := hX.eq
  have hc := (mon_congr (p := p₁) (q := p₁ * swap a b) (ν := ν₁)
    (ν' := fun e => w e * ν₁ (swap a b e)) (e := x.2) (fun i _ => by
      have hsa : (p₁ ^ i) x.2 ≠ a := fun h' => ha ⟨i, by rw [zpow_natCast]; exact h'⟩
      have hsb : (p₁ ^ i) x.2 ≠ b := fun h' => hb ⟨i, by rw [zpow_natCast]; exact h'⟩
      refine ⟨by simp [swap_apply_of_ne_of_ne hsa hsb], ?_⟩
      simp [swap_apply_of_ne_of_ne hsa hsb, hw.2.2.2 _ hsa hsb])).2
  simp only [ymon, hc]

/-- **The loop closed by `t`.** If `a, b` lie in different `p`-cycles, going once round the
`p`-cycle of `b` from `t (u, a)` lands where `X₁` takes `(u, a)` in as many steps. -/
theorem pow_period_peel (hw : IsSwapVoltage a b c w) (hX : Peel a b w p₁ ν₁ p ν)
    (h : ¬ p.SameCycle a b) (u : G) :
    (liftPerm p ν ^ Function.minimalPeriod p b) (sheet (u * c) b) =
      (liftPerm p₁ ν₁ ^ Function.minimalPeriod p b) (sheet u a) := by
  set X := liftPerm p ν
  set X₁ := liftPerm p₁ ν₁
  have hX₁ : X * liftPerm (swap a b) w = X₁ := hX.symm hw
  obtain ⟨k, hk⟩ : ∃ k, Function.minimalPeriod p b = k + 1 :=
    ⟨_, (Nat.succ_pred_eq_of_pos (minimalPeriod_pos' p b)).symm⟩
  rw [hk]
  have h1 : X (sheet (u * c) b) = X₁ (sheet u a) := by
    rw [← hX₁, Perm.mul_apply, t_sheet_a hw]
  rw [pow_succ, pow_succ, Perm.mul_apply, Perm.mul_apply, h1]
  symm
  refine pow_apply_eq_of_agree X X₁ _ k (fun i hi => ?_)
  have hbase : ((X ^ i) (X₁ (sheet u a))).2 = (p ^ (i + 1)) b := by
    rw [← h1, ← Perm.mul_apply, ← pow_succ, liftPerm_pow_apply]
    rfl
  have hnb : (p ^ (i + 1)) b ≠ b := pow_ne_of_lt_minimalPeriod p b (by omega) (by omega)
  have hna : (p ^ (i + 1)) b ≠ a := fun h' =>
    h (Perm.SameCycle.symm ⟨(i + 1 : ℕ), by rw [zpow_natCast]; exact h'⟩)
  have hoff : ∀ y : Lift G E, y.2 ≠ a → y.2 ≠ b → X₁ y = X y := fun y h1 h2 => by
    rw [← hX₁, Perm.mul_apply, t_off hw y h1 h2]
  exact hoff _ (by rw [hbase]; exact hna) (by rw [hbase]; exact hnb)

end Peel

/-! ## 3. Holonomy bounds from invariant sets -/

section Invariant

variable {G E : Type*} [Group G]

/-- **Holonomy bound.** If `Ω ∋ (1, e₀)` is preserved by the generators of `H` and their inverses,
and the sheets of `Ω` over `e₀` lie in `K`, then the holonomy group at `e₀` lies in `K`. -/
theorem hol_le_of_invariant {H : Subgroup (Perm (Lift G E))} (hH : H ≤ eqv G E)
    {S : Set (Perm (Lift G E))} (hS : H ≤ Subgroup.closure S) (Ω : Set (Lift G E)) {e₀ : E}
    (K : Subgroup G) (h0 : sheet 1 e₀ ∈ Ω)
    (hinv : ∀ s ∈ S, ∀ z, z ∈ Ω → s z ∈ Ω ∧ s⁻¹ z ∈ Ω)
    (hfib : ∀ g, sheet g e₀ ∈ Ω → g ∈ K) : hol H hH e₀ ≤ K := by
  rintro g ⟨γ, hγ, hg⟩
  apply hfib
  have := (mem_of_closure (· ∈ Ω) hinv (hS hγ) _ h0).1
  rwa [show γ (sheet 1 e₀) = sheet g e₀ from hg] at this

/-- The `K`-saturation of the `H₁`-orbit of `z₀`. -/
def Sat (K : Subgroup G) (H₁ : Subgroup (Perm (Lift G E))) (z₀ : Lift G E) : Set (Lift G E) :=
  {z | ∃ g ∈ K, Reach H₁ z₀ (g⁻¹ • z)}

variable {K : Subgroup G} {H₁ : Subgroup (Perm (Lift G E))} {z₀ z : Lift G E}

theorem Sat.of_reach (h : Reach H₁ z₀ z) : z ∈ Sat K H₁ z₀ :=
  ⟨1, K.one_mem, by rwa [inv_one, one_smul]⟩

theorem Sat.smul (h : z ∈ Sat K H₁ z₀) {k : G} (hk : k ∈ K) : k • z ∈ Sat K H₁ z₀ := by
  obtain ⟨g, hg, hr⟩ := h
  refine ⟨k * g, K.mul_mem hk hg, ?_⟩
  rwa [mul_inv_rev, mul_smul, inv_smul_smul]

theorem Sat.apply (hH₁ : H₁ ≤ eqv G E) (h : z ∈ Sat K H₁ z₀) {γ : Perm (Lift G E)}
    (hγ : γ ∈ H₁) : γ z ∈ Sat K H₁ z₀ := by
  obtain ⟨g, hg, hr⟩ := h
  refine ⟨g, hg, ?_⟩
  rw [← hH₁ hγ]
  exact hr.trans (Reach.of_mem hγ _)

/-- Two points of `Sat K H₁ z₀` over one dart differ by an element of `K`, when the holonomy of
`H₁` seen from `z₀` lies in `K`. -/
theorem Sat.fibre
    (hK : ∀ y y', Reach H₁ z₀ y → Reach H₁ z₀ y' → y.2 = y'.2 → y'.1 * y.1⁻¹ ∈ K)
    {z z' : Lift G E} (hz : z ∈ Sat K H₁ z₀) (hz' : z' ∈ Sat K H₁ z₀) (he : z.2 = z'.2) :
    z'.1 * z.1⁻¹ ∈ K := by
  obtain ⟨g, hg, hr⟩ := hz
  obtain ⟨g', hg', hr'⟩ := hz'
  have := hK _ _ hr hr' (by simpa using he)
  simp only [smul_fst] at this
  have h2 : z'.1 * z.1⁻¹ = g' * ((g'⁻¹ * z'.1) * (g⁻¹ * z.1)⁻¹) * g⁻¹ := by group
  rw [h2]
  exact K.mul_mem (K.mul_mem hg' this) (K.inv_mem hg)

/-- The holonomy hypothesis of `Sat.fibre` for a base point `(g₀, e₀)`. -/
theorem fibre_of_hol (hH₁ : H₁ ≤ eqv G E) {g₀ : G} {e₀ : E}
    (hK : ∀ h ∈ hol H₁ hH₁ e₀, g₀ * h * g₀⁻¹ ∈ K) (y y' : Lift G E)
    (hy : Reach H₁ (sheet g₀ e₀) y) (hy' : Reach H₁ (sheet g₀ e₀) y') (he : y.2 = y'.2) :
    y'.1 * y.1⁻¹ ∈ K := by
  have h1 := hy.smul hH₁ g₀⁻¹
  have h2 := hy'.smul hH₁ g₀⁻¹
  rw [smul_sheet, inv_mul_cancel, eq_sheet (g₀⁻¹ • y)] at h1
  rw [smul_sheet, inv_mul_cancel, eq_sheet (g₀⁻¹ • y')] at h2
  simp only [smul_fst, smul_snd] at h1 h2
  rw [← he] at h2
  have := hK _ (mul_inv_mem_hol hH₁ h1 h2)
  have h3 : y'.1 * y.1⁻¹ = g₀ * (g₀⁻¹ * y'.1 * (g₀⁻¹ * y.1)⁻¹) * g₀⁻¹ := by group
  rwa [h3]

end Invariant

end VoltageGraph

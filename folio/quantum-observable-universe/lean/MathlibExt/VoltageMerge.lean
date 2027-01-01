import MathlibExt.VoltageReach

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `VoltageGraph` (merge) — local monodromy when two cycles merge

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2c (owner card
2026-12-03 23:09Z, "A. Port hypermap genus to Lean").

The stage-2 reduction multiplies a lifted permutation by an involution lift
`t = lift(Equiv.swap a b, w)`. On the base this merges two cycles or splits one; this file computes the
local monodromy of the result.

## What is proved (sorry-free)

* `minimalPeriod_eq_of`: the period of a point is the first return time.
* `mon_congr`: a cycle the change does not touch keeps its period and its monodromy.
* `mon_merge`: if `a` and `b` lie in different cycles of `p`, the cycle of `a` in `p · Equiv.swap a b`
  has period `|b| + |a|` and monodromy `c · mon_b · c⁻¹ · mon_a` (`w a = c`, `w b = c⁻¹`).
* `mon_skip`: left-multiplying by the involution that agrees with `lift p` over `d` cuts `d` out of
  its cycle as a trivially-lifted fixed point; the rest of the cycle keeps its monodromy and its
  period drops by one.
* `ymon` (based monodromy at a lifted dart, `x.1 · mon · x.1⁻¹`): constant along lifted cycles
  (`ymon_liftPerm`), conjugated by the sheet action (`ymon_smul`), and in the holonomy group at
  every reachable dart (`ymon_mem_hol`). `ymon_merge` is the merge formula in this form:
  `ymon_new (u, a) = ymon (u c, b) · ymon (u, a)`.

No `sorry`, no axiom, no `native_decide`.

Ref: J. L. Gross and T. W. Tucker, *Topological Graph Theory*, Wiley 1987, §2.1–§2.3 — not held
in the library.
-/

set_option autoImplicit false

namespace VoltageGraph

open Equiv Function VoltageLift CombinatorialMapQuotient

/-! ## 1. Periods -/

section Generic

variable {α : Type*}

/-- If `q` agrees with `p` along the first `k` steps of the `p`-orbit of `x`, their `k`-th powers
agree at `x`. -/
theorem pow_apply_eq_of_agree (p q : Perm α) (x : α) (k : ℕ)
    (h : ∀ i < k, q ((p ^ i) x) = p ((p ^ i) x)) : (q ^ k) x = (p ^ k) x := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [pow_succ', Perm.mul_apply, ih (fun i hi => h i (Nat.lt_succ_of_lt hi)),
      h k (Nat.lt_succ_self k), ← Perm.mul_apply, ← pow_succ']

theorem pow_apply_eq_iterate (p : Perm α) (n : ℕ) (x : α) : (p ^ n) x = p^[n] x := by
  rw [Perm.iterate_eq_pow]

/-- The period of a point is its first return time. -/
theorem minimalPeriod_eq_of (p : Perm α) (x : α) {n : ℕ} (hn : 0 < n) (hx : (p ^ n) x = x)
    (hmin : ∀ i, 0 < i → i < n → (p ^ i) x ≠ x) : minimalPeriod p x = n := by
  have hper : IsPeriodicPt p n x := by
    change p^[n] x = x
    rw [← pow_apply_eq_iterate]; exact hx
  have hpos := hper.minimalPeriod_pos hn
  have hle := Nat.le_of_dvd hn hper.minimalPeriod_dvd
  by_contra hne
  apply hmin _ hpos (lt_of_le_of_ne hle hne)
  rw [pow_apply_eq_iterate]; exact iterate_minimalPeriod

theorem pow_ne_of_lt_minimalPeriod (p : Perm α) (x : α) {i : ℕ} (hi : 0 < i)
    (hlt : i < minimalPeriod p x) : (p ^ i) x ≠ x := by
  intro h
  apply not_isPeriodicPt_of_pos_of_lt_minimalPeriod (Nat.pos_iff_ne_zero.mp hi) hlt
  change p^[i] x = x
  rw [← pow_apply_eq_iterate]; exact h

theorem minimalPeriod_pos' [Finite α] (p : Perm α) (x : α) : 0 < minimalPeriod p x :=
  minimalPeriod_pos_of_mem_periodicPts (p.injective.mem_periodicPts x)

theorem sameCycle_pow (p : Perm α) (x : α) (i : ℕ) : p.SameCycle x ((p ^ i) x) :=
  ⟨i, by rw [zpow_natCast]⟩

end Generic

/-! ## 2. Walks that agree -/

section Walks

variable {G E : Type*} [Group G]

/-- Walks agree when the permutations and the voltages agree along the way. -/
theorem walk_congr {p q : Perm E} {ν ν' : E → G} {e : E} {k : ℕ}
    (h : ∀ i < k, q ((p ^ i) e) = p ((p ^ i) e) ∧ ν' ((p ^ i) e) = ν ((p ^ i) e)) :
    walk q ν' k e = walk p ν k e := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [walk_succ, walk_succ, ih (fun i hi => h i (by omega)),
      pow_apply_eq_of_agree p q e k (fun i hi => (h i (by omega)).1), (h k (by omega)).2]

variable [Finite E]

/-- **Untouched cycles.** If `q, ν'` agree with `p, ν` along the `p`-cycle of `e`, the period and
the monodromy at `e` are unchanged. -/
theorem mon_congr {p q : Perm E} {ν ν' : E → G} {e : E}
    (h : ∀ i < minimalPeriod p e, q ((p ^ i) e) = p ((p ^ i) e) ∧ ν' ((p ^ i) e) = ν ((p ^ i) e)) :
    minimalPeriod q e = minimalPeriod p e ∧ mon q ν' e = mon p ν e := by
  have hpow : ∀ i ≤ minimalPeriod p e, (q ^ i) e = (p ^ i) e := fun i hi =>
    pow_apply_eq_of_agree p q e i (fun j hj => (h j (by omega)).1)
  have hper : minimalPeriod q e = minimalPeriod p e := by
    refine minimalPeriod_eq_of q e (minimalPeriod_pos' p e) ?_ ?_
    · rw [hpow _ le_rfl]; exact pow_period_apply p e
    · intro i hi hlt
      rw [hpow i hlt.le]
      exact pow_ne_of_lt_minimalPeriod p e hi hlt
  refine ⟨hper, ?_⟩
  unfold mon
  rw [hper]
  exact walk_congr h

variable [DecidableEq E]

/-- **Merge.** If `a` and `b` lie in different `p`-cycles, then in `p · Equiv.swap a b` with voltage
`e ↦ w e · ν (Equiv.swap a b e)` (`w a = c`, `w b = c⁻¹`, `w = 1` elsewhere), the cycle of `a` has
period `|b| + |a|` and monodromy `c · mon_b · c⁻¹ · mon_a`. -/
theorem mon_merge (p : Perm E) (ν w : E → G) {a b : E} (hab : ¬ p.SameCycle a b) (c : G)
    (hwa : w a = c) (hwb : w b = c⁻¹) (hw : ∀ e, e ≠ a → e ≠ b → w e = 1) :
    minimalPeriod (p * Equiv.swap a b) a = minimalPeriod p b + minimalPeriod p a ∧
      mon (p * Equiv.swap a b) (fun e => w e * ν (Equiv.swap a b e)) a = c * mon p ν b * c⁻¹ * mon p ν a := by
  have hne : a ≠ b := fun h => hab (h ▸ Perm.SameCycle.refl p a)
  set q := p * Equiv.swap a b with hq
  set ν' : E → G := fun e => w e * ν (Equiv.swap a b e) with hν'
  have hqa : q a = p b := by rw [hq, Perm.mul_apply, swap_apply_left]
  have hqb : q b = p a := by rw [hq, Perm.mul_apply, swap_apply_right]
  have hqo : ∀ e, e ≠ a → e ≠ b → q e = p e ∧ ν' e = ν e := fun e ha hb => by
    refine ⟨by rw [hq, Perm.mul_apply, swap_apply_of_ne_of_ne ha hb], ?_⟩
    simp only [hν', hw e ha hb, one_mul, swap_apply_of_ne_of_ne ha hb]
  have hνa : ν' a = c * ν b := by simp only [hν', hwa, swap_apply_left]
  have hνb : ν' b = c⁻¹ * ν a := by simp only [hν', hwb, swap_apply_right]
  -- points strictly inside the cycle of `b` avoid `a` and `b`; likewise for `a`
  have hB : ∀ i, 0 < i → i < minimalPeriod p b → (p ^ i) b ≠ a ∧ (p ^ i) b ≠ b := fun i hi hlt =>
    ⟨fun h => hab (h ▸ (sameCycle_pow p b i)).symm, pow_ne_of_lt_minimalPeriod p b hi hlt⟩
  have hA : ∀ i, 0 < i → i < minimalPeriod p a → (p ^ i) a ≠ a ∧ (p ^ i) a ≠ b := fun i hi hlt =>
    ⟨pow_ne_of_lt_minimalPeriod p a hi hlt, fun h => hab (h ▸ (sameCycle_pow p a i))⟩
  obtain ⟨kb, hkb⟩ : ∃ k, minimalPeriod p b = k + 1 :=
    ⟨_, (Nat.succ_pred_eq_of_pos (minimalPeriod_pos' p b)).symm⟩
  obtain ⟨ka, hka⟩ : ∃ k, minimalPeriod p a = k + 1 :=
    ⟨_, (Nat.succ_pred_eq_of_pos (minimalPeriod_pos' p a)).symm⟩
  have hshift : ∀ (x : E) (i : ℕ), (p ^ i) (p x) = (p ^ (i + 1)) x := fun x i => by
    rw [pow_succ, Perm.mul_apply]
  have hsegB : ∀ i < kb, q ((p ^ i) (p b)) = p ((p ^ i) (p b)) ∧
      ν' ((p ^ i) (p b)) = ν ((p ^ i) (p b)) := fun i hi => by
    rw [hshift]
    obtain ⟨h1, h2⟩ := hB (i + 1) (by omega) (by omega)
    exact hqo _ h1 h2
  have hsegA : ∀ i < ka, q ((p ^ i) (p a)) = p ((p ^ i) (p a)) ∧
      ν' ((p ^ i) (p a)) = ν ((p ^ i) (p a)) := fun i hi => by
    rw [hshift]
    obtain ⟨h1, h2⟩ := hA (i + 1) (by omega) (by omega)
    exact hqo _ h1 h2
  have hpowB : ∀ i ≤ kb, (q ^ i) (p b) = (p ^ i) (p b) := fun i hi =>
    pow_apply_eq_of_agree p q _ i (fun j hj => (hsegB j (by omega)).1)
  have hpowA : ∀ i ≤ ka, (q ^ i) (p a) = (p ^ i) (p a) := fun i hi =>
    pow_apply_eq_of_agree p q _ i (fun j hj => (hsegA j (by omega)).1)
  have hqa' : ∀ i ≤ kb, (q ^ (i + 1)) a = (p ^ (i + 1)) b := fun i hi => by
    rw [pow_succ, Perm.mul_apply, hqa, hpowB i hi, hshift]
  have hqb' : ∀ i ≤ ka, (q ^ (i + 1)) b = (p ^ (i + 1)) a := fun i hi => by
    rw [pow_succ, Perm.mul_apply, hqb, hpowA i hi, hshift]
  have hab' : (q ^ (kb + 1)) a = b := by rw [hqa' kb le_rfl, ← hkb]; exact pow_period_apply p b
  have hba' : (q ^ (ka + 1)) b = a := by rw [hqb' ka le_rfl, ← hka]; exact pow_period_apply p a
  have hsplit : ∀ j, (q ^ (kb + 1 + j)) a = (q ^ j) b := fun j => by
    rw [add_comm, pow_add, Perm.mul_apply, hab']
  have hper : minimalPeriod q a = minimalPeriod p b + minimalPeriod p a := by
    rw [hkb, hka]
    refine minimalPeriod_eq_of q a (by omega) (by rw [hsplit, hba']) ?_
    intro i hi hlt
    by_cases hle : i < kb + 1
    · obtain ⟨i', rfl⟩ := Nat.exists_eq_succ_of_ne_zero hi.ne'
      rw [hqa' i' (by omega)]
      exact (hB (i' + 1) (by omega) (by omega)).1
    · obtain ⟨j, rfl⟩ : ∃ j, i = kb + 1 + j := ⟨i - (kb + 1), by omega⟩
      rw [hsplit]
      rcases Nat.eq_zero_or_pos j with hj | hj
      · subst hj; exact hne.symm
      obtain ⟨j', rfl⟩ := Nat.exists_eq_succ_of_ne_zero hj.ne'
      rw [hqb' j' (by omega)]
      exact (hA (j' + 1) (by omega) (by omega)).1
  refine ⟨hper, ?_⟩
  unfold mon
  rw [hper, hkb, hka, walk_add, hab', walk_succ', walk_succ', hqa, hqb, hνa, hνb,
    walk_congr hsegB, walk_congr hsegA, walk_succ' p ν kb b, walk_succ' p ν ka a]
  group

/-- **Skip.** Left-multiplying by the involution that agrees with `lift p` over `d` and with its
inverse over `p d` cuts `d` out of its cycle as a fixed point with trivial voltage; the cycle of
`p d` keeps its monodromy and its period drops by one. -/
theorem mon_skip (p : Perm E) (ν w : E → G) {d : E} (hd : p d ≠ d)
    (hwd : w d = ν d) (hwd2 : w (p d) = (ν d)⁻¹) (hw : ∀ e, e ≠ d → e ≠ p d → w e = 1) :
    (Equiv.swap d (p d) * p) d = d ∧ ν d * w (p d) = 1 ∧
      minimalPeriod (Equiv.swap d (p d) * p) (p d) + 1 = minimalPeriod p (p d) ∧
      mon (Equiv.swap d (p d) * p) (fun e => ν e * w (p e)) (p d) = mon p ν (p d) := by
  set d₂ := p d with hd₂
  have hne : d ≠ d₂ := fun h => hd (h ▸ rfl)
  set q := Equiv.swap d d₂ * p with hq
  set ν' : E → G := fun e => ν e * w (p e) with hν'
  refine ⟨by rw [hq, Perm.mul_apply, ← hd₂, swap_apply_right], by rw [hwd2, mul_inv_cancel], ?_⟩
  have hℓ : minimalPeriod p d₂ = minimalPeriod p d := minimalPeriod_apply' p d
  have h2 : 2 ≤ minimalPeriod p d := by
    have h1 := minimalPeriod_pos' p d
    by_contra hlt
    have : minimalPeriod p d = 1 := by omega
    exact hd (by
      have := pow_period_apply p d
      rwa [‹minimalPeriod p d = 1›, pow_one] at this)
  obtain ⟨k, hk⟩ : ∃ k, minimalPeriod p d = k + 2 := ⟨minimalPeriod p d - 2, by omega⟩
  have hshift : ∀ i, (p ^ i) d₂ = (p ^ (i + 1)) d := fun i => by
    rw [hd₂, pow_succ, Perm.mul_apply]
  -- the points `p^i d₂`, `i ≤ k`, are not `d`; for `0 < i ≤ k` they are not `d₂`
  have hnd : ∀ i ≤ k, (p ^ i) d₂ ≠ d := fun i hi => by
    rw [hshift]; exact pow_ne_of_lt_minimalPeriod p d (by omega) (by omega)
  have hnd2 : ∀ i, 0 < i → i ≤ k → (p ^ i) d₂ ≠ d₂ := fun i hi hik =>
    pow_ne_of_lt_minimalPeriod p d₂ hi (by omega)
  have hseg : ∀ i < k, q ((p ^ i) d₂) = p ((p ^ i) d₂) ∧ ν' ((p ^ i) d₂) = ν ((p ^ i) d₂) := by
    intro i hi
    have hp : p ((p ^ i) d₂) = (p ^ (i + 1)) d₂ := by rw [pow_succ', Perm.mul_apply]
    have h1 := hnd (i + 1) (by omega)
    have h2 := hnd2 (i + 1) (by omega) (by omega)
    refine ⟨by rw [hq, Perm.mul_apply, hp, swap_apply_of_ne_of_ne h1 h2], ?_⟩
    simp only [hν', hp, hw _ h1 h2, mul_one]
  have hpow : ∀ i ≤ k, (q ^ i) d₂ = (p ^ i) d₂ := fun i hi =>
    pow_apply_eq_of_agree p q _ i (fun j hj => (hseg j (by omega)).1)
  have hz : p ((p ^ k) d₂) = d := by
    rw [← Perm.mul_apply, ← pow_succ', hshift, ← hk]; exact pow_period_apply p d
  have hqz : q ((p ^ k) d₂) = d₂ := by rw [hq, Perm.mul_apply, hz, swap_apply_left]
  have hper : minimalPeriod q d₂ = k + 1 := by
    refine minimalPeriod_eq_of q d₂ (by omega) ?_ ?_
    · rw [pow_succ', Perm.mul_apply, hpow k le_rfl, hqz]
    · intro i hi hlt
      rw [hpow i (by omega)]
      exact hnd2 i hi (by omega)
  refine ⟨by rw [hper, hℓ, hk], ?_⟩
  unfold mon
  rw [hper, hℓ, hk, walk_succ, walk_congr hseg, hpow k le_rfl, walk_succ, walk_succ]
  simp only [hν', hz, hwd]
  rw [show (p ^ (k + 1)) d₂ = d by rw [pow_succ', Perm.mul_apply, hz]]
  group

end Walks

/-! ## 3. Based monodromy -/

section Based

variable {G E : Type*} [Group G]

/-- The based monodromy at a lifted dart `x = (u, e)`: `u · mon_e · u⁻¹`. -/
noncomputable def ymon (p : Perm E) (ν : E → G) (x : Lift G E) : G := x.1 * mon p ν x.2 * x.1⁻¹

variable (p : Perm E) (ν : E → G)

theorem ymon_sheet (u : G) (e : E) : ymon p ν (sheet u e) = u * mon p ν e * u⁻¹ := rfl

theorem ymon_smul (g : G) (x : Lift G E) : ymon p ν (g • x) = g * ymon p ν x * g⁻¹ := by
  simp only [ymon, smul_fst, smul_snd]; group

variable [Finite E]

/-- The based monodromy is constant along a lifted cycle. -/
theorem ymon_liftPerm (x : Lift G E) : ymon p ν (liftPerm p ν x) = ymon p ν x := by
  simp only [ymon, liftPerm_fst, liftPerm_snd, mon_apply]; group

theorem ymon_pow (k : ℕ) (x : Lift G E) : ymon p ν ((liftPerm p ν ^ k) x) = ymon p ν x := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ', Perm.mul_apply, ymon_liftPerm, ih]

omit [Finite E] in
/-- Going once round the base cycle acts on the lifted dart by its based monodromy. -/
theorem liftPerm_pow_period_smul (x : Lift G E) :
    (liftPerm p ν ^ minimalPeriod p x.2) x = ymon p ν x • x := by
  rw [liftPerm_pow_apply]
  refine Lift.ext' ?_ ?_
  · simp only [smul_fst, ymon, mon]; group
  · simp only [smul_snd]; exact pow_period_apply p x.2

omit [Finite E] in
/-- The based monodromy at a reachable lifted dart is in the holonomy group. -/
theorem ymon_mem_hol {H : Subgroup (Perm (Lift G E))} (hH : H ≤ eqv G E)
    (hp : liftPerm p ν ∈ H) {e₀ : E} {x : Lift G E} (hx : Reach H (sheet 1 e₀) x) :
    ymon p ν x ∈ hol H hH e₀ := by
  obtain ⟨γ, hγ, rfl⟩ := hx
  refine ⟨γ⁻¹ * (liftPerm p ν ^ minimalPeriod p (γ (sheet 1 e₀)).2) * γ,
    H.mul_mem (H.mul_mem (H.inv_mem hγ) (H.pow_mem hp _)) hγ, ?_⟩
  rw [Perm.mul_apply, Perm.mul_apply]
  change γ⁻¹ ((liftPerm p ν ^ _) (γ (sheet 1 e₀))) = sheet (ymon p ν (γ (sheet 1 e₀))) e₀
  rw [liftPerm_pow_period_smul, hH (H.inv_mem hγ), Equiv.Perm.coe_inv, Equiv.symm_apply_apply]
  exact Lift.ext' (by simp [sheet]) rfl

/-- **Merge, based form.** In the notation of `mon_merge`,
`ymon_new (u, a) = ymon (u c, b) · ymon (u, a)`. -/
theorem ymon_merge [DecidableEq E] (w : E → G) {a b : E} (hab : ¬ p.SameCycle a b) (c : G)
    (hwa : w a = c) (hwb : w b = c⁻¹) (hw : ∀ e, e ≠ a → e ≠ b → w e = 1) (u : G) :
    ymon (p * Equiv.swap a b) (fun e => w e * ν (Equiv.swap a b e)) (sheet u a) =
      ymon p ν (sheet (u * c) b) * ymon p ν (sheet u a) := by
  rw [ymon_sheet, ymon_sheet, ymon_sheet, (mon_merge p ν w hab c hwa hwb hw).2]
  group

end Based

end VoltageGraph

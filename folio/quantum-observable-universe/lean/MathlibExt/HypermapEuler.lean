import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Data.Finite.Card
import Mathlib.Tactic.Linarith

/-!
# `MathlibExt.HypermapEuler` — the Euler relation for a pair of permutations (genus ≥ 0)

Thread "Close the Bring surface gaps" (2026-12-03), bean `qou-gu23`, step (iii), stage 1.
Owner card (~23:09Z): *"A. Port hypermap genus to Lean"*.

A hypermap on a finite dart set `α` is a pair of permutations `σ, τ` (vertex and edge
rotations); its faces are the cycles of `(σ τ)⁻¹`, which has as many cycles as `σ τ`. Write
`c π` for the number of cycles of `π` (fixed points included) and `κ σ τ` for the number of
orbits of `⟨σ, τ⟩` (connected components). The theorem `euler` says

  `c σ + c τ + c (σ τ) + 2 g = |α| + 2 κ σ τ`  for some `g : ℕ`,

that is, `V + E + F − D = 2 κ − 2 g`: the genus is a natural number and the Euler
characteristic of each component is at most 2. This is the Euler inequality of Gonthier's
hypermap theory (Four Colour proof, Coq), here by a different and shorter argument.

## Method (transposition surgery, no topology)

* `numCycles_swap_mul_of_not_sameCycle`: if `a, b` lie in different cycles of `π`, then
  `swap a b * π` merges them, so it has one cycle fewer.
* `numCycles_swap_mul_of_sameCycle`: if `a ≠ b` lie in the same cycle, `swap a b * π` splits it.
* `card_quot_of_key`: one counting lemma covers both the cycle counts and the component
  counts, because in both cases the new relation is the old one with the classes of `a` and
  `b` joined.
* `euler`: induction on `|α| − c τ`. Peel `τ = swap x (τ x) * τ₁`; `τ₁` has one cycle more,
  `σ τ = swap (σ x) (σ τ x) * σ τ₁` changes by one cycle, and `κ` drops by one exactly when the
  peeled transposition joins two components. The genus is unchanged or rises by one.

No `sorry`, no axiom, no `native_decide`.

Ref (prose, no bibliography key yet): G. Gonthier, *Formal proof — the Four-Colour Theorem*,
Notices AMS 55 (2008), hypermap genus in Coq; D. W. Walkup, *How many ways can a permutation be
factored into two n-cycles?*, Discrete Math. 28 (1979), the Euler inequality.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.MathlibExt.HypermapEuler

open Equiv Equiv.Perm

variable {α : Type*} [DecidableEq α]

theorem rs {r : Setoid α} {x y : α} (h : r x y) : r y x := r.iseqv.symm h
theorem rt {r : Setoid α} {x y z : α} (h1 : r x y) (h2 : r y z) : r x z := r.iseqv.trans h1 h2
theorem rr (r : Setoid α) (x : α) : r x x := r.iseqv.refl x

/-! ## A counting lemma for joining two classes -/

section Key

variable (r : Setoid α) (a b : α)

open Classical in
/-- Send the class of `b` to the class of `a`, everything else to its own class. -/
noncomputable def key (z : α) : Quotient r := if r z b then ⟦a⟧ else ⟦z⟧

variable {r a b}

theorem key_of_rel {z : α} (h : r z b) : key r a b z = ⟦a⟧ := by simp [key, h]

theorem key_of_not_rel {z : α} (h : ¬ r z b) : key r a b z = ⟦z⟧ := by simp [key, h]

theorem key_eq_mk_of_rel (hab : r a b) (z : α) : key r a b z = ⟦z⟧ := by
  by_cases h : r z b
  · rw [key_of_rel h]; exact Quotient.sound (rt hab (rs h))
  · exact key_of_not_rel h

/-- Composing with a transposition of `a, b` respects `key` when `q` respects `r`. -/
theorem key_swap_mul (q : Perm α) (hq : ∀ u, r u (q u)) (u : α) :
    key r a b ((swap a b * q) u) = key r a b u := by
  rw [Perm.mul_apply]
  by_cases hqa : q u = a
  · rw [hqa, swap_apply_left, key_of_rel (rr _ b)]
    have hua : r u a := hqa ▸ hq u
    by_cases hub : r u b
    · rw [key_of_rel hub]
    · rw [key_of_not_rel hub]; exact Quotient.sound (rs hua)
  by_cases hqb : q u = b
  · rw [hqb, swap_apply_right]
    have hub : r u b := hqb ▸ hq u
    rw [key_of_rel hub]
    by_cases hab : r a b
    · rw [key_of_rel hab]
    · rw [key_of_not_rel hab]
  · rw [swap_apply_of_ne_of_ne hqa hqb]
    have h := hq u
    by_cases hub : r u b
    · rw [key_of_rel hub, key_of_rel (rt (rs h) hub)]
    · have hqub : ¬ r (q u) b := fun h' => hub (rt h h')
      rw [key_of_not_rel hub, key_of_not_rel hqub]; exact Quotient.sound (rs h)

open Classical in
/-- If `r ≤ r'`, `r' a b`, and `r'` only joins the classes of `a` and `b`, then `r` has one
class more than `r'` when `a, b` are `r`-inequivalent, and the same number otherwise. -/
theorem card_quot_of_key [Finite α] {r' : Setoid α} (hle : ∀ z w, r z w → r' z w)
    (hab : r' a b) (hkey : ∀ z w, r' z w → key r a b z = key r a b w) :
    Nat.card (Quotient r) = Nat.card (Quotient r') + if r a b then 0 else 1 := by
  classical
  let kbar : Quotient r' → Quotient r := Quotient.lift (key r a b) hkey
  have hkbar : ∀ z, kbar ⟦z⟧ = key r a b z := fun _ => rfl
  have hinj : Function.Injective kbar := by
    intro p q hpq
    induction p using Quotient.inductionOn
    induction q using Quotient.inductionOn
    rename_i z w
    rw [hkbar, hkbar] at hpq
    have hz : r' z (key r a b z).out := by
      by_cases h : r z b
      · rw [key_of_rel h]
        exact rt (hle _ _ h) (rt (rs hab)
          (hle _ _ (rs (Quotient.mk_out (s := r) a))))
      · rw [key_of_not_rel h]; exact hle _ _ (rs (Quotient.mk_out (s := r) z))
    have hw : r' w (key r a b w).out := by
      by_cases h : r w b
      · rw [key_of_rel h]
        exact rt (hle _ _ h) (rt (rs hab)
          (hle _ _ (rs (Quotient.mk_out (s := r) a))))
      · rw [key_of_not_rel h]; exact hle _ _ (rs (Quotient.mk_out (s := r) w))
    rw [hpq] at hz
    exact Quotient.sound (rt hz (rs hw))
  by_cases hrab : r a b
  · rw [if_pos hrab, add_zero]
    refine (Nat.card_eq_of_bijective kbar ⟨hinj, ?_⟩).symm
    intro p
    induction p using Quotient.inductionOn
    rename_i z
    exact ⟨⟦z⟧, by rw [hkbar, key_eq_mk_of_rel hrab]⟩
  · rw [if_neg hrab, ← Finite.card_option]
    let F : Option (Quotient r') → Quotient r := fun o => o.elim ⟦b⟧ kbar
    have hne : ∀ z, key r a b z ≠ ⟦b⟧ := by
      intro z
      by_cases h : r z b
      · rw [key_of_rel h]; exact fun e => hrab (Quotient.exact e)
      · rw [key_of_not_rel h]; exact fun e => h (Quotient.exact e)
    refine (Nat.card_eq_of_bijective F ⟨?_, ?_⟩).symm
    · rintro (_ | p) (_ | q) h
      · rfl
      · induction q using Quotient.inductionOn
        exact absurd h.symm (hne _)
      · induction p using Quotient.inductionOn
        exact absurd h (hne _)
      · exact congrArg some (hinj h)
    · intro p
      induction p using Quotient.inductionOn
      rename_i z
      by_cases h : r z b
      · exact ⟨none, Quotient.sound (rs h)⟩
      · exact ⟨some ⟦z⟧, by simp only [F, Option.elim, hkbar, key_of_not_rel h]⟩

end Key

/-! ## Invariance subgroups -/

/-- The permutations along which a function is constant. -/
def stab {β : Type*} (k : α → β) : Subgroup (Perm α) where
  carrier := {g | ∀ u, k (g u) = k u}
  mul_mem' {g h} hg hh u := by rw [Perm.mul_apply, hg, hh]
  one_mem' _ := rfl
  inv_mem' {g} hg u := by
    have := hg (g⁻¹ u)
    rw [Perm.apply_inv_self] at this
    exact this.symm

theorem eq_of_sameCycle {β : Type*} {k : α → β} {f : Perm α} (hf : f ∈ stab k) {z w : α}
    (h : SameCycle f z w) : k z = k w := by
  obtain ⟨i, rfl⟩ := h
  exact ((zpow_mem hf i : f ^ i ∈ stab k) z).symm

/-! ## Cycle counts -/

variable [Fintype α]

/-- Number of cycles of `π`, fixed points included. -/
noncomputable def numCycles (π : Perm α) : ℕ := Nat.card (Quotient (SameCycle.setoid π))

/-- Number of orbits of `⟨σ, τ⟩`: connected components of the hypermap. -/
noncomputable def numComp (σ τ : Perm α) : ℕ :=
  Nat.card (MulAction.orbitRel.Quotient (Subgroup.closure ({σ, τ} : Set (Perm α))) α)

theorem numCycles_le (π : Perm α) : numCycles π ≤ Nat.card α :=
  Nat.card_le_card_of_surjective _ Quotient.mk_surjective

theorem numCycles_one : numCycles (1 : Perm α) = Nat.card α := by
  refine (Nat.card_eq_of_bijective (fun z : α => (⟦z⟧ : Quotient (SameCycle.setoid 1)))
    ⟨fun z w h => sameCycle_one.mp (Quotient.exact h), Quotient.mk_surjective⟩).symm

/-- Merging step: `a, b` in different cycles of `π` lie in one cycle of `swap a b * π`. -/
theorem sameCycle_swap_mul_of_not {π : Perm α} {a b : α} (h : ¬ SameCycle π a b) :
    SameCycle (swap a b * π) a b := by
  classical
  have hex : ∃ k, 0 < k ∧ (π ^ k) b = b :=
    ⟨orderOf π, orderOf_pos π, by rw [pow_orderOf_eq_one]; rfl⟩
  have hk0 : 0 < Nat.find hex := (Nat.find_spec hex).1
  have hkb : (π ^ Nat.find hex) b = b := (Nat.find_spec hex).2
  have hstep : ∀ j, j < Nat.find hex → ((swap a b * π) ^ j) b = (π ^ j) b := by
    intro j
    induction j with
    | zero => intro _; rfl
    | succ j ih =>
      intro hj
      have e : π ((π ^ j) b) = (π ^ (j + 1)) b := by rw [pow_succ', Perm.mul_apply]
      rw [pow_succ', Perm.mul_apply, ih (by omega), Perm.mul_apply, e]
      apply swap_apply_of_ne_of_ne
      · intro he
        exact h (SameCycle.symm (show SameCycle π b a from ⟨((j + 1 : ℕ) : ℤ), by rw [zpow_natCast]; exact he⟩))
      · intro he
        exact Nat.find_min hex hj ⟨by omega, he⟩
  obtain ⟨k, hk⟩ : ∃ k, Nat.find hex = k + 1 := ⟨Nat.find hex - 1, by omega⟩
  have hfin : ((swap a b * π) ^ (k + 1)) b = a := by
    have e : π ((π ^ k) b) = (π ^ (k + 1)) b := by rw [pow_succ', Perm.mul_apply]
    rw [pow_succ', Perm.mul_apply, hstep k (by omega), Perm.mul_apply, e, ← hk, hkb,
      swap_apply_right]
  exact SameCycle.symm (show SameCycle (swap a b * π) b a from
    ⟨((k + 1 : ℕ) : ℤ), by rw [zpow_natCast]; exact hfin⟩)

/-- Splitting step: `a ≠ b` in one cycle of `π` lie in different cycles of `swap a b * π`. -/
theorem not_sameCycle_swap_mul_of_sameCycle {π : Perm α} {a b : α} (hne : a ≠ b)
    (h : SameCycle π a b) : ¬ SameCycle (swap a b * π) a b := by
  classical
  have hex : ∃ n, (π ^ n) a = b := by
    obtain ⟨i, hi⟩ := h
    refine ⟨(i % (orderOf π : ℤ)).toNat, ?_⟩
    have hpos : (0 : ℤ) < orderOf π := by exact_mod_cast orderOf_pos π
    have hnn : 0 ≤ i % (orderOf π : ℤ) := Int.emod_nonneg _ hpos.ne'
    rw [← zpow_natCast, Int.toNat_of_nonneg hnn, zpow_mod_orderOf, hi]
  have hn0 : 0 < Nat.find hex := by
    rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | h0
    · have := Nat.find_spec hex; rw [h0, pow_zero, Perm.one_apply] at this; exact absurd this hne
    · exact h0
  have hnb : (π ^ Nat.find hex) a = b := Nat.find_spec hex
  have hstep : ∀ j, j < Nat.find hex → ((swap a b * π) ^ j) a = (π ^ j) a := by
    intro j
    induction j with
    | zero => intro _; rfl
    | succ j ih =>
      intro hj
      have e : π ((π ^ j) a) = (π ^ (j + 1)) a := by rw [pow_succ', Perm.mul_apply]
      rw [pow_succ', Perm.mul_apply, ih (by omega), Perm.mul_apply, e]
      apply swap_apply_of_ne_of_ne
      · intro he
        apply Nat.find_min hex (show Nat.find hex - (j + 1) < Nat.find hex by omega)
        have : (π ^ Nat.find hex) a = (π ^ (Nat.find hex - (j + 1))) ((π ^ (j + 1)) a) := by
          rw [← Perm.mul_apply, ← pow_add, Nat.sub_add_cancel (by omega)]
        rw [he] at this
        exact this.symm.trans hnb
      · exact Nat.find_min hex hj
  obtain ⟨k, hk⟩ : ∃ k, Nat.find hex = k + 1 := ⟨Nat.find hex - 1, by omega⟩
  have hper : ((swap a b * π) ^ (k + 1)) a = a := by
    have e : π ((π ^ k) a) = (π ^ (k + 1)) a := by rw [pow_succ', Perm.mul_apply]
    rw [pow_succ', Perm.mul_apply, hstep k (by omega), Perm.mul_apply, e, ← hk, hnb,
      swap_apply_right]
  rintro ⟨i, hi⟩
  set p := swap a b * π
  have hfix : ∀ m : ℕ, (p ^ (m * (k + 1))) a = a := by
    intro m
    rw [pow_mul']
    exact pow_apply_eq_self_of_apply_eq_self hper m
  have hzfix : ∀ m : ℤ, (p ^ (m * ((k + 1 : ℕ) : ℤ))) a = a := by
    intro m
    rcases Int.eq_nat_or_neg m with ⟨m, rfl | rfl⟩
    · rw [← Nat.cast_mul, zpow_natCast, hfix]
    · rw [neg_mul, zpow_neg, ← Nat.cast_mul, zpow_natCast, Perm.inv_eq_iff_eq, hfix]
  have hpos : (0 : ℤ) < ((k + 1 : ℕ) : ℤ) := by positivity
  have hmod : (p ^ (i % ((k + 1 : ℕ) : ℤ))) a = b := by
    have hdec : i = i % ((k + 1 : ℕ) : ℤ) + (i / ((k + 1 : ℕ) : ℤ)) * ((k + 1 : ℕ) : ℤ) := by
      rw [mul_comm]; exact (Int.emod_add_mul_ediv i _).symm
    rw [hdec, zpow_add, Perm.mul_apply, hzfix] at hi
    exact hi
  have hnn : 0 ≤ i % ((k + 1 : ℕ) : ℤ) := Int.emod_nonneg _ hpos.ne'
  have hlt : (i % ((k + 1 : ℕ) : ℤ)).toNat < k + 1 := by
    have := Int.emod_lt_of_pos i hpos
    omega
  rw [← Int.toNat_of_nonneg hnn, zpow_natCast, hstep _ (by omega)] at hmod
  exact Nat.find_min hex (by omega) hmod

/-- Merging two cycles removes one. -/
theorem numCycles_swap_mul_of_not_sameCycle {π : Perm α} {a b : α} (h : ¬ SameCycle π a b) :
    numCycles (swap a b * π) + 1 = numCycles π := by
  have hab := sameCycle_swap_mul_of_not h
  -- `π` steps stay inside cycles of `swap a b * π`
  have hπ : π ∈ stab (Quotient.mk (SameCycle.setoid (swap a b * π))) := by
    intro u
    have := key_swap_mul (r := SameCycle.setoid (swap a b * π)) (a := a) (b := b)
      (swap a b * π) (fun u => (sameCycle_apply_right).mpr (SameCycle.refl _ u)) u
    rw [swap_mul_self_mul, key_eq_mk_of_rel hab, key_eq_mk_of_rel hab] at this
    exact this
  have hle : ∀ z w, SameCycle π z w → SameCycle (swap a b * π) z w :=
    fun z w hzw => Quotient.exact (eq_of_sameCycle hπ hzw)
  have hstab : swap a b * π ∈ stab (key (SameCycle.setoid π) a b) :=
    fun u => key_swap_mul π (fun u => (sameCycle_apply_right).mpr (SameCycle.refl _ u)) u
  have := card_quot_of_key (r := SameCycle.setoid π) (r' := SameCycle.setoid (swap a b * π))
    hle hab (fun z w hzw => eq_of_sameCycle hstab hzw)
  have hn : ¬ (SameCycle.setoid π) a b := h
  rw [if_neg hn] at this
  exact this.symm

/-- Splitting a cycle adds one. -/
theorem numCycles_swap_mul_of_sameCycle {π : Perm α} {a b : α} (hne : a ≠ b)
    (h : SameCycle π a b) : numCycles (swap a b * π) = numCycles π + 1 := by
  have := numCycles_swap_mul_of_not_sameCycle (not_sameCycle_swap_mul_of_sameCycle hne h)
  rw [swap_mul_self_mul] at this
  exact this.symm

/-! ## Components -/

/-- The orbit relation of `⟨σ, τ⟩`. -/
abbrev compRel (σ τ : Perm α) : Setoid α :=
  MulAction.orbitRel (Subgroup.closure ({σ, τ} : Set (Perm α))) α

theorem compRel_of_stab {β : Type*} {k : α → β} {σ τ : Perm α} (hσ : σ ∈ stab k)
    (hτ : τ ∈ stab k) {z w : α} (h : compRel σ τ z w) : k z = k w := by
  have hle : Subgroup.closure ({σ, τ} : Set (Perm α)) ≤ stab k := by
    rw [Subgroup.closure_le]
    rintro g (rfl | rfl)
    · exact hσ
    · exact hτ
  rw [MulAction.orbitRel_apply, MulAction.mem_orbit_iff] at h
  obtain ⟨⟨g, hg⟩, rfl⟩ := h
  exact hle hg w

theorem compRel_of_mem {σ τ g : Perm α} (hg : g ∈ Subgroup.closure ({σ, τ} : Set (Perm α)))
    (z : α) : compRel σ τ z (g z) := by
  rw [MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
  exact ⟨⟨g⁻¹, inv_mem hg⟩, by simp [Subgroup.smul_def, Perm.smul_def]⟩

theorem compRel_of_sameCycle {σ τ g : Perm α}
    (hg : g ∈ Subgroup.closure ({σ, τ} : Set (Perm α))) {z w : α} (h : SameCycle g z w) :
    compRel σ τ z w := by
  have hs : g ∈ stab (Quotient.mk (compRel σ τ)) :=
    fun u => (Quotient.sound (compRel_of_mem hg u)).symm
  exact Quotient.exact (eq_of_sameCycle hs h)

theorem numComp_one (σ : Perm α) : numComp σ 1 = numCycles σ := by
  have hσ : σ ∈ Subgroup.closure ({σ, 1} : Set (Perm α)) :=
    Subgroup.subset_closure (by simp)
  have hiff : ∀ z w, compRel σ 1 z w ↔ SameCycle σ z w := by
    intro z w
    constructor
    · intro h
      have hs : σ ∈ stab (Quotient.mk (SameCycle.setoid σ)) :=
        fun u => (Quotient.sound ((sameCycle_apply_right).mpr (SameCycle.refl σ u))).symm
      exact Quotient.exact (compRel_of_stab hs (one_mem _) h)
    · exact compRel_of_sameCycle hσ
  exact Nat.card_congr (Quotient.congrRight hiff)

open Classical in
/-- Peeling `τ = swap x y * τ₁` (with `y = τ x`) changes the component count by the
indicator that `x, y` are separated in `⟨σ, τ₁⟩`. -/
theorem numComp_peel (σ τ : Perm α) (x : α) :
    numComp σ (swap x (τ x) * τ) =
      numComp σ τ + if compRel σ (swap x (τ x) * τ) x (τ x) then 0 else 1 := by
  set τ₁ := swap x (τ x) * τ
  have hτ : τ = swap x (τ x) * τ₁ := (swap_mul_self_mul _ _ _).symm
  have hτmem : τ ∈ Subgroup.closure ({σ, τ} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hσmem : σ ∈ Subgroup.closure ({σ, τ} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hxy : compRel σ τ x (τ x) := compRel_of_mem hτmem x
  -- `r ≤ r'`
  have hle : ∀ z w, compRel σ τ₁ z w → compRel σ τ z w := by
    intro z w h
    have hs1 : σ ∈ stab (Quotient.mk (compRel σ τ)) :=
      fun u => (Quotient.sound (compRel_of_mem hσmem u)).symm
    have hs2 : τ₁ ∈ stab (Quotient.mk (compRel σ τ)) := by
      intro u
      have := key_swap_mul (r := compRel σ τ) (a := x) (b := τ x) τ (compRel_of_mem hτmem) u
      rw [key_eq_mk_of_rel hxy, key_eq_mk_of_rel hxy] at this
      exact this
    exact Quotient.exact (compRel_of_stab hs1 hs2 h)
  have hσ1 : σ ∈ Subgroup.closure ({σ, τ₁} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hτ1 : τ₁ ∈ Subgroup.closure ({σ, τ₁} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hk1 : σ ∈ stab (key (compRel σ τ₁) x (τ x)) := by
    intro u
    have h := compRel_of_mem hσ1 u
    by_cases hub : compRel σ τ₁ u (τ x)
    · rw [key_of_rel hub, key_of_rel (rt (rs h) hub)]
    · have : ¬ compRel σ τ₁ (σ u) (τ x) := fun h' => hub (rt h h')
      rw [key_of_not_rel hub, key_of_not_rel this]; exact Quotient.sound (rs h)
  have hk2 : τ ∈ stab (key (compRel σ τ₁) x (τ x)) := by
    intro u
    have := key_swap_mul (r := compRel σ τ₁) (a := x) (b := τ x) τ₁ (compRel_of_mem hτ1) u
    rwa [← hτ] at this
  exact card_quot_of_key (r := compRel σ τ₁) (r' := compRel σ τ) hle hxy
    (fun z w h => compRel_of_stab hk1 hk2 h)

/-! ## The Euler relation -/

/-- **Euler relation for hypermaps.** `V + E + F − D = 2κ − 2g` with `g` a natural number:
the genus of a hypermap is never negative. -/
theorem euler (σ τ : Perm α) :
    ∃ g : ℕ, numCycles σ + numCycles τ + numCycles (σ * τ) + 2 * g =
      Nat.card α + 2 * numComp σ τ := by
  suffices H : ∀ m, ∀ τ : Perm α, Nat.card α - numCycles τ = m →
      ∃ g : ℕ, numCycles σ + numCycles τ + numCycles (σ * τ) + 2 * g =
        Nat.card α + 2 * numComp σ τ from H _ τ rfl
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro τ hm
  by_cases hτ1 : τ = 1
  · subst hτ1
    refine ⟨0, ?_⟩
    rw [numCycles_one, mul_one, numComp_one]
    omega
  obtain ⟨x, hx⟩ : ∃ x, τ x ≠ x := by
    by_contra hc
    push_neg at hc
    exact hτ1 (Perm.ext hc)
  set y := τ x with hy
  have hxy : x ≠ y := fun e => hx e.symm
  set τ₁ := swap x y * τ with hτ₁
  have hτeq : τ = swap x y * τ₁ := (swap_mul_self_mul _ _ _).symm
  have hsplit : numCycles τ₁ = numCycles τ + 1 :=
    numCycles_swap_mul_of_sameCycle hxy ⟨1, by simp [hy]⟩
  have hle1 := numCycles_le τ₁
  obtain ⟨g₁, hg₁⟩ := ih (Nat.card α - numCycles τ₁) (by omega) τ₁ rfl
  have hcomp := numComp_peel σ τ x
  rw [← hy, ← hτ₁] at hcomp
  have hστ : σ * τ = swap (σ x) (σ y) * (σ * τ₁) := by
    rw [hτeq, swap_apply_apply]; simp [mul_assoc]
  have hσne : σ x ≠ σ y := fun e => hxy (σ.injective e)
  have hσ1 : σ ∈ Subgroup.closure ({σ, τ₁} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hστ1 : σ * τ₁ ∈ Subgroup.closure ({σ, τ₁} : Set (Perm α)) :=
    mul_mem hσ1 (Subgroup.subset_closure (by simp))
  by_cases hsep : compRel σ τ₁ x y
  · rw [if_pos hsep, add_zero] at hcomp
    by_cases hsc : SameCycle (σ * τ₁) (σ x) (σ y)
    · have := numCycles_swap_mul_of_sameCycle hσne hsc
      rw [← hστ] at this
      exact ⟨g₁, by omega⟩
    · have := numCycles_swap_mul_of_not_sameCycle hsc
      rw [← hστ] at this
      exact ⟨g₁ + 1, by omega⟩
  · rw [if_neg hsep] at hcomp
    have hsc : ¬ SameCycle (σ * τ₁) (σ x) (σ y) := by
      intro h
      have h1 := compRel_of_sameCycle hστ1 h
      have hx' : compRel σ τ₁ x (σ x) := compRel_of_mem hσ1 x
      have hy' : compRel σ τ₁ y (σ y) := compRel_of_mem hσ1 y
      exact hsep (rt hx' (rt h1 (rs hy')))
    have := numCycles_swap_mul_of_not_sameCycle hsc
    rw [← hστ] at this
    exact ⟨g₁, by omega⟩

end QOU.MathlibExt.HypermapEuler

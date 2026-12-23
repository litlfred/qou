/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlanePaths

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Sheets over the plane

A surface in space, bounded by a link, and in general position over the plane, is seen from above as finitely many triangles `R T` with
heights `z T` and orientation signs `s T`. `Sheets` records what is used of this picture, near each point off a finite set `Z`:
the point lies on no edge, or on one interior edge, or on one boundary edge.

* `Sheets.lvl T p`: the signed number of sheets above the sheet `T` at `p`.
* `Sheets.sweep`: the signed sum of the sheets in a set `C`, each with its value `g T p` placed at its level.
* `sum_level`: the levels of the sheets over a point fill the interval between `0` and their signed number.
* `Sheets.shift_eq`: the jump of `sweep` across a strand, corrected by the colour of the strand, does not change if sheets below the
  strand are left out.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

/-- **Sheets over the plane** and their boundary strands. -/
structure Sheets (τ Φ : Type*) where
  /-- The region under the open triangle `T`. -/
  R : τ → Set (ℝ × ℝ)
  dec : ∀ T p, Decidable (p ∈ R T)
  isOpen : ∀ T, IsOpen (R T)
  convex : ∀ T, Convex ℝ (R T)
  /-- The height of the triangle `T`. -/
  z : τ → ℝ × ℝ → ℝ
  /-- The orientation sign. -/
  s : τ → ℤ
  /-- The strands run from `t f` to `h f`. -/
  t : Φ → ℝ × ℝ
  h : Φ → ℝ × ℝ
  /-- The point lies on an interior edge, common to the two triangles. -/
  edge : ℝ × ℝ → τ → τ → Prop
  /-- The strand `f` lies above the triangle `T` somewhere. -/
  abv : Φ → τ → Bool
  /-- The points off all edges. -/
  W : Set (ℝ × ℝ)
  /-- The exceptional points. -/
  Z : Set (ℝ × ℝ)
  sign : ∀ T, s T = 1 ∨ s T = -1
  hW : OffLines W
  hZ : Z.Finite
  hZW : ∀ z ∈ Z, z ∉ W
  side_ne : ∀ p ∈ W, ∀ f, side (t f) (h f) p ≠ 0

namespace Sheets

variable {τ Φ : Type*} (S : Sheets τ Φ)

instance (T : τ) (p : ℝ × ℝ) : Decidable (p ∈ S.R T) := S.dec T p

/-- `P` holds at all points of `W` near `x`. -/
def Ev (x : ℝ × ℝ) (P : ℝ × ℝ → Prop) : Prop := ∀ᶠ y in nhds x, y ∈ S.W → P y

/-- The region `R T` contains `x`, or no point near `x`. -/
def Stable (x : ℝ × ℝ) (T : τ) : Prop := x ∈ S.R T ∨ S.Ev x fun y => y ∉ S.R T

/-- Near `x` the sheet `T` lies below `T'`. -/
def Lt (x : ℝ × ℝ) (T T' : τ) : Prop := S.Ev x fun y => y ∈ S.R T → y ∈ S.R T' → S.z T y < S.z T' y

/-- Distinct sheets keep their order near `x`. -/
def Ordered (x : ℝ × ℝ) : Prop := ∀ T T', T ≠ T' → S.Lt x T T' ∨ S.Lt x T' T

/-- `x` lies on no edge. -/
def Regular (x : ℝ × ℝ) : Prop := (∀ T, S.Stable x T) ∧ ∀ f, x ∉ segment ℝ (S.t f) (S.h f)

/-- `x` lies on one edge, common to the triangles `T₀` and `T₁`. -/
structure Interior (x : ℝ × ℝ) (T₀ T₁ : τ) : Prop where
  ne : T₀ ≠ T₁
  edge : S.edge x T₀ T₁
  off : ∀ f, x ∉ segment ℝ (S.t f) (S.h f)
  stable : ∀ T, T ≠ T₀ → T ≠ T₁ → S.Stable x T
  together : ∀ T, T ≠ T₀ → T ≠ T₁ → (S.Lt x T T₀ ∧ S.Lt x T T₁) ∨ (S.Lt x T₀ T ∧ S.Lt x T₁ T)
  pair : (S.s T₀ = S.s T₁ ∧ S.Ev x fun y => (y ∈ S.R T₀ ↔ y ∉ S.R T₁)) ∨
    (S.s T₁ = -S.s T₀ ∧ S.Ev x fun y => (y ∈ S.R T₀ ↔ y ∈ S.R T₁))

/-- `x` lies on one edge, a boundary edge of the triangle `T₀`, and there on the strand `f`. -/
structure Boundary (x : ℝ × ℝ) (T₀ : τ) (f : Φ) : Prop where
  mem : x ∈ openSegment ℝ (S.t f) (S.h f)
  stable : ∀ T, T ≠ T₀ → S.Stable x T
  near : S.Ev x fun y => (y ∈ S.R T₀ ↔ 0 < (S.s T₀ : ℝ) * side (S.t f) (S.h f) y)
  own : S.abv f T₀ = false
  above : ∀ T, T ≠ T₀ → (S.abv f T = true ∧ S.Lt x T T₀) ∨ (S.abv f T = false ∧ S.Lt x T₀ T)

variable {S}

lemma Ev.and {x : ℝ × ℝ} {P Q : ℝ × ℝ → Prop} (h : S.Ev x P) (h' : S.Ev x Q) : S.Ev x fun y => P y ∧ Q y := by
  filter_upwards [h, h'] with y h1 h2 hy using ⟨h1 hy, h2 hy⟩

lemma Ev.mono {x : ℝ × ℝ} {P Q : ℝ × ℝ → Prop} (h : S.Ev x P) (h' : ∀ y, P y → Q y) : S.Ev x Q := by
  filter_upwards [h] with y h1 hy using h' y (h1 hy)

lemma Ev.of_forall {x : ℝ × ℝ} {P : ℝ × ℝ → Prop} (h : ∀ y, P y) : S.Ev x P := Filter.Eventually.of_forall fun y _ => h y

lemma Stable.ev {x : ℝ × ℝ} {T : τ} (h : S.Stable x T) : S.Ev x (fun y => y ∈ S.R T) ∨ S.Ev x fun y => y ∉ S.R T :=
  h.imp_left fun h => Filter.mem_of_superset ((S.isOpen T).mem_nhds h) fun _ hy _ => hy

lemma ev_all [Finite τ] {x : ℝ × ℝ} {P : τ → ℝ × ℝ → Prop} (h : ∀ T, S.Ev x (P T)) : S.Ev x fun y => ∀ T, P T y := by
  have := Filter.eventually_all.2 h
  filter_upwards [this] with y h1 hy T using h1 T hy

variable (S) [Fintype τ] [DecidableEq τ]

/-- The signed number of the sheets in `C` over `p`. -/
def num (C : Finset τ) (p : ℝ × ℝ) : ℤ := ∑ T ∈ C, if p ∈ S.R T then S.s T else 0

/-- The signed number of the sheets above `T` at `p`. -/
noncomputable def up (T : τ) (p : ℝ × ℝ) : ℤ := ∑ T', if p ∈ S.R T' ∧ S.z T p < S.z T' p then S.s T' else 0

/-- **The level** of the sheet `T` at `p`. -/
noncomputable def lvl (T : τ) (p : ℝ × ℝ) : ℤ := S.up T p + (S.s T - 1) / 2

variable {F : Type*} [AddCommGroup F]

/-- The value `g T p` of the sheet `T`, placed at its level. -/
noncomputable def cell (g : τ → ℝ × ℝ → F) (T : τ) (p : ℝ × ℝ) (k : ℤ) : F := if k + S.lvl T p = 0 then g T p else 0

/-- **The signed sum of the sheets in `C`**, each with its value at its level. -/
noncomputable def sweep (g : τ → ℝ × ℝ → F) (C : Finset τ) (p : ℝ × ℝ) (k : ℤ) : F :=
  ∑ T ∈ C, if p ∈ S.R T then S.s T • S.cell g T p k else 0

/-- The levels of the sheets over a point, from the top down. -/
lemma sum_level (w : τ → ℝ) (k M : ℤ) (B : Finset τ) (hw : ∀ T ∈ B, ∀ T' ∈ B, T ≠ T' → w T ≠ w T') :
    ∑ T ∈ B, (if k + ((M + ∑ T' ∈ B, if w T < w T' then S.s T' else 0) + (S.s T - 1) / 2) = 0 then S.s T else 0) =
      (if 0 < k + (M + ∑ T ∈ B, S.s T) then 1 else 0) - if 0 < k + M then 1 else 0 := by
  induction B using Finset.induction_on_min_value w with
  | h0 => simp
  | step a B ha hle ih =>
    have hlt : ∀ T ∈ B, w a < w T := fun T hT => lt_of_le_of_ne (hle T hT)
      (hw a (Finset.mem_insert_self _ _) T (Finset.mem_insert_of_mem hT) fun e => ha (e ▸ hT))
    have ih := ih fun T hT T' hT' => hw T (Finset.mem_insert_of_mem hT) T' (Finset.mem_insert_of_mem hT')
    have e1 : ∑ T ∈ B, (if k + ((M + ∑ T' ∈ insert a B, if w T < w T' then S.s T' else 0) + (S.s T - 1) / 2) = 0 then S.s T else 0) =
        ∑ T ∈ B, (if k + ((M + ∑ T' ∈ B, if w T < w T' then S.s T' else 0) + (S.s T - 1) / 2) = 0 then S.s T else 0) := by
      refine Finset.sum_congr rfl fun T hT => ?_
      rw [Finset.sum_insert ha, if_neg (hlt T hT).not_gt, zero_add]
    have e2 : (∑ T' ∈ insert a B, if w a < w T' then S.s T' else 0) = ∑ T ∈ B, S.s T := by
      rw [Finset.sum_insert ha, if_neg (lt_irrefl _), zero_add]
      exact Finset.sum_congr rfl fun T hT => if_pos (hlt T hT)
    rw [Finset.sum_insert ha, e1, e2, ih, Finset.sum_insert ha]
    generalize ∑ T ∈ B, S.s T = m
    rcases S.sign a with h | h <;> rw [h] <;> norm_num <;> split_ifs <;> omega

/-! ## Sums that are constant near a point -/

variable {S} {x : ℝ × ℝ}

lemma sum_ev {G : Type*} [AddCommMonoid G] (C : Finset τ) {A : ℝ × ℝ → Prop} {f : τ → ℝ × ℝ → G}
    (h : ∀ T ∈ C, ∃ m, S.Ev x fun y => A y → f T y = m) : ∃ m, S.Ev x fun y => A y → ∑ T ∈ C, f T y = m := by
  induction C using Finset.cons_induction with
  | empty => exact ⟨0, .of_forall fun y _ => rfl⟩
  | cons T C hT ih =>
    obtain ⟨m, hm⟩ := ih fun T' hT' => h T' (Finset.mem_cons_of_mem hT')
    obtain ⟨n, hn⟩ := h T (Finset.mem_cons_self _ _)
    exact ⟨n + m, (hn.and hm).mono fun y hy hA => by rw [Finset.sum_cons, hy.1 hA, hy.2 hA]⟩

/-- The contribution of `T'` to `up T`. -/
noncomputable def term (S : Sheets τ Φ) (T T' : τ) (y : ℝ × ℝ) : ℤ := if y ∈ S.R T' ∧ S.z T y < S.z T' y then S.s T' else 0

lemma term_self (T : τ) (y : ℝ × ℝ) : S.term T T y = 0 := if_neg fun h => lt_irrefl _ h.2

lemma term_of_lt {T T' : τ} {y : ℝ × ℝ} (h : y ∈ S.R T' → S.z T y < S.z T' y) :
    S.term T T' y = if y ∈ S.R T' then S.s T' else 0 := by
  unfold term
  by_cases h' : y ∈ S.R T'
  · rw [if_pos ⟨h', h h'⟩, if_pos h']
  · rw [if_neg fun h1 => h' h1.1, if_neg h']

lemma term_of_gt {T T' : τ} {y : ℝ × ℝ} (h : y ∈ S.R T' → S.z T' y < S.z T y) : S.term T T' y = 0 :=
  if_neg fun h1 => lt_asymm h1.2 (h h1.1)

lemma Stable.ite {G : Type*} {T : τ} (h : S.Stable x T) (a b : G) : ∃ m, S.Ev x fun y => (if y ∈ S.R T then a else b) = m := by
  rcases h.ev with h | h
  · exact ⟨a, h.mono fun y hy => if_pos hy⟩
  · exact ⟨b, h.mono fun y hy => if_neg hy⟩

lemma term_const (T T' : τ) (hs : S.Stable x T') (ho : S.Ordered x) : ∃ m, S.Ev x fun y => y ∈ S.R T → S.term T T' y = m := by
  by_cases e : T = T'
  · subst e; exact ⟨0, .of_forall fun y _ => term_self T y⟩
  rcases ho T T' e with h | h
  · obtain ⟨m, hm⟩ := hs.ite (S.s T') 0
    exact ⟨m, (hm.and h).mono fun y hy hT => by rw [term_of_lt (hy.2 hT), hy.1]⟩
  · exact ⟨0, h.mono fun y hy hT => term_of_gt fun h' => hy h' hT⟩

lemma up_eq (T : τ) (y : ℝ × ℝ) : S.up T y = ∑ T', S.term T T' y := rfl

/-- A sheet that lies on one side of both sheets at an interior edge. -/
lemma term_const₂ {T₀ T₁ T : τ} (hI : S.Interior x T₀ T₁) (h0 : T ≠ T₀) (h1 : T ≠ T₁) :
    ∃ m, S.Ev x (fun y => y ∈ S.R T₀ → S.term T₀ T y = m) ∧ S.Ev x fun y => y ∈ S.R T₁ → S.term T₁ T y = m := by
  rcases hI.together T h0 h1 with ⟨k1, k2⟩ | ⟨k1, k2⟩
  · exact ⟨0, k1.mono fun y hy h => term_of_gt fun h' => hy h' h, k2.mono fun y hy h => term_of_gt fun h' => hy h' h⟩
  · obtain ⟨m, hm⟩ := (hI.stable T h0 h1).ite (S.s T) 0
    exact ⟨m, (hm.and k1).mono fun y hy hT => by rw [term_of_lt (hy.2 hT), hy.1],
      (hm.and k2).mono fun y hy hT => by rw [term_of_lt (hy.2 hT), hy.1]⟩

lemma sum_pair {G : Type*} [AddCommMonoid G] {T₀ T₁ : τ} (hne : T₀ ≠ T₁) (f : τ → G) :
    ∑ T, f T = f T₀ + (f T₁ + ∑ T ∈ (Finset.univ.erase T₀).erase T₁, f T) := by
  rw [Finset.add_sum_erase _ _ (Finset.mem_erase.2 ⟨hne.symm, Finset.mem_univ _⟩), Finset.add_sum_erase _ _ (Finset.mem_univ _)]

lemma Interior.pair_const {T₀ T₁ : τ} (hI : S.Interior x T₀ T₁) :
    ∃ m, S.Ev x fun y => (if y ∈ S.R T₀ then S.s T₀ else 0) + (if y ∈ S.R T₁ then S.s T₁ else 0) = m := by
  rcases hI.pair with ⟨e, h⟩ | ⟨e, h⟩
  · refine ⟨S.s T₀, h.mono fun y hy => ?_⟩
    by_cases h' : y ∈ S.R T₁
    · rw [if_neg (fun h1 => hy.1 h1 h'), if_pos h', zero_add, e]
    · rw [if_pos (hy.2 h'), if_neg h', add_zero]
  · refine ⟨0, h.mono fun y hy => ?_⟩
    by_cases h' : y ∈ S.R T₁
    · rw [if_pos (hy.2 h'), if_pos h', e, add_neg_cancel]
    · rw [if_neg (fun h1 => h' (hy.1 h1)), if_neg h', add_zero]

/-- **The level is constant** near a point on no edge or on an interior edge. -/
lemma lvl_const (ho : S.Ordered x) (hx : S.Regular x ∨ ∃ T₀ T₁, S.Interior x T₀ T₁) (T : τ) :
    ∃ m, S.Ev x fun y => y ∈ S.R T → S.lvl T y = m := by
  suffices h : ∃ m, S.Ev x fun y => y ∈ S.R T → S.up T y = m by
    obtain ⟨m, hm⟩ := h
    exact ⟨m + (S.s T - 1) / 2, hm.mono fun y hy hT => by unfold lvl; rw [hy hT]⟩
  rcases hx with hx | ⟨T₀, T₁, hI⟩
  · exact sum_ev _ fun T' _ => term_const T T' (hx.1 T') ho
  obtain ⟨m, hm⟩ : ∃ m, S.Ev x fun y => y ∈ S.R T → ∑ T' ∈ (Finset.univ.erase T₀).erase T₁, S.term T T' y = m :=
    sum_ev _ fun T' hT' => term_const T T'
      (hI.stable T' (Finset.ne_of_mem_erase (Finset.mem_of_mem_erase hT')) (Finset.ne_of_mem_erase hT')) ho
  suffices h : ∃ n, S.Ev x fun y => y ∈ S.R T → S.term T T₀ y + S.term T T₁ y = n by
    obtain ⟨n, hn⟩ := h
    exact ⟨n + m, (hn.and hm).mono fun y hy hT => by rw [up_eq, sum_pair hI.ne, ← add_assoc, hy.1 hT, hy.2 hT]⟩
  by_cases e0 : T = T₀
  · subst e0
    rcases hI.pair with ⟨-, h⟩ | ⟨-, h⟩
    · exact ⟨0, h.mono fun y hy hT => by rw [term_self, term, if_neg fun h1 => hy.1 hT h1.1, add_zero]⟩
    · rcases ho T T₁ hI.ne with h' | h'
      · exact ⟨S.s T₁, (h.and h').mono fun y hy hT => by rw [term_self, term_of_lt (hy.2 hT), if_pos (hy.1.1 hT), zero_add]⟩
      · exact ⟨0, h'.mono fun y hy hT => by rw [term_self, term_of_gt fun h1 => hy h1 hT, add_zero]⟩
  by_cases e1 : T = T₁
  · subst e1
    rcases hI.pair with ⟨-, h⟩ | ⟨-, h⟩
    · exact ⟨0, h.mono fun y hy hT => by rw [term_self, term, if_neg fun h1 => hy.1 h1.1 hT, add_zero]⟩
    · rcases ho T T₀ hI.ne.symm with h' | h'
      · exact ⟨S.s T₀, (h.and h').mono fun y hy hT => by rw [term_self, term_of_lt (hy.2 hT), if_pos (hy.1.2 hT), add_zero]⟩
      · exact ⟨0, h'.mono fun y hy hT => by rw [term_self, term_of_gt fun h1 => hy h1 hT, add_zero]⟩
  rcases hI.together T e0 e1 with ⟨k1, k2⟩ | ⟨k1, k2⟩
  · obtain ⟨n, hn⟩ := hI.pair_const
    exact ⟨n, ((hn.and k1).and k2).mono fun y hy hT => by rw [term_of_lt (hy.1.2 hT), term_of_lt (hy.2 hT), hy.1.1]⟩
  · exact ⟨0, (k1.and k2).mono fun y hy hT => by
      rw [term_of_gt fun h' => hy.1 h' hT, term_of_gt fun h' => hy.2 h' hT, add_zero]⟩

/-- **The two sheets at an interior edge have the same level.** -/
lemma lvl_pair (ho : S.Ordered x) {T₀ T₁ : τ} (hI : S.Interior x T₀ T₁) :
    ∃ m, S.Ev x (fun y => y ∈ S.R T₀ → S.lvl T₀ y = m) ∧ S.Ev x fun y => y ∈ S.R T₁ → S.lvl T₁ y = m := by
  have key : ∀ T : τ, ∃ m, T ≠ T₀ → T ≠ T₁ → S.Ev x (fun y => y ∈ S.R T₀ → S.term T₀ T y = m) ∧
      S.Ev x fun y => y ∈ S.R T₁ → S.term T₁ T y = m := fun T => by
    by_cases h0 : T = T₀
    · exact ⟨0, fun h => absurd h0 h⟩
    by_cases h1 : T = T₁
    · exact ⟨0, fun _ h => absurd h1 h⟩
    obtain ⟨m, hm⟩ := term_const₂ hI h0 h1
    exact ⟨m, fun _ _ => hm⟩
  choose m hm using key
  set M := ∑ T ∈ (Finset.univ.erase T₀).erase T₁, m T with hM
  have mem : ∀ T ∈ (Finset.univ.erase T₀).erase T₁, T ≠ T₀ ∧ T ≠ T₁ := fun T hT =>
    ⟨Finset.ne_of_mem_erase (Finset.mem_of_mem_erase hT), Finset.ne_of_mem_erase hT⟩
  have k0 : S.Ev x fun y => y ∈ S.R T₀ → ∑ T ∈ (Finset.univ.erase T₀).erase T₁, S.term T₀ T y = M :=
    (ev_all (P := fun T y => T ≠ T₀ → T ≠ T₁ → y ∈ S.R T₀ → S.term T₀ T y = m T) fun T => by
      by_cases h : T ≠ T₀ ∧ T ≠ T₁
      · exact (hm T h.1 h.2).1.mono fun y hy _ _ => hy
      · exact .of_forall fun y h0 h1 => absurd ⟨h0, h1⟩ h).mono fun y hy hT =>
      Finset.sum_congr rfl fun T h => hy T (mem T h).1 (mem T h).2 hT
  have k1 : S.Ev x fun y => y ∈ S.R T₁ → ∑ T ∈ (Finset.univ.erase T₀).erase T₁, S.term T₁ T y = M :=
    (ev_all (P := fun T y => T ≠ T₀ → T ≠ T₁ → y ∈ S.R T₁ → S.term T₁ T y = m T) fun T => by
      by_cases h : T ≠ T₀ ∧ T ≠ T₁
      · exact (hm T h.1 h.2).2.mono fun y hy _ _ => hy
      · exact .of_forall fun y h0 h1 => absurd ⟨h0, h1⟩ h).mono fun y hy hT =>
      Finset.sum_congr rfl fun T h => hy T (mem T h).1 (mem T h).2 hT
  have u0 : ∀ y, S.lvl T₀ y = S.term T₀ T₁ y + ∑ T ∈ (Finset.univ.erase T₀).erase T₁, S.term T₀ T y + (S.s T₀ - 1) / 2 :=
    fun y => by rw [lvl, up_eq, sum_pair hI.ne, term_self, zero_add]
  have u1 : ∀ y, S.lvl T₁ y = S.term T₁ T₀ y + ∑ T ∈ (Finset.univ.erase T₀).erase T₁, S.term T₁ T y + (S.s T₁ - 1) / 2 :=
    fun y => by rw [lvl, up_eq, sum_pair hI.ne, term_self, zero_add]
  rcases hI.pair with ⟨e, h⟩ | ⟨e, h⟩
  · refine ⟨M + (S.s T₀ - 1) / 2, (h.and k0).mono fun y hy hT => ?_, (h.and k1).mono fun y hy hT => ?_⟩
    · rw [u0, hy.2 hT, term, if_neg fun h1 => hy.1.1 hT h1.1, zero_add]
    · rw [u1, hy.2 hT, term, if_neg fun h1 => hy.1.1 h1.1 hT, zero_add, e]
  · rcases ho T₀ T₁ hI.ne with h' | h'
    · refine ⟨M + (S.s T₁ - 1) / 2, ((h.and k0).and h').mono fun y hy hT => ?_, ((h.and k1).and h').mono fun y hy hT => ?_⟩
      · rw [u0, hy.1.2 hT, term_of_lt (hy.2 hT), if_pos (hy.1.1.1 hT), e]
        rcases S.sign T₀ with h | h <;> rw [h] <;> omega
      · rw [u1, hy.1.2 hT, term_of_gt (fun h1 => hy.2 h1 hT), zero_add]
    · refine ⟨M + (S.s T₀ - 1) / 2, ((h.and k0).and h').mono fun y hy hT => ?_, ((h.and k1).and h').mono fun y hy hT => ?_⟩
      · rw [u0, hy.1.2 hT, term_of_gt (fun h1 => hy.2 h1 hT), zero_add]
      · rw [u1, hy.1.2 hT, term_of_lt (hy.2 hT), if_pos (hy.1.1.2 hT), e]
        rcases S.sign T₀ with h | h <;> rw [h] <;> omega

/-- The sheet at a boundary edge covers the left side with sign `1`, or the right side with sign `-1`. -/
lemma Boundary.ite {T₀ : τ} {f : Φ} (hB : S.Boundary x T₀ f) :
    ∃ m, S.Ev x fun y => (if y ∈ S.R T₀ then S.s T₀ else 0) = m + if 0 < side (S.t f) (S.h f) y then 1 else 0 := by
  rcases S.sign T₀ with h | h
  · refine ⟨0, hB.near.mono fun y hy => ?_⟩
    rw [h, Int.cast_one, one_mul] at hy
    by_cases h' : y ∈ S.R T₀
    · rw [if_pos h', if_pos (hy.1 h'), h, zero_add]
    · rw [if_neg h', if_neg fun h1 => h' (hy.2 h1), zero_add]
  · refine ⟨-1, ?_⟩
    filter_upwards [hB.near] with y hy hW
    have hy := hy hW
    have h0 := S.side_ne y hW f
    rw [h] at hy
    by_cases h' : y ∈ S.R T₀
    · have := hy.1 h'
      rw [if_pos h', if_neg (by push_cast at this; linarith), h, add_zero]
    · have : ¬ side (S.t f) (S.h f) y < 0 := fun h1 => h' (hy.2 (by push_cast; linarith))
      rw [if_neg h', if_pos (lt_of_le_of_ne (not_lt.1 this) h0.symm)]; rfl

lemma sum_one {G : Type*} [AddCommMonoid G] (T₀ : τ) (f : τ → G) : ∑ T, f T = f T₀ + ∑ T ∈ Finset.univ.erase T₀, f T :=
  (Finset.add_sum_erase _ _ (Finset.mem_univ _)).symm

/-- **The level jumps by one** under a boundary edge. -/
lemma lvl_boundary (ho : S.Ordered x) {T₀ : τ} {f : Φ} (hB : S.Boundary x T₀ f) {T : τ} (hT : T ≠ T₀) (ha : S.abv f T = true) :
    ∃ m, S.Ev x fun y => y ∈ S.R T → S.lvl T y = m + if 0 < side (S.t f) (S.h f) y then 1 else 0 := by
  obtain ⟨m, hm⟩ : ∃ m, S.Ev x fun y => y ∈ S.R T → ∑ T' ∈ Finset.univ.erase T₀, S.term T T' y = m :=
    sum_ev _ fun T' hT' => term_const T T' (hB.stable T' (Finset.ne_of_mem_erase hT')) ho
  obtain ⟨n, hn⟩ := hB.ite
  rcases hB.above T hT with ⟨-, h⟩ | ⟨h, -⟩
  · refine ⟨n + m + (S.s T - 1) / 2, ((hm.and hn).and h).mono fun y hy hT => ?_⟩
    rw [lvl, up_eq, sum_one T₀, hy.1.1 hT, term_of_lt (hy.2 hT), hy.1.2]; ring
  · rw [ha] at h; exact absurd h (by decide)

lemma lvl_boundary' (ho : S.Ordered x) {T₀ : τ} {f : Φ} (hB : S.Boundary x T₀ f) {T : τ} (h : T = T₀ ∨ S.abv f T = false) :
    ∃ m, S.Ev x fun y => y ∈ S.R T → S.lvl T y = m := by
  obtain ⟨m, hm⟩ : ∃ m, S.Ev x fun y => y ∈ S.R T → ∑ T' ∈ Finset.univ.erase T₀, S.term T T' y = m :=
    sum_ev _ fun T' hT' => term_const T T' (hB.stable T' (Finset.ne_of_mem_erase hT')) ho
  suffices h : S.Ev x fun y => y ∈ S.R T → S.term T T₀ y = 0 from
    ⟨m + (S.s T - 1) / 2, (hm.and h).mono fun y hy hT => by rw [lvl, up_eq, sum_one T₀, hy.1 hT, hy.2 hT, zero_add]⟩
  by_cases e : T = T₀
  · subst e; exact .of_forall fun y _ => term_self T y
  rcases hB.above T e with ⟨h1, -⟩ | ⟨-, h1⟩
  · rw [h.resolve_left e] at h1; exact absurd h1 (by decide)
  · exact h1.mono fun y hy hT => term_of_gt fun h' => hy h' hT

/-! ## Potentials and the shifted colouring -/

/-- **A potential** on the sheets, for the colours `u` of the strands: near each point of `X`, the value `g T` on a sheet `T` is constant,
the values on the two sheets at an interior edge agree, and the value jumps by the colour at the level of the sheet under a strand. -/
structure Potential (S : Sheets τ Φ) [Fintype τ] (u : Φ → ℤ → F) (g : τ → ℝ × ℝ → F) (X : Set (ℝ × ℝ)) : Prop where
  regular : ∀ x ∈ X, S.Regular x → ∀ T, ∃ c, S.Ev x fun y => y ∈ S.R T → g T y = c
  interior : ∀ x ∈ X, ∀ T₀ T₁, S.Interior x T₀ T₁ → ∀ T, ∃ c, S.Ev x fun y => y ∈ S.R T → g T y = c
  pair : ∀ x ∈ X, ∀ T₀ T₁, S.Interior x T₀ T₁ →
    ∃ c, S.Ev x (fun y => y ∈ S.R T₀ → g T₀ y = c) ∧ S.Ev x fun y => y ∈ S.R T₁ → g T₁ y = c
  boundary : ∀ x ∈ X, ∀ T₀ f, S.Boundary x T₀ f → ∀ T, T = T₀ ∨ S.abv f T = false → ∃ c, S.Ev x fun y => y ∈ S.R T → g T y = c
  jump : ∀ x ∈ X, ∀ T₀ f, S.Boundary x T₀ f → ∀ T, T ≠ T₀ → S.abv f T = true → ∃ c m, S.Ev x fun y => y ∈ S.R T →
    S.lvl T y = m + (if 0 < side (S.t f) (S.h f) y then 1 else 0) ∧
      g T y = if 0 < side (S.t f) (S.h f) y then c else c + u f (-(m + 1))

variable {u : Φ → ℤ → F} {g : τ → ℝ × ℝ → F} {X : Set (ℝ × ℝ)}

lemma cell_const {A : ℝ × ℝ → Prop} {T : τ} (h1 : ∃ m, S.Ev x fun y => A y → S.lvl T y = m)
    (h2 : ∃ c, S.Ev x fun y => A y → g T y = c) : ∃ c, S.Ev x fun y => A y → S.cell g T y = c := by
  obtain ⟨m, hm⟩ := h1
  obtain ⟨c, hc⟩ := h2
  exact ⟨fun k => if k + m = 0 then c else 0, (hm.and hc).mono fun y hy hA => by funext k; rw [cell, hy.1 hA, hy.2 hA]⟩

lemma sweep_eq (C : Finset τ) (p : ℝ × ℝ) : S.sweep g C p = ∑ T ∈ C, if p ∈ S.R T then S.s T • S.cell g T p else 0 := by
  funext k; rw [sweep, Finset.sum_apply]
  exact Finset.sum_congr rfl fun T _ => by split_ifs <;> rfl

lemma part_const {T : τ} (hs : S.Stable x T) (h : ∃ c, S.Ev x fun y => y ∈ S.R T → S.cell g T y = c) :
    ∃ c, S.Ev x fun y => True → (if y ∈ S.R T then S.s T • S.cell g T y else 0) = c := by
  obtain ⟨c, hc⟩ := h
  rcases hs.ev with hs | hs
  · exact ⟨S.s T • c, (hs.and hc).mono fun y hy _ => by rw [if_pos hy.1, hy.2 hy.1]⟩
  · exact ⟨0, hs.mono fun y hy _ => if_neg hy⟩

/-- The sheets in `C` have, near `x`, no edge apart from interior edges common to two of them, and no strand above them. -/
def Quiet (S : Sheets τ Φ) (C : Finset τ) (x : ℝ × ℝ) : Prop :=
  S.Regular x ∨ (∃ T₀ T₁, S.Interior x T₀ T₁ ∧ (T₀ ∈ C ↔ T₁ ∈ C)) ∨
    ∃ T₀ f, S.Boundary x T₀ f ∧ T₀ ∉ C ∧ ∀ T ∈ C, S.Ev x (fun y => y ∉ S.R T) ∨ S.abv f T = false

/-- **The signed sum of the sheets is constant** near a quiet point. -/
theorem sweep_const (hP : S.Potential u g X) (ho : S.Ordered x) {C : Finset τ} (hC : S.Quiet C x) (hx : x ∈ X) :
    ∃ c, S.Ev x fun y => (S.num C y, S.sweep g C y) = c := by
  suffices h : (∃ m, S.Ev x fun y => True → S.num C y = m) ∧ ∃ c, S.Ev x fun y => True → S.sweep g C y = c by
    obtain ⟨⟨m, hm⟩, c, hc⟩ := h
    exact ⟨(m, c), (hm.and hc).mono fun y hy => by rw [hy.1 trivial, hy.2 trivial]⟩
  simp only [sweep_eq]
  have base : ∀ D : Finset τ, (∀ T ∈ D, S.Stable x T ∧ ∃ c, S.Ev x fun y => y ∈ S.R T → S.cell g T y = c) →
      (∃ m, S.Ev x fun y => True → S.num D y = m) ∧
        ∃ c, S.Ev x fun y => True → (∑ T ∈ D, if y ∈ S.R T then S.s T • S.cell g T y else 0) = c := fun D hD =>
    ⟨sum_ev D fun T hT => by
      obtain ⟨m, hm⟩ := (hD T hT).1.ite (S.s T) 0
      exact ⟨m, hm.mono fun y hy _ => hy⟩, sum_ev D fun T hT => part_const (hD T hT).1 (hD T hT).2⟩
  rcases hC with hR | ⟨T₀, T₁, hI, hC⟩ | ⟨T₀, f, hB, h0, hC⟩
  · exact base C fun T _ => ⟨hR.1 T, cell_const (lvl_const ho (Or.inl hR) T) (hP.regular x hx hR T)⟩
  · have hc : ∀ T, ∃ c, S.Ev x fun y => y ∈ S.R T → S.cell g T y = c := fun T =>
      cell_const (lvl_const ho (Or.inr ⟨T₀, T₁, hI⟩) T) (hP.interior x hx _ _ hI T)
    by_cases h0 : T₀ ∈ C
    · have h1 := hC.1 h0
      have h1' : T₁ ∈ C.erase T₀ := Finset.mem_erase.2 ⟨hI.ne.symm, h1⟩
      obtain ⟨⟨m, hm⟩, c, hc'⟩ := base ((C.erase T₀).erase T₁) fun T hT =>
        ⟨hI.stable T (Finset.ne_of_mem_erase (Finset.mem_of_mem_erase hT)) (Finset.ne_of_mem_erase hT), hc T⟩
      obtain ⟨n, hn⟩ := hI.pair_const
      obtain ⟨l, l0, l1⟩ := lvl_pair ho hI
      obtain ⟨d, d0, d1⟩ := hP.pair x hx _ _ hI
      set e : ℤ → F := fun k => if k + l = 0 then d else 0
      have c0 : S.Ev x fun y => y ∈ S.R T₀ → S.cell g T₀ y = e := (l0.and d0).mono fun y hy hT => by
        funext k; rw [cell, hy.1 hT, hy.2 hT]
      have c1 : S.Ev x fun y => y ∈ S.R T₁ → S.cell g T₁ y = e := (l1.and d1).mono fun y hy hT => by
        funext k; rw [cell, hy.1 hT, hy.2 hT]
      refine ⟨⟨n + m, (hn.and hm).mono fun y hy _ => ?_⟩, n • e + c, ((hn.and hc').and (c0.and c1)).mono fun y hy _ => ?_⟩
      · rw [num, ← Finset.add_sum_erase _ _ h0, ← Finset.add_sum_erase _ _ h1', ← add_assoc, hy.1]
        exact congrArg _ (hy.2 trivial)
      · rw [← Finset.add_sum_erase _ _ h0, ← Finset.add_sum_erase _ _ h1', ← add_assoc, hy.1.2 trivial, ← hy.1.1, add_smul]
        congr 2
        · split_ifs with h
          · rw [hy.2.1 h]
          · rw [zero_smul]
        · split_ifs with h
          · rw [hy.2.2 h]
          · rw [zero_smul]
    · refine base C fun T hT => ⟨hI.stable T (fun e => h0 (e ▸ hT)) fun e => h0 (hC.2 (e ▸ hT)), hc T⟩
  · refine base C fun T hT => ⟨hB.stable T fun e => h0 (e ▸ hT), ?_⟩
    rcases hC T hT with h | h
    · exact ⟨0, h.mono fun y hy hT => absurd hT hy⟩
    exact cell_const (lvl_boundary' ho hB (Or.inr h)) (hP.boundary x hx _ _ hB T (Or.inr h))

/-- **The new colour of a strand** with colour `v`, from the sheets in `C` on the left at `p` and on the right at `q`. -/
noncomputable def shift (S : Sheets τ Φ) [Fintype τ] (g : τ → ℝ × ℝ → F) (v : ℤ → F) (C : Finset τ) (p q : ℝ × ℝ) (k : ℤ) : F :=
  S.sweep g C p k - S.sweep g C q (k + 1) + if 0 < k + S.num C p then v k else 0

/-- **Sheets below the strand do not matter.** -/
theorem shift_eq (hP : S.Potential u g X) (ho : S.Ordered x) (hx : x ∈ X) {T₀ : τ} {f : Φ} (hB : S.Boundary x T₀ f) {C : Finset τ}
    (h0 : T₀ ∈ C) (hC : ∀ T, T ∉ C → S.Ev x (fun y => y ∉ S.R T) ∨ (S.abv f T = true ∧ ∀ T' ∈ C, S.Lt x T T')) :
    ∃ O ∈ nhds x, ∀ p ∈ O, ∀ q ∈ O, p ∈ S.W → q ∈ S.W → 0 < side (S.t f) (S.h f) p → side (S.t f) (S.h f) q < 0 →
      S.shift g (u f) Finset.univ p q = S.shift g (u f) C p q := by
  have hne : ∀ T, T ∉ C → T ≠ T₀ := fun T hT e => hT (e ▸ h0)
  have a1 : ∀ T, ∃ c m, S.Ev x fun y => T ∉ C → y ∈ S.R T → S.lvl T y = m + (if 0 < side (S.t f) (S.h f) y then 1 else 0) ∧
      g T y = if 0 < side (S.t f) (S.h f) y then c else c + u f (-(m + 1)) := fun T => by
    by_cases h : T ∈ C
    · exact ⟨0, 0, .of_forall fun y h' => absurd h h'⟩
    rcases hC T h with h' | ⟨h', -⟩
    · exact ⟨0, 0, h'.mono fun y hy _ h2 => absurd h2 hy⟩
    · obtain ⟨c, m, hc⟩ := hP.jump x hx _ _ hB T (hne T h) h'
      exact ⟨c, m, hc.mono fun y hy _ => hy⟩
  choose c m a1 using a1
  have a2 : ∀ T, ∃ P : Prop, S.Ev x fun y => T ∉ C → (y ∈ S.R T ↔ P) := fun T => by
    by_cases h : T ∈ C
    · exact ⟨True, .of_forall fun y h' => absurd h h'⟩
    · rcases (hB.stable T (hne T h)).ev with h' | h'
      · exact ⟨True, h'.mono fun y hy _ => iff_true_intro hy⟩
      · exact ⟨False, h'.mono fun y hy _ => iff_false_intro hy⟩
  choose P a2 using a2
  have a3 : S.Ev x fun y => ∀ T T', T ∉ C → T' ∈ C → y ∈ S.R T → y ∈ S.R T' → S.z T y < S.z T' y :=
    ev_all fun T => ev_all fun T' => by
      by_cases h : T ∉ C ∧ T' ∈ C
      · rcases hC T h.1 with h' | ⟨-, h'⟩
        · exact h'.mono fun y hy _ _ h2 => absurd h2 hy
        · exact (h' T' h.2).mono fun y hy _ _ => hy
      · exact .of_forall fun y h1 h2 => absurd ⟨h1, h2⟩ h
  have a4 : S.Ev x fun y => ∀ T T', T ≠ T' → y ∈ S.R T → y ∈ S.R T' → S.z T y ≠ S.z T' y :=
    ev_all fun T => ev_all fun T' => by
      by_cases h : T = T'
      · exact .of_forall fun y h1 => absurd h h1
      · rcases ho T T' h with h' | h'
        · exact h'.mono fun y hy _ h1 h2 => (hy h1 h2).ne
        · exact h'.mono fun y hy _ h1 h2 => (hy h2 h1).ne'
  refine ⟨_, ((ev_all a1).and (ev_all a2)).and (a3.and a4), fun p hp q hq hpW hqW hps hqs => ?_⟩
  obtain ⟨⟨p1, p2⟩, p3, p4⟩ := hp hpW
  obtain ⟨⟨q1, q2⟩, -, -⟩ := hq hqW
  have hns : ¬ 0 < side (S.t f) (S.h f) q := not_lt.2 hqs.le
  set B := Cᶜ.filter fun T => p ∈ S.R T with hBd
  have mB : ∀ T, T ∈ B ↔ T ∉ C ∧ p ∈ S.R T := fun T => by rw [hBd, Finset.mem_filter, Finset.mem_compl]
  -- the levels of the sheets that are left out
  have hup : ∀ T ∈ B, S.lvl T p = (S.num C p + ∑ T' ∈ B, if S.z T p < S.z T' p then S.s T' else 0) + (S.s T - 1) / 2 := by
    intro T hT
    obtain ⟨h1, h2⟩ := (mB T).1 hT
    rw [lvl, up, ← Finset.sum_add_sum_compl C, num]
    congr 2
    · refine Finset.sum_congr rfl fun T' hT' => ?_
      by_cases h3 : p ∈ S.R T'
      · rw [if_pos ⟨h3, p3 T T' h1 hT' h2 h3⟩, if_pos h3]
      · rw [if_neg fun h => h3 h.1, if_neg h3]
    · rw [hBd, Finset.sum_filter]
      refine Finset.sum_congr rfl fun T' _ => ?_
      by_cases h3 : p ∈ S.R T' <;> simp [h3]
  have hnum : S.num Finset.univ p = S.num C p + ∑ T ∈ B, S.s T := by
    rw [num, ← Finset.sum_add_sum_compl C, hBd, Finset.sum_filter]; rfl
  funext k
  have hsum := S.sum_level (fun T => S.z T p) k (S.num C p) B fun T hT T' hT' hne =>
    p4 T T' hne ((mB T).1 hT).2 ((mB T').1 hT').2
  have hdiff : ∑ T ∈ Cᶜ, ((if p ∈ S.R T then S.s T • S.cell g T p k else 0) - if q ∈ S.R T then S.s T • S.cell g T q (k + 1) else 0) =
      -((∑ T ∈ B, if k + S.lvl T p = 0 then S.s T else 0) • u f k) := by
    rw [hBd, Finset.sum_filter, Finset.sum_smul, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun T hT => ?_
    have hT := Finset.mem_compl.1 hT
    by_cases h1 : p ∈ S.R T
    · have h2 : q ∈ S.R T := (q2 T hT).2 ((p2 T hT).1 h1)
      obtain ⟨l1, g1⟩ := p1 T hT h1
      obtain ⟨l2, g2⟩ := q1 T hT h2
      rw [if_pos hps] at l1 g1
      rw [if_neg hns] at l2 g2
      rw [if_pos h1, if_pos h1, if_pos h2, cell, cell, l1, l2, g1, g2]
      by_cases h3 : k + (m T + 1) = 0
      · rw [if_pos h3, if_pos h3, if_pos (by omega), show -(m T + 1) = k by omega, smul_add]; abel
      · rw [if_neg h3, if_neg h3, if_neg (by omega : ¬ k + 1 + (m T + 0) = 0), smul_zero, sub_zero, zero_smul, neg_zero]
    · rw [if_neg h1, if_neg h1, if_neg fun h2 => h1 ((p2 T hT).2 ((q2 T hT).1 h2)), sub_zero, zero_smul, neg_zero]
  have hrw : ∑ T ∈ B, (if k + S.lvl T p = 0 then S.s T else 0) =
      (if 0 < k + S.num Finset.univ p then 1 else 0) - if 0 < k + S.num C p then 1 else 0 := by
    rw [hnum, ← hsum]
    exact Finset.sum_congr rfl fun T hT => by rw [hup T hT]
  rw [hrw, Finset.sum_sub_distrib] at hdiff
  have e1 : S.sweep g Finset.univ p k = S.sweep g C p k + ∑ T ∈ Cᶜ, if p ∈ S.R T then S.s T • S.cell g T p k else 0 :=
    (Finset.sum_add_sum_compl C _).symm
  have e2 : S.sweep g Finset.univ q (k + 1) = S.sweep g C q (k + 1) + ∑ T ∈ Cᶜ, if q ∈ S.R T then S.s T • S.cell g T q (k + 1) else 0 :=
    (Finset.sum_add_sum_compl C _).symm
  rw [sub_eq_iff_eq_add] at hdiff
  rw [shift, shift, e1, e2, hdiff]
  split_ifs <;> simp <;> abel

end Sheets

end QOU.MathlibExt.PL

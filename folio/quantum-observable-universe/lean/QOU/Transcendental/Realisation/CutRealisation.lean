import QOU.Core.ArchimedeanStep
import QOU.Core.CutApply
import Mathlib.Data.Real.Archimedean
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# QOU.Transcendental.Realisation.CutRealisation — the real place, once

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout: one ℝ
realisation, named bridges, everything else on cuts"): the transcendental layer
is one realisation of located cuts in `ℝ`, a dozen naming bridges, and a few
cited geometric identifications. Everything else is stated on cuts, in Core.

This file is the realisation. A located cut over `ℚ` has exactly one real
point (`exists_unique_real`). That is the completeness of `ℝ`, and it is the
only analytic fact here; it is a theorem, not an axiom. Consequently:

* `realise c hc : ℝ` is the real value of a located cut;
* for an `AdelicStep` over `ℚ` (a q-tower realised in `ℚ` with a tail rate),
  `|realise − sₙ| ≤ rate n` (`abs_sub_le_rate`), and the realised stages tend to
  it in Mathlib's sense (`tendsto_realise`).

A downstream result is stated on cuts ("for every located cut satisfying the
tower relations, P") and reaches `ℝ` through this file. A naming bridge
(`Real.exp x = realise (expCut x) _`, and the like) identifies a Mathlib
function with a cut; nothing else needs Mathlib's analytic library.

Archimedean step: T2 exists_unique_real

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Realisation.CutRealisation

open QOU.Core.LawvereCut QOU.Core.CutLimit QOU.Core.ArchimedeanStep Filter
open QOU.Core.CutApply (Cut.MonoOn Cut.InInterval Cut.applyMono)

/-- `x` is a real point of the cut `c` over `ℚ`: it lies between every accepted
lower and upper rational probe. -/
def RealPoint (c : Cut ℚ) (x : ℝ) : Prop :=
  (∀ a, c.lower a → (a : ℝ) ≤ x) ∧ (∀ b, c.upper b → x ≤ (b : ℝ))

/-- **The real place.** A located cut over `ℚ` has exactly one real point
(completeness of `ℝ`). -/
theorem exists_unique_real (c : Cut ℚ) (hc : c.Located) : ∃! x : ℝ, RealPoint c x := by
  obtain ⟨a₀, b₀, ha₀, hb₀, -⟩ := hc 1 one_pos
  set S : Set ℝ := {y | ∃ a : ℚ, c.lower a ∧ (a : ℝ) = y}
  have hne : S.Nonempty := ⟨a₀, a₀, ha₀, rfl⟩
  have hbdd : BddAbove S := ⟨b₀, by
    rintro _ ⟨a, ha, rfl⟩
    exact_mod_cast c.ev a b₀ ha hb₀⟩
  refine ⟨sSup S, ⟨fun a ha => le_csSup hbdd ⟨a, ha, rfl⟩, fun b hb => csSup_le hne ?_⟩, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact_mod_cast c.ev a b ha hb
  · intro y hy
    by_contra hne'
    have key : ∀ {u v : ℝ}, RealPoint c u → RealPoint c v → u < v → False := by
      intro u v hu hv huv
      obtain ⟨ε, hε0, hεuv⟩ := exists_rat_btwn (sub_pos.mpr huv)
      obtain ⟨a, b, ha, hb, hab⟩ := hc ε (by exact_mod_cast hε0)
      have h1 := hu.1 a ha
      have h2 := hv.2 b hb
      have h3 : ((b : ℝ) - a) ≤ ε := by exact_mod_cast hab
      linarith
    have hS : RealPoint c (sSup S) :=
      ⟨fun a ha => le_csSup hbdd ⟨a, ha, rfl⟩, fun b hb => csSup_le hne (by
        rintro _ ⟨a, ha, rfl⟩
        exact_mod_cast c.ev a b ha hb)⟩
    rcases lt_or_gt_of_ne hne' with h | h
    · exact key hy hS h
    · exact key hS hy h

/-- The real value of a located cut over `ℚ`. -/
noncomputable def realise (c : Cut ℚ) (hc : c.Located) : ℝ :=
  (exists_unique_real c hc).choose

theorem realise_spec (c : Cut ℚ) (hc : c.Located) : RealPoint c (realise c hc) :=
  (exists_unique_real c hc).choose_spec.1

/-- A rational the cut contains is its real value. -/
theorem realise_eq_of_contains (c : Cut ℚ) (hc : c.Located) {q : ℚ} (hq : c.Contains q) :
    realise c hc = q :=
  ((exists_unique_real c hc).unique (realise_spec c hc)
    ⟨fun a ha => by exact_mod_cast hq.1 a ha, fun b hb => by exact_mod_cast hq.2 b hb⟩)

variable {R : Type*} [CommRing R]

/-- The real value of a q-tower realised in `ℚ` with a tail rate. -/
noncomputable def value (S : AdelicStep R ℚ) : ℝ := realise S.realCut S.located

/-- Stage `n` is within `rate n` of the real value. -/
theorem abs_sub_le_rate (S : AdelicStep R ℚ) (n : ℕ) :
    |value S - (S.realStage n : ℝ)| ≤ (S.rate n : ℝ) := by
  have h := realise_spec S.realCut S.located
  have hl : S.realCut.lower (S.realStage n - S.rate n) := ⟨n, fun m hm => by
    have := (abs_le.mp (S.tail n m hm)).1
    simp only [AdelicStep.realStage] at this ⊢
    linarith⟩
  have hu : S.realCut.upper (S.realStage n + S.rate n) := ⟨n, fun m hm => by
    have := (abs_le.mp (S.tail n m hm)).2
    simp only [AdelicStep.realStage] at this ⊢
    linarith⟩
  have h1 := h.1 _ hl
  have h2 := h.2 _ hu
  push_cast at h1 h2
  rw [abs_le]
  constructor <;> simp only [value] <;> linarith

/-- **Bridge to Mathlib limits.** The realised stages tend to the real value. -/
theorem tendsto_realise (S : AdelicStep R ℚ) :
    Tendsto (fun n => (S.realStage n : ℝ)) atTop (nhds (value S)) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨δ, hδ0, hδε⟩ := exists_rat_btwn hε
  obtain ⟨N, hN⟩ := S.rate_small (δ / 2) (by exact_mod_cast half_pos hδ0)
  refine ⟨N, fun m hm => ?_⟩
  have hN' : (S.rate N : ℝ) < δ / 2 := by exact_mod_cast hN
  have h1 := abs_sub_le_rate S N
  have h2 : |((S.realStage m : ℚ) : ℝ) - S.realStage N| ≤ (S.rate N : ℝ) := by
    exact_mod_cast S.tail N m hm
  rw [Real.dist_eq]
  calc |(S.realStage m : ℝ) - value S|
      ≤ |(S.realStage m : ℝ) - S.realStage N| + |value S - (S.realStage N : ℝ)| := by
        rw [abs_sub_comm (value S)]; exact abs_sub_le _ _ _
    _ ≤ S.rate N + S.rate N := add_le_add h2 h1
    _ < ε := by linarith

/-! ### Functions of a real parameter

A map applied to a cut argument (`QOU.Core.CutApply.Cut.applyMono`) realises to the
real function applied to the real point, as soon as the map realises pointwise at
rational arguments to a monotone real function. No continuity is needed beyond the
modulus that makes the image located. -/

/-- The real point of `applyMono f c` is `g x` when `f a` realises to `g a` at every
rational `a ∈ [lo, hi]`, `g` is monotone there, and `x` is the real point of `c`. -/
theorem realPoint_applyMono (f : ℚ → Cut ℚ) {lo hi : ℚ} (hf : Cut.MonoOn f lo hi)
    {c : Cut ℚ} (hc : Cut.InInterval c lo hi) {g : ℝ → ℝ}
    (hg : MonotoneOn g (Set.Icc (lo : ℝ) hi))
    (hfg : ∀ a : ℚ, lo ≤ a → a ≤ hi → RealPoint (f a) (g a)) {x : ℝ} (hx : RealPoint c x) :
    RealPoint (Cut.applyMono f lo hi hf c) (g x) := by
  have hlo : (lo : ℝ) ≤ x := hx.1 lo hc.1
  have hhi : x ≤ (hi : ℝ) := hx.2 hi hc.2
  constructor
  · rintro a ⟨a', ha', hla, a₀, ha₀, haa⟩
    have hax : (a' : ℝ) ≤ x := hx.1 a' ha'
    have hah : a' ≤ hi := c.ev a' hi ha' hc.2
    have h1 : (a₀ : ℝ) ≤ g a' := (hfg a' hla hah).1 a₀ ha₀
    have h2 : g a' ≤ g x :=
      hg ⟨by exact_mod_cast hla, by exact_mod_cast hah⟩ ⟨hlo, hhi⟩ hax
    have h3 : (a : ℝ) ≤ a₀ := by exact_mod_cast haa
    linarith
  · rintro b ⟨b', hb', hbh, b₀, hb₀, hbb⟩
    have hxb : x ≤ (b' : ℝ) := hx.2 b' hb'
    have hlb : lo ≤ b' := c.ev lo b' hc.1 hb'
    have h1 : g b' ≤ (b₀ : ℝ) := (hfg b' hlb hbh).2 b₀ hb₀
    have h2 : g x ≤ g b' :=
      hg ⟨hlo, hhi⟩ ⟨by exact_mod_cast hlb, by exact_mod_cast hbh⟩ hxb
    have h3 : (b₀ : ℝ) ≤ b := by exact_mod_cast hbb
    linarith

/-- **Realisation commutes with monotone application.** -/
theorem realise_applyMono (f : ℚ → Cut ℚ) {lo hi : ℚ} (hf : Cut.MonoOn f lo hi)
    {c : Cut ℚ} (hc : Cut.InInterval c lo hi) (hcl : c.Located)
    (him : (Cut.applyMono f lo hi hf c).Located) {g : ℝ → ℝ}
    (hg : MonotoneOn g (Set.Icc (lo : ℝ) hi))
    (hfg : ∀ a : ℚ, lo ≤ a → a ≤ hi → RealPoint (f a) (g a)) :
    realise (Cut.applyMono f lo hi hf c) him = g (realise c hcl) :=
  (exists_unique_real _ him).unique (realise_spec _ him)
    (realPoint_applyMono f hf hc hg hfg (realise_spec c hcl))

/-! ### Every real number is a located cut

`cutOf x` is the Dedekind cut of a real `x`. It is the glue that turns a statement
`∀ q : ℝ, P q` into a statement about located cuts: apply the cut lemma to
`cutOf q` and read it back with `realise_cutOf`. -/

/-- The cut of a real number: rationals below and above it. -/
def cutOf (x : ℝ) : Cut ℚ where
  lower a := (a : ℝ) ≤ x
  upper b := x ≤ (b : ℝ)
  lower_down a a' h ha := le_trans (by exact_mod_cast h) ha
  upper_up b b' h hb := le_trans hb (by exact_mod_cast h)
  ev a b ha hb := by exact_mod_cast le_trans ha hb

theorem cutOf_located (x : ℝ) : (cutOf x).Located := by
  intro ε hε
  have hε' : (0 : ℝ) < (ε : ℝ) / 2 := by
    have : (0 : ℝ) < ε := by exact_mod_cast hε
    linarith
  obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show x - (ε : ℝ) / 2 < x by linarith)
  obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show x < x + (ε : ℝ) / 2 by linarith)
  refine ⟨a, b, ha2.le, hb1.le, ?_⟩
  have : ((b - a : ℚ) : ℝ) ≤ ε := by push_cast; linarith
  exact_mod_cast this

theorem realPoint_cutOf (x : ℝ) : RealPoint (cutOf x) x :=
  ⟨fun _ ha => ha, fun _ hb => hb⟩

/-- **Round trip.** The real point of `cutOf x` is `x`. -/
theorem realise_cutOf (x : ℝ) : realise (cutOf x) (cutOf_located x) = x :=
  (exists_unique_real _ (cutOf_located x)).unique (realise_spec _ _) (realPoint_cutOf x)

/-- A located cut is the cut of its real point, as far as probes go. -/
theorem cutOf_realise_lower (c : Cut ℚ) (hc : c.Located) {a : ℚ} (ha : c.lower a) :
    (cutOf (realise c hc)).lower a :=
  (realise_spec c hc).1 a ha

theorem cutOf_realise_upper (c : Cut ℚ) (hc : c.Located) {b : ℚ} (hb : c.upper b) :
    (cutOf (realise c hc)).upper b :=
  (realise_spec c hc).2 b hb

end QOU.Transcendental.Realisation.CutRealisation

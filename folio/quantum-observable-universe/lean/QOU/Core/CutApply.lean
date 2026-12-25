/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Core.LawvereCut
import Mathlib.Algebra.Order.Field.Basic

/-!
# Applying a monotone map to a cut

Owner, 2026-12-04: each transcendental result is restated on cuts, with one
archimedean step per module. Readings quantified over a *real* parameter (`log` of
`[3]_q` at real `q > 1`, a function at a real cubic root) need a function applied to
a cut argument, not just to a rational one. This file supplies that, over any ordered
field `K` (in practice `ℚ`), with no limit and no `Coev`.

* `Cut.applyMono f c` — a map `f` sending each probe `a ∈ [lo, hi]` to a cut `f a`
  (for example `logStep a` read as a cut), monotone in the sense that lower probes of
  `f a'` sit below upper probes of `f b'` whenever `a' ≤ b'`. The image of `c` collects
  the lower probes of `f a'` over lower probes `a'` of `c`, and dually.
* `applyMono_located` — a located `c` inside `[lo, hi]` and a uniform modulus for `f`
  give a located image. The modulus is the rational statement "inputs within `δ`
  give image probes within `ε`".
* `Cut.applyMonoPoint` — the special case of a point map `f : K → K`, monotone on
  `[lo, hi]` (polynomials such as `[3]_q = 1 + q + q²` on `q > 0`).
* `Cut.add` — the sum of two cuts; located when both are.

Antitone maps are `applyMono` after `x ↦ −x`. The identification of the real point of
`applyMono f c` with `g (real point of c)` for a continuous monotone real `g` is a
realisation statement and lives in `QOU/Transcendental/` (bridges).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.CutApply

open QOU.Core.LawvereCut

variable {K : Type*} [LinearOrder K]

namespace Cut

/-- A cut-valued map on `[lo, hi]` is monotone when lower probes of `f a'` lie below
upper probes of `f b'` for `lo ≤ a' ≤ b' ≤ hi`. -/
def MonoOn (f : K → Cut K) (lo hi : K) : Prop :=
  ∀ a' b', lo ≤ a' → a' ≤ b' → b' ≤ hi →
    ∀ a b, (f a').lower a → (f b').upper b → a ≤ b

/-- `c` lies in `[lo, hi]`: `lo` is a lower probe and `hi` an upper probe. -/
def InInterval (c : Cut K) (lo hi : K) : Prop := c.lower lo ∧ c.upper hi

/-- The image of a cut under a monotone cut-valued map. -/
def applyMono (f : K → Cut K) (lo hi : K) (hf : MonoOn f lo hi) (c : Cut K) : Cut K where
  lower a := ∃ a', c.lower a' ∧ lo ≤ a' ∧ ∃ a₀, (f a').lower a₀ ∧ a ≤ a₀
  upper b := ∃ b', c.upper b' ∧ b' ≤ hi ∧ ∃ b₀, (f b').upper b₀ ∧ b₀ ≤ b
  lower_down _ _ h := fun ⟨a', ha', hlo, a₀, h₀, ha⟩ => ⟨a', ha', hlo, a₀, h₀, h.trans ha⟩
  upper_up _ _ h := fun ⟨b', hb', hhi, b₀, h₀, hb⟩ => ⟨b', hb', hhi, b₀, h₀, hb.trans h⟩
  ev a b := by
    rintro ⟨a', ha', hlo, a₀, ha₀, ha⟩ ⟨b', hb', hhi, b₀, hb₀, hb⟩
    exact ha.trans ((hf a' b' hlo (c.ev a' b' ha' hb') hhi a₀ b₀ ha₀ hb₀).trans hb)

/-- A point map `f`, monotone on `[lo, hi]`, as a cut-valued map. -/
theorem monoOn_ofPoint {f : K → K} {lo hi : K} (hf : MonotoneOn f (Set.Icc lo hi)) :
    MonoOn (fun x => Cut.ofPoint (f x)) lo hi := by
  intro a' b' hlo hab hhi a b ha hb
  have : f a' ≤ f b' :=
    hf ⟨hlo, hab.trans hhi⟩ ⟨hlo.trans hab, hhi⟩ hab
  exact (show a ≤ f a' from ha).trans (this.trans hb)

/-- The image of a cut under a point map monotone on `[lo, hi]`. -/
def applyMonoPoint (f : K → K) (lo hi : K) (hf : MonotoneOn f (Set.Icc lo hi)) (c : Cut K) :
    Cut K :=
  applyMono (fun x => Cut.ofPoint (f x)) lo hi (monoOn_ofPoint hf) c

/-- An exact point maps to its exact image: the image of `ofPoint x` contains `f x`. -/
theorem applyMonoPoint_contains {f : K → K} {lo hi : K} (hf : MonotoneOn f (Set.Icc lo hi))
    {c : Cut K} (hc : InInterval c lo hi) {x : K} (hx : c.Contains x) :
    (applyMonoPoint f lo hi hf c).Contains (f x) := by
  have hlo : lo ≤ x := hx.1 lo hc.1
  have hhi : x ≤ hi := hx.2 hi hc.2
  constructor
  · rintro a ⟨a', ha', hla, a₀, ha₀, haa⟩
    have : a' ≤ x := hx.1 a' ha'
    exact haa.trans ((show a₀ ≤ f a' from ha₀).trans (hf ⟨hla, this.trans hhi⟩ ⟨hlo, hhi⟩ this))
  · rintro b ⟨b', hb', hbh, b₀, hb₀, hbb⟩
    have : x ≤ b' := hx.2 b' hb'
    exact (hf ⟨hlo, hhi⟩ ⟨hlo.trans this, hbh⟩ this).trans ((show f b' ≤ b₀ from hb₀).trans hbb)

variable [Field K] [IsStrictOrderedRing K]

/-- Uniform modulus: inputs in `[lo, hi]` within `δ` have image probes within `ε`. -/
def UniformOn (f : K → Cut K) (lo hi : K) : Prop :=
  ∀ ε, 0 < ε → ∃ δ, 0 < δ ∧ ∀ a' b', lo ≤ a' → a' ≤ b' → b' ≤ hi → b' - a' ≤ δ →
    ∃ a b, (f a').lower a ∧ (f b').upper b ∧ b - a ≤ ε

/-- **Located image.** A located cut inside `[lo, hi]` and a uniform modulus give a
located image. -/
theorem applyMono_located (f : K → Cut K) {lo hi : K} (hf : MonoOn f lo hi)
    (hu : UniformOn f lo hi) {c : Cut K} (hc : InInterval c lo hi) (hloc : c.Located) :
    (applyMono f lo hi hf c).Located := by
  intro ε hε
  obtain ⟨δ, hδ, hmod⟩ := hu ε hε
  obtain ⟨a', b', ha', hb', hab⟩ := hloc δ hδ
  -- clamp the probes into `[lo, hi]`; both clamps are still probes
  have hA : c.lower (max a' lo) := by
    rcases le_total a' lo with h | h
    · rw [max_eq_right h]; exact hc.1
    · rw [max_eq_left h]; exact ha'
  have hB : c.upper (min b' hi) := by
    rcases le_total b' hi with h | h
    · rw [min_eq_left h]; exact hb'
    · rw [min_eq_right h]; exact hc.2
  have hle : max a' lo ≤ min b' hi := c.ev _ _ hA hB
  have hdist : min b' hi - max a' lo ≤ δ := by
    have := min_le_left b' hi; have := le_max_left a' lo; linarith
  obtain ⟨a, b, ha, hb, hba⟩ :=
    hmod (max a' lo) (min b' hi) (le_max_right _ _) hle (min_le_right _ _) hdist
  exact ⟨a, b, ⟨max a' lo, hA, le_max_right _ _, a, ha, le_rfl⟩,
    ⟨min b' hi, hB, min_le_right _ _, b, hb, le_rfl⟩, hba⟩

omit [IsStrictOrderedRing K] in
/-- A uniform modulus for a point map gives one for its cut-valued form. -/
theorem uniformOn_ofPoint {f : K → K} {lo hi : K}
    (hu : ∀ ε, 0 < ε → ∃ δ, 0 < δ ∧ ∀ a' b', lo ≤ a' → a' ≤ b' → b' ≤ hi →
      b' - a' ≤ δ → f b' - f a' ≤ ε) :
    UniformOn (fun x => Cut.ofPoint (f x)) lo hi := by
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := hu ε hε
  exact ⟨δ, hδ, fun a' b' h1 h2 h3 h4 =>
    ⟨f a', f b', le_refl (f a'), le_refl (f b'), h a' b' h1 h2 h3 h4⟩⟩

/-- The sum of two cuts. -/
def add (c d : Cut K) : Cut K where
  lower a := ∃ a₁ a₂, c.lower a₁ ∧ d.lower a₂ ∧ a ≤ a₁ + a₂
  upper b := ∃ b₁ b₂, c.upper b₁ ∧ d.upper b₂ ∧ b₁ + b₂ ≤ b
  lower_down _ _ h := fun ⟨a₁, a₂, h₁, h₂, ha⟩ => ⟨a₁, a₂, h₁, h₂, h.trans ha⟩
  upper_up _ _ h := fun ⟨b₁, b₂, h₁, h₂, hb⟩ => ⟨b₁, b₂, h₁, h₂, hb.trans h⟩
  ev a b := by
    rintro ⟨a₁, a₂, h₁, h₂, ha⟩ ⟨b₁, b₂, k₁, k₂, hb⟩
    have := c.ev _ _ h₁ k₁; have := d.ev _ _ h₂ k₂; linarith

/-- Resolutions add. -/
theorem add_withinResolution {c d : Cut K} {ε δ : K} (hc : c.WithinResolution ε)
    (hd : d.WithinResolution δ) : (add c d).WithinResolution (ε + δ) := by
  obtain ⟨a₁, b₁, ha₁, hb₁, h₁⟩ := hc
  obtain ⟨a₂, b₂, ha₂, hb₂, h₂⟩ := hd
  exact ⟨a₁ + a₂, b₁ + b₂, ⟨a₁, a₂, ha₁, ha₂, le_rfl⟩, ⟨b₁, b₂, hb₁, hb₂, le_rfl⟩, by linarith⟩

/-- The sum of located cuts is located. -/
theorem add_located {c d : Cut K} (hc : c.Located) (hd : d.Located) : (add c d).Located := by
  intro ε hε
  have h2 : (0 : K) < ε / 2 := half_pos hε
  have := add_withinResolution (hc _ h2) (hd _ h2)
  rwa [add_halves] at this

/-- The sum contains the sum of contained points. -/
theorem add_contains {c d : Cut K} {x y : K} (hx : c.Contains x) (hy : d.Contains y) :
    (add c d).Contains (x + y) := by
  constructor
  · rintro a ⟨a₁, a₂, h₁, h₂, ha⟩
    have := hx.1 _ h₁; have := hy.1 _ h₂; linarith
  · rintro b ⟨b₁, b₂, h₁, h₂, hb⟩
    have := hx.2 _ h₁; have := hy.2 _ h₂; linarith

end Cut

end QOU.Core.CutApply

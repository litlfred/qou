import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves

/-!
# The linking number of two disjoint loops

`Link μ a b n`: the loops `a` and `b`, run through in unit time, are disjoint, and a disc that spans
`a` crosses `b` transversally with the signed number `n`. In a compact simply connected 3-manifold
two disjoint piecewise `C¹` loops have exactly one linking number (`exists_link`, `Link.unique`). A
disc for `a` can be chosen that crosses finitely many curves transversally (`exists_link_disc`).

Archimedean step: T2 linking number as an intersection number
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section defs

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable (I) in
/-- A piecewise `C¹` loop, run through in unit time. -/
structure IsLoop (a : ℝ → M) : Prop where
  piecewise : PiecewiseC1 I a 1
  closed : a 1 = a 0

/-- The curves do not meet. -/
def Apart (a b : ℝ → M) : Prop := ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ b t

omit [TopologicalSpace M] in
lemma Apart.symm {a b : ℝ → M} (h : Apart a b) : Apart b a := fun s hs t ht e => h t ht s hs e.symm

/-- The disc `G` spans the loop `a`. -/
def Spans (G : ℂ → M) (a : ℝ → M) : Prop := ∀ s ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) = a s

/-- **The linking number** of the loops `a` and `b` is `n`. -/
def Link (μ : ThreeForm I M) (a b : ℝ → M) (n : ℤ) : Prop :=
  Apart a b ∧ ∃ (G : ℂ → M) (X : Finset (ℂ × ℝ)), IsDisc I G ∧ Spans G a ∧ MCross μ G b 1 X ∧
    mSum μ G b X = n

/-- The boundary points of a disc, for all times. -/
lemma ring_fract (s : ℝ) : ring 0 1 s = ring 0 1 (Int.fract s) := by
  have h2 : Circle.exp (2 * Real.pi * s) = Circle.exp (2 * Real.pi * Int.fract s) := by
    refine Circle.exp_eq_exp.2 ⟨⌊s⌋, ?_⟩
    have := Int.self_sub_floor s
    rw [← this]; ring
  rw [ring, h2, ring]

omit [TopologicalSpace M] in
lemma Spans.eq {G G' : ℂ → M} {a : ℝ → M} (h : Spans G a) (h' : Spans G' a) (s : ℝ) :
    G (ring 0 1 s) = G' (ring 0 1 s) := by
  have h1 : Int.fract s ∈ Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg s, (Int.fract_lt_one s).le⟩
  rw [ring_fract, h _ h1, h' _ h1]

omit [TopologicalSpace M] in
lemma Spans.apart {G : ℂ → M} {a b : ℝ → M} (h : Spans G a) (hd : Apart a b) (s : ℝ) :
    ∀ t ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) ≠ b t := fun t ht => by
  have h1 : Int.fract s ∈ Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg s, (Int.fract_lt_one s).le⟩
  rw [ring_fract, h _ h1]
  exact hd _ h1 t ht

end defs

variable {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  {μ : ThreeForm I M} (hμ : IsVolumeForm μ)

include hI hμ

/-- **The linking number is unique.** -/
theorem Link.unique {a b : ℝ → M} (hb : IsLoop I b) {n n' : ℤ} (h : Link μ a b n)
    (h' : Link μ a b n') : n = n' := by
  obtain ⟨-, G, X, hG, hs, hX, rfl⟩ := h
  obtain ⟨-, G', X', hG', hs', hX', rfl⟩ := h'
  exact mSum_eq hI hμ hG hG' (hs.eq hs') (continuousOn_of_piecewise hb.piecewise) hb.closed
    (preg_of_piecewise hb.piecewise) hX hX'

/-- A disc that spans `a` and crosses finitely many curves transversally. -/
theorem exists_link_disc {a : ℝ → M} (ha : IsLoop I a) {J : Type*} [Finite J] {b : J → ℝ → M}
    (hb : ∀ j, PiecewiseC1 I (b j) 1) (hd : ∀ j, Apart a (b j)) :
    ∃ G : ℂ → M, IsDisc I G ∧ Spans G a ∧ ∀ j, ∃ X, MCross μ G (b j) 1 X := by
  obtain ⟨C, hC, hCd⟩ := exists_countable_mdiff ha.piecewise
  obtain ⟨G₀, h1, h2⟩ := exists_isDisc hI (continuousOn_of_piecewise ha.piecewise) ha.closed hC hCd
  obtain ⟨G, h3, h4, h5⟩ := exists_crossing_disc hI hμ h1 hb fun j s hs t ht => by
    rw [h2 s hs]; exact hd j s hs t ht
  exact ⟨G, h3, fun s hs => (h4 s).trans (h2 s hs), h5⟩

/-- **Disjoint loops have a linking number.** -/
theorem exists_link {a b : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) (hd : Apart a b) :
    ∃ n, Link μ a b n := by
  obtain ⟨G, h1, h2, h3⟩ := exists_link_disc (J := Unit) hI hμ ha (fun _ => hb.piecewise)
    fun _ => hd
  obtain ⟨X, hX⟩ := h3 ()
  exact ⟨_, hd, G, X, h1, h2, hX, rfl⟩

end MathlibExt.KhesinClosed

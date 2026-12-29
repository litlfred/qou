import QOU.Transcendental.Realisation.ConjectureCutRealisation
import QOU.Core.ConjectureCutForms
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.RingTheory.AlgebraicIndependent.Defs
import Mathlib.Topology.Algebra.MvPolynomial

/-!
# `ConjectureCutRealisation`, step 2 of 2: `cutsConverge_iff`

Split from `QOU.Transcendental.Realisation.ConjectureCutRealisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cutsConverge_iff
-/


namespace QOU.Transcendental.Realisation.ConjectureCutRealisation

open QOU.Core.LawvereCut QOU.Core.ConjectureCutForms
open QOU.Transcendental.Realisation.CutRealisation Filter Topology


/-- **Convergence on cuts is convergence of the real points.** -/
theorem cutsConverge_iff (k : ℕ → Cut ℚ) (hk : ∀ N, (k N).Located) (v : Cut ℚ)
    (hv : v.Located) :
    CutsConverge k v ↔ Tendsto (fun N => realise (k N) (hk N)) atTop (𝓝 (realise v hv)) := by
  rw [Metric.tendsto_atTop]
  constructor
  · intro h ε hε
    obtain ⟨ε', hε'0, hε'⟩ := exists_rat_btwn hε
    obtain ⟨N₀, hN₀⟩ := h ε' (by exact_mod_cast hε'0)
    refine ⟨N₀, fun N hN => ?_⟩
    obtain ⟨a, b, a', b', ha, hb, ha', hb', hw⟩ := hN₀ N hN
    have s1 := realise_spec (k N) (hk N)
    have s2 := realise_spec v hv
    have h1 := s1.1 a ha
    have h2 := s1.2 b hb
    have h3 := s2.1 a' ha'
    have h4 := s2.2 b' hb'
    have hw' : ((max b b' : ℚ) : ℝ) - ((min a a' : ℚ) : ℝ) ≤ ε' := by exact_mod_cast hw
    push_cast at hw'
    rw [Real.dist_eq, abs_sub_lt_iff]
    constructor
    · have := le_max_left (b : ℝ) b'
      have := min_le_right (a : ℝ) a'
      linarith
    · have := le_max_right (b : ℝ) b'
      have := min_le_left (a : ℝ) a'
      linarith
  · intro h ε hε
    have hε4 : (0 : ℚ) < ε / 4 := by positivity
    obtain ⟨N₀, hN₀⟩ := h (ε / 4 : ℚ) (by exact_mod_cast hε4)
    obtain ⟨a', b', ha', hb', hw'⟩ := hv (ε / 4) hε4
    refine ⟨N₀, fun N hN => ?_⟩
    obtain ⟨a, b, ha, hb, hw⟩ := hk N (ε / 4) hε4
    refine ⟨a, b, a', b', ha, hb, ha', hb', ?_⟩
    have s1 := realise_spec (k N) (hk N)
    have s2 := realise_spec v hv
    have h1 := s1.1 a ha
    have h2 := s1.2 b hb
    have h3 := s2.1 a' ha'
    have h4 := s2.2 b' hb'
    have hd := hN₀ N hN
    rw [Real.dist_eq, abs_sub_lt_iff] at hd
    have hw1 : (b : ℝ) - a ≤ ((ε / 4 : ℚ) : ℝ) := by exact_mod_cast hw
    have hw2 : (b' : ℝ) - a' ≤ ((ε / 4 : ℚ) : ℝ) := by exact_mod_cast hw'
    push_cast at hw1 hw2 hd
    have key : ((max b b' : ℚ) : ℝ) - ((min a a' : ℚ) : ℝ) ≤ ε := by
      push_cast
      rcases le_total (b : ℝ) b' with hbb | hbb <;>
        rcases le_total (a : ℝ) a' with haa | haa <;>
        simp only [max_eq_left, max_eq_right, min_eq_left, min_eq_right, hbb, haa] <;>
        linarith
    exact_mod_cast key


end QOU.Transcendental.Realisation.ConjectureCutRealisation

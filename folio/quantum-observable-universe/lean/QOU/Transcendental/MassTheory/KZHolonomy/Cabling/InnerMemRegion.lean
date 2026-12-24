import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.BlockMovers
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.PathMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenPathReBounds
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.EventuallySmall
import MathlibExt.KZHolonomy.Clustering

/-!
# Exchanging two strands of a small block stays in the region

Archimedean step: T3 `inner_mem_region`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {m k : ℕ}

/-- For small clusters the exchange of two strands of a block stays in the region of the flat
section. -/
theorem inner_mem_region (a : Fin (m + 1)) (i : Fin k) : ∀ᶠ e : ℝ in 𝓝[>] 0,
    ∀ t ∈ Icc (0 : ℝ) 1, (innerMover a i).path e t ∈ kzRegion ((m + 1) * (k + 1)) := by
  filter_upwards [eventually_small (k : ℝ)] with e he t ht
  have hre : ∀ x : Fin ((m + 1) * (k + 1)), 0 ≤ ((innerMover a i).w t x).re ∧
      ((innerMover a i).w t x).re ≤ k := fun x => by
    by_cases h : bk x = a
    · simp only [innerMover, h, if_true]; exact genPath_re_bounds i t _
    · simp only [innerMover, h, if_false, off, Complex.ofReal_re]
      exact ⟨Nat.cast_nonneg _, by exact_mod_cast Nat.lt_succ_iff.1 (ps x).2⟩
  have key : SlitRegion (fun x => ((innerMover a i).z t (bk x)).re + e * ((innerMover a i).w t x).re)
      fun x => ((innerMover a i).z t (bk x)).im + e * ((innerMover a i).w t x).im := ?_
  · exact Mover.path_mem_region _ key
  refine slitRegion_of_clusters (U := fun p => ((innerMover a i).z t p).re)
    (V := fun p => ((innerMover a i).z t p).im) bk_mono he.1 he.2 (fun x y => ?_)
    (fun x y hb hxy => ?_) fun x y hb => Or.inl ?_
  · exact abs_le.2 ⟨by linarith [(hre x).2, (hre y).1], by linarith [(hre x).1, (hre y).2]⟩
  · have hp := ps_lt hb hxy
    by_cases ha : bk y = a
    · simp only [innerMover, hb, ha, if_true]
      have := genPath_comp_mem i 1 (by simp) ht (ps x) (ps y) hp
      simpa [GoodDiff] using this
    · left
      simp only [innerMover, hb, ha, if_false, off, Complex.ofReal_re]
      have : ((ps x : ℕ) : ℝ) < (ps y : ℕ) := by exact_mod_cast Fin.lt_def.1 hp
      linarith
  · have h4 : ((bk x : ℕ) : ℝ) + 1 ≤ (bk y : ℕ) := by exact_mod_cast Fin.lt_def.1 hb
    simp only [innerMover, Complex.natCast_re]
    exact le_abs.2 (Or.inl (by linarith))

end KZHolonomy.Cabling

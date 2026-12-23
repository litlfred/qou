import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.BlockMovers
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.PathMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenPathSep
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.EventuallySmall
import MathlibExt.KZHolonomy.Clustering

/-!
# Exchanging two small blocks stays in the region

Archimedean step: T3 `outer_mem_region`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {m k : ℕ}

/-- For small clusters the exchange of two blocks stays in the region of the flat section. -/
theorem outer_mem_region (j : Fin m) : ∀ᶠ e : ℝ in 𝓝[>] 0, ∀ t ∈ Icc (0 : ℝ) 1,
    (outerMover (k := k) j).path e t ∈ kzRegion ((m + 1) * (k + 1)) := by
  filter_upwards [eventually_small (k : ℝ)] with e he t ht
  have key : SlitRegion (fun x => ((outerMover (k := k) j).z t (bk x)).re + e * ((outerMover (k := k) j).w t x).re)
      fun x => ((outerMover (k := k) j).z t (bk x)).im + e * ((outerMover (k := k) j).w t x).im := ?_
  · exact Mover.path_mem_region _ key
  refine slitRegion_of_clusters (U := fun p => ((outerMover (k := k) j).z t p).re)
    (V := fun p => ((outerMover (k := k) j).z t p).im) bk_mono he.1 he.2 (fun x y => ?_)
    (fun x y hb hxy => Or.inl ?_) fun x y hb => ?_
  · have h1 : ((ps x : ℕ) : ℝ) ≤ k := by exact_mod_cast Nat.lt_succ_iff.1 (ps x).2
    have h2 : ((ps y : ℕ) : ℝ) ≤ k := by exact_mod_cast Nat.lt_succ_iff.1 (ps y).2
    have h3 : (0 : ℝ) ≤ (ps x : ℕ) := Nat.cast_nonneg _
    have h4 : (0 : ℝ) ≤ (ps y : ℕ) := Nat.cast_nonneg _
    simp only [outerMover, off, Complex.sub_re, Complex.ofReal_re]
    exact abs_le.2 ⟨by linarith, by linarith⟩
  · simp only [outerMover, off, Complex.sub_re, Complex.ofReal_re]
    have : ((ps x : ℕ) : ℝ) < (ps y : ℕ) := by exact_mod_cast Fin.lt_def.1 (ps_lt hb hxy)
    linarith
  · refine (genPath_sep j ht hb).imp_right fun h => ⟨h, ?_⟩
    simp only [outerMover, Complex.sub_im, Complex.ofReal_im, sub_self]

end KZHolonomy.Cabling

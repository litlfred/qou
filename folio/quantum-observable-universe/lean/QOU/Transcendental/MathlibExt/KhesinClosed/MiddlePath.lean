import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.QuadSmooth

/-!
# Paths through a middle point

`Legs`: paths `ρ(x)` from all points `x` into the unit ball of a chart, spread out over the
manifold. The path from `x'` to `x` runs along `ρ(x')`, then along a broken chord of the chart,
then back along `ρ(x)` (`midPath`). These paths form a path system (`isPathSystem_midPath`). The
loop that they form with paths to a point of the chart is, as far as linking numbers are concerned,
a quadrilateral in the chart (`link_err`).

Archimedean step: T1 link_err of bounded speed have bounded length
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [MeasurableSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}

section paths

variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
include hk hρ

/-- **The end loop is a quadrilateral of the chart**, as far as linking numbers are concerned. -/
theorem link_err [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M} (hμ : IsVolumeForm μ)
    {A B z : R3} {x' x : M} {a : ℝ → M} (ha : IsLoop I a) (h1 : Apart a (midPath k ρ A B x' x))
    (h2 : Apart a (cone k ρ z x)) (h3 : Apart a (cone k ρ z x')) {n n' : ℤ}
    (hn : Link μ a (errLoop (midPath k ρ A B) (cone k ρ z) x' x) n)
    (hn' : Link μ a (bdry (quad k ρ A B z x' x 0) (quad k ρ A B z x' x 1) (quad k ρ A B z x' x 2)
      (quad k ρ A B z x' x 3)) n') : n = n' := by
  have hc := isPath_cone hk hρ z
  have hp := isPath_midPath hk hρ A B x' x
  -- parts of the curves
  have left : ∀ {e e' : ℝ → M}, Apart a (jn e e') → Apart a e := fun h s hs t ht => by
    have := h s hs (t / 2) ⟨by linarith [ht.1], by linarith [ht.2]⟩
    rwa [jn_left _ _ (by linarith [ht.2]), mul_div_cancel₀ _ (two_ne_zero)] at this
  have right : ∀ {e e' : ℝ → M}, e 1 = e' 0 → Apart a (jn e e') → Apart a e' :=
    fun he h s hs t ht => by
      have := h s hs ((t + 1) / 2) ⟨by linarith [ht.1], by linarith [ht.2]⟩
      rwa [jn_right he (by linarith [ht.1]), mul_div_cancel₀ _ (two_ne_zero), add_sub_cancel_right]
        at this
  have c1 : ∀ x, ρ x 1 = cseg k (tip k ρ x) z 0 := fun x => by rw [cseg_zero, hρ.symm_tip]
  have j1 : brk k ρ A B x' x 1 = rev 1 (ρ x) 0 := by
    rw [brk_one, hρ.symm_tip, rev, sub_zero]
  have j2 : ρ x' 1 = jn (brk k ρ A B x' x) (rev 1 (ρ x)) 0 := by
    rw [jn_left _ _ (by norm_num), mul_zero, brk_zero, hρ.symm_tip]
  have j0 : cseg k (tip k ρ x') (mid A B (tip k ρ x)) 1 =
      cseg k (mid A B (tip k ρ x)) (tip k ρ x) 0 := by rw [cseg_one, cseg_zero]
  have ab := left (right j2 h1)
  let d : Fin 6 → ℝ → M := ![ρ x', ρ x, cseg k (tip k ρ x') (mid A B (tip k ρ x)),
    cseg k (mid A B (tip k ρ x)) (tip k ρ x), cseg k (tip k ρ x) z, cseg k (tip k ρ x') z]
  have hds : ∀ j, PiecewiseC1 I (d j) 1 := fun j => by
    fin_cases j
    exacts [hρ.piecewise _, hρ.piecewise _, piecewiseC1_cseg hk _ _, piecewiseC1_cseg hk _ _,
      piecewiseC1_cseg hk _ _, piecewiseC1_cseg hk _ _]
  obtain ⟨F, hF⟩ := exists_wind (c := d) hI hμ ha hds (fun j => by
    fin_cases j
    exacts [left h1, left h2, left ab, right j0 ab, right (c1 x) h2, right (c1 x') h3])
  set S := ⋃ j, d j '' Icc 0 1
  have hS : ∀ j, InS S (d j) := fun j =>
    ⟨continuousOn_of_piecewise (hds j), fun s hs => mem_iUnion.2 ⟨j, s, hs, rfl⟩⟩
  have s0 : InS S (ρ x') := hS 0
  have s1 : InS S (ρ x) := hS 1
  have s2 : InS S (cseg k (tip k ρ x') (mid A B (tip k ρ x))) := hS 2
  have s3 : InS S (cseg k (mid A B (tip k ρ x)) (tip k ρ x)) := hS 3
  have s4 : InS S (cseg k (tip k ρ x) z) := hS 4
  have s5 : InS S (cseg k (tip k ρ x') z) := hS 5
  have s4' : InS S (cseg k z (tip k ρ x)) := by rw [← rev_cseg]; exact s4.rev
  have sb := s2.jn s3 j0
  have sb1 := sb.jn s1.rev j1
  have sm := s0.jn sb1 j2
  have sc := s1.jn s4 (c1 x)
  have sc' := s0.jn s5 (c1 x')
  have j3 : cone k ρ z x 1 = rev 1 (cone k ρ z x') 0 := by
    rw [(hc x).2.1, rev, sub_zero, (hc x').2.1]
  have j4 : midPath k ρ A B x' x 1 = jn (cone k ρ z x) (rev 1 (cone k ρ z x')) 0 := by
    rw [hp.2.1, jn_left _ _ (by norm_num), mul_zero, (hc x).1]
  have e1 : F (errLoop (midPath k ρ A B) (cone k ρ z) x' x) = n :=
    hF.link _ ⟨piecewiseC1_jn hp.2.2 (piecewiseC1_jn (hc x).2.2 (piecewiseC1_rev (hc x').2.2) j3)
        j4,
      errLoop_closed (fun x' x => (isPath_midPath hk hρ A B x' x).1) (fun x => (hc x).1) _ _⟩
      (sm.jn (sc.jn sc'.rev j3) j4) n hn
  have hq := quad_ends (k := k) (ρ := ρ) A B z x' x
  obtain ⟨i1, i2⟩ := bdry_joints hq
  have e2 := hF.link _ (isLoop_bdry hq (quad_smooth hk A B z x' x 0) (quad_smooth hk A B z x' x 1)
    (quad_smooth hk A B z x' x 2) (quad_smooth hk A B z x' x 3))
      ((s2.jn s3 hq.h₁).jn (s4'.rev.jn s5.rev i1) i2) n' hn'
  rw [hF.bdry hq s2 s3 s4' s5] at e2
  change F (cseg k (tip k ρ x') (mid A B (tip k ρ x))) + F (cseg k (mid A B (tip k ρ x))
    (tip k ρ x)) - F (cseg k z (tip k ρ x)) - F (cseg k (tip k ρ x') z) = n' at e2
  rw [← rev_cseg k (tip k ρ x) z, hF.rev _ s4] at e2
  simp only [errLoop, midPath, brk, cone] at e1
  rw [hF.jn _ _ sm (sc.jn sc'.rev j3) j4, hF.jn _ _ sc sc'.rev j3, hF.rev _ sc',
    hF.jn _ _ s0 sb1 j2, hF.jn _ _ sb s1.rev j1, hF.rev _ s1, hF.jn _ _ s2 s3 j0,
    hF.jn _ _ s1 s4 (c1 x), hF.jn _ _ s0 s5 (c1 x')] at e1
  have : (n : ℝ) = n' := by linarith
  exact_mod_cast this

end paths

end

end MathlibExt.KhesinClosed

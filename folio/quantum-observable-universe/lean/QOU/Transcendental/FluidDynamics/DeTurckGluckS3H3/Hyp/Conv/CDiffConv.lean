import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.CDiffMono
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.ContinuousPosPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.IsOpenEmbeddingPosPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.IsOpenHalf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.MulPMem
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.OfPosMulP
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.OfPosPosPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.PosPrimeMem
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.PosPrimeOfPos

/-!
# Convolutions in hyperbolic space: `conv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `conv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : H3 → E}

variable {K : H3 → E →L[ℝ] F}

/-- **The convolution is of class `Cⁿ`.** -/
theorem CDiff.conv (hK : LocallyIntegrable K vol) {n : ℕ∞} (h : CDiff n V) (hs : HasCompactSupport V) : CDiff n (H3.conv K V) := by
  refine fun p₀ hp₀ => ?_
  -- a neighbourhood of the point with compact closure
  obtain ⟨B, hB, hB0, hBh⟩ := exists_compact_subset isOpen_half (show p₀ ∈ half from hp₀)
  have hBc : IsCompact (ofPos '' B) := by
    have : ofPos '' B = pos' ⁻¹' B := by
      ext x; constructor
      · rintro ⟨p, hp, rfl⟩; rwa [mem_preimage, pos'_ofPos (hBh hp)]
      · exact fun hx => ⟨pos' x, hx, ofPos_pos' x⟩
    rw [this]
    refine isOpenEmbedding_pos'.isInducing.isCompact_preimage' hB fun p hp => ⟨ofPos p, pos'_ofPos (hBh hp)⟩
  set S : Set H3 := (ofPos '' B)⁻¹ * tsupport V with hS
  have hSc : IsCompact S := hBc.inv.mul hs
  have hmem : ∀ p ∈ B, ∀ x, V (ofPos p * x) ≠ 0 → x ∈ S := fun p hp x hx =>
    ⟨(ofPos p)⁻¹, Set.inv_mem_inv.2 ⟨p, hp, rfl⟩, ofPos p * x, subset_tsupport V hx, by simp⟩
  have key := contDiffOn_integral (μ := vol.restrict S) (φ := pos') isOpenEmbedding_pos'.measurableEmbedding
    (hK.integrableOn_isCompact hSc) (n := n) (s := interior B) isOpen_interior (K := pos' '' S) (hSc.image continuous_pos')
    (Φ := fun p x => half.indicator (fun x => V (ofPos (mulP p x))) x) (fun p x hp hx => ?_) ?_
  · refine ((key p₀ hB0).contDiffAt (isOpen_interior.mem_nhds hB0)).contDiffWithinAt.congr_of_eventuallyEq ?_ ?_
    · exact mem_nhdsWithin_of_mem_nhds (Filter.mem_of_superset (isOpen_interior.mem_nhds hB0) fun p hp => conv_eq hmem hBh (interior_subset hp))
    · exact conv_eq hmem hBh (interior_subset hB0)
  · beta_reduce
    by_cases h' : x ∈ half
    · rw [indicator_of_mem h', ofPos_mulP (hBh (interior_subset hp)) h']
      by_contra hne
      exact hx ⟨ofPos x, hmem p (interior_subset hp) _ hne, pos'_ofPos h'⟩
    · exact indicator_of_notMem h' _
  · rintro ⟨p, x⟩ ⟨hp, -⟩
    refine ContDiffAt.contDiffWithinAt ?_
    have hp' := hBh (interior_subset hp)
    by_cases hx : x ∈ half
    · have hq : ContDiff ℝ n fun q : T3 × T3 => mulP q.1 q.2 := by
        refine contDiff_euclidean.2 fun i => ?_
        fin_cases i <;> simp [mulP] <;> fun_prop
      have h1 : ContDiffAt ℝ n (fun x => V (ofPos x)) (mulP p x) := h.contDiffAt (isOpen_half.mem_nhds (mulP_mem hp' hx))
      refine (h1.comp (p, x) hq.contDiffAt).congr_of_eventuallyEq ?_
      have : ∀ᶠ q : T3 × T3 in 𝓝 (p, x), q.2 ∈ half := continuous_snd.continuousAt.eventually (isOpen_half.mem_nhds hx)
      exact this.mono fun q hq' => by simp only [Function.uncurry, indicator_of_mem hq', Function.comp]
    · -- near a point outside the half-space the function vanishes
      have hcl : x ∉ pos' '' S := by rintro ⟨y, -, rfl⟩; exact hx (pos'_mem y)
      have hN : (pos' '' S)ᶜ ∈ 𝓝 x := (hSc.image continuous_pos').isClosed.isOpen_compl.mem_nhds hcl
      have h1 : ∀ᶠ q : T3 × T3 in 𝓝 (p, x), q.1 ∈ interior B ∧ q.2 ∉ pos' '' S :=
        (continuous_fst.continuousAt.eventually (isOpen_interior.mem_nhds hp)).and
          ((continuous_snd.tendsto (p, x)).eventually hN)
      refine (contDiffAt_const (c := (0 : E))).congr_of_eventuallyEq (h1.mono fun q hq => ?_)
      simp only [Function.uncurry]
      by_cases h' : q.2 ∈ half
      · rw [indicator_of_mem h', ofPos_mulP (hBh (interior_subset hq.1)) h']
        by_contra hne
        exact hq.2 ⟨ofPos q.2, hmem q.1 (interior_subset hq.1) _ hne, pos'_ofPos h'⟩
      · exact indicator_of_notMem h' _
  where
  conv_eq {S : Set H3} {B : Set T3} (hmem : ∀ p ∈ B, ∀ x, V (ofPos p * x) ≠ 0 → x ∈ S) (hBh : B ⊆ half) {p : T3} (hp : p ∈ B) :
      H3.conv K V (ofPos p) = ∫ x in S, K x (half.indicator (fun x => V (ofPos (mulP p x))) (pos' x)) ∂vol := by
    rw [H3.conv, ← setIntegral_eq_integral_of_forall_compl_eq_zero (s := S) fun x hx => ?_]
    · refine integral_congr_ae (Eventually.of_forall fun x => ?_)
      beta_reduce
      rw [indicator_of_mem (pos'_mem x), ofPos_mulP (hBh hp) (pos'_mem x), ofPos_pos']
    · by_contra hne
      exact hx (hmem p hp x fun h => hne (by rw [h, map_zero]))

end QOU.FluidDynamics.H3

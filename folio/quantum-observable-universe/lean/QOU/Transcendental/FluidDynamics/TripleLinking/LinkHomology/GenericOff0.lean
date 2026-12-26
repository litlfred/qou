import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairSymm

/-!
# Additive functions of loops in the complement of a two-component link: `generic_off0`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `generic_off0`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- **General position.** -/
lemma generic_off0 {X Y : ℝ → S3} (h : KnotPair X Y) : PathHom.Generic (Off0 X Y) := by
  let k := X 0
  have x0 : ∀ s ∈ Ioo (0 : ℝ) 1, X s ≠ k := fun s hs e => hs.1.ne' (h.hX.simple s ⟨hs.1.le, hs.2⟩ 0 ⟨le_rfl, one_pos⟩ e)
  have y0 : ∀ s, Y s ≠ k := fun s => (h.disj 0 s).symm
  let fX : E3 → ℝ × ℝ → E3 := fun a q => a + q.1 • (stereo k (X q.2) - a)
  let fY : E3 → ℝ × ℝ → E3 := fun a q => a + q.1 • (stereo k (Y q.2) - a)
  have d2 : ∀ {f : ℝ × ℝ → E3} {s : Set (ℝ × ℝ)}, ContDiffOn ℝ 1 f s → Convex ℝ s → dimH (f '' s) ≤ 2 := fun {f s} hf hs => by
    refine (hf.dimH_image_le hs Subset.rfl).trans ((dimH_mono (subset_univ _)).trans ?_)
    rw [Real.dimH_univ_eq_finrank]; simp
  have dX : ∀ a, dimH (fX a '' (univ ×ˢ Ioo 0 1)) ≤ 2 := fun a => d2 (fun q hq => by
    have h1 : ContDiffAt ℝ 1 (fun q : ℝ × ℝ => stereo k (X q.2)) q :=
      ContDiffAt.comp (g := fun s => stereo k (X s)) (f := Prod.snd) q (contDiffAt_stereo h.hX.smooth (x0 _ hq.2)) contDiffAt_snd
    exact (contDiffAt_const.add (contDiffAt_fst.smul (h1.sub contDiffAt_const))).contDiffWithinAt) (convex_univ.prod (convex_Ioo _ _))
  have dY : ∀ a, dimH (fY a '' univ) ≤ 2 := fun a => d2 (fun q _ => by
    have h1 : ContDiffAt ℝ 1 (fun q : ℝ × ℝ => stereo k (Y q.2)) q :=
      ContDiffAt.comp (g := fun s => stereo k (Y s)) (f := Prod.snd) q (contDiffAt_stereo h.hY.smooth (y0 _)) contDiffAt_snd
    exact (contDiffAt_const.add (contDiffAt_fst.smul (h1.sub contDiffAt_const))).contDiffWithinAt) convex_univ
  intro s fs hs
  have hd : dimH (⋃ a ∈ s, (fX a '' (univ ×ˢ Ioo 0 1) ∪ fY a '' univ)) < Module.finrank ℝ E3 := by
    refine lt_of_le_of_lt (b := 2) ?_ (by simp; norm_num)
    refine (dimH_bUnion fs.countable fun a => (fX a '' (univ ×ˢ Ioo 0 1) ∪ fY a '' univ)).trans_le ?_
    exact iSup₂_le fun a _ => by rw [dimH_union]; exact max_le (dX a) (dY a)
  refine (dense_compl_of_dimH_lt_finrank hd).mono fun m hm a ha z hz => ?_
  have cone : ∀ y, a ≠ y → y ∈ segment ℝ a m → ∃ l : ℝ, m = a + l • (y - a) := fun y hy hz => by
    rw [segment_eq_image_lineMap] at hz
    obtain ⟨u, -, hu⟩ := hz
    rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add] at hu
    have u0 : u ≠ 0 := by rintro rfl; exact hy (by rw [← hu]; simp)
    exact ⟨u⁻¹, by rw [← hu, add_sub_cancel_right, smul_smul, inv_mul_cancel₀ u0, one_smul]; abel⟩
  refine ⟨fun u e => ?_, fun u e => ?_⟩
  · have hu : Int.fract u ∈ Ioo (0 : ℝ) 1 := by
      refine ⟨(Int.fract_nonneg u).lt_of_ne' fun e0 => ?_, Int.fract_lt_one u⟩
      rw [eq_fract h.hX.periodic, e0] at e
      exact unst_ne _ _ e.symm
    rw [eq_fract h.hX.periodic] at e
    have ez : stereo k (X (Int.fract u)) = z := by rw [e]; exact stereo_unst _ _
    obtain ⟨l, hl⟩ := cone z (fun e' => (hs ha).1 (Int.fract u) (by rw [e, e'])) hz
    exact hm (mem_iUnion₂.2 ⟨a, ha, Or.inl ⟨(l, Int.fract u), ⟨mem_univ _, hu⟩, by simp only [fX, ez]; exact hl.symm⟩⟩)
  · have ez : stereo k (Y u) = z := by rw [e]; exact stereo_unst _ _
    obtain ⟨l, hl⟩ := cone z (fun e' => (hs ha).2 u (by rw [e, e'])) hz
    exact hm (mem_iUnion₂.2 ⟨a, ha, Or.inr ⟨(l, u), mem_univ _, by simp only [fY, ez]; exact hl.symm⟩⟩)

end QOU.TripleLinking

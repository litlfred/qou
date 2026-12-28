import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# A map of constant rank that is open at a point is a submersion there

Let `b` be smooth near `0`, and let the rank of `Db(a)` be at most the rank of `Db(0)` for `a` near
`0`. Let `q` be a projection onto the range of `Db(0)`. Then `b` is constant on the fibres of
`q ∘ b` near `0`. So no point `b(0) + t z` with `q z = 0`, `t z ≠ 0` is a value of `b` near `0`.

Archimedean step: T3 `MathlibExt.surjective_fderiv_of_open`
-/

namespace MathlibExt

open Filter Topology Module Metric
open scoped ContDiff

variable {L E : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L] [FiniteDimensional ℝ L]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- **A map of constant rank that is open at a point is a submersion there.** -/
theorem surjective_fderiv_of_open {b : L → E} (hb : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ b a)
    (rank : ∀ᶠ a in 𝓝 0, finrank ℝ (LinearMap.range (fderiv ℝ b a).toLinearMap) ≤
      finrank ℝ (LinearMap.range (fderiv ℝ b 0).toLinearMap))
    (op : ∀ A ∈ 𝓝 (0 : L), b '' A ∈ 𝓝 (b 0)) : Function.Surjective (fderiv ℝ b 0) := by
  haveI := FiniteDimensional.complete ℝ L
  haveI := FiniteDimensional.complete ℝ E
  let W := LinearMap.range (fderiv ℝ b 0).toLinearMap
  let Z := LinearMap.ker (fderiv ℝ b 0).toLinearMap
  obtain ⟨q₀, hq₀⟩ := W.subtype.exists_leftInverse_of_injective W.ker_subtype
  obtain ⟨P₀, hP₀⟩ := Z.subtype.exists_leftInverse_of_injective Z.ker_subtype
  haveI := FiniteDimensional.complete ℝ W
  let q : E →L[ℝ] W := q₀.toContinuousLinearMap
  let P : L →L[ℝ] Z := P₀.toContinuousLinearMap
  have hq (w : W) : q w = w := LinearMap.congr_fun hq₀ w
  have hP (z : Z) : P z = z := LinearMap.congr_fun hP₀ z
  let D (a : L) : L →L[ℝ] W × Z := (q.comp (fderiv ℝ b a)).prod P
  have hs0 : Function.Surjective (q.comp (fderiv ℝ b 0)) := by
    rintro ⟨w, a, rfl⟩
    exact ⟨a, hq ⟨_, a, rfl⟩⟩
  have hinj : Function.Injective (D 0).toLinearMap := by
    refine (injective_iff_map_eq_zero _).mpr fun a ha => ?_
    have h1 : q (fderiv ℝ b 0 a) = 0 := congrArg Prod.fst ha
    have h2 : P a = 0 := congrArg Prod.snd ha
    have h4 := (hq ⟨fderiv ℝ b 0 a, a, rfl⟩).symm.trans h1
    have h3 : a ∈ Z := LinearMap.mem_ker.mpr (congrArg Subtype.val h4)
    exact congrArg Subtype.val ((hP ⟨a, h3⟩).symm.trans h2)
  have hdim : finrank ℝ L = finrank ℝ (W × Z) := by
    rw [finrank_prod]; exact (LinearMap.finrank_range_add_finrank_ker _).symm
  let De : L ≃L[ℝ] W × Z := (LinearEquiv.ofInjectiveOfFinrankEq _ hinj hdim).toContinuousLinearEquiv
  have hDe : (De : L →L[ℝ] W × Z) = D 0 := ContinuousLinearMap.ext fun _ => rfl
  let Q (a : L) : W × Z := (q (b a), P a)
  have hQs {a} (h : ContDiffAt ℝ ∞ b a) : ContDiffAt ℝ ∞ Q a :=
    (q.contDiff.contDiffAt.comp a h).prodMk P.contDiff.contDiffAt
  have hQd {a} (h : ContDiffAt ℝ ∞ b a) : HasFDerivAt Q (D a) a :=
    (q.hasFDerivAt.comp a (h.differentiableAt (by simp)).hasFDerivAt).prodMk P.hasFDerivAt
  have b0 := hb.self_of_nhds
  have hstrict : HasStrictFDerivAt Q (De : L →L[ℝ] W × Z) 0 := by
    rw [hDe, ← (hQd b0).fderiv]
    exact (hQs b0).hasStrictFDerivAt (by simp)
  let H := hstrict.toOpenPartialHomeomorph Q
  have hH : (H : L → W × Z) = Q := hstrict.toOpenPartialHomeomorph_coe
  have h0s : (0 : L) ∈ H.source := hstrict.mem_toOpenPartialHomeomorph_source
  have hQ0 : Q 0 = (q (b 0), 0) := by simp [Q]
  have h0t : ((q (b 0), 0) : W × Z) ∈ H.target := by
    rw [← hQ0, ← hH]; exact H.map_source h0s
  let p (z : Z) : L := H.symm (q (b 0), z)
  have hp0 : p 0 = 0 := by
    change H.symm (q (b 0), 0) = 0
    rw [← hQ0, ← hH]; exact H.left_inv h0s
  have cz : Tendsto (fun z : Z => (q (b 0), z)) (𝓝 0) (𝓝 (q (b 0), 0)) :=
    (Continuous.prodMk_right (q (b 0))).tendsto 0
  have pc : Tendsto p (𝓝 0) (𝓝 0) := by
    have := (H.symm.continuousAt h0t).tendsto.comp cz
    change Tendsto p (𝓝 0) (𝓝 (p 0)) at this
    rwa [hp0] at this
  -- near `0` the derivatives of `b` and `q ∘ b` have the same kernel
  have ker : ∀ᶠ a in 𝓝 0, ∀ h, q (fderiv ℝ b a h) = 0 → fderiv ℝ b a h = 0 := by
    obtain ⟨R, hR⟩ := (q.comp (fderiv ℝ b 0)).toLinearMap.exists_rightInverse_of_surjective
      (LinearMap.range_eq_top.mpr hs0)
    have h1 : ContinuousAt (fun a => (q.comp (fderiv ℝ b a)).comp R.toContinuousLinearMap) 0 :=
      ((contDiffAt_const.clm_comp (b0.fderiv_right (m := ∞) (by simp))).clm_comp
        contDiffAt_const).continuousAt
    have h2 : (q.comp (fderiv ℝ b 0)).comp R.toContinuousLinearMap =
        (ContinuousLinearEquiv.refl ℝ W : W →L[ℝ] W) :=
      ContinuousLinearMap.ext fun x => LinearMap.congr_fun hR x
    have h3 := h1.eventually (h2 ▸ (ContinuousLinearEquiv.refl ℝ W).nhds)
    filter_upwards [h3, rank] with a ⟨e, he⟩ hr h hh
    have h4 : LinearMap.range (q.comp (fderiv ℝ b a)).toLinearMap = ⊤ :=
      LinearMap.range_eq_top.mpr fun y => ⟨R (e.symm y),
        (DFunLike.congr_fun he (e.symm y)).symm.trans (e.apply_symm_apply y)⟩
    have r1 := LinearMap.finrank_range_add_finrank_ker (q.comp (fderiv ℝ b a)).toLinearMap
    have r2 := LinearMap.finrank_range_add_finrank_ker (fderiv ℝ b a).toLinearMap
    rw [h4, finrank_top] at r1
    have h5 : LinearMap.ker (fderiv ℝ b a).toLinearMap ≤
        LinearMap.ker (q.comp (fderiv ℝ b a)).toLinearMap := fun x hx => by
      have hx' : fderiv ℝ b a x = 0 := hx
      change q (fderiv ℝ b a x) = 0
      rw [hx', map_zero]
    have h6 : LinearMap.ker (fderiv ℝ b a).toLinearMap =
        LinearMap.ker (q.comp (fderiv ℝ b a)).toLinearMap := by
      refine Submodule.eq_of_le_of_finrank_le h5 ?_
      have : finrank ℝ (LinearMap.range (fderiv ℝ b a).toLinearMap) ≤ finrank ℝ W := hr
      omega
    have h7 : h ∈ LinearMap.ker (q.comp (fderiv ℝ b a)).toLinearMap := hh
    rw [← h6] at h7
    exact h7
  have good : ∀ᶠ a in 𝓝 0, (D a).IsInvertible := by
    have h1 : ContinuousAt (fderiv ℝ Q) 0 :=
      ((hQs b0).fderiv_right (m := ∞) (by simp)).continuousAt
    have h2 : ∀ᶠ a in 𝓝 0, (fderiv ℝ Q a).IsInvertible := by
      refine h1.eventually ?_
      rw [(hQd b0).fderiv, ← hDe]; exact De.nhds
    filter_upwards [h2, hb] with a k1 k2
    rwa [(hQd k2).fderiv] at k1
  have tgt : ∀ᶠ z : Z in 𝓝 0, ((q (b 0), z) : W × Z) ∈ H.target :=
    cz.eventually (H.open_target.mem_nhds h0t)
  -- `b` is constant on the fibre of `q ∘ b`
  have cst : ∀ᶠ z in 𝓝 0, b (p z) = b 0 := by
    have hz : ∀ᶠ z in 𝓝 0, HasFDerivAt (fun z => b (p z)) (0 : Z →L[ℝ] E) z := by
      filter_upwards [tgt.eventually_nhds, pc.eventually good, pc.eventually hb, pc.eventually ker]
        with z k1 ⟨e, he⟩ k3 k4
      have h1 : HasFDerivAt H.symm (e.symm : W × Z →L[ℝ] L) (q (b 0), z) := by
        refine H.hasFDerivAt_symm k1.self_of_nhds ?_
        rw [hH, he]; exact hQd k3
      have h2 : HasFDerivAt p ((e.symm : W × Z →L[ℝ] L).comp
          ((0 : Z →L[ℝ] W).prod (ContinuousLinearMap.id ℝ Z))) z :=
        h1.comp z ((hasFDerivAt_const (q (b 0)) z).prodMk (hasFDerivAt_id z))
      have h3 := (k3.differentiableAt (by simp)).hasFDerivAt.comp z h2
      refine h3.congr_fderiv (ContinuousLinearMap.ext fun h => k4 _ ?_)
      have h4 : D (p z) (e.symm (0, h)) = (0, h) := by rw [← he]; exact e.apply_symm_apply _
      exact congrArg Prod.fst h4
    obtain ⟨r, hr, hB⟩ := Metric.eventually_nhds_iff_ball.mp hz
    filter_upwards [ball_mem_nhds 0 hr] with z hz'
    have h2 := (convex_ball (0 : Z) r).is_const_of_fderivWithin_eq_zero (𝕜 := ℝ)
      (fun x hx => (hB x hx).differentiableAt.differentiableWithinAt)
      (fun x hx => (hB x hx).hasFDerivWithinAt.fderivWithin
        (isOpen_ball.uniqueDiffWithinAt hx)) hz' (mem_ball_self hr)
    change b (p z) = b (p 0) at h2
    rwa [hp0] at h2
  have fib : ∀ᶠ a in 𝓝 0, q (b a) = q (b 0) → b a = b 0 := by
    have h1 : Tendsto P (𝓝 0) (𝓝 0) := by simpa using P.continuous.tendsto 0
    filter_upwards [H.open_source.mem_nhds h0s, h1.eventually cst] with a k1 k2 k3
    have h2 : p (P a) = a := by
      change H.symm (q (b 0), P a) = a
      rw [← k3]
      change H.symm (Q a) = a
      rw [← hH]; exact H.left_inv k1
    rwa [h2] at k2
  have hker : ∀ z, q z = 0 → z = 0 := fun z hz => by
    have h1 : Tendsto (fun t : ℝ => b 0 + t • z) (𝓝[≠] 0) (𝓝 (b 0)) := by
      have : Continuous fun t : ℝ => b 0 + t • z :=
        continuous_const.add (continuous_id.smul continuous_const)
      have h2 := this.tendsto 0
      rw [zero_smul, add_zero] at h2
      exact h2.mono_left nhdsWithin_le_nhds
    obtain ⟨t, ⟨a, ha, hat⟩, ht⟩ := ((h1.eventually (op _ fib)).and self_mem_nhdsWithin).exists
    have h3 : b a = b 0 := ha (by rw [hat, map_add, map_smul, hz, smul_zero, add_zero])
    rw [hat] at h3
    exact (smul_eq_zero.mp (add_eq_left.mp h3)).resolve_left ht
  intro y
  have h1 : y - (q y : E) = 0 := hker _ (by rw [map_sub, hq, sub_self])
  obtain ⟨a, ha⟩ := (q y).2
  exact ⟨a, ha.trans (sub_eq_zero.mp h1).symm⟩

end MathlibExt

import Mathlib.Analysis.Complex.Tietze
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Topology.MetricSpace.HausdorffDimension

/-!
# Extending a map into a sphere of larger dimension

Let `E` and `F` be finite-dimensional real normed spaces with `dim E < dim F`, let `A ⊆ E` be
closed, and let `g : E → F` be continuous on `A` with `‖g‖ = 1` there. Then `g` extends from `A` to
a continuous map of `E` into the unit sphere of `F` (`exists_unit_extension`).

With `E = ℂ`, `A` the unit circle and `F` of real dimension at least `3`, this says that every loop
on the unit sphere of `F` bounds a disc, so the sphere is simply connected.

## The argument

Extend `g` to a continuous map `G : E → F` (Tietze). Choose a smooth `f` with `‖f − G‖ < 1/8`. Its
range is not all of `F`, because `dim E < dim F`; it misses points of every ball, so some `c` with
`‖c‖ < 1/8` is not a value of `f`. Then `h = f − c` has no zero and `‖G − h‖ < 1/4`. Put

  `k = h + min(1, (4/3)‖h‖) • (G − h)`.

The correction has norm less than `‖h‖`, so `k` has no zero. On `A` one has `‖h‖ > 3/4`, the minimum
is `1`, and `k = G = g`. The extension is `k / ‖k‖`.

Archimedean step: T3 exists_unit_extension
-/

namespace SphereMapExtension

open Set Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

/-- **Extension into a sphere.** A continuous unit-vector field on a closed subset of `E`, with
values in a space of larger dimension, extends to all of `E`. -/
theorem exists_unit_extension (hd : Module.finrank ℝ E < Module.finrank ℝ F) {A : Set E}
    (hA : IsClosed A) {g : E → F} (hg : ContinuousOn g A) (h1 : ∀ x ∈ A, ‖g x‖ = 1) :
    ∃ k : E → F, Continuous k ∧ (∀ x, ‖k x‖ = 1) ∧ EqOn k g A := by
  -- the Tietze extension
  obtain ⟨G, hG⟩ := ContinuousMap.exists_restrict_eq hA ⟨A.restrict g, hg.restrict⟩
  have hGA : ∀ x ∈ A, G x = g x := fun x hx => DFunLike.congr_fun hG ⟨x, hx⟩
  -- a smooth approximation
  obtain ⟨f, hf⟩ := exists_contMDiffMap_forall_mem_convex_of_local_const (n := (⊤ : ℕ∞)) (I := modelWithCornersSelf ℝ E)
    (t := fun x => ball (G x) (1 / 8)) (fun x => convex_ball _ _) fun x =>
      ⟨G x, ((G.continuous.tendsto x).eventually
        (ball_mem_nhds (G x) (show (0 : ℝ) < 1 / 8 by norm_num))).mono
          fun y hy => by simpa [dist_comm] using hy⟩
  have hfs : ContDiff ℝ 1 f := (contMDiff_iff_contDiff.1 f.contMDiff).of_le (by simp)
  -- a small value that is missed
  obtain ⟨c, hc, hcf⟩ := (hfs.dense_compl_range_of_finrank_lt_finrank hd).exists_dist_lt 0
    (show (0 : ℝ) < 1 / 8 by norm_num)
  have hh0 : ∀ x, f x - c ≠ 0 := fun x hx => hc ⟨x, sub_eq_zero.1 hx⟩
  have hhG : ∀ x, ‖G x - (f x - c)‖ < 1 / 4 := fun x => by
    have h1 : ‖G x - f x‖ < 1 / 8 := by simpa [dist_eq_norm, norm_sub_rev] using hf x
    have h2 : ‖c‖ < 1 / 8 := by simpa [dist_eq_norm] using hcf
    calc ‖G x - (f x - c)‖ = ‖(G x - f x) + c‖ := by congr 1; abel
      _ ≤ ‖G x - f x‖ + ‖c‖ := norm_add_le _ _
      _ < 1 / 4 := by linarith
  set h : E → F := fun x => f x - c with hhdef
  have hhc : Continuous h := hfs.continuous.sub continuous_const
  set k : E → F := fun x => h x + min 1 (4 / 3 * ‖h x‖) • (G x - h x) with hkdef
  have hkc : Continuous k := hhc.add
    ((continuous_const.min (continuous_const.mul hhc.norm)).smul (G.continuous.sub hhc))
  have hk0 : ∀ x, k x ≠ 0 := fun x hx => by
    have hpos : 0 < ‖h x‖ := norm_pos_iff.2 (hh0 x)
    have he : ‖h x‖ = ‖min 1 (4 / 3 * ‖h x‖) • (G x - h x)‖ := by
      have hx' : h x + min 1 (4 / 3 * ‖h x‖) • (G x - h x) = 0 := hx
      exact (congrArg _ (eq_neg_of_add_eq_zero_left hx')).trans (norm_neg _)
    rw [norm_smul, Real.norm_of_nonneg (le_min zero_le_one (by positivity))] at he
    have h3 : min 1 (4 / 3 * ‖h x‖) * ‖G x - h x‖ ≤ 4 / 3 * ‖h x‖ * (1 / 4) :=
      mul_le_mul (min_le_right _ _) (hhG x).le (norm_nonneg _) (by positivity)
    linarith
  refine ⟨fun x => ‖k x‖⁻¹ • k x, (hkc.norm.inv₀ fun x => norm_ne_zero_iff.2 (hk0 x)).smul hkc,
    fun x => norm_smul_inv_norm (𝕜 := ℝ) (hk0 x), fun x hx => ?_⟩
  have hn : ‖G x‖ = 1 := by rw [hGA x hx, h1 x hx]
  have h4 : 3 / 4 < ‖h x‖ := by
    have := norm_sub_norm_le (G x) (h x)
    have := hhG x
    linarith
  have hk : k x = g x := by
    simp only [hkdef]
    rw [min_eq_left (by linarith), one_smul, add_sub_cancel, hGA x hx]
  simp only [hk, h1 x hx, inv_one, one_smul]

end SphereMapExtension

/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.Topology.TietzeExtension

/-!
# Approximation by trigonometric polynomials on a compact set, with a global bound

Let `f` be a bounded continuous real function on `ℝ^ι`, `ι` finite, `K` a compact set and `ε > 0`.
There is a trigonometric polynomial `P` with `|P - f| ≤ ε` on `K` and `|P| ≤ ‖f‖ + ε` everywhere.

After scaling, `K` embeds in the torus `(ℝ/ℤ)^ι`. Tietze's theorem extends `f|_K` to the torus
with the same norm, and trigonometric polynomials are dense there by the Stone–Weierstrass theorem.

Archimedean step: T3 `exists_trigPoly_approx`

-- Ref: [billingsley1995]
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory UnitAddTorus

namespace TrigPoly

variable {ι : Type*} [Fintype ι]

/-- The trigonometric polynomial with coefficients `c n` at the frequencies `r n`. -/
noncomputable def eval (r : ℝ) (c : (ι → ℤ) →₀ ℂ) (x : ι → ℝ) : ℂ :=
  c.sum fun n a => a * Complex.exp ((∑ i, r * n i * x i : ℝ) * Complex.I)

/-- **Approximation on a compact set, with a global bound.** -/
theorem exists_trigPoly_approx (f : BoundedContinuousFunction (ι → ℝ) ℝ) {K : Set (ι → ℝ)}
    (hK : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∃ (r : ℝ) (c : (ι → ℤ) →₀ ℂ), (∀ x ∈ K, ‖eval r c x - f x‖ ≤ ε) ∧
      ∀ x, ‖eval r c x‖ ≤ ‖f‖ + ε := by
  have hF : ∀ (n : ι → ℤ) (r : ℝ) (x : ι → ℝ),
      mFourier n (fun i => ((r * x i : ℝ) : UnitAddCircle)) =
        Complex.exp ((∑ i, 2 * Real.pi * r * n i * x i : ℝ) * Complex.I) := fun n r x => by
    simp only [mFourier, ContinuousMap.coe_mk, fourier_coe_apply]
    rw [← Complex.exp_sum, Complex.ofReal_sum, Finset.sum_mul]
    refine congrArg Complex.exp (Finset.sum_congr rfl fun i _ => ?_)
    push_cast
    ring
  obtain ⟨R, hR, hKR⟩ : ∃ R : ℝ, 0 < R ∧ ∀ x ∈ K, ‖x‖ ≤ R := by
    obtain ⟨R, hR⟩ := hK.isBounded.exists_norm_le
    exact ⟨max R 1, lt_max_of_lt_right one_pos, fun x hx => (hR x hx).trans (le_max_left _ _)⟩
  set s : ℝ := (4 * R)⁻¹ with hs
  have hs0 : 0 < s := by positivity
  let π' : (ι → ℝ) → UnitAddTorus ι := fun x i => ((s * x i : ℝ) : UnitAddCircle)
  have hπ : Continuous π' := by
    refine continuous_pi fun i => ?_
    exact (AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_const.mul (continuous_apply i))
  have hin : ∀ x ∈ K, ∀ i, s * x i ∈ Ico (-(1 / 2) : ℝ) (-(1 / 2) + 1) := fun x hx i => by
    have h1 := abs_le.mp ((norm_le_pi_norm x i).trans (hKR x hx))
    have h2 : s * R = 1 / 4 := by rw [hs]; field_simp
    constructor <;> nlinarith [h1.1, h1.2]
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have he : IsClosedEmbedding fun x : K => π' x := by
    refine (hπ.comp continuous_subtype_val).isClosedEmbedding fun x y hxy => ?_
    refine Subtype.ext (funext fun i => ?_)
    have h1 := congrFun hxy i
    have h2 := (AddCircle.coe_eq_coe_iff_of_mem_Ico (p := (1 : ℝ)) (a := -(1 / 2))
      (hin x x.2 i) (hin y y.2 i)).mp h1
    exact mul_left_cancel₀ hs0.ne' h2
  obtain ⟨h, hhn, hh⟩ := BoundedContinuousFunction.exists_extension_norm_eq_of_isClosedEmbedding
    (f.restrict K) he
  let H : C(UnitAddTorus ι, ℂ) := ⟨fun y => (h y : ℂ), Complex.continuous_ofReal.comp h.continuous⟩
  have hH : H ∈ closure (Submodule.span ℂ (range (mFourier (d := ι))) :
      Set C(UnitAddTorus ι, ℂ)) := by
    have := congrArg (fun S : Submodule ℂ C(UnitAddTorus ι, ℂ) => H ∈ S)
      (span_mFourier_closure_eq_top (d := ι))
    exact this.mpr Submodule.mem_top
  obtain ⟨g, hg, hgH⟩ := Metric.mem_closure_iff.mp hH ε hε
  obtain ⟨c, rfl⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp hg
  rw [dist_comm, dist_eq_norm] at hgH
  have hev : ∀ x, eval (2 * Real.pi * s) c x =
      (c.sum fun i a => a • mFourier i : C(UnitAddTorus ι, ℂ)) (π' x) := fun x => by
    simp only [eval, Finsupp.sum, ContinuousMap.coe_sum, Finset.sum_apply, ContinuousMap.coe_smul,
      Pi.smul_apply, smul_eq_mul]
    exact Finset.sum_congr rfl fun n _ => by rw [← hF]
  have hd : ∀ x, ‖eval (2 * Real.pi * s) c x - (h (π' x) : ℂ)‖ ≤ ε := fun x => by
    rw [hev]
    exact ((c.sum (fun i a => a • mFourier i) - H).norm_coe_le_norm (π' x)).trans hgH.le
  refine ⟨2 * Real.pi * s, c, fun x hx => ?_, fun x => ?_⟩
  · have h1 : h (π' x) = f x := congrFun hh ⟨x, hx⟩
    rw [← h1]
    exact hd x
  · have h2 : ‖(h (π' x) : ℂ)‖ ≤ ‖f‖ := by
      rw [Complex.norm_real]
      refine (h.norm_coe_le_norm _).trans (hhn.trans_le ?_)
      exact (BoundedContinuousFunction.norm_le (norm_nonneg f)).mpr fun y =>
        f.norm_coe_le_norm y
    calc _ = ‖(eval (2 * Real.pi * s) c x - (h (π' x) : ℂ)) + (h (π' x) : ℂ)‖ := by
          rw [sub_add_cancel]
      _ ≤ ε + ‖f‖ := (norm_add_le _ _).trans (add_le_add (hd x) h2)
      _ = ‖f‖ + ε := add_comm _ _

end TrigPoly

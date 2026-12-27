/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLBendLines
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Between bend points the moving edge is a straight segment (issue #8902, step 3a)

Step 3 of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`. By `IsPL.exists_bendLines` the edge
track `f` agrees with one affine map on each open slice segment `{t} × (s₁, s₂)` that no bend point
crosses. The track of an isotopy is continuous, so the agreement extends to the closed segment, and
there the slice is the straight segment between its two end values. So at time `t` the image of the
edge is the polygon through the images of its bend points.

## What is a THEOREM here

* `eq_lineMap_of_eqOn_Ioo` — a continuous `g : ℝ → F` that is affine on `(s₁, s₂)` is, on
  `[s₁, s₂]`, the segment from `g s₁` to `g s₂`;
* `IsPL.exists_bendLines_segment` — for a continuous PL map of the plane, every slice segment that no
  bend point crosses is mapped onto the straight segment between its end values.

The continuity, and the closure argument, are archimedean.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- **Affine inside, continuous at the ends, so a segment.** -/
theorem eq_lineMap_of_eqOn_Ioo {g : ℝ → F} (hg : Continuous g) {s₁ s₂ : ℝ} (h12 : s₁ < s₂)
    (B : ℝ →ᵃ[ℝ] F) (hB : ∀ s ∈ Ioo s₁ s₂, g s = B s) {s : ℝ} (hs : s ∈ Icc s₁ s₂) :
    g s = AffineMap.lineMap (g s₁) (g s₂) ((s - s₁) / (s₂ - s₁)) := by
  have hBc : Continuous B := by
    have h : (B : ℝ → F) = fun x => B.linear x + B 0 := funext (affine_apply_eq ℝ B)
    rw [h]; exact B.linear.continuous_of_finiteDimensional.add continuous_const
  have hcl : EqOn g B (closure (Ioo s₁ s₂)) := EqOn.closure hB hg hBc
  rw [closure_Ioo h12.ne] at hcl
  have e1 := hcl (left_mem_Icc.2 h12.le)
  have e2 := hcl (right_mem_Icc.2 h12.le)
  rw [hcl hs, e1, e2, ← AffineMap.apply_lineMap]
  congr 1
  rw [AffineMap.lineMap_apply_ring']
  have : s₂ - s₁ ≠ 0 := sub_ne_zero.2 h12.ne'
  field_simp
  ring

/-- **The slice through `(t, ·)` as an affine map of `s`.** -/
noncomputable def sliceAffine (A : ℝ × ℝ →ᵃ[ℝ] F) (t : ℝ) : ℝ →ᵃ[ℝ] F :=
  A.comp ((LinearMap.inr ℝ ℝ ℝ).toAffineMap + AffineMap.const ℝ ℝ ((t, 0) : ℝ × ℝ))

theorem sliceAffine_apply (A : ℝ × ℝ →ᵃ[ℝ] F) (t s : ℝ) : sliceAffine A t s = A (t, s) := by
  simp [sliceAffine]

/-- **A continuous PL map of the plane sends bend-free slice segments onto straight segments.**
There are finitely many bend lines `(u k, v k, r k)` such that, whenever the open segment
`{t} × (s₁, s₂)` contains no bend point, `f (t, ·)` on `[s₁, s₂]` is the segment from `f (t, s₁)` to
`f (t, s₂)`. -/
theorem IsPL.exists_bendLines_segment {f : ℝ × ℝ → F} (hf : IsPL ℝ f) (hc : Continuous f) :
    ∃ (κ : Type) (_ : Fintype κ) (u v r : κ → ℝ),
      ∀ t s₁ s₂ : ℝ, s₁ < s₂ →
        (∀ k, v k ≠ 0 → (r k - u k * t) / v k ∉ Ioo s₁ s₂) →
        ∀ s ∈ Icc s₁ s₂,
          f (t, s) = AffineMap.lineMap (f (t, s₁)) (f (t, s₂)) ((s - s₁) / (s₂ - s₁)) := by
  obtain ⟨κ, hκ, u, v, r, n, hn, A, hA⟩ := hf.exists_bendLines
  refine ⟨κ, hκ, u, v, r, fun t s₁ s₂ h12 hb s hs => ?_⟩
  have hmid : (s₁ + s₂) / 2 ∈ Ioo s₁ s₂ := ⟨by linarith, by linarith⟩
  obtain ⟨i, hi⟩ := hA t s₁ s₂ _ hmid hb
  have hgc : Continuous fun x : ℝ => f (t, x) := hc.comp (continuous_const.prodMk continuous_id)
  exact eq_lineMap_of_eqOn_Ioo hgc h12 (sliceAffine (A i) t)
    (fun x hx => by rw [sliceAffine_apply]; exact hi x hx) hs

end QOU.MathlibExt.PL

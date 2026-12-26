import QOU.Transcendental.Observations.SpectralMeasure.BumpTendstoZero

/-!
# SpectralMeasure: `atom`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 atom
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported
open QOU.Observations.CoulombFormAlgebra

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (hK : IsSelfAdjoint K)
include hK

/-- **Point masses**: if `x = e + y` with `K e = t e` and `y` in the closure of the range of `K − t`,
the mass of `{t}` is `‖e‖²`. -/
theorem atom {e y : V} {t : ℝ} (he : K e = t • e)
    (hy : y ∈ closure (range fun z => K z - t • z)) (h : IsSpectral K (e + y) ν) :
    ν.real {t} = ‖e‖ ^ 2 := by
  have hort : ⟪y, e⟫ = 0 := by
    have hc : IsClosed {v : V | ⟪v, e⟫ = 0} := isClosed_eq (by fun_prop) continuous_const
    refine (hc.closure_subset_iff.2 ?_) hy
    rintro _ ⟨z, rfl⟩
    have := hK.isSymmetric z e
    simp only [ContinuousLinearMap.coe_coe] at this
    simp only [mem_setOf_eq, inner_sub_left, this, he, ← Complex.coe_smul, inner_smul_left,
      inner_smul_right, Complex.conj_ofReal, sub_self]
  refine tendsto_nhds_unique (tendsto_atom h t) ?_
  have h1 : ∀ n, ∫ s, bump t n s ∂ν = (⟪e + y, e + cfc (bump t n) K y⟫).re := by
    intro n
    rw [h.integral_eq _ (bump_continuous t n), map_add, cfc_eigen hK he (bump_continuous t n)]
    simp [bump]
  simp only [h1]
  have h2 : Tendsto (fun n => (⟪e + y, e + cfc (bump t n) K y⟫).re) atTop
      (𝓝 (⟪e + y, e + 0⟫).re) :=
    (Complex.continuous_re.tendsto _).comp
      (tendsto_const_nhds.inner (tendsto_const_nhds.add (bump_tendsto_zero hK hy)))
  convert h2 using 2
  rw [add_zero, inner_add_left, hort, add_zero]
  exact (inner_self_eq_norm_sq (𝕜 := ℂ) e).symm

end QOU.Transcendental.Observations.SpectralMeasure

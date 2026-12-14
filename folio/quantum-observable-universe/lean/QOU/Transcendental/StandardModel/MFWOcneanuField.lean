import QOU.StandardModel.MFWOcneanuInstance
import BraidKnotOctonion.OcneanuMarkovTraceEveryZ

/-!
# The Ocneanu trace at every `z` as an MFW Markov trace

Instantiates the adapter `QOU.StandardModel.MFWBraidedTraceDegree.markovTraceOf` at the corpus
Ocneanu trace `SeminormalRep.ocneanuMarkovTraceColimit` (every Markov parameter `z`, over a
field with `q` and `q²` not roots of unity).  The MFW `HeckeTower` has Hecke parameter
`q - q⁻¹`; the MFW trace has `a = z` and `δ = 1`.  Every theorem of `MFWBraidedTraceDegree`
and `MFWHomogeneousColumns` therefore applies to the genuine HOMFLY/Ocneanu trace.

The file sits behind the `QOU/Transcendental/` boundary because the corpus trace is constructed
over a field (§7c).

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] bean qou-7lyl (N26, option A, stage 4)
-/

namespace QOU.StandardModel.MFWBraidedTraceDegree

section Ocneanu

open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimit

variable {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q)
  (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : K)) ^ k ≠ 1) (z : K)

/-- The quadratic relation of the colimit generators, with the scalar `q - q⁻¹`. -/
theorem ocneanu_quad (m : ℕ) :
    (SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen z).g m *
        (SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen z).g m =
      (q - q⁻¹) • (SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen z).g m + 1 := by
  have h := gLim_quadratic K q q⁻¹ m
  rw [mul_inv_cancel₀ hq0, one_smul] at h
  exact h

/-- **The Ocneanu tower as an MFW `HeckeTower`**, Hecke parameter `q - q⁻¹`. -/
noncomputable def ocneanuHeckeTower : HeckeTower K (HeckeLim K q q⁻¹) :=
  heckeTowerOf (SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen z) (q - q⁻¹)
    (ocneanu_quad q hq0 hq2 hgen z)
    (fun m k hk => gLim_far K q q⁻¹ m k hk) (fun m => gLim_braid K q q⁻¹ m)

/-- **The Ocneanu trace at every `z` as an MFW `MarkovTrace`**: `a = z`, `δ = 1`. -/
noncomputable def ocneanuMFWTrace : MarkovTrace (ocneanuHeckeTower q hq0 hq2 hgen z) :=
  markovTraceOf (SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen z) (q - q⁻¹)
    (ocneanu_quad q hq0 hq2 hgen z)
    (fun m k hk => gLim_far K q q⁻¹ m k hk) (fun m => gLim_braid K q q⁻¹ m)

@[simp] theorem ocneanuHeckeTower_z : (ocneanuHeckeTower q hq0 hq2 hgen z).z = q - q⁻¹ := rfl
@[simp] theorem ocneanuMFWTrace_a : (ocneanuMFWTrace q hq0 hq2 hgen z).a = z := rfl
@[simp] theorem ocneanuMFWTrace_δ : (ocneanuMFWTrace q hq0 hq2 hgen z).δ = 1 := rfl

end Ocneanu

end QOU.StandardModel.MFWBraidedTraceDegree

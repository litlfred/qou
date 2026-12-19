import BraidKnotOctonion.BraidGroup
import BraidKnotOctonion.JimboActionKernel
import BraidKnotOctonion.MarkovQuotientCounit

/-!
# The Markov trace of a braid is the Ocneanu trace of its Hecke image

Bean `qou-mlun` lists one open link between the braid group and the mass carrier:
the mass `singleLevelMass` is defined on the skein Hecke carrier `QOU.SchurWeyl.Hecke K q q⁻¹ m`
through the Ocneanu trace `wtrace`, while the trace of a *braid* is defined on the
Coxeter-presented balanced algebra `BalancedHecke (coxA m) q`, as `braidTrace` (the
representation `heckeRep` followed by the normalised site-weighted trace `markovTr`). Nothing
stated that the two agree on a braid. This file states and proves it.

* `heckeImage hq β` is the Hecke image of a braid on the skein carrier: `heckeRep β` pulled back
  along the presentation bridge `skeinCoxAEquiv`.
* `braidTrace_eq_jimboTrace`: at the Jimbo site weight `(1, q²)` with `wi = (1 + q²)⁻¹`, the
  braid trace equals the Jimbo weighted trace of the Hecke image. This is an unfolding: both
  are `Tr(K^{⊗(m+1)} ρ(x))/(1 + q²)^{m+1}` of the same tensor action.
* `braidTrace_eq_wtrace`: for generic `q`, it is the Ocneanu trace `wtrace` of the Hecke image
  (`jimboTrace_eq_wtrace`, Ocneanu uniqueness at convention D).
* `abs_braidTrace_eq_singleLevelMass`: over `ℝ`, the modulus of the braid trace is the mass of
  the Hecke image.

What this does **not** establish: why mass is the modulus of a linear link-invariant amplitude
(hypotheses M1–M5 of `MassAmplitudeCharacterisation` stay a reading), and the site weight
`(1, q²)` is the Jimbo weight that the peel forces (`peel_forces_physical_weight`), not a choice
made here.

Base ring: `[Field K]`, as `jimboTrace_eq_wtrace` and `SeminormalRep.wtrace` need; the file sits behind `QOU/Transcendental/` for that reason, and the generic-`q` hypotheses are those of `jimboTrace_eq_wtrace`.

-- Ref: [jones1987] Hecke algebra representations of braid groups and link polynomials
-- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9 (§4.2, the braid representation)
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.BraidTraceWtrace

open QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.MarkovNormalized QOU.IwahoriHecke.QuantumTrace QOU.IwahoriHecke.MarkovPeel
open QOU.SchurWeyl QOU.SchurWeyl.JimboActionKernel

variable {K : Type*} [Field K]

/-- **The Hecke image of a braid** on the skein carrier. -/
noncomputable def heckeImage {q : K} (hq : q ≠ 0) {m : ℕ} (β : BraidGroupN m) :
    Hecke K q q⁻¹ m :=
  (skeinCoxAEquiv q hq m).symm
    ((heckeRep (coxA m) (hqi hq) coxA_symm β : (BalancedHecke (coxA m) q)ˣ) :
      BalancedHecke (coxA m) q)

/-- **The braid trace is the Jimbo trace of the Hecke image**, at the Jimbo site weight. -/
theorem braidTrace_eq_jimboTrace {q : K} (hq : q ≠ 0) {m : ℕ} (β : BraidGroupN m) :
    braidTrace q q⁻¹ (hqi hq) (wt q) (1 + q ^ 2)⁻¹ β = jimboTrace q hq m (heckeImage hq β) := by
  rw [jimboTrace_apply, jimbo_apply, heckeImage, AlgEquiv.apply_symm_apply, braidTrace,
    markovTr, qTrace, trace_siteWeight_mul, qtr, inv_pow]
  rfl

/-- **The braid trace is the Ocneanu trace of the Hecke image** (generic `q`). -/
theorem braidTrace_eq_wtrace {q : K} (hq : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (hq21 : q ^ 2 + 1 ≠ 0) (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1)
    {m : ℕ} (β : BraidGroupN m) :
    braidTrace q q⁻¹ (hqi hq) (wt q) (1 + q ^ 2)⁻¹ β
      = SeminormalRep.wtrace q hq hq2 m (heckeImage hq β) := by
  rw [braidTrace_eq_jimboTrace, jimboTrace_eq_wtrace q hq hq2 hq21 hgen]

/-- **The modulus of a braid's trace is the mass of its Hecke image** (over `ℝ`). -/
theorem abs_braidTrace_eq_singleLevelMass {q : ℝ} (hq : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : ℝ) ^ i ≠ 1) {m : ℕ} (β : BraidGroupN m) :
    |braidTrace q q⁻¹ (hqi hq) (wt q) (1 + q ^ 2)⁻¹ β|
      = MarkovQuotientCounit.singleLevelMass hq hq2 m
          (heckeImage hq β : QOU.QBeta.MarkovTraceQuotient.TraceQuot
            (SeminormalRep.wtrace q hq hq2 m) (SeminormalRep.wtrace_cyclic q hq hq2 m)) := by
  rw [MarkovQuotientCounit.singleLevelMass_mk,
    braidTrace_eq_wtrace hq hq2 (by positivity) hgen]

end QOU.IwahoriHecke.BraidTraceWtrace

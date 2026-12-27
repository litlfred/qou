import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import MathlibExt.NewtonEquivariance

set_option autoImplicit false

/-!
# QOU.QBeta.NewtonRealityInvariance — real seeds cannot reach the cusp

The structural invariant behind the pole→cusp negative of
`computations/qbeta/qbeta_c3_barodd_pole_seed_newton_probe.py` (finding A:
a literal real Φ_q-pole seed flows to the golden branch, never the cusp) and
`computations/qbeta/qbeta_c3_pole_sign_complexification_probe.py` (the pole's
own sign, phase π, does not help): **a Newton iteration whose numerator and
denominator commute with complex conjugation, started at a real seed of either
sign, has all-real iterates; a convergent all-real sequence has a real limit;
so it can never converge to the cusp shape `e^{iπ/3}` (imaginary part
`√3/2 ≠ 0`).**

This upgrades the computed per-`k` negatives to a scope-(b) exclusion of the
whole real-seed class, per AGENTS.md §Before declaring "refuted" — the proved
invariant is conjugation equivariance plus closedness of the real axis.

## Honesty (hypothesis-carrying, conditional-proved ≠ premise-established)

`ConjEquivariant` is an explicit hypothesis. Real-coefficient rational maps —
in particular the 4₁ gluing polynomial `z(z−1)·w(w−1) − 1` at real meridian
and its derivative — satisfy it, and the concrete polynomial instance is
provided generically (`MathlibExt.NewtonEquivariance.equivariant_aeval`). Nothing here claims which map
the substrate assigns; the open link `u(q₀)` is untouched.

## References

- [neumann-zagier1985] Neumann & Zagier, "Volumes of hyperbolic
  three-manifolds," Topology 24 (1985). https://doi.org/10.1016/0040-9383(85)90004-7
- [leitner2026] docs/audits/2026-07-11-qbeta-c3-pole-cusp-phase-tractability.md
-/

namespace QOU.QBeta.NewtonRealityInvariance

open Complex Filter Function

local notation "conj'" => (starRingEnd ℂ)

/-- A map `ℂ → ℂ` that commutes with complex conjugation. Real-coefficient
polynomials and their ratios satisfy this. -/
def ConjEquivariant (f : ℂ → ℂ) : Prop :=
  ∀ z, conj' (f z) = f (conj' z)

/-- The Newton step `z ↦ z − f z / g z` (with `g` the derivative in the
intended reading — kept abstract; division by zero is junk-total as usual). -/
noncomputable def newtonStep (f g : ℂ → ℂ) (z : ℂ) : ℂ :=
  z - f z / g z

/-! The algebra is ring-first in `MathlibExt.NewtonEquivariance`, for any ring automorphism `σ` of a
commutative ring:
* `newtonStep_equivariant`: the Newton step of `σ`-equivariant maps is `σ`-equivariant;
* `equivariant_fixed`, `iterate_fixed`: every Newton iterate of a `σ`-fixed seed is `σ`-fixed;
* `equivariant_aeval`: a polynomial over a subring fixed by `σ` is `σ`-equivariant. With `σ` complex
  conjugation and `R = ℝ`, this covers the 4₁ gluing polynomial and its derivative at real meridian.

`real_seed_limit_ne_of_im_ne` uses `iterate_fixed` at `σ = conj` (`Complex.conjAe`). -/

/-- The limit of a convergent sequence of real (conjugation-fixed) complex
numbers is real: conjugation is continuous, so both `conj ∘ u` and `u` tend
to `conj L` and `L`, and they are equal. -/
theorem limit_real {u : ℕ → ℂ} (hu : ∀ n, conj' (u n) = u n)
    {L : ℂ} (hL : Tendsto u atTop (nhds L)) : conj' L = L := by
  have h₁ : Tendsto (fun n => conj' (u n)) atTop (nhds (conj' L)) :=
    (Complex.continuous_conj.tendsto L).comp hL
  have h₂ : Tendsto (fun n => conj' (u n)) atTop (nhds L) := by
    simpa only [hu] using hL
  exact tendsto_nhds_unique h₁ h₂

/-- **Real seeds cannot reach a non-real target.** If a Newton iteration with
conjugation-equivariant data starts at a real seed (either sign) and
converges, its limit is real — in particular it is not any point with
non-zero imaginary part, such as the 4₁ cusp shape `e^{iπ/3}`
(`Im = √3/2`). -/
theorem real_seed_limit_ne_of_im_ne {f g : ℂ → ℂ}
    (hf : ConjEquivariant f) (hg : ConjEquivariant g)
    {z₀ : ℂ} (hz : z₀.im = 0) {L w : ℂ}
    (hL : Tendsto (fun n => (newtonStep f g)^[n] z₀) atTop (nhds L))
    (hw : w.im ≠ 0) : L ≠ w := by
  have hz' : conj' z₀ = z₀ := Complex.conj_eq_iff_im.mpr hz
  have hstep : newtonStep f g = MathlibExt.NewtonEquivariance.newtonStep f g := by
    funext z; simp [newtonStep, MathlibExt.NewtonEquivariance.newtonStep, div_eq_mul_inv,
      Ring.inverse_eq_inv']
  have e : ∀ {h : ℂ → ℂ}, ConjEquivariant h →
      MathlibExt.NewtonEquivariance.Equivariant Complex.conjAe.toRingEquiv h := by
    intro h hh z; simpa using hh z
  have hreal : ∀ n, conj' ((newtonStep f g)^[n] z₀) = (newtonStep f g)^[n] z₀ := by
    intro n; rw [hstep]
    simpa using MathlibExt.NewtonEquivariance.iterate_fixed (e hf) (e hg)
      (σ := Complex.conjAe.toRingEquiv) (by simpa using hz') n
  have hlim : conj' L = L := limit_real hreal hL
  have hLim : L.im = 0 := Complex.conj_eq_iff_im.mp hlim
  intro h
  exact hw (h ▸ hLim)

end QOU.QBeta.NewtonRealityInvariance

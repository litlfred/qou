import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic
import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal
import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal.EqConstMulOfEntireRatio

/-!
# `FaddeevCompactCurve`, step 1 of 2: `ratio_const`

Split from `QOU.Transcendental.QCalculus.FaddeevCompactCurve` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevCompactCurve.lean`.

Archimedean step: T3 ratio_const
-/

open Complex Module
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.Mathlib.FaddeevRatioPeriodic
namespace QOU.QBeta.FaddeevCompactCurve

/-- **A function class with the compact-curve axiom** for the lattice spanned by `bas`:
its members are continuous, and a member periodic under the lattice is constant — the
statement `H⁰(E, O) = ℂ` for `E = ℂ / (ℤ·bas 0 + ℤ·bas 1)`. This is the elliptic analogue of
the `H⁰(ℙ¹, O(−1)) = 0` axiom of the Bloch–Wigner rigidity class (PR #7946). -/
structure CompactCurveClass (bas : Basis (Fin 2) ℝ ℂ) where
  mem : (ℂ → ℂ) → Prop
  continuous_of_mem : ∀ f, mem f → Continuous f
  const_of_periodic : ∀ f, mem f → (∀ i, ∀ z, f (z + bas i) = f z) → ∃ c, ∀ z, f z = c

/-- **Faddeev–Volkov rigidity in any compact-curve class.**  If the ratio of two `FaddeevPhi`
solutions lies in the class, it is constant. Both periods of the ratio are derived from the
shift equations plus continuity (`periodic_b_of_continuous`, `periodic_binv_of_continuous`);
no nowhere-zero hypothesis and no separate `i/b`-periodicity input is needed. The only
analytic content is the class's own axiom. -/
theorem ratio_const {b : ℂ} {Φ Ψ : ℂ → ℂ} (hΦ : FaddeevPhi b Φ) (hΨ : FaddeevPhi b Ψ)
    {bas : Basis (Fin 2) ℝ ℂ} (hb0 : bas 0 = I * b) (hb1 : bas 1 = I / b)
    (C : CompactCurveClass bas) (hmem : C.mem (fun z => Ψ z / Φ z)) :
    ∃ c, ∀ z, Ψ z / Φ z = c := by
  have hcont := C.continuous_of_mem _ hmem
  refine C.const_of_periodic _ hmem ?_
  rw [Fin.forall_fin_two]
  refine ⟨fun z => ?_, fun z => ?_⟩
  · have h := periodic_b_of_continuous hΦ hΨ hcont (z + I * b)
    rw [hb0]
    simpa using h.symm
  · have h := periodic_binv_of_continuous hΦ hΨ hcont (z + I / b)
    rw [hb1]
    simpa using h.symm

end QOU.QBeta.FaddeevCompactCurve

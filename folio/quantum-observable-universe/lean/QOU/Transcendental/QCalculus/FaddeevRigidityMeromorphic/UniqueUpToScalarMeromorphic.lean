import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal
import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal.EqConstMulOfEntireRatio
import QOU.Transcendental.MathlibExt.PeriodicDenseReal
import QOU.Transcendental.MathlibExt.PeriodicDenseReal.DensePrimaryPoleCompl

/-!
# `FaddeevRigidityMeromorphic`, step 1 of 3: `uniqueUpToScalar_meromorphic`

Split from `QOU.Transcendental.QCalculus.FaddeevRigidityMeromorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRigidityMeromorphic.lean`.

Archimedean step: T3 uniqueUpToScalar_meromorphic
-/

open Complex Module
open DoublyPeriodicLiouville
namespace QOU.QBeta.FaddeevRigidityMeromorphic

/-- **Route-B brick (d): meromorphic rigidity assembly from the entire ratio.**
Let `Φ, Ψ : ℂ → ℂ` be the two meromorphic solutions and `r` their ratio
(`r z = Ψ z / Φ z` wherever `Φ z ≠ 0`). If

* `r` is **entire** (`hr_entire`) — the open divisor-rigidity input (bricks b/c),
  *not* derivable from the difference equations (the elliptic ratio can be
  nonconstant); and
* `r` is periodic under both vectors of an `ℝ`-basis `bas` of `ℂ` (`hper`) — the
  double periodicity from route-B step 2 plus the dense-extension core,

then `∃ c, Ψ z = c · Φ z` for every `z` with `Φ z ≠ 0`. The doubly-periodic-entire
Liouville lemma supplies the constancy of `r`; proportionality is derived. -/
theorem uniqueUpToScalar_meromorphic
    {Φ Ψ r : ℂ → ℂ} {bas : Basis (Fin 2) ℝ ℂ}
    (hr_entire : Differentiable ℂ r)
    (hr_ratio : ∀ z, Φ z ≠ 0 → r z = Ψ z / Φ z)
    (hper : ∀ i, ∀ z, r (z + bas i) = r z) :
    ∃ c, ∀ z, Φ z ≠ 0 → Ψ z = c * Φ z := by
  obtain ⟨c, hc⟩ := const_of_doublyPeriodic hr_entire hper
  refine ⟨c, fun z hz => ?_⟩
  have hratio : Ψ z / Φ z = c := by rw [← hr_ratio z hz, hc z]
  exact (div_eq_iff hz).mp hratio

end QOU.QBeta.FaddeevRigidityMeromorphic

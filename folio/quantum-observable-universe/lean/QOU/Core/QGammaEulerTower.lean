import QOU.Core.QGammaTower
import QOU.Core.LawvereCut

/-!
# QOU.Core.QGammaEulerTower — the Euler product as an adic cut, division-free

The Euler product `(a;q)_∞ = ∏_{i≥0} (1 − a qⁱ)` is the limit of the stages
`cPoch q a n` of `QOU.Core.QGammaTower`. Over any commutative ring the stages
form an `AdicCut` for the ideals `(qⁿ)`: the step `c_{n+1} − c_n = −a qⁿ c_n`
lies in `(qⁿ)`. So locatedness at the finite places is free. Nothing here uses
an order, a norm, or a limit.

The one archimedean input, a tail rate in an ordered field, is in
`QOU.Transcendental.Core.QGammaEulerProductRate`.

No empirical value enters this file.
-/

namespace QOU.Core.QGammaEulerTower

open QOU.Core.LawvereCut QOU.Core.QGammaTower Ideal

variable {R : Type*} [CommRing R]

/-- The `n`-th ideal `(qⁿ)`. -/
def qIdeal (q : R) (n : ℕ) : Ideal R := Ideal.span {q ^ n}

theorem qIdeal_anti (q : R) : Antitone (qIdeal q) := by
  intro n m h
  unfold qIdeal
  rw [Ideal.span_singleton_le_span_singleton]
  exact pow_dvd_pow q h

/-- One step of the Euler product: `c_{n+1}(a) − c_n(a) = −a qⁿ c_n(a)`. -/
theorem cPoch_step (q a : R) (n : ℕ) :
    cPoch q a (n + 1) - cPoch q a n = -(a * q ^ n * cPoch q a n) := by
  rw [cPoch_succ]; ring

/-- **The Euler product is an adic cut over `R` for the ideals `(qⁿ)`.** -/
def eulerCut (q a : R) : AdicCut R where
  ideal := qIdeal q
  ideal_anti := qIdeal_anti q
  stage := cPoch q a
  compat n := by
    rw [cPoch_step]
    refine Ideal.neg_mem_iff _ |>.mpr ?_
    unfold qIdeal
    exact Ideal.mul_mem_right _ _ (Ideal.mul_mem_left _ _ (Ideal.mem_span_singleton_self _))

/-- **Finite places are free**: later stages agree with stage `n` modulo `(qⁿ)`. -/
theorem euler_stage_sub_mem (q a : R) {n m : ℕ} (h : n ≤ m) :
    cPoch q a m - cPoch q a n ∈ qIdeal q n :=
  (eulerCut q a).stage_sub_mem h

end QOU.Core.QGammaEulerTower

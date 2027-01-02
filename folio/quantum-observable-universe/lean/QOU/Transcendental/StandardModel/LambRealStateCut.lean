import QOU.Transcendental.StandardModel.LambRealStateCut.PhotonChannel
import QOU.Transcendental.StandardModel.LambRealStateCut.PairChannel

/-!
# The real-state cut of the Lamb electron factor is the literature cut

In units `m_e = 1` and with `t = w²`, `realStateCut w` is the jump of the electron factor built from
its real intermediate states: an electron with a photon for every `t > 0`, and an electron–positron
pair for `t > 4`. `litCut w` is the jump read off the published electron factor.
`realStateCut_eq_litCut` says that they agree for every `w > 0`.

* The Dirac traces are definitions (`QOU.StandardModel.LambTraceNumerators`).
* The photon channel gives the bracket present for all `t`; the pair channel gives the bracket present
  for `t > 4`.

Archimedean step: T3 realStateCut_eq_litCut

LaTeX label: `thm:lamb-real-state-cut`

-- Ref: [eides-grotch-shelyuto2001-light-hydrogenlike] electron factor of order `α(Zα)⁵`
-/

set_option autoImplicit false

open Complex

namespace QOU.StandardModel.LambRealStateCut

/-- **The cut from real states equals the cut of the literature**, at `t = w²` for every `w > 0`. -/
theorem realStateCut_eq_litCut {w : ℝ} (hw : 0 < w) : realStateCut w = (litCut w : ℂ) := by
  have hp := photon_part hw.ne'
  have e : realStateCut w = (w : ℂ) ^ 2 / 4 * (photonCut w / 4 + selfCut w)
      + (w : ℂ) ^ 2 / 16 * (if 2 < w then pairCut w else 0) := by
    rw [realStateCut]; ring
  rw [e, hp, litCut]
  split_ifs with h
  · obtain ⟨h0, h1, h2⟩ := pairMom_one h
    rw [pairCut_eq h, (hasDerivAt_spanClosed h).deriv, ← h0]
    have hs : √((w ^ 2 - 4) / w ^ 2) = 2 * pairMom w 1 / w := by
      rw [Real.sqrt_div' _ (by positivity), Real.sqrt_sq hw.le, h0]; ring
    rw [hs, cutCoeff]
    have h4 : w ^ 2 = 4 * (pairMom w 1 ^ 2 + 1) := by rw [h2]; ring
    have h5 : (4 - w ^ 2) ≠ 0 := by rw [h4]; nlinarith [pow_pos h1 2]
    rw [← sub_eq_zero]
    simp only [← ofReal_ofNat, ← ofReal_pow, ← ofReal_div, ← ofReal_mul, ← ofReal_add,
      ← ofReal_sub]
    rw [ofReal_eq_zero, sub_eq_zero]
    generalize Real.arctan (pairMom w 1) = A
    generalize pairMom w 1 = r at *
    have h6 : 4 - w ^ 2 = -(4 * r ^ 2) := by rw [h4]; ring
    have h7 : 1 + r ^ 2 ≠ 0 := by positivity
    rw [h6]
    simp only [h4]
    field_simp
    ring
  · push_cast; ring

end QOU.StandardModel.LambRealStateCut

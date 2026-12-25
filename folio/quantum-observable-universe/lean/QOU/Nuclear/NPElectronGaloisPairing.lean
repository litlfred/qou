import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Nuclear.NPSplitGaloisPairing

/-!
# Premise E: the electron's rewrite channel as a Galois-odd sector part

Audit `docs/audits/2026-12-14-np-premise-e-galois.md`; preregistration
`computations/probes/np_c3_proof/PREREGISTRATION-premise-e-galois.md`.

The probe computes, for the Hopf braid `R²` on `V ⊗ V` (Jimbo braiding), the `K`-weighted extremal sector traces
`S_uu = 1` and `S_dd = q⁴`. Taking those as hypotheses:

* `hopf_odd`: after the framing `q⁻²`, the odd part is `q⁻²(S_dd − S_uu) = (q + q⁻¹)(q − q⁻¹) = [2]·h`, which is
  `q²·m_rw` for the rewrite channel `m_rw = [2]h q⁻²`.
* `shared_different`: the nucleon odd part `(q − q⁻¹)t` (from `NPSplitGaloisPairing`) and the electron odd part
  `(q − q⁻¹)[2]` carry the same different. Dividing both by it leaves `t` and `[2]`, both symmetric under `q ↔ q⁻¹`.

Ring-first, no fractions (`q * qi = 1`), no measured value.
-/

namespace QOU.Nuclear.NPElectronGaloisPairing

variable {R : Type*} [CommRing R]

/-- The Hopf braid's extremal odd part, framed by `q⁻²`, is `[2]·(q − q⁻¹)`. -/
theorem hopf_odd {q qi Suu Sdd : R} (hq : q * qi = 1) (hu : Suu = 1) (hd : Sdd = q ^ 4) :
    qi ^ 2 * (Sdd - Suu) = (q + qi) * (q - qi) := by
  subst hu hd; linear_combination q ^ 2 * (q * qi + 1) * hq

/-- **The different is shared.** If dividing the nucleon odd part `T₂ − T₁` and the framed electron odd part
`q⁻²(S_dd − S_uu)` by the different gives `x` and `y`, then `x = t` and `y = [2]`. -/
theorem shared_different [IsDomain R] {q qi t x y T1 T2 Suu Sdd : R} (hq : q * qi = 1)
    (h1 : T1 = qi * t) (h2 : T2 = q * t) (hu : Suu = 1) (hd : Sdd = q ^ 4) (hne : q ≠ qi)
    (hx : (q - qi) * x = T2 - T1) (hy : (q - qi) * y = qi ^ 2 * (Sdd - Suu)) :
    x = t ∧ y = q + qi := by
  refine ⟨NPSplitGaloisPairing.different_cancels h1 h2 hne hx, ?_⟩
  rw [hopf_odd hq hu hd] at hy
  exact mul_left_cancel₀ (sub_ne_zero.mpr hne) (by rw [hy]; ring)

end QOU.Nuclear.NPElectronGaloisPairing

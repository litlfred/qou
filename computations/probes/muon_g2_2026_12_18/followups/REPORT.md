# Muon follow-ups F1, F2 (2026-12-18)

Preregistration: PREREGISTRATION.md, written before the computations. Exact arithmetic with Fraction.

## F1: τ/μ lifetime test of the qou lepton masses: passes, but has little power

The lepton-universality ratio τ_τ = τ_μ · B_e(τ) · (m_μ/m_τ)⁵ · (phase space and radiative factors) depends on
qou only through m_τ/m_μ. That ratio uses the Koide-derived m_τ/m_e = 3477.442306 and the qou m_μ/m_e (+211 ppb).

| Reference for m_τ | δ ln(m_τ/m_μ) | Shift in predicted τ_τ | σ (τ_τ exp 1722 ppm, B_e 2245 ppm; combined ≈ 2830 ppm) |
|---|---|---|---|
| CODATA 2022 | +60.8 ppm | −304 ppm | 0.11σ |
| PDG 2024 | +21.9 ppm | −110 ppm | 0.04σ |

The preregistered prediction held: the test passes. It has little power, because qou's τ mass would need to be off by about
500 ppm before τ_τ or B_e could see it. The muon's +211 ppb is far too small to show in this test.
Output: f1_tau_lifetime.out.txt.

## F2: g = 2 as a spin lift

Lean: SpinLiftKinematics.lean, which passes lean-verify with no sorry. It is ring-first, with no ℝ, no division and no Matrix.
- `precession_gamma_cancels`: ω_s − ω_c = −(g/2 − 1)·qB/m for every γ (miracle 2, Eq. 5–6).
  `precession_dirac`: at g = 2 the spin turns exactly with the momentum.
- `magic_gamma`: the electric-field term vanishes iff a(γ² − 1) = 1 (miracle 3).
- `spin_vector_equivariant`: (Aψ)(Aψ)ᵀ = A(ψψᵀ)Aᵀ. The spin vector moves by the image of the lift.
- `spin_vector_sign`: −A moves the spin vector exactly as A does.
  So the vector cannot tell the two spin lifts apart, the same ± that the 4₁ torsion work tells apart by the meridian sign.

Reading: g = 2 says the spinor is carried by a lift of the orbital flow. The kinematics gives that structure but no
value for the anomaly g/2 − 1. Nothing here derives a_μ.

## F2c: q-weight candidate g_q = [2]_q: negative

Disclosed in the preregistration: I estimated the value in my head before running it. Replacing the double-cover weight ratio 2 with
[2]_q = q + q⁻¹ gives a = w/2 = 5.448e-3 at q₀. That is 4.67× a_μ and 4.70× a_e. It is not of order α, and it is the same
for every lepton, so it cannot separate a_e from a_μ. The preregistered prediction (FAIL) held.
Output: f2c_qweight.out.txt.

## Net

Nothing new is derived. One consistency check passes with low power, the kinematic miracles 2 and 3 are formalised,
and the q-weight candidate gives a third negative for defining g. Defining g still needs a helicity
or chirality grading (qou-h0zz).

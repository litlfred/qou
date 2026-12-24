# Neutron phase-space factor f, computed term by term (bean qou-g0jn)

2026-12-05. Probe `computations/probes/neutron_phase_space_factor_probe.py` (4 assertions, witness
`neutron-phase-space-factor-probe.witness.json`). Lean: `QOU/Core/BetaRecoilEndpoint.lean`
(commutative ring), `QOU/Transcendental/StandardModel/NeutronPhaseSpaceIntegral.lean` (one
archimedean theorem, `integral_eq_f0`). Both sorry-free; `#print axioms` shows only `propext`,
`Classical.choice`, `Quot.sound`. Pre-registration written before computing:
`/mnt/project-files/beta-rate-law/preregistration.md`.

## Literature

- D. H. Wilkinson, Nucl. Phys. A377 (1982) 474 (`wilkinson1982`): the source of f = 1.6887.
- A. Czarnecki, W. J. Marciano, A. Sirlin, PRD 98 (2018) 073008, arXiv:1802.01804: recomputes
  f = 1.6887(1) from Wilkinson's analysis; master formula |V_ud|² τ_n (1 + 3g_A²) = 4908.6(1.9) s.
- L. Hayen et al., Rev. Mod. Phys. 90 (2018) 015008, arXiv:1709.07530: Fermi function F0 and
  finite-size factor L0 used here.
- A. N. Ivanov et al., arXiv:2104.11080 (2021): order-E/M recoil shape and weak magnetism
  (eq. B-2), checked against that paper's numeric eq. (4).

## Result

| step | f | change |
|---|---|---|
| bare, endpoint W0 = (m_n − m_p)/m_e | 1.636099182 | |
| bare, recoil endpoint | 1.629895956 | −0.379 % |
| × Fermi function F0 (Z = 1) | 1.685943611 | +3.441 % |
| × finite size L0 | 1.685911708 | −0.002 % |
| × (1 + recoil shape + weak magnetism) | **1.688812853** | +0.172 % |
| literature (Wilkinson, CMS 2018) | 1.6887 | computed is +6.7e-5 |

All four pre-registered predictions hold. P1 overshoots: the recoil endpoint alone takes f
below 1.6887 (176 % of the gap); recoil shape and weak magnetism add 0.17 % back.

Sensitivities (model arm: model α Form B, model g_A^(0), R = ħ/m_p c): radius 9.7e-5 for a
factor-4 change, α 1.3e-11, g_A −6.7e-8. So f is fixed by kinematics, α and κ; the radius
and the axial coupling barely enter. Model f = 1.688976.

## What this changes, and what it does not

- The τ_n producer's literal f = 1.6887 can be replaced by a computed number. τ_n moves by
  −0.016 % (929.818 → 929.666 s). The τ_n miss does not live in f.
- The producer's point-Dirac row (1.6925, τ_n 927.70 s) overstates f by 0.22 %, because it uses
  the mass-difference endpoint. `massDiff_sub_recoilEndpoint` gives the exact overshoot.
- Inputs still on the comparison side: the nucleon masses (W0; no derived m_n − m_p at this
  precision) and κ = μ_p − μ_n − 1. These are labelled, not fitted.
- Still open in qou-g0jn: the rate scale (G_F, the "μ₀" of prop:hadron-half-life), the matrix
  element |M_q|², and the inner γW box (qou-serz, its own thread). Nothing here is wired to the
  scorecard.

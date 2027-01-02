# Preregistration: ŝ²(M_Z) for both twist readings of the W/Z carriers

**Date:** 2027-01-01, written before the run. **Producer:** `sin2_thetaw_kappa_hat_dgg.py`.
**Owner tap:** 2027-01-01 23:46:13Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMASpf5Ntq1S9mCq4bkbNwUz,
"Name it free, show both".

## What is computed

The twist bit of `def:wz-carrier-fibre-surface-mass` is free
(`QOU.StandardModel.WZFibreSurfaceChoiceIndependence.wz_choice_independent`). The producer adds the
second reading to its witness. It changes no existing number.

- `f = 1` (shown): `M_Z/M_W = 2P₃ [2]_q² / (4 · 2P₂)`, with `q = q_at(WORK_DPS)`, the proton pin, and
  `h = q − q⁻¹`, `2P_m = Σ_j C(m+j, 2j) h^{2j}`.
- `f = 0` (the leptons' bit): `M_Z/M_W = 2P₂ [2]_q² / (4 · 2P₁)`.
- The `f = 0` mass pair keeps the QOU `M_Z` of the two-stage witness and puts
  `M_W = M_Z / (M_Z/M_W)_{f=0}`. This is the convention of the 2026-12-25 orientation note ("same code,
  QOU M_Z fixed"). Every other input (M_t, m_H, α_s, m_b, α̂) is the headline's. The κ̂ route is run
  unchanged: same code, 60 working digits, no float64.

## Assertions (code checks only; none compares with data)

1. `f = 1` ratio from `q_at` equals the witness ratio `M_Z/M_W` to 1e-45.
2. Cassini: `2P₃·2P₁ − (2P₂)² = h²` to 1e-45 (Lean `plancherelTwoP_cassini`).

## Output

`twist_readings` in the witness: each reading's `M_Z/M_W`, `s²_OS` and `ŝ²_Z`, and whether it is the
value shown. No pull or comparison is written for `f = 0`. The comparison block stays with the
headline (`f = 1`) only.

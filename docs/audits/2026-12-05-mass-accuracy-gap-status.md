# Mass accuracy gaps: measured status and owners (2026-12-05)

Thread "Close mass accuracy gaps". Routes and measures; derives nothing, changes no number.
Source: `computations/per-observable-100x-status.witness.json` read on main after merge
(rows below are quoted from it, not from memory), plus the audits and notes named.

## L2 rows now (error ppb, 100x target ppb, miss factor)

| obs | err | target | miss | status |
|---|---|---|---|---|
| m_mu | 211.2 | 0.2177 | 970.2 | prediction under proton pin; the 11.6 ppb mu-p q0 tension |
| alpha_em_inv | 0.3652 | 0.001532 | 238.3 | alpha-em Lean `sorry` conditional |
| m_K/m_pi | 51.43 | 263.6 | 0.195 (met) | truncation-fitted, conditional |
| Q_beta | 5.528e+8 | 4.857 | 1.138e+8 | binding/ε gap (y3, scale) |
| m_n | 4.603e+5 | 0.005109 | 9.009e+7 | binding difference |
| Delta_pn | 3.344e+8 | 4.336 | 7.711e+7 | n-p size, unit U(q0) |
| m_p, m_e | | | anchors | not scored |

## Gap by gap

| Gap | State | Owner / bean | Evidence |
|---|---|---|---|
| Electron mass origin (L·W = 1/(2q²)) | Reverse argument only. Four passes negative: single traces 0/18, f-sum zero in tracial state, e-weighted functional not positive, one-magnon L=1 | `qou-2k68`, `qou-ku91` | `2026-12-04-electron-mass-origin.md` §5b-c; mass-tower inventory G1/G2 |
| m_mu/m_e | Derived relation Vol(4₁)/ħ_q² is the CAL-2 proxy; 211 ppb is the pin tension, not a missing derivation. A closure needs a derived correction of about 2.1e-7 relative; no corpus object supplies one, and adding alpha-power factors to hit it would be selection against the target | held (campaign rank 6) | `2026-12-04-accuracy-gap-campaign.md` |
| m_s/m̂ | Not derived. s, d share label; K and π share word so a/c invisible (scope b). Needs a generation-carrying datum (owner choice) | `qou-mk34`, PR 11808 | `strange-breaking` audit |
| m_tau/m_e | Derived per 2026-12-01 Q1-B rulings; measurement-limited, not a derivation gap | error-attribution (issue 11256) | owner-rulings row 557 |
| M1-M6 mass tower | Live owners; do not duplicate | see inventory table | `2026-12-05-mass-tower-milestone-inventory.md` |

## What would actually move the miss factors

The three 1e7-1e8 rows (Q_beta, m_n, Delta_pn) are the binding difference and the n-p unit,
not the lepton sector. The lepton rows (m_mu, m_e origin) are small in ppb but have no
derivation lever left in the corpus without a new owner-chosen datum.

## Open choices for the owner (default: nothing changes)

1. Electron: keep L as the owner-chosen U-1 reading (no change), or allow a state outside
   the electron word for the stiffness functional (`qou-2k68` next step).
2. m_s/m̂: allow a generation-carrying datum as a named choice, or leave a/c as scope (b).

Recommendation (judgement): leave both; spend effort on the binding-difference owners, where
the miss factors are 5-6 orders larger.

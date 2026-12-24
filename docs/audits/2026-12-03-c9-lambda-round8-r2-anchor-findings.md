# C9-Λ round 8: an anchor for Λ under R2 (findings)

Date 2026-12-03. Preregistration:
[`2026-12-03-c9-lambda-round8-r2-anchor-preregistration.md`](2026-12-03-c9-lambda-round8-r2-anchor-preregistration.md).
Probe: `qbeta_c9_lambda_release_rule_probe.py` (`round8` block). Lean:
`r2_anchor_release_ratio` in `QOU/Nuclear/NineStrandReleaseRule.lean` (sorry-free,
lean-direct exit 0). Scope (a). Nothing wired.

## 1. Result

Under R2 (release `Λ·ln(t_L/t_Ω) = 1.575103·Λ`), Q_β needs an anchor of weight
`Z_X = 0.357431` (`Λ = 0.97199·m_e`). The anchors read from the electron word:

| anchor | Z | Λ/m_e | Q_β error |
|---|---|---|---|
| A1: electron, charge sector u = 1 (= u = 2), per sector dimension | 0.455851 | 1.27293 | **+30.96 %** |
| A2: electron, normalised quantum trace `Tr(K·e)/Tr(K)` | 0.691166 | 2.70728 | +178.53 % |
| post hoc: neutral lepton sector `t_Ω` | 0.372890 | 1.01371 | +4.29 % |

P1 holds: neither principled anchor lands within 10 %. The best principled
pairing (R2 release, electron read charge-resolved) is +31 %.

## 2. Side results (exact, checkable)

- **A2 equals τ_e to 50 digits.** The normalised K-weighted quantum trace of
  `σ₁σ₂σ₁` is the convention-D Markov state `q³(q⁴+1)/(q²+1)²`. So the ruled unit
  `m_e/(−ln τ_e)` is the electron read by the charge-summed quantum trace. This is an
  independent route to `cal1_unique`'s anchor, not a new anchor.
- **The electron's sector traces are equal.** `t_u(σ₁σ₂σ₁) = 1.367552` for every
  u = 0..3. A1 at u = 0 or 3 gives Z > 1, i.e. no positive temperature; only the
  mixed sectors give an anchor.

## 3. What this means

- Under R2 the anchor alone fixes Q_β/m_e (`r2_anchor_release_ratio`). The scale
  question is therefore which electron reading is the anchor.
- Reading the electron the same way as the release (charge-resolved, A1) gets to
  +31 %, from +179 % (A2) and −63 % (R1 with A2). This is the closest principled
  pairing so far, and it is still far outside the target.
- The `t_Ω` anchor (+4.3 %) is post hoc. It is the neutral lepton, not the
  electron, and it enters the release itself. Not proposed.

# Preregistration: dn2m stage 21, removing the LN window by its limit

Written 2026-12-26, before any stage-21 number was computed. Owner card 2026-12-26 07:43Z, "Fixed point, and derive the
window" (card cmsg_01CLiYvjTLE97k3bqmy2GDQML8P64UNfrmcs4Q2agzx5LU). Bean qou-11j1.

## Literature

- Möller and Nix, *Nuclear pairing models*, Nucl. Phys. A 536 (1992) 20, §2.4 and Table 1. Their window is an
  energy interval (levels up to 5 MeV above the sharp Fermi surface, and an equal number below). G is fixed by the
  average-gap method, their eq. (24): 1/G = ½ ρ̃ [ln(√(y₂² + Δ̃²) + y₂) − ln(√(y₁² + Δ̃²) + y₁)], using the
  Strutinsky-smoothed density. With that renormalisation, changing the window moves Δ_p of ⁹⁴Sr by about 5 %, against
  about 38 % at fixed G. Stability fails when the counts above and below the Fermi surface differ a lot. The 5 MeV
  interval is a convention, not a derivation.
- Production and c1bP already renormalise G in their own window, by a discrete sum over a uniform ladder at the
  Strutinsky spacing d̃: 1/G = Σ_{m=1}^{mw} 1/√(((m − ½) d̃)² + Δ̄²). That is the discrete form of eq. (24).
  Stage 20 measured the window dependence that remains: production's Q_α median spans 0.24 points over
  mw = 8…16, and c1bP's Q_α for A < 150 spans 2.3.

## Claim to test

The pairing correction δP = −(E_corr(discrete) − E_corr(uniform ladder)) uses the same window and the same G on
both sides. Far from the Fermi surface, the discrete and uniform levels give the same occupations, so their
contributions cancel. If this cancellation holds, δP has a limit as mw → ∞ with G renormalised at each mw, and the
window is removed by taking that limit. No window is chosen. Stage 20's trend (production's Q_α 17.84, 17.93, 18.00,
18.05, 18.07 at mw = 8, 10, 12, 14, 16) is consistent with a limit, but does not show one.

## Arms (LN at its fixed point throughout, as now in production)

- Symmetric windows mw = 16, 20, 24, 32, 40, 48, plus **ALL**: every level of the spectrum (production: the
  98-doublet table; c1bP: the N_max = 26 spectrum). Below the Fermi surface the window is clipped at the lowest level,
  as on main; this report counts how many particle numbers are clipped at each mw.
- Both arms: production arm_4 (inline spherical table) and c1bP (deformed-level tables, Thomas set, stage-19 domain).

## Measures

B 2548, Q_α 1051, Q_α A < 150, Q_β⁻ 1009 two-mass, Q_β⁻ on the 452-transition domain: the stage-20 set. Also the
largest change of δP over the table between successive mw (in Δ̄ units).

## Outcomes, fixed now

- (L) Limit found: every median changes by ≤ 0.01 points between mw = 40, 48 and ALL, and the largest δP change is
  ≤ 0.01 Δ̄. The infinite-window δP is then the derived replacement for the ±10 window. Adopting it in production
  changes numbers of record, so it goes to Carl on a card. Its score against the current one is reported, and it
  plays no part in that decision.
- (N) No limit: the medians or δP keep moving at the largest windows. Then the window does not drop out of this
  renormalisation, and that is the finding. The next premise is the renormalisation itself (discrete ladder sum
  against the smooth-density integral of Möller–Nix eq. (24)). That is reported, not tuned.
- (C) Clipping dominates: the change comes from the clipped particle numbers, where the counts above and below are
  very unequal, which is Möller–Nix's stated failure. This is reported separately, with both counts.

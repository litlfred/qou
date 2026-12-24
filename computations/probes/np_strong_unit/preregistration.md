# Preregistration: is the "q = 1 count" of the strong n–p cell a count, or the unit's pole?

Date 2026-12-04, written and committed before the probe runs. Thread "Close the n–p splitting and
beta-decay gaps" (takeover of the stalled swarm, bean qou-cohd). Follows PR #11270 (error isolation),
which ranked as unknown (1) "the q = 1 count of the strong n–p cell (needs 1.803, corpus gives 3/2 or 2)",
and as separate unknowns (2) Λ (C9-Λ, issue #10846) and (3) the E₀ convention (U-1, PR #11276).

## Literature (checked first)

- In QCD the strong part of m_n − m_p is one-body: (m_d − m_u)·g_S^{u−d}, with the isovector scalar
  charge g_S^{u−d} ≈ 1 (Feynman–Hellmann; lattice PNDME/FLAG). There is no two-body counting factor
  (summarised in docs/audits/2026-12-04-coulomb-same-lattice-radius-and-np-unit-literature.md §2).
- The strong/EM split is scheme-dependent: strong 1.87(16) MeV (Cottingham, Gasser–Leutwyler–Rusetsky
  2020) or 2.52(29) MeV (BMW 2015).
- Buckingham: one dimensionful input fixes one unit; no framework derives a unit from dimensionless
  algebra (E₀ thread, PR #11269).

## Corpus facts used (proved on main)

- Mass reading M = −E₀·ℓ(τ); the one-body cell is δ = 2E₀·ℓ(q), the exponent 2 forced
  (`NucleonSplitFullTower.markov_forces_K`), and one β step costs exactly one δ at every A
  (`NucleusFlavourTerm.flavourMass_beta_step`). So the corpus's own functional is one-body with
  flip count exactly 1, matching the literature mechanism.

## Claim to test

Write any pole unit as U(q) = m_e / ((q − 1)·g(q)) with g(1) ≠ 0. Then the cell 2U·ln q tends to
(2/g(1))·m_e at q = 1. So the "q = 1 count" is 2/g(1): it is a property of the unit, not a count.
Unknowns (1) and (3) are the same unknown. By the R4 identity (#11270), under C9-H the nine-strand
Λ is the same unit, so (2) is that unknown too, against a different target.

## Predictions (made before running)

- P1 (exact, sympy): lim_{q→1} cell/m_e = 2/g(1) for E₀ (g = q, limit 2), tower E₀ (limit 2) and the
  T5 closure unit m_e/(h z²) (g = q⁵(q+1)/(q²+1)², limit 4). Unit without a pole (m_e/τ_e, ruled
  m_e/(−ln τ_e)) gives limit 0.
- P2: needed unit at q₀, in m_e, U* = D/(2 ln q₀ · m_e): about 7.3 (C9-H, D − m_e = Q_β), 12.1 (total,
  no EM), 15.6 and 17.3 (model EM pair-only −0.367 / total density −0.551), 17.5 (GLR), 23.6 (BMW).
- P3: no derived unit on record lies within 10 % of any strong-only target (all need ≥ 15 m_e;
  candidates ≤ 8.3 m_e). The needed ratio to E₀ is ×1.9 to ×2.9.
- P4: only the C9-H reading (Q_β is the cell) has derived candidates within 15 %: E₀ about +12 %,
  tower about +13 %, T5 closure about −11 %. None within 5 %.
- P5: the q = 1 count and the q₀ value move in opposite directions for the closure unit (count 4 > 2,
  but U(q₀) = 6.5 < 8.2 m_e), because g(q₀)/g(1) ≈ 1.43. So targeting the q = 1 count alone is
  ill-posed: the O(h) of the unit is as large as the gap.

Nothing is fitted, wired or scored. Measured and literature values are targets only. The T5 closure
unit was built post hoc in the E₀ thread and stays a Reading here.

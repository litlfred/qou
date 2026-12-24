# Pre-registration: red-team of the two free-neutron Q_β near hits and the ³H 15-strand row

Written 2026-12-04, before `near_hit_redteam_probe.py` was written or run. Not committed (the task
forbids commits); the file's mtime against the probe's and the output's is the only ordering record.

## Rows under test (ACCURACY.md §3.4, Table 3.4a)

- **(a)** backup reading `C9-Λ`: `Q_β = 2·(8G·m_e)·ln q₀ = 0.78140 MeV` (−0.12 %), stated in the row
  as "selected among corpus scales, not scored".
- **(b)** scored row "9-strand Weyl-balanced `G_q^sinh`": `Q_β = 2·(8·G_q^sinh·m_e)·ln q₀ = 0.78156 MeV`
  (−988.65 ppm), Conditional on `C9-F`, `C9-H`, `WeylBalancedFiniteQDilogScale`.
- **(c)** ³H 15-strand row: `Q_β(³H) = Q_β(n) − ΔE_Coul`, with `ΔE_Coul` = AME2020 `B(³H) − B(³He)`.

## What I will compute (mpmath, 60 dps, proton q₀ from `qou_substrate.constants.q_at`)

1. Recompute (a) and (b) from the corpus formulas: `G` = Catalan; `G_q^sinh = (s − s⁻¹)·Σ_{r≥0} atan(q₀^{-(r+1/2)})`,
   `s = q₀^{1/2}`. Pass if they reproduce 0.781399… and 0.781560… to 9 digits.
2. **Normaliser family for (b)** (given 8G and the Weyl midpoint shift): `N ∈ {s − s⁻¹, ln q, sinh τ, 2 tanh(τ/2),
   q − 1, 1 − q⁻¹}` plus the classical limit and the unshifted-PExp variants the producer computed.
3. **Look-elsewhere (LEE).** Method fixed now: log-uniform null. For a menu of N candidate predictions
   spanning log-range W, a window of half-width ε on the target has log-width w = 2·ln(1+ε), and
   `P(at least one lands) = 1 − (1 − w/W)^N`. I will report it for:
   - **M1** scales compared at selection time (2026-12-02 amplitude audit §4): `{8G, E₀ tower, E₀ order 0, m_e}`
     × C9-H on/off, plus 8V_tet, 6V_tet.
   - **M2** the "garden" of release structures on record: scales `{8G, E₀ tower, E₀ order 0, m_e, ruled unit,
     dressed 8G/ℏ_q²}` × release rules `{R1, R2, R3}` × C9-H on/off × observable assignment
     `{Q_β, Δm_np}` (the assignment enters as: the same number compared to Δm_np instead of Q_β).
   - **M3** corpus volumes × {½, 1, 2} (the 8G-derivation probe's menu, reproduced, not new).
   - **M4** (b) only: the bar-odd normaliser family, conditional on 8G — the probability that some member
     improves on the classical 8G value is not interesting; I will report the rank of the scored arm.
   Window ε = |error of the row| (1194 ppm for (a), 989 ppm for (b)). Only candidates with positive Q
   enter (a negative Q cannot land).
4. **Identity check** `Q_β(n) = Δm_np − m_e`, and `m_n = m_p + m_e + Q`, for the rows' quoted m_n and Δm_np.
5. **³H**: whether `(c)`'s error equals `(Q_n,pred − Q_n,exp)/Q(³H)` up to atomic-electron terms, i.e.
   whether the row carries any information beyond row (b).

## What would count as selection (decided now)

- A scale, normaliser or rule that is one of a menu of ≥ 2 on-record alternatives with no proved principle
  picking it, **and** the chosen member is the closest (or among the closest) to the measured value → Selected.
- A "refuted" verdict on a competitor whose only stated ground is its residual → selection.
- A Lean class whose only field is the row's own conclusion, or whose field is satisfiable by choice of a free
  variable → self-assuming (§3b-cond item 5); a row conditional only on such a class is not Conditional in the
  §3b-cond sense.
- A measured quantity inside the "Predicted" column → the row is a Reading, not a prediction.

## Expectations (stated so they can fail)

- E1: (a) and (b) reproduce to ≥ 9 digits.
- E2: M1 P ≈ 0.2–1 %; M2 P of a few %; M3 ≈ 2 % (matching the 8G-derivation audit).
- E3: (b)'s scored normaliser is NOT the closest bar-odd normaliser (I expect `sinh τ` to be closer, ≈ +0.04 %),
  but it was the closest of the arms computed in PR #10880.
- E4: The class `WeylBalancedFiniteQDilogScale` is self-assuming and also vacuous (G_q^sinh not defined in Lean).
- E5: (c)'s −4.23 % is (b)'s −989 ppm amplified by ~42× plus a ~0.07 % atomic term; zero independent content.

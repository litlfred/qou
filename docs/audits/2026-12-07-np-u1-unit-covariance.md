# Should the U-1 rewrite fraction define the mass unit? A covariance test (2026-12-07)

Owner card 19:47:02Z, *"Draft PR, then test the U-1 unit"*; owner 19:47Z, *"keep working"*. Follows `2026-12-07-np-framing-free-unit.md` (PR #13117).
Scope (a): nothing wired, no scored row moves. Preregistration (pushed before the probe): `computations/probes/np_u1_unit/PREREGISTRATION.md`, commit `ad62a77d5`.
Probe and output: `computations/probes/np_u1_unit/{probe.py,result.json}` (sympy exact; `set_compute_dps()`).
Lean: `QOU/Nuclear/NPU1UnitCovariance.lean` (ring-first; lean-direct exit 0; no sorry). CODATA `m_n − m_p` is the comparison target only.

## Literature and corpus first

* Normalisation of link invariants: the Jones polynomial is taken with unknot = 1 (Jones 1985) or unknot = `[2]` (Kauffman bracket and Reshetikhin–Turaev conventions; Turaev 1994, I.2; Kassel, GTM 155, §XII). The two differ by one overall factor per link, so a ratio of two invariants does not depend on the choice.
* Homogeneity of physical relations (Buckingham π theorem; Bridgman, *Dimensional Analysis* (1922)). A relation between measured quantities must survive a change of unit.
* Corpus: `2026-12-04-e0-pole-in-decay.md` T11–T12 (U-1 and the representative-independent unit; T12d calls U-1 a Reading), `2026-12-07-np-splitting-r2-structure.md` part 2 (units U0–U3), `def:mass-identity` (the class form `(1+q²)ⁿ q^{−n−2w} tr`).

## Premise H (stated, not derived)

A ratio of two physical masses is a ratio of class masses. It is therefore homogeneous of degree 0 in class masses and does not depend on the normalisation of the trace.
`def:mass-identity` fixes the normalisation, so H is not needed to define masses. It is needed to compare two of them. This premise is the owner's to adopt or reject.

## Results (all predictions held)

| id | result |
|---|---|
| V1 | U-1, `(m_n − m_p)/m_e = ε̂·m_e^{cl}/m_rw`, scales by `λ` when every class mass does. A ratio `ε̂/X` is unchanged (Lean `u1_degree_one`, `ratio_degree_zero`; probe: `λ` and `1`). **U-1 is not homogeneous of degree 0, so H excludes it.** |
| V2 | Covariant units `m_e/X` over the electron's channels. `X = m_e^{cl}`: value 0 at `q = 1`. `X = m_rw`: 1/2. `X = m_free`: 0. Only the rewrite channel has the zero that cancels the K-jump's, so it is the only one with a finite nonzero classical value. |
| V3 | The `X = m_rw` cell is `(t/3)·q³/(q²+1) = −P/(3q³(q²+1))`, with handedness **+2** (Lean `cellU3_eq`, `cellU3_one`). This is the first-order sign that part 1 found the data needs (`+1.97`). |
| V4 | The covariant cell with the tower is 0.315574 MeV. The needed multiplier is `F = 4.0983`, and `ln(F/4)/(q₀ − 1) = 0.22`. The rest is a **classical count 4** plus a small second-order part. |

## What this says

1. **U-1 mixes degrees.** It treats `ε̂`, a class-mass difference, as dimensionless and multiplies it by a ratio of class masses. That is why its classical value (2) and its handedness (−1) both depend on the electron's class mass `[4]/q³`.
2. **Under H the handedness is fixed.** The only covariant unit built from the electron is the rewrite channel `m_rw`, and it gives handedness `+2`. That removes the first-order error, which was the structural cause found in part 1.
3. **What is left is a classical count.** With H, the R2 cell is `(m_n − m_p)/m_e = c · (t/3)·q³/(q²+1)·tower`, where `c` is a number the definitions do not yet supply, and the data wants `c ≈ 4`. A bar-invariant `c(q)` with `c(1) = 4` changes the result only at second order (part 1, T2), so whatever supplies the 4 cannot spoil the handedness.
   The candidates `[2]²` (−1.3 %), `[4]` (+0.28 %) and `4` (−2.4 %) differ only at second order. Choosing among them by residual would be a fit, so none is chosen.

## Not claimed

H is not derived; it is a premise for the owner. The count 4 is not derived. Nothing is wired.

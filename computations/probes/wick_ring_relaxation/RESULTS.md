# Results: inward ring walk on the 2-division pentagon

Preregistered in `PREREGISTRATION.md` (committed before the run). Exact `Fraction` arithmetic. Run: `python3 -I probe.py`.

| Prediction | Result |
|---|---|
| R1. Down 2 steps (eliminate ring 1, then solve the centre on the reduced network), up 2 steps (back-substitute ring 1) gives the exact minimiser | **held**. Centre 7/15 on step 2, energy 2704/615 ≈ 4.3967 |
| R2. Local inward correction (Gauss-Seidel) is not exact after 2 steps | **held**. Energy 9 → 4.913 → 4.470, 1.7 % above the minimum |
| R3. The local correction lowers the energy every step and converges | **held** (monotone over 20 sweeps, gap < 1e-15 at 20) |

Reading. The owner's walk works exactly for the continuous part of the problem (the quadratic action) when each down step
is a Kron (star-mesh) elimination of one ring rather than a local average. The corpus already has the pressure-side fact
for that step, `DiscreteQuantumPressure.qp_starMesh` (eliminating a vertex with zero Laplacian leaves the pressure at
every other vertex unchanged). This probe does not test the integer part of the q-ILP; see
`docs/audits/2026-12-28-wick-step-quantum-pressure.md` §7.

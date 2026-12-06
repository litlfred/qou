# Preregistration: the energy-unit cells of Q_beta (written before the probe was run)

Scope (a). Parent: PR 12419 and `docs/audits/2026-12-06-neutron-mass-offset-decomposition.md`. Owner choice 2026-12-06: keep the scored Q lumped, chase the unit.
Wiring: nothing as Derived. Compute: mpf at COMPUTE_DPS, no root finder.

## Literature and corpus first
The corpus already records: tower factor 1/(1-hbar^2) is canonical by ruling with the series open (qou-y3bm; `QOU.Nuclear.TowerFactorStructure`: the Frobenius dual forces weight hbar^2 per level, all-plus, bar pairing would give q/(q^2-q+1)); class unit m_e/f with u = q(q+1)/(q^4+1) (U-1, ruled 2026-12-04, `QOU.Observations.E0BraidClassUnit`); the two alternatives of the 2026-12-04 card, m_e/(h z) and m_e/(h z^2) (2-braid Hopf, ruled 3-braid); per-state normalisation [2]^3/3 ruled 2026-12-05 (divide by dim W). No outside source fixes any of these (the sqrt(5) flag audit, `2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md`, found none). The candidate sets below are exactly the alternatives the corpus already names; none was added after seeing a value.

## Target
Needed multiplier on the scored Q: F_req = 0.824947 (Q_target / Q_scored), from the parent probe.

## Candidate families (multipliers relative to the ruled cell)
* Tower T: ruled 1/(1-h^2) [reference]; bar pairing q/(q^2-q+1); one-step 1/(1-h); none (1); 1/(1+h^2). h here is hbar_q = 1-1/q.
* Unit U: class unit m_e/f [reference]; order-zero m_e/(q(q-1)) (u->1); m_e/(h_A z); m_e/(h_A z^2), h_A = q-1/q, z = z_D = q^3/(q^2+1).
* Per-state S, the factor s multiplying the Markov value: [2]^3/3 [reference]; [2]^3/[3]_q; [2]^3/([2][3]_q) = [2]^2/[3]_q; 1 (Markov, no per-state division).
Cells = products; 5 x 4 x 4 = 80 cells.

## Pass rule (fixed now)
A cell hits if |multiplier / F_req - 1| < 1 %. Null expectation: number of cells times the chance that a log-uniform multiplier over the observed log-range falls in the 1 % window. A hit counts as notable only if hits exceed the null expectation by more than 2x AND the cell is a single-ruling-change (one factor altered from the reference). Anything else is reported as a negative.
Cells that change more than one factor are reported but cannot count as a derivation.

## Second target (Markov tower cell)
Every cell is scored in absolute Q = |eps(V^3)| * E0(T,U) * s against Q_target = 0.78233341 MeV, with s the per-state factor. The Markov cell of the -486 ppm label is the s = 1 variant, so it is covered by the same 80 cells and the same rule.

## Addendum (backup arm, owner standing rule 2026-12-06: try the other options too)
Split bookkeeping: Q = Q_cell + Delta_EM, with Delta_EM = m_e * eps_flavour(V^3) / (3(q^2-1)) (derived closed form, QOU.Nuclear.EMInsertionNeutronMass; sign negative), added to each of the 80 cells. Same 1 % rule and null estimate (80 cells). Reported side by side, never wired into the scored row.

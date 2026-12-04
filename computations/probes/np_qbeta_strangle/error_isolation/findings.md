# Free-neutron error isolation: findings and unknowns ledger

Date 2026-12-04. Preregistration `preregistration.md` (written before the run). Probe
`error_isolation_probe.py` → `error_isolation_probe.out.txt`, `result.json` (mpmath 60 dps, proton pin,
9/9 checks, every recorded route value reproduced). Scope: A = 1 rows only (Q_β, m_n, Δ_pn, τ_n via
phase space). Targets from `qou_substrate.constants` (Python m_n 939.56542179 vs ACCURACY.md …194;
1.5e-7 MeV, immaterial). Measured/literature numbers are targets only. No ACCURACY.md, Lean, content
or bean change.

## 1. Factor needed per route (on the route's variable piece X)

D = model m_n − m_p; Q-type routes D = m_e + X (C9-H m_e fixed); cell routes D = X.
(i) total 1.29333; (ii) strong, GLR 1.87(16); (iii) strong, BMW 2.52(29) MeV.

| route | D (MeV) | q→1 X/m_e | O(h) | F (i) | F (ii) | F (iii) | F (i)+model EM | τ_route/τ_meas |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| R1 T³ split (scored) | 0.8364 | 3/4 | 0.8491 | 2.404 | 4.18 | 6.17 | 3.51–4.62 | 28.8 |
| R2 cell ×1, order 0 | 0.8735 | 2 | 0.8547 | 1.481 | 2.14 | 2.88 | 1.89–2.31 | 19.2 |
| R2 cell ×1, tower | 0.8822 | 2 | 0.8632 | 1.466 | 2.12 | 2.86 | 1.87–2.28 | 17.6 |
| R2 cell ×2, order 0 | 1.7471 | 4 | 0.8547 | 0.740 | 1.070 | 1.442 | 0.95–1.15 | 0.158 |
| R2 cell ×2, tower | 1.7644 | 4 | 0.8632 | 0.733 | 1.060 | 1.428 | 0.94–1.14 | 0.149 |
| R3 9-strand ruled unit | 0.7997 | 0 (ln q→0) | — | 2.710 | 4.71 | 6.96 | 3.96–5.21 | 45.0 |
| R4 9-strand, Λ = tower E₀ | 1.3932 | 2 | 0.8632 | 0.887 | 1.54 | 2.28 | 1.29–1.71 | 0.620 |
| R5 9-strand, Λ = 8G m_e (selected) | 1.2924 | 0 | — | 1.001 | 1.74 | 2.57 | 1.46–1.93 | 1.005 |
| R6 9-strand, Λ = 8G_q^sinh m_e | 1.2926 | 0 | — | 1.001 | 1.74 | 2.57 | 1.46–1.93 | 1.004 |

Model EM = recorded c = q₀² grid of the 2026-12-03 np-em audits, −0.36 … −0.72 MeV (not recomputed).
τ_n sensitivity (phase space, Fermi function 1, no radiative corrections): d ln τ_n / d ln Q_β = −3.95
at measured Q.

## 2. Where the error enters

1. One O(h) pull ≈ 0.85 is common to every route with a nonzero q = 1 value: the tick (q+1)/(2q²) =
   0.8563 in R1, ln q/(q(q−1)) = 0.8547 in R2/R4; both are 1 − (3/2)(q−1) + O((q−1)²). It is the
   q-form of E₀ (budget link L2, chosen) meeting the K-weight gap. Other O(h) pieces ≤ 1.6 %.
2. The q→1-surviving count dominates and differs by route: R1 D(1) = 1.75 m_e; cell ×1 2 m_e; cell ×2
   4 m_e = 2.044 MeV, between GLR and BMW; O(h) brings it to 1.747 (−6.6 % vs GLR). R1's ×2.404 =
   2.041 (q=1) × 1.178 (O(h)) confirmed.
3. Log-law 9-strand routes (R3, R5, R6) have no q→1-surviving piece (Q = 2Λ ln q → 0); the whole miss
   is the q-independent scale Λ. R3 needs ×2.71 on Λ. R5/R6 match (i) by a selected Λ and need
   ×1.74 / ×2.57 under (ii)/(iii): they leave no room for an EM term.
4. Identity (PASS): R4 = m_e + (cell ×1, tower). The ruled-binding-scale 9-strand reading and the
   one-body flavour cell are one route, differing only by C9-H's m_e.
5. Target ambiguity is ×1.35 (BMW/GLR), larger than the best route's residual. Model EM implies a
   strong target 1.65–2.02 MeV, GLR-like.

## 3. Item 3: can a corpus-derived normalisation force R1's q = 1 ×2.04?

Need (q = 1 coefficient of Q/m_e, R1 O(h) shape): 1.803 (i); 2.63–3.47 with model EM; 3.13 (ii); 4.63 (iii).

| candidate | q=1 | /need(i) | source |
|---|---:|---:|---|
| global 1/[2]³ (scored) | 3/4 | 0.416 | qou-99qc |
| ÷ dim H₃ = 6 | 1 | 0.555 | Hecke rank |
| W_p ⊕ W_n quantum dim 3[2] | 1 | 0.555 | budget §4 |
| × pair count n−1 = 2 | 3/2 | 0.832 | `sum_pairs_lt_three` |
| ÷ dim W_p = 3 | 2 | 1.109 | weight space |
| flavour cell ×1 | 2 | 1.109 | R2 |
| isospin-½ isotypic | 1/2 | 0.277 | budget §4 |
| 9-strand log release | 0 | 0 | R3–R6 |

None lands: 1.803 sits between 3/2 (−17 %) and 2 (+11 %). 9/5 and 20/11 are within 1 % but unsourced
(numerology). With any EM or under (ii)/(iii) the need is ≥ 2.6, above every candidate except the ×2
cell count. Scope (a): the corpus supplies no normalisation forcing ×2.04; no invariant forbids one.

Lean-ready statements (not written):
- `tick_cell_same_first_order`: f(q) = (q+1)/(2q²), g(q) = log q/(q(q−1)), g(1) := 1; f(1) = g(1) = 1
  and f′(1) = g′(1) = −3/2.
- `nine_strand_towerE0_eq_cell_add_me`: Λ = E₀^tower ⇒ 2Λ log q + m_e = m_e + 2E₀^tower log q.
- `log_release_vanishes_at_one`: Λ continuous at 1 ⇒ 2Λ(q) log q → 0 as q → 1.

## 4. Unknowns ledger

| unknown | routes gated | factor needed (i) / (ii) / (iii) | status | bean |
|---|---|---|---|---|
| q=1 count / identification (what the flavour functional counts) | R1, R2 | R1 at q=1: 2.04 / 3.55 / 5.24; R2 k=1: 1.48 / 2.14 / 2.88; k=2: 0.74 / 1.07 / 1.44 | open; ×2 a Reading; literature mechanism one-body | qou-99qc, qou-cds1 |
| E₀ q-form (O(h) ≈ 0.85 everywhere) | R1, R2, R4 | ×1.17 if true shape were 1 | chosen (L2) | qou-cds1, qou-y3bm |
| Λ, MeV unit of log-law release | R3, R5, R6 | R3 2.71 / 4.71 / 6.96; R5,R6 1.00 / 1.74 / 2.57 | 8G selected; G_q^sinh needs bar-odd premise; one-temperature gives +12.8 % | qou-c8oh |
| C9-H (m_e carried) | R3–R6 | shifts D by 0.511 MeV | open | — |
| EM length/geometry | all under (i)+EM | model −0.36…−0.72 vs lit −0.58/−1.00 | unit α m_π settled; c = q₀² Conditional; magnetic sign proved opposing | qou-mbfv, qou-tcl1, qou-tcl3 |
| self-energy bookkeeping P vs T (×3/2 on EM) | EM | −0.37 vs −0.55 | Reading | qou-bn8e |
| strong/EM split of target | all | ×1.35 | external | — |
| y₃ / three-row trace terms | R1 count τ | ≤ 0.2 % | negligible here | qou-8t9i |

## 5. Preregistration check

P1 missed in size ((ii)/(iii) need 4.18/6.17, not 3.6/5.4: fixed m_e forgotten). P2, P3, P4, P5, P7
held. P6 missed (cell ×2 + EM needs 0.94–1.15, not 1.15–1.4: cell ×2 already exceeds the total).
Item-3 verdict held.

## 6. Single biggest unknown

The q→1-surviving count of the strong n−p cell (R1's ×2.04 at q = 1; cell ×1 vs ×2). An integer-level
factor no q-correction can supply, and it cannot be settled against data until the EM term is
derived (qou-mbfv, qou-bn8e), because the strong target itself is ambiguous by ×1.35.

## Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/np_qbeta_strangle/error_isolation/error_isolation_probe.py

## 7. Addendum (coordinator input, E0 thread #11264): E0 convention as its own factor

E₀ = m_e/(q(q−1)) rests on one choice, the electron weight e_E = q(q−1) (not derived). Routes of
the form |ε|·E₀ are R1, R2 (both k, both arms) and R4; R3, R5, R6 use Λ, not E₀.

| route | E₀ convention factor E₀/m_e at q₀ | ε (dimensionless) | ε needed, (i), E₀ kept |
|---|---:|---:|---:|
| R1 T³ | 8.19176 (×1.00991 tower) | h·τ/[2]³·T = 0.0777438 | 0.186894 (×2.404) |
| R2 cell ×k | 8.19176 | 2k·ln q₀ = 0.208681·k | k: 0.3089 (D-level, ×1.48 for k=1) |
| R4 | 8.27298 (tower) | 2 ln q₀ = 0.208681 | 0.18506 (×0.887) |

Scale-free ratio (E₀ cancels; separates the ε error from the E₀ choice):
Q_R1 / cell_tower = h·τ/(2[2]³ ln q₀) = **0.36889** (q = 1: 3/8). Data-side diagnostics of the
same ratio under a joint reading "cell = strong D, R1 = Q_β": Q_meas/D_strong = 0.418 (GLR),
0.310 (BMW); Q_meas/D_total = 0.605. Under GLR the two E₀-scaled quantities are mutually off by
×1.13; R1's ×2.404 is therefore mostly shared with the cell's own miss (i.e. a common E₀/unit
factor) under GLR, but not under (i)-total. So whether the R1 error lives in ε or in the E₀
convention depends on the target convention; neither is settled.

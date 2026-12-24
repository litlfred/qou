# Preregistration: where the error enters in each free-neutron route

Date 2026-12-04. Written before `error_isolation_probe.py` was run. Not committed (instruction: no commits).
Scope: A = 1 rows only (Q_β(n), m_n, Δ_pn = m_n − m_p, and τ_n through phase space). Measured
values come from `qou_substrate.constants` (Python CODATA table) and enter only as comparison
targets. Literature strong-part values enter only as alternative targets.

## Exact bookkeeping

Q_β(n) = (m_n − m_p) − m_e, so m_n, Δ_pn and Q_β carry one miss. Each route is written as a model
value D_route for m_n − m_p (excluding any separate EM term) and, where it has one, a variable piece
X_route on which a missing factor F would act. For Q-type routes (route gives Q_β), D = m_e + X with
X = Q_route (the C9-H / kinematic m_e is fixed). For the flavour-cell routes D = X (no m_e).

## Targets (three conventions)

- (i) total: D (+ EM_k, if a model EM candidate is added) = (m_n − m_p)_meas.
- (ii) strong part only, Cottingham (GLR 2020): D = 1.87(16) MeV.
- (iii) strong part only, lattice (BMW 2015): D = 2.52(29) MeV.

F_needed = (target − fixed part − EM)/X.

## Routes and their factorisations

| route | X / m_e as a product of named factors | value at q = 1 |
|---|---|---|
| R1 T³ weight-trace split | tick (q+1)/q² · count τ = tr_{W_p}V³ · norm 1/[2]³ · tower (q²/(2q−1)) | 2·3·(1/8)·1 = 3/4 |
| R2a/b flavour cell ×k (k = 1, 2), order 0 | k · 2 · [E₀/m_e = 1/(q(q−1))] · ln q | 2k |
| R2c/d same with tower factor | × 1/(1 − ℏ_q²) | 2k |
| R3 9-strand ruled unit | 2 · ln q · 1/(−ln τ_e), τ_e = q³(q⁴+1)/(q²+1)² | 0 (ln q → 0; −ln τ_e → ln 2) |
| R4 9-strand, Λ = tower E₀ | 2 · ln q · E₀^tower/m_e | 2 (identical to R2c with m_e added) |
| R5 9-strand, Λ = 8G m_e | 2 · ln q · 8G | 0 |
| R6 9-strand, Λ = 8 G_q^sinh m_e | 2 · ln q · 8 (s − s⁻¹)Σ_r atan(q^{−(r+½)}) | 0 |
| EM_k | recorded model EM candidates (c = q₀² arm grid of 2026-12-03 audits) | — |

Each factor is classed as q→1-surviving (its q = 1 limit is a nonzero number) or O(h) (ratio to its
q = 1 limit, or it vanishes at q = 1).

## Predictions (written before running)

P1. R1 needs ×2.404 under (i), and more under (ii)/(iii) (strong part is bigger than the total):
    about ×3.6 under (ii) and ×5.4 under (iii). No single O(h) factor can carry it.
P2. R2b (cell ×2) is within 10 % of (ii) and about −30 % from (iii); R2a needs ×1.4 / ×2.1 / ×2.9.
P3. The q = 1 value of R2b, 4 m_e = 2.044 MeV, lies between the (ii) and (iii) targets; the O(h)
    factor of the cell (about 0.855) is what pulls it below (ii).
P4. R3 has no q→1-surviving piece: its miss is entirely in the scale Λ (needs ×≈2.7 under (i)).
P5. R4 equals m_e + (cell ×1, tower) to all digits.
P6. Adding the model EM candidates (−0.37 … −0.72 MeV) to any route increases the factor needed on
    the strong piece under (i); R2b + EM needs ×1.15 … ×1.4.
P7. τ_n phase-space sensitivity d ln τ_n / d ln Q_β is about −3.5 to −4 at the measured Q
    (f ∝ Q⁵ only for Q ≫ m_e; Q ≈ 1.5 m_e gives a smaller exponent).

## Item 3 — candidates for the q→1-surviving ×2.04 of R1 (fixed now)

Needed q = 1 coefficient of Q/m_e, keeping R1's O(h) shape 0.849144: 1.803 under (i). Candidate
corpus-derived normalisations of the q = 1 count (2 · 3 · 1/N or 2 · 3 · M/8), each with its source:

| id | change | q = 1 coefficient | source |
|---|---|---|---|
| N8 | global 1/8 (scored) | 3/4 | `qou-99qc` |
| N6 | divide by |S₃| = dim H₃ = 6 | 1 | Hecke rank |
| N4 | divide by dim of the 2-up weight space of V^{⊗3}? (=3) | 2 | weight space W_p |
| NQ | W_p ⊕ W_n quantum dimension 3[2] | 1 | budget audit §4 |
| P2 | × pair count n − 1 = 2 (`sum_pairs_lt_three`) | 3/2 | TwoBodyIsovectorCount |
| P3 | × [3]! /[2]... (S₃ order 6 over 8) ... not used | — | — |
| C2 | add flavour cell (2 at q=1) instead of tick·count/8 | 2 | R2a |
| L9 | 9-strand log routes | 0 | R3–R6 |

Expectation: none lands on 1.803 except by an O(h)-shape choice; the nearest rationals (7/4, 9/5,
2) sit within the ±15 % spread of O(h) shapes on record, so nothing is forced. Predicted verdict:
scope (a) negative — no corpus-derived integer/rational normalisation forces ×2.04.

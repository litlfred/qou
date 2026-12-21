# Preregistration: Higgs prefactor 1/6 and the electroweak tree (issue #14072)

Written 2026-12-13 before any probe in this directory was run. Measured values
(m_H = 125.20 +- 0.11 GeV, PDG 2024; v = 246.21965 GeV from G_F; m_p CODATA 2022)
enter only at the final comparison step. Exact arithmetic: sympy for identities,
mpmath at 60 dps for numbers, q0 = proton pin from qou_substrate.

## Part H: the 1/6 in 6 m_H = [3]_q v

Structural reading to test: [3]_q/6 = (1/2) * ([3]_q/3), where [3]_q/3 is the
arithmetic mean of the pivotal eigenvalues {q^2, 1, q^-2} on V_1. Named choice
N18 (trace linear on the Grothendieck ring) selects the arithmetic mean, as it
does for [2]_q/2 on the doublet in v_weak.

H1. Spin family m_H/v = (1/2) [2j+1]_q/(2j+1), j in {0, 1/2, 1, 3/2, 2}.
    Prediction: j = 1 is closest at tree level; j = 1/2 (the doublet V, which
    is where N12/N42 put the Higgs scalar) misses by about 1 %.
H2. Representation readings of the Higgs: V (j = 1/2), V (x) V* (mean [2]^2/4),
    adjoint part of V (x) V* (j = 1), singlet (1). Same comparison.
H3. Selection hazard. X in {1, [n], [n]/n, 1/[n] : n = 2..8} and products of two;
    c = a/b reduced, 1 <= a, b <= 12. Count distinct values c*X whose tree
    residual against m_H/v is no larger than the shipped one (|r| <= 0.237 %),
    and within 1 sigma of m_H (0.088 %). Prediction: more than 10 distinct
    values do at least as well as the shipped form, because every X is a
    rational plus O(h^2) near q = 1.
H4. Classical point (q = 1): 6 m_H = [3] v gives m_H = v/2, i.e. lambda = 1/8.
    Prediction: the 1/2 is not forced by any proved result; its Bogomol'nyi
    reading (m_H = m_W with m_W = g v/2) forces g = 1, which the measured
    g ~ 0.65 excludes (comparison only).

Decision rule: the 1/6 is Derived only if every factor follows from proved
results and existing named choices without the measured value. Otherwise each
remaining factor is named as a premise for the N table.

## Part V: the tree N_v^tree = q ([2]/2) [4][6][8] in the v_weak fixed point

PR #14037 varied the sign, zero mode, dressing and Habiro term. Here the large
structure is varied, all else as shipped (same cubic, same root rule).

V1. Leading power q^k, k in {-2, -1, -1/2, 0, 1/2, 1, 3/2, 2, 3}.
    Prediction: only k = 1 lands within 1 sigma (256 ppb); neighbours miss by
    several percent, so k is an integer selected by the target.
V2. Carrier triples [a][b][c], a < b < c distinct even integers in 2..12,
    with k in {0, 1, 2}. Count within 1 sigma, 1e-4, 1e-3.
    Prediction: exactly one (the shipped one) within 1 sigma.
V3. Symbolic: N_v depends on the set {4, 6, 8} only, so the residual N12
    choice of which genus is W, Z and Higgs does not enter v_weak.
V4. The period p: already forced by Gauss-Bonnet on the (2,4,5) tiling
    (habiroNormP_tiling_derived, ewBringZeroModeP_eq_inverse); no variant run.

Status labels: Selected / Conditional / Derived. Negatives are scope (a)
unless an invariant is cited.

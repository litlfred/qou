# Preregistration 10: exact pairing on the orbit tower (replaces the BCS root find of preregistration 9; bean qou-r6r0)

Committed before `tower_probe.py` exists or runs. Owner, 2026-12-07: card *"No, find an exact route first"* (01:30Z) and
*"Write it on the tower/filtration to keep it solvable"* (01:30:57Z). Scope (a), diagnostic. Conditional on `PairClosure27`
(G = dim_q(27)·ε/A) and `RadialSpinOrbitReductionHypothesis` (level order and energies, C = −(q−1), D = −(q−1)/4), both without
instances. Nothing wired, no measured value in any proof.

## The exact problem and the literature
H = Σ_k e_k n_k − G Σ_{k,k'} P†_k P_k' on levels e_k with Ω_k = j + ½ pair slots (constant-G pairing Hamiltonian).
- Single j-shell: exact closed form by seniority (Racah; Talmi, *Simple Models of Complex Nuclei*).
- Any number of levels: exactly solvable (Richardson 1963; Richardson–Gaudin integrability, Dukelsky, Pittel, Sierra, Rev. Mod. Phys.
  76 (2004) 643). The seniority-zero sector is a finite matrix; blocking one orbit gives the odd system exactly (seniority 1).
- BCS (preregistration 9) is the mean-field approximation of the same H and needs a numeric root solve.
- Bertsch et al. 2009, Satuła–Dobaczewski–Nazarewicz 1998: the three-point difference contains both pairing and level spacing; the exact
  ground energies here contain both, with no separate filter correction.

## The tower (filtration)
Order the corpus Nilsson orbits by energy (ties as in preregistration 8). For an OES point at odd particle number n of one species, let
f be the orbit holding the n-th particle. Tower level t is the window of the 2t + 1 orbits f − t … f + t (clipped at the bottom);
orbits below are filled, orbits above empty. Level t + 1 contains level t, so the windows form a filtration and each level is a finite
problem:
- even n_w: lowest eigenvalue of the seniority-zero matrix with M = n_w/2 pairs (basis: pair occupations m_k ≤ Ω_k, Σ m_k = M;
  diagonal Σ 2 e_k m_k − G Σ m_k(Ω_k − m_k + 1); off-diagonal −G √(m_k'(Ω_k' − m_k' + 1)) √((m_k + 1)(Ω_k − m_k)));
- odd n_w: minimum over the blocked orbit b of e_b + (the same with Ω_b − 1 and M = (n_w − 1)/2).
The three energies E(n−1), E(n), E(n+1) use the same window (the one centred on the odd n), and Δ3_model = (−E(n−1) + 2E(n) − E(n+1))/2.

**Exactness.** Every entry is a closed-form cut: q₀ as the certified ball `qou_substrate.exact.q0_ball`, ħω(A) and G by Arb ball
arithmetic. The lowest eigenvalue is an Arb-certified enclosure (`acb_mat.eig`, which raises when it cannot certify), selected as the
smallest real part with enclosures checked disjoint. No root finder, fit or float. Working precision 240 bits (about 72 digits).

## Trials and coverage (fixed now)
t = 0 (single orbit, the seniority closed form) and t = 1 (three orbits) on every point; t = 2 (five orbits) on every point whose
largest matrix has dimension ≤ 120, coverage reported. r_i = Δ3_i(AME) / Δ3_model, bins and selection as `shellsmooth_probe.py`.

## Predictions (fixed now)
- **P54** t = 1: spread of the 12 bin medians of r below 25 %.
- **P55** t = 1: median r in [0.67, 1.5].
- **P56** filtration: on the points where t = 2 runs, the median of |Δ3(t=2) − Δ3(t=1)| / Δ3(t=2) is below 20 % (the tower settles).
- **P57** t = 1 spread is below the V1 capacity's 35.4 %.
No trial added after seeing results; extra looks are labelled post hoc.

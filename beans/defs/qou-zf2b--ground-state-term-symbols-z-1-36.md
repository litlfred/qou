---
# qou-zf2b
$schema: bean/1.0.0
title: Ground-state term symbols Z = 1..36
status: todo
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T12:43:39Z
parent: qou-zfe2
targets:
    - 'rem:shell-filling-rule-aufbau-hund'
    - 'conj:shell-filling-pairing-gap'
---

Blocked on the two Phi_1 comparisons of rem:shell-filling-rule-aufbau-hund. Observable: exact match count of predicted
ground terms vs NIST ASD (discrete, zero-fit). Includes the Hund third-rule sign (inverted multiplets past half filling).

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Run 2026-12-19 (branch claude/project-thread-847z3v)
Preregistered route M+H1 (Madelung order as Selected input, Hund 1 Conditional on conj:shell-filling-pairing-gap). Ground 2S+1 matches NIST ASD for 35/36 atoms Z=1..36 (miss Cr), configurations 34/36 (Cr, Cu). Paired-first control gives 20/36. L and J have no route. RESULT_ground_multiplicity_zf2b.md. Stays open: the two Phi_1 comparisons are not derived.

## Cr miss narrowed 2026-12-19 (commit 827f81c2b)
Cr: +5 same-spin exchange pairs for 3d5 4s1 over 3d4 4s2, so the miss is one inequality between the Madelung gap and the pairing gap across nearly degenerate subshells (Slater 1960; Vanquickenborne et al. J. Chem. Educ. 71, 469 (1994); Melrose and Scerri J. Chem. Educ. 73, 498 (1996)). Cu: 0 pair change, so it needs the Z-dependence of the 4s/3d gap instead. Not derived.


## L, J, parity run 2026-12-19 (commit 50ab92d667, prereg 86ddc10be9)

Route M+H1+H2+H3: H2 is a Selected input; H3 is Conditional on H-zeta (zeta_nl > 0). Scored: L 34/36, J 34/36, parity 36/36, full level 34/36 (misses Cr, Cu = the configuration misses). Unscored, on the NIST configuration: 36/36. zeta_LS/zeta comes out exactly +-1/(2S), so the inverted-multiplet sign is derived given zeta > 0. RESULT_ground_terms_LJ_zf2b.md. Stays open: H2 has no route, H-zeta is not derived, and the Phi_1 comparisons are untouched.


## Hund 2 and zeta probe 2026-12-19 (commit d6217bb998, prereg 82a9e32218)

computations/probes/hund2_zeta_sign/RESULT.md. Hund 2 is DERIVED for p and d shells at first order in one configuration with the 1/r12 kernel, for any radial function: E(P)-E(F) = (15/49)F^2-(25/147)F^4 > 0 iff F^4 < (9/5)F^2, and the kernel forces F^4 <= F^2 (worst case 20/147 F^2; hydrogenic 3d gives F^4/F^2 = 15/23). H-zeta is narrowed to 'the spin-orbit term is the Pauli term' (dV/dr = Q_enc/r^2 > 0 by Gauss); not derived. Paper promotion awaits an owner card. Stays open.

2026-12-19 12:5xZ: zeta sign probe (computations/probes/zeta_sign_dirac/, prereg bd1056615d, result 2012d298d8, PR 15791) outcome (a). Small-component elimination of the radial Dirac pair for arbitrary V(r) gives V_so = (V'/(2c^2 r)) L.S, L.S = -(kappa+1); Gauss V'>0 -> zeta>0. Hydrogenic: j=l+1/2 above j=l-1/2 <=> nu(l) < l. H-zeta narrows to H1' of PR 15896 (radial Dirac pair). Hund 2 promoted to paper in PR 15903 (owner card). Bean stays open: H1' still Conditional.

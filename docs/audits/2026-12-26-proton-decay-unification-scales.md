# Proton decay at the unification scales: every Pati-Salam chain tested is excluded at two loops
Date 2026-12-26. Follow-up to `2026-12-26-unification-period-lower-bound.md` and `2026-12-26-pati-salam-stage.md` (bean qou-mr0u).
Nothing is wired or selected, and no accuracy row changes. A chain that is allowed is not thereby chosen.

- Probe: `computations/standard_model/proton_lifetime_unification_scales_probe.py` and its witness. It reproduces the one-loop cells of
  `proton_lifetime_derived_couplings_probe.py` to 1e-37. Two-loop running uses the standard
  approximate solution (one-loop couplings inside the two-loop term). Each solution of those equations is proved unique in its ball (Krawczyk test); the approximation
  itself is not bounded. A full numerical integration by the reviewer gives M_U about 1% lower and lifetimes 3 to 5% shorter.
- Bound: Super-Kamiokande 2020, tau(p -> e+ pi0) > 2.4e34 yr. It is used only for the comparison.
- Cases, normalisation and rules were written down before the run. The M_U ranges were already known, so the test is not blind.

## Set-up
Chains: A = SM, left-right. B = SM, Pati-Salam. C = SM, left-right, Pati-Salam (1/alpha_U is an input); its Pati-Salam stage also holds one real (15,1,1), and its
left-right stage holds no fragments of (15,2,2). One bidoublet, D parity,
continuous matching, no Yukawa couplings, gauge-boson exchange at M_U only. The lifetime scales as M_U^4 / alpha_U^2 from main's published value, so it keeps
that value's measured masses, lattice element (0.131 GeV^2) and renormalisation factor. Box: all of main's 1/alpha_EM arms, alpha_s from 0.1150 to 0.1167,
s2 = 0.2312497 (Conditional on conj:wz-carrier-fibre-surface-mass).

Normalisation: (X,Y) and (X',Y') form one multiplet (3,2,2) of SU(3) x SU(2)_L x SU(2)_R. SU(2)_R is unbroken just below M_U in every chain, so the two
have equal masses up to (v_R/M_U)^2, where v_R is the SU(2)_R breaking scale (M_R in A and C, M_4C in B). This assumes that the unified group contains SU(2)_R. The SO(10) normalisation therefore applies, and the verdicts use it.

Verdict over the whole box and both loop orders: EXCLUDED if all lifetimes are below the bound, ALLOWED if all are above, else UNDECIDED. "Robust" means unchanged
when every lifetime is multiplied by 3 or 1/3.

## Results (M_U in 1e15 GeV, tau in 1e34 yr; the bound is 2.4)
| chain | breaking | (15,2,2) | N_H | 1/alpha_U | M_U, 1 loop | M_U, 2 loop | tau, 1 loop | tau, 2 loop | verdict |
|---|---|---|---|---|---|---|---|---|---|
| A | bidoublet | no | 1 | output | 37 to 63 | 12 to 21 | 23000 to 200000 | 280 to 2300 | ALLOWED (robust) |
| A | doublet | no | 1 | output | 21 to 36 | 7.7 to 13 | 2600 to 21000 | 42 to 320 | ALLOWED (robust) |
| A | triplet | no | 1 | output | 4.3 to 6.8 | 1.8 to 2.7 | 4 to 25 | 0.1 to 0.6 | UNDECIDED |
| A | bidoublet | no | 2 | output | 16 to 27 | 5.1 to 8.6 | 740 to 6700 | 7.5 to 64 | ALLOWED (robust) |
| A | doublet | no | 2 | output | 9.9 to 17 | 3.4 to 5.7 | 110 to 920 | 1.5 to 12 | UNDECIDED |
| A | triplet | no | 2 | output | 2.5 to 4 | 1 to 1.6 | 0.44 to 2.8 | 0.011 to 0.063 | UNDECIDED |
| B | doublet | no | 1 | output | 1.7 to 2.6 | 0.89 to 1.3 | 0.11 to 0.57 | 0.0071 to 0.036 | EXCLUDED (robust) |
| B | doublet | yes | 1 | output | 2.1 to 3.1 | 1.1 to 1.6 | 0.18 to 0.98 | 0.012 to 0.065 | EXCLUDED |
| B | triplet | no | 1 | output | 1.3 to 1.9 | 0.68 to 1 | 0.029 to 0.14 | 0.0021 to 0.01 | EXCLUDED (robust) |
| B | triplet | yes | 1 | output | 1.5 to 2.3 | 0.79 to 1.2 | 0.044 to 0.22 | 0.0032 to 0.016 | EXCLUDED (robust) |
| B | doublet | no | 2 | output | 0.97 to 1.5 | 0.5 to 0.74 | 0.0099 to 0.051 | 0.00065 to 0.0032 | EXCLUDED (robust) |
| B | doublet | yes | 2 | output | 1.1 to 1.7 | 0.57 to 0.85 | 0.015 to 0.081 | 0.001 to 0.0052 | EXCLUDED (robust) |
| B | triplet | no | 2 | output | 0.76 to 1.1 | 0.4 to 0.59 | 0.0033 to 0.016 | 0.00024 to 0.0011 | EXCLUDED (robust) |
| B | triplet | yes | 2 | output | 0.85 to 1.3 | 0.45 to 0.66 | 0.0046 to 0.023 | 0.00034 to 0.0017 | EXCLUDED (robust) |
| C | doublet | yes | 1 | 42.276 | 4.6 to 6.2 | 2.7 to 3.8 | 4.6 to 16 | 0.58 to 2.1 | UNDECIDED |
| C | doublet | yes | 1 | 41.765 | 3.6 to 4.9 | 2.2 to 3.1 | 1.7 to 5.9 | 0.25 to 0.92 | UNDECIDED |
| C | triplet | no | 1 | 42.276 | 2.6 to 3.7 | 1.4 to 2 | 0.5 to 1.9 | 0.04 to 0.16 | EXCLUDED |
| C | triplet | no | 1 | 41.765 | 2.2 to 3.1 | 1.2 to 1.7 | 0.25 to 0.92 | 0.024 to 0.094 | EXCLUDED |
| C | triplet | yes | 1 | 42.276 | 3.6 to 5.4 | 1.6 to 2.4 | 1.7 to 8.7 | 0.072 to 0.36 | UNDECIDED |
| C | triplet | yes | 1 | 41.765 | 3.4 to 5 | 1.6 to 2.3 | 1.3 to 6.6 | 0.059 to 0.3 | UNDECIDED |
| C | doublet | yes | 2 | 42.276 | 3 to 4 | 1.7 to 2.3 | 0.8 to 2.6 | 0.081 to 0.29 | UNDECIDED |
| C | doublet | yes | 2 | 41.765 | 2.3 to 3.1 | 1.3 to 1.8 | 0.28 to 0.93 | 0.033 to 0.11 | EXCLUDED |
| C | triplet | no | 2 | 42.276 | 1.8 to 2.4 | 0.93 to 1.3 | 0.11 to 0.37 | 0.0077 to 0.029 | EXCLUDED (robust) |
| C | triplet | no | 2 | 41.765 | 1.5 to 2 | 0.79 to 1.1 | 0.048 to 0.17 | 0.0041 to 0.015 | EXCLUDED (robust) |
| C | triplet | yes | 2 | 42.276 | 2.2 to 3.2 | 0.97 to 1.4 | 0.24 to 1.2 | 0.0093 to 0.045 | EXCLUDED |
| C | triplet | yes | 2 | 41.765 | 2 to 3 | 0.92 to 1.4 | 0.17 to 0.82 | 0.0072 to 0.035 | EXCLUDED |

The doublet without (15,2,2) does not reach either value of 1/alpha_U in chain C (0 of 12 points), as found before.

1. **Chain B (direct breaking): all eight contents are excluded** at both orders.
2. **Chain C: of the twelve cases that reach main's 1/alpha_U, seven are excluded and five are undecided.** The five are undecided only because one loop
   leaves room. At two loops alone all twelve are excluded. Two of them, both with the doublet, (15,2,2) and N_H = 1, reach 2.1 and 0.92 against 2.4. That is within the
   factor 3, so those two are not settled.
3. **Chain A: the bidoublet (both N_H) and the doublet with N_H = 1 are allowed.** The label "robust" for the bidoublet with N_H = 2 sits on the edge: the full
   integration gives 7.17 at the low end, and a third of that is just below the bound. The doublet with N_H = 2 and both triplets are undecided; at two loops
   alone both triplets are excluded. The bidoublet alone has no field that breaks SU(2)_R x U(1), so it is not a complete chain.
4. **Together with 1/alpha_U:** the chain A contents miss main's 1/alpha_U (earlier audit). So at two loops no chain tested both reaches it and satisfies the bound.
   At one loop some do, for example chain C with the doublet, (15,2,2) and N_H = 1. The per-order reading was added after the run.

The loop order matters more than any input: going from one to two loops shortens the lifetime by a factor of about 6 to 100 in the table (about 8 to 90 with the full integration).

## Two points corrected in the falsifiers chapter (owner card 2026-12-26 22:48Z)
- Its table ran the couplings at one loop and called the triplet (1,1,0,1) "Allowed", while the F6 row of the named-choices table excludes the same cell at two loops. This run
  agrees with F6: 0.10 to 0.60 at two loops. The table now shows two-loop running as well.
- It said the SU(5) normalisation leaves the triplet (2,1,0,1) open. By the (3,2,2) argument above, that normalisation does not apply to a chain with a left-right stage.

## Not covered
Coloured scalar exchange from the breaking multiplets, heavy-state thresholds (which can move M_U, and tau with its fourth power), flavour rotations, three loops, other
decay channels, and chains without D parity. The factor 3 does not cover these.

## Independent review (2026-12-26, another session, own solver with the full two-loop equations)
- Confirmed: the normalisation argument; every one-loop entry checked; every verdict; the two-loop table up to the 3 to 5% above; the Krawczyk helper; the comparison with F6.
- Corrected after it: what the uniqueness proof covers, the size of the mass splitting, the (15,1,1) in chain C, and the edge case in point 3.
- Not checked: main's published width factors, and the one-loop entry of chain C with the doublet, (15,2,2), N_H = 1 at 41.765.
- Second pass on the chapter text (PR 20245): no overclaim and no contradiction with this note; three optional wording suggestions applied.

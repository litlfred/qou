# Pair state: literature, derivable part, structural gap, vacuum restatement, dual problem (2026-12-19)

Scope (a). Nothing computed beyond one exact identity check, nothing wired, no Conditional row added.
Owner request (2026-12-19 12:33Z): "Explore lit for pair state info. Physics hints? What can we derive?
What is the structural gap? Pull it back to vacuum and restate there. Also restate dual problem."
Corpus read: `2026-12-11-derived-pairing-gap.md`, `2026-12-12-pairing-full-negative-table.md`,
`2026-12-12-pairing-count-markov-weight.md`, `2026-12-14-vacuum-ring-delta-pullback.md`, and this PR's §15 to §16e.

## Literature first
- Seniority and quasi-spin: Racah (1943); Kerman (1961); Talmi, *Simple Models of Complex Nuclei* (1993), ch. 19-20,
  E(n,v) = -(G/4)(n-v)(2Omega-n-v+2). For one shell with Omega pair slots the odd-even gap is G*Omega/2 at every filling.
- Exact pairing: Richardson (1963); Dukelsky-Pittel-Sierra, Rev. Mod. Phys. 76 (2004); Lipkin (1960), Nogami (1964).
- Physical origin of G(A): Bohr-Mottelson-Pines (1958); Bohr-Mottelson vol. I. For a contact pair force acting on a
  pair state spread over a volume proportional to A, G is about 20-30 MeV divided by A. The 1/A is the normalisation of the
  pair wavefunction, not a conductance. Empirical staggering is about 12/sqrt(A) MeV (the corpus arm_4 shape).
- Library tiers (`library/*/summary.json`, `sections/`) returned no seniority or pairing source held in full text,
  so these are cited from the corpus audits and recalled, not re-read here. They should be ingested before any claim relies on them.

## Physics hints
1. The shape (gap = G*Omega/2, independent of filling) is group theory: quasi-spin SU(2) acting on pair slots.
2. The scale G(A) is dynamical. Standard nuclear physics gets 1/A from a normalised pair state under a contact force.
3. Pairing channel: like nucleon pairs only, in the 27 of 8 x 8 (corpus, from quantum numbers).

## What is derivable in the corpus now
- Shape Delta = G*Omega/2 (Lean `QOU.Nuclear.QuasiSpinSeniorityStaggering`).
- Level G*A = dim_q(27)*eps as a Reading (class `PairClosure27`, no instance). Exact check, proton pin:
  dim_q(27) = [3]^2 [6]/[2] = 29.4297421759..., equal to (delta^2-1)^3 (delta^2-3) with delta = q + 1/q = 2.0108968667.
- y_(2) = [3]/[2]^2 = (delta^2-1)/delta^2 = 0.7527021133 (sl2 Plancherel share of V x V at z_D).

## Structural gap
The coefficient G(A) and its A-dependence. Every corpus network tried (FCC, Bratteli tower, Tait single, bond-averaged,
relabelled, jet-weighted) yields a local per-bond conductance, so G*A grows instead of staying flat. A 1/A needs a premise
about the pair state (its support, normalised over A) that no network supplies. Also open: the origin of eps, which doublet,
the (S,T) symmetry breaking, and the bump at A 100-150.

## Restatement on the vacuum ring
Vacuum ring k = Z[delta]; q is a point of k[x]/(x^2 - delta x + 1) (owner, 2026-12-14). Then:
- [2] = delta, [3] = delta^2 - 1, [6] = delta (delta^2-1)(delta^2-3), and 1 + h^2 = delta^2 - 3.
- dim_q(27) = (delta^2-1)^3 (delta^2-3) is a polynomial in delta, hence bar-invariant and defined over k with no q^(+-3) factors.
  This is the one pairing quantity that descends cleanly. The Markov parameter z = q^3/(q^2+1) is not bar-invariant (see the
  14 December audit), so the Markov weights themselves are not claimed to lie in k; only the normalised ratio y_(2) = (delta^2-1)/delta^2 does.
- Pairing problem on the vacuum: find a k-valued functional G(A) with G(A)*A = (delta^2-1)^3 (delta^2-3)*eps. The question becomes
  where an 1/A normalisation enters over k: through a pair-state norm (a trace on A strands), not through delta.
  No such trace is supplied. That is the gap, stated vacuum-side.

## Dual problem
- Primal (network form): choose conductances c_e >= 0 on the pair network and terminals so the effective conductance
  G_eff = min over potentials phi with phi=1 and 0 at the terminals of sum_e c_e (d phi)^2 equals G_needed(A).
- Dual (flow form, Thomson principle): G_eff = max over unit flows f of (1 / sum_e f_e^2 / c_e) in resistance form, with the
  response cone {Laplacians with c_e >= 0} and its dual cone of PSD forms; potentials are the dual variables.
- Dual in the corpus LP/SDP convention: G(A) = 2*Delta(A)/Omega(A) is the shadow price (y0_star) of the pair-slot count constraint;
  the active set is the shells whose pair slots saturate. The primal asks which G fits, the dual says what a pair slot is worth.
- Dual in the pair-state form: S+ (pair creation) and its adjoint S- on the quasi-spin multiplet; the gap is the dual pairing <S+S->.
  Normalising the pair state is what gives the 1/A, so the dual object is the pair-state norm.

## Not claimed
No fit to 29.7, no new probe, nothing wired. Seniority and Racah sources need ingestion before reuse.

## Addendum: Dukelsky-Pittel-Sierra 2004 and the divided-power probe
Read: arXiv nucl-th/0405011 (cited, not redistributed). Their pair state (Eq. 5) is a product of pair operators with a combinatorial
normalisation constant N, and the large-L limit holds g = G*L fixed (Eq. 46). So the standard 1/A is a statement that the
dimensionless coupling g is fixed while the level count L (proportional to A) grows; N is a classical n!-type count, not a q-factor.
Probe (preregistered, `computations/probes/sm36_pair_norm_divided_power/`): 1/[A]_{q^2} gives G*A from 0.90 at A=4 to 8e-26 at A=300;
max/min over A=17,56,57 is 1259 (arm 2, 1/[A]_q: 19.9). Prediction confirmed: the q-divided-power norm decays exponentially and
cannot be the 1/A. Scope (a) negative for the divided power as the pair-state norm; the classical-count reading (q -> 1) is untested here.
Lead that survives: fixed dimensionless g = G*L with L = level count, which asks for the corpus level count L(A) as a premise.

## Addendum 2 (2026-12-19): level count and the qou-tcl1 own-length arms

Level-count test (preregistered, `PREREGISTRATION_level_count.md`): open-shell pair slots L1/A drifts x3.78 and L3/A x3.24 over A=17..300; only the tautological L=A/2 is flat. Scope (a) negative: shell closures supply no level count proportional to A.

Bean qou-tcl1 (`computations/probes/np_em_own_scale/`): candidate nucleon lengths 1/2, 1/[2]_q, 1/sqrt3 of the H-cell length give EM(n-p) = -0.912, -0.917, -0.790 MeV, all inside the literature band -0.58..-1.30, so the band does not discriminate and nothing is adopted (each arm is one named free choice; selection hazard). The preregistered O2 value had an arithmetic slip, noted in the output.

# Lattice-site volume and the zero-pressure condition: findings (issue 13793; bean qou-m6pc)

Preregistration `2026-12-13-lattice-bond-no-go-preregistration.md` first. Probe `computations/probes/diatomic_lattice_bond_probe.py` (exact rational arithmetic), output `2026-12-13-lattice-bond-output.json`. Scope (a); Conditional; no measured input; nothing wired. No Lean file: no Lean toolchain in this session, and an unchecked file would not meet the Lean discipline, so the identity is a hand derivation checked by exact enumeration.

Corpus volume is a site count (`quantum-volume.md`), so the earlier crossing-count W tests used the wrong variable. Redone with sites: N = 2 knots, V sites, z_c neighbours per site, bond weight mu on a bonded pair, hard core. Then W(V) = 1 + (mu-1) z_c / V and V W' = -N W reads (1-mu)(N-1) z_c = N V.

- P1 held: enumeration on cycles (z_c = 2) and complete graphs (z_c = V-1), V = 5, 8, 12, mu in {0, 3/10, 1, 2, -3/2}, matches W exactly.
- P2 held: for mu >= 0 and z_c <= V-1 there is no solution for any N from 2 to 6, V < 40, because it would need (1-mu) z_c = N V/(N-1) > V. A bond weight in [0, infinity), attractive or repulsive, cannot give a zero-pressure bound state.
- P3 held: solutions exist only for mu = 1 - N V/((N-1) z_c) < 0; on the cycle with N = 2 this is mu = 1 - V and the condition holds exactly.

Reading. This is a no-go with a sharp content: with the corpus's own site-count volume, a pair Gibbs weight that is a non-negative number cannot bind at zero pressure, which agrees with the Ursell result (b3 < 0 for bond weights in (0,1)). The only way out is a negative weight on the bonded pair, the opposite-sign channel, i.e. a trace of a Hecke element with negative value; mu = 1 - V grows with the system, so it is not a fixed channel weight either. Both Hecke weights derived from the Frobenius pairing (0.753, 0.247) give mu = tr of a positive combination at fixed separation, so they cannot supply it. Therefore qou-m6pc is not closed by any fixed two-body weight; what remains open is a volume-dependent W (a boundary term), which matches the unconstructed term in `quantum-pressure-remark.md`. Default if nothing is decided: nothing changes.

## Addendum 2026-12-22: Lean
The no-go is now proved in Lean, `QOU/FluidDynamics/LatticeBondNoGo.lean` (sorry-free; standard axioms). Over any commutative ring with `V` a unit, the zero-pressure condition is `(1 - mu)(N - 1) z = N V` (`bound_condition_iff`). Over an ordered ring, with `mu >= 0`, `0 <= z <= V - 1` and `N >= 1`, it fails (`no_bound_state_of_nonneg`); a bound state forces `mu < 0` (`bound_weight_negative`). This replaces the enumeration check of P2 and P3 by a proof for every V, z and N.

# Packed nucleons cannot have the Fermi-gas level spacing

**Date:** 2027-01-02. **Beans:** qou-v0gn, qou-cojh, qou-o16c.
**Lean:** `QOU/Nuclear/PackedHopBound.lean`, `QOU/Nuclear/PackedNoFermiLadder.lean` (any ordered commutative ring; no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`).
One sentence is added to `def:pauli-ladder-fermi-spacing` (owner card tap 2027-01-02 14:28:31Z). No number, scorecard row or named choice changes. No measured value is used.

## Question

The Pauli ladder has one free number, its level spacing. `def:pauli-ladder-fermi-spacing` chooses the spacing of a Fermi gas at the density of one nucleon per face-centred cubic site. Can motion of the nucleons on those sites give that spacing?

## Answer: no, if sharing a site costs at least 72 hops

Premises:

1. There are as many nucleons as sites, and a site has at most twelve bonds.
2. A nucleon hops along a bond with size `t > 0`.
3. Each pair of nucleons on one site costs `U`, with `U ≥ 72 t`.

Then, for every split of `A` into `N` and `Z`, the ground energy lies between `−4tA` and `0` (`ground_mem`). If these energies followed the ladder with Fermi energy `ε`, comparing all neutrons with `N = Z` gives `εA/3 ≤ 4tA`, so `ε ≤ 12t` (`epsF_le`).

The Fermi gas at the density of the same sites has `ε³ = 36π⁴t³` (`fermi_cube`), when `t` is the hop that gives the free kinetic energy at long wavelength, `t = ħ²/(4md²)`. The distance `d` of the sites cancels. Since `π ≥ 3`, `ε³ ≥ 2916t³`, which is larger than `(12t)³ = 1728t³`. The two contradict each other (`packed_not_fermi_ladder`).

## What is new

- The bound on the hopping energy was on paper only (`2026-12-23-hop-size-and-on-site-cost.md`: "Not in Lean: the operator norm on a bond, the assembly of the bound"). It is now proved, at `U = 72t`, where the paper's `288t²/U` is `4t`. For larger `U` the paper's bound is lower and is still not in Lean.
- The earlier note compared the ceiling with a missing asymmetry taken from data. The comparison here is between two premises of the model, and no length, mass or datum enters it.
- It also excludes any other ladder from motion with `ε > 12t`, not only the Fermi gas.

## The smallest missing premise

To get the spacing from motion, one of the three premises has to go:

- **More sites than nucleons.** Nothing on main provides empty sites at no cost. This conflicts with close packing, from which the density was taken.
- **A cheaper shared site, `U < 72t`.** The estimate on main is `U` of more than a hundred `t`, from the colour-spin contact energy, which is itself a premise (H3 of the earlier note). The condition `U ≥ 72t` is sufficient; it is not shown to be sharp.
- **A spacing that is not from motion.** The bonds depend on isospin, and that could give levels. Main does not fix the sign of that dependence, because it does not say which clock momentum a nucleus has (`2026-12-28-ladder-spacing-derivation-criterion.md`, Route B).

None is chosen here. The Fermi-gas spacing stays a choice. What this adds is that the choice is not only underived: together with premises 1 to 3 it is inconsistent. The page calls the gas "a continuum reading", which remains correct.

## Limits

- The binding energy of the bonds is left out of the model. An isospin dependence of the bonds is a separate term.
- Sites outside the nucleus are left out, so a nucleon at the surface cannot step outwards. In the full lattice that step loses contacts, and its size is not bounded here.
- Hops have real signs, which covers fermions without a magnetic field.
- That a face-centred cubic site has at most twelve nearest neighbours in the cluster is a hypothesis on the bond list.

## Literature

The model is the Hubbard model with four flavours at one particle per site. That hopping energy is of order `t²/U` there is standard (see the SU(4) references in the earlier note). Nothing here is claimed as new mathematics.

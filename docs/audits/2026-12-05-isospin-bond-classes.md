# Where the isospin term sits in the bond network (bean `qou-o16c`, Dec 5 2026)

Diagnostic and derivation record. **Nothing is wired; production numbers are unchanged; no
parameter is chosen.** AME2020 is the comparison boundary only. Probe
`computations/probes/isospin_bond_classes/isospin_bond_class_probe.py` (witness beside it); Lean
`QOU/Nuclear/IsospinBondClassAsymmetry.lean` (generic commutative ring). Builds on
`docs/audits/2026-12-04-pauli-ladder-asymmetry-and-odd-even.md` and the Dec 5 tabulation
(`/mnt/project-files/error-tabulation-2026-12-05/isospin-step.md`, project files).

## Question

In composite β⁻ (1009 measured transitions) the strong step per n → p swap must be
`need = ΔB_AME + ΔC_corpus` = 15.89 MeV on average; production gives 7.72. Can the missing
isospin (asymmetry) term be derived from the like/unlike classes of the bond network itself?

## Literature (comparison only)

* Neergård, arXiv:nucl-th/0304060 and PRC 80 (2009) 044313: the kinetic (Pauli) part of the
  symmetry energy is about ηT²/2 with η the level spacing at the Fermi surface. (Verified in the
  Dec 4 audit.)
* Wigner, Phys. Rev. 51 (1937) 106: SU(4) supermultiplet energies, the origin of the
  |N − Z|-linear "Wigner term". (Citation verified in the Dec 4 audit.)
* Standard mean-field bookkeeping: for a pairwise isospin-dependent interaction on a lattice with
  random (exchangeable) occupation, the potential part of the symmetry energy is z(V_pn − V_like)/4
  per nucleon. Our `bond_mix_expansion` is the same bookkeeping extended to faces and tetrahedra.

## Results

Steps are regressed on (N − Z − 1)/A; an asymmetry term a(N − Z)²/A gives slope 4a.

| reading (same weights, same sites) | mean step | slope | intercept | r | a = slope/4 |
|---|---:|---:|---:|---:|---:|
| need (AME + corpus Coulomb) | 15.90 | 56.3 | 4.70 | 0.80 | 14.1 |
| production placement | 7.72 | 5.8 | 6.57 | 0.11 | 1.5 |
| — pn edges alone (like/pn = 0.788) | 0.67 | 0.7 | 0.54 | 0.12 | 0.2 |
| exchangeable placement (all C(A,Z) equally) | 3.63 | 16.6 | 0.34 | 0.96 | 4.1 |
| Pauli ladder alone (Conditional on main) | 6.41 | 30.4 | 0.37 | 0.95 | 7.6 |
| production + Pauli | 14.14 | 36.2 | 6.94 | 0.55 | 9.1 |
| exchangeable + Pauli | 10.04 | 47.0 | 0.70 | 0.97 | 11.8 |

Q_β⁻ median |error| (frame of `composite_beta_error_split`, reproduces the scorecard):
production 166.8 %, production + Pauli 62.2 %, exchangeable 276.9 %, exchangeable + Pauli 139.3 %.
These are reported, not used to choose.

1. **The like/unlike edge distinction is not where the asymmetry is.** At q₀ the pn excess
   weight is b_pair(1 − 0.788) = 0.483 MeV per edge capacity; it moves 0.67 MeV per swap.
2. **Production's placement turns the bond classes into a constant per-swap step.** Protons fill
   two of the four FCC parity sublattices in shell order, so a swap changes only the classes at
   one site (`ordered_swap_step`): the step is a local weight (intercept 6.6 MeV, r = 0.11 with
   asymmetry). In energy that is an |N − Z|-linear, Wigner-like term, not (N − Z)²/A.
3. **Exchangeable occupation gives a genuine bond asymmetry term**, derived in Lean
   (`bond_mix_expansion`): `a_bond = we·e/2 + 3wf·f/4 + 3wt·τ/4` per nucleon (+ hinge), ≈ 4.1 MeV
   on the production complexes, with r = 0.96. Added to the Pauli ladder the slope is 47 of the
   56 asked; the constant step disappears.
4. **Production is not the most-bound assignment of its own bonds off N = Z.** A best-single-swap
   local search from the production placement gains 0 at N = Z and up to 9.45 MeV on the
   neutron-rich side (A = 16, 24, 40; table in the witness). The more-bound assignments soften
   the asymmetry cost, so "most bound placement" pushes the bond term further from the need, not
   closer.

## Reading

The quadratic asymmetry cannot come from the bond potential at production weights: at best
(exchangeable occupation) it supplies a ≈ 4 MeV, and the binding-maximising placements supply
less. The bulk of a must be kinetic, which is what the Pauli ladder already carries
(`conj:pauli-ladder-fermi-spacing`, a ≈ 7.6). What stays open:

* the Pauli spacing d (radius law + Fermi-gas level density, both Readings);
* which occupation reading the model intends: fixed sublattice order (production) or
  exchangeable / ground-state occupation. That is a production-definition choice, left to the owner;
* the odd-odd pairing remainder (bean `qou-r6r0`, tabulation thread).

Status labels: `four_xy`, `mixed_face`, `bond_mix_expansion`: **Derived** (Lean, generic ring).
Exchangeable occupation: **Reading** (not the production placement). Local-search table: numerical,
lower bounds on the gain only.

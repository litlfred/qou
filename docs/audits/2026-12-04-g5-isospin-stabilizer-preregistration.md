# G5: does the maximal-stabilizer argument fix the isospin state? (preregistration)

Issue #11207. Written before any computation. Thread: "Derive G5 isospin state by stabilizer".

## Question

Michel's theorem (L. Michel, *Points critiques des fonctions invariantes sur une G-variété*,
C. R. Acad. Sci. Paris 272 (1971) 433–436) says an orbit that is isolated in its orbit-type stratum
is critical for every invariant smooth function. Palais's principle of symmetric criticality
(Comm. Math. Phys. 69 (1979) 19–30) says critical points of the restriction to the fixed set are
critical. Gap G5 asks which isospin state a nucleus sits in. The proposal: pick the state with the
largest stabilizer (on two nucleons, the isospin singlet).

## Literature first

* Wigner 1937 (`wigner1937`, held as a reference): SU(4) supermultiplets; the ground state has the
  most symmetric spatial Young diagram `f`, the spin-isospin part carries the conjugate diagram.
  This ordering is a statement about the SIGN of the spatial exchange force (attractive), not a
  symmetry statement.
* Franzini–Radicati 1963 (Phys. Lett. 6, 322): supermultiplet mass formula; the symmetry energy
  `T(T+1)` enters with a fitted positive coefficient.
* Nothing in the library under Michel / Palais / supermultiplet (grep of `library/INDEX.md`).
* Corpus: PR #11188 (spin reading gives `T = |T_z|`, conditional), PR #11199
  (`SpinReadingPShellPair`, no instance), PR #10965 / #11063 (sign of the edge weights decides).

## What is computed

For each p-shell isobar `A = 2, 4..16`, `T_z = (N−Z)/2` with `|T_z| ≤ A/2` in the shell:

1. the most symmetric allowed spatial diagram `f` (at most 3 rows from the 0p orbitals, at most 4
   columns from Pauli), as Wigner's input — labelled an assumption, not derived here;
2. the `(S, T)` content of the conjugate SU(4) irrep, by Schur-polynomial branching
   SU(4) ⊃ SU(2) × SU(2) (fundamental = (1/2, 1/2)), exact symbolic arithmetic;
3. for each allowed `(S, T)` with `T ≥ |T_z|`, the projective stabilizer in SU(2)_S × SU(2)_T of the
   best weight vector `|S, M⟩|T, T_z⟩` (M = 0 if S integer, else 1/2). Stabilizer of a weight
   vector of SU(2) in P(V_j): SU(2) if j = 0; N(U(1)) if m = 0, j > 0; U(1) otherwise.
4. the max-stabilizer set, whether it has a unique `T`, and whether that `T` equals `|T_z|`.

## Predictions (fixed now)

* P1. At `T_z ≠ 0` the isospin factor's stabilizer is U(1) for every `T`, so the isospin factor
  cannot discriminate `T` at all.
* P2. For odd `A` every allowed state ties (U(1) × U(1)).
* P3. For odd-odd `N = Z` (A = 2, 6, 10, 14) the max-stabilizer set holds both an `S ≥ 1, T = 0`
  and an `S = 0, T ≥ 1` state of equal stabilizer: no selection (the spin–isospin swap).
* P4. For even-even `N = Z` (A = 4, 8, 12, 16) the `(0, 0)` state is allowed and unique: selects
  `T = 0`. This matches data but rests on Wigner's `f`, so it is a Reading.
* P5. For even `A`, `T_z ≠ 0`: open; the rule picks `S = 0` states. This is the one place the
  rule could say something new. Counted: unique-T cases and agreement with `T = |T_z|`.

## Decision rule

* The stabilizer argument "fixes G5" only if every isobar gets a unique `T`. Any tie means it does
  not select; any unique `T ≠ |T_z|` refutes it as a selection rule.
* Michel gives criticality, not minimality. A Lean witness that both orderings occur for the same
  invariant operator family settles that part independently of the table.
* No measured value enters any proof. Observed ground-state isospins (`T = |T_z|` for all p-shell
  ground states, standard evaluations) are used only in the comparison column.

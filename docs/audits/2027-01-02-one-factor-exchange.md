# One exchange factor for every antisymmetric pair: where it holds, and why no braided version exists

Thread "Derive the 12 in the proton mass formula", 2027-01-02. It takes up a point from thread "Settle the Coulomb lattice
conjectures" (branch `claude/spin-in-the-q-ilp-2027-01-02`, audit `2027-01-02-spin-in-the-q-ilp.md`, Lean
`SpinCrossingRatio`). Split: that thread keeps spin in the categorical action and the q-ILP. This note asks what the
reason given for N71 can correctly say. No definition, number or label changes. No measured value is used.

Lean: `QOU/Nuclear/OneFactorExchange.lean`, no `sorry`, standard axioms. Exact scripts:
`computations/probes/one_factor_exchange/` (sympy, rational functions of `q`; run `gen.py`, `cases.py`, `genlean.py`, `final.py` in that order; `solve_three_labels.py` is an independent check).

## The reason as the paper states it

`def:nuclear-isospin` ("How F crosses"): N71 gives the isospin label F the crossing ratio `q²` of the colour W, because
"a pair of quarks W ⊗ F that is antisymmetric as a whole picks up one factor in an exchange exactly when the two ratios
agree". That is the reason given for one `q` in S0 (`rem:sm-axioms-account`, "Why one q", for W ⊗ V). With two
labels and the product crossing it is a theorem. The antisymmetric sectors are (A, S) and (S, A), and their factors
differ by `(t_W/t_F)`.

## 1. For which pairs it holds (product crossing)

Let the crossing of a quark pair be the product of the label crossings. A label of ratio `t` acts by `a` on its
antisymmetric part and `−t a` on its symmetric part. Let the ratios be `t_W = t_F = q²` (N71) and let spin have
`t_S`. The four sectors antisymmetric as a whole then have factors, relative to `a_W a_F a_S`:

| colour | isospin | spin | factor |
|---|---|---|---|
| A | A | A | 1 |
| A | S | S | `t_F t_S` |
| S | A | S | `t_W t_S` |
| S | S | A | `t_W t_F = q⁴` |

- With `t_S = q⁻²` the first three agree (`SpinCrossingRatio.two_of_three`), and all four agree only if `q⁴ = 1`
  (`three_labels`).
- **Correct statement:** a pair antisymmetric as a whole picks up one factor whenever its colour or its isospin is
  antisymmetric. That includes every pair of quarks inside one colour singlet, because the singlet is antisymmetric in
  colour for each pair. It fails exactly for pairs symmetric in colour and in isospin and antisymmetric in spin, which
  can occur only for quarks in different nucleons. There the factor is `q⁴` times the others.
- So, as the page says, the reason is right with spin left out. With spin in, it is right for the pairs of one nucleon.

## 2. Is there a braided replacement at generic q?

Drop the product and ask for any exchange `T` of two quark strands that (i) commutes with the quantum symmetry of
each label separately, (ii) acts by one number on every sector antisymmetric as a whole (the rule), with any numbers
on the symmetric sectors, and (iii) satisfies the braid relation on three strands. By (i), `T` is diagonal on the
eight sectors (A or S in each label), because for generic `q` they are simple and pairwise distinct modules. By quantum
Schur–Weyl duality, three strands decompose into products of the irreducible modules of `H₃` for each label: trivial
(the generator acts by the antisymmetric factor), sign, and the two-dimensional one. A label of rank at least 2 has
the two-dimensional one.

- **Two labels.** The product crossing with spin at the inverse ratio works (`SpinCrossingRatio.singlet_pair`).
  This is the case of the paper's reason, with W ⊗ F or W ⊗ V.
- **Three labels** (`only_scalar`). With colour and isospin at ratio `q²` and spin at `q⁻²`, normalise the
  antisymmetric number to 1. On blocks with one two-dimensional label each free number is `1`, `−q²` or `−q⁻²`. On
  blocks with two, two of them cannot be `1` and not `1`, nor equal and not `1`. The four free numbers are pairwise
  linked, so all are `1` and `T` is a scalar. This holds in any domain where `q`, `q² + 1`, `q⁴ + q² + 1` and
  `q² − 1` are not zero, so for every real `q > 0` with `q ≠ 1`. The independent exact check
  `solve_three_labels.py` (all 27 blocks at `q = 11/10` and `3/2`) finds the same.
- The Lean takes spin at the inverse ratio, as the Coulomb thread proposes. Spin at the same ratio `q²` is not
  proved here.
- So **apart from a scalar, no exchange that keeps the three label symmetries gives one factor to every pair that is
  antisymmetric as a whole**, at generic `q`.
- **What exists if the label symmetries are given up.** The Hecke crossing of the combined label W ⊗ F ⊗ S taken as
  one strand of rank 12 (the standard crossing of `U_q(gl₁₂)`, `def:hecke-strand`) satisfies the braid relation at
  every `q`. It gives one factor on its whole q-antisymmetric square. It does not commute with the three separate
  symmetries (by hand, for real `q` near 1). If it did, its eigenspaces would be sums of sectors. Its eigenspaces
  depend continuously on `q`, and at `q = 1` they are the sectors antisymmetric as a whole and the symmetric ones. So
  they would be those sectors, and `only_scalar` would make it a scalar. It is not a scalar.
- **Literature.** Adsul, Sohoni and Subrahmanyam, *Quantum deformations of the restriction of GL_mn(C)-modules to
  GL_m(C) × GL_n(C)*, arXiv:0905.0094 (only the abstract was read). They construct a q-deformed exterior algebra of
  `C^{mn}` as a `U_q(gl_m) ⊗ U_q(gl_n)`-module. This is consistent with the result here, if its degree-2 part is the
  sum of the sectors antisymmetric as a whole: such a module exists, but with three labels no crossing that satisfies
  the braid relation has it as one eigenspace.

So at generic `q` a choice has to be made. One option keeps the separate label symmetries: the product crossing, with
one factor only on the pairs of section 1. The other keeps one factor for every pair: one combined strand of rank 12,
with only the `U_q(gl₁₂)` symmetry. Nothing here chooses between them.

## 3. What rests on the reason

The reason is a remark. The results use the choice (ratio `q²` for F, and one `q` in S0), not the reason. So a
corrected reason changes no result. Where the choice is used:

- `def:nuclear-isospin`, "How F crosses", the reason itself. Its caveat says the labelled mass takes F to cross as V.
- `rem:sm-axioms-account`, "Why one q": the same argument for W ⊗ V. It is right as stated, with two labels.
- `labelled-mass-trace` and the uses of the labelled mass (`neutron-proton-mass-splitting`, `borromean-quark`): one
  word read in colour and in F.
- `def:fixed-strand-q-ilp` (through the Coulomb thread's proposal to add S).
- `NucleonCovariantAxial`, `weak-axial-cabibbo-cayley`: they assume the mirror crossing for one label. The
  Coulomb-thread audit notes that the inverted label differs from N71's.
- `weak-mixing-angle-what-is-missing`, "one channel for all five strands": a reading on the direct sum C ⊕ V, not a
  tensor product, so section 2 does not apply to it.

## A possible wording (only on the owner's tap)

> The reason for the choice: a pair of quarks W ⊗ F that is antisymmetric as a whole picks up one factor in an
> exchange exactly when the two ratios agree. With a spin label S of ratio `q⁻²` this stays true for every pair whose
> colour or isospin is antisymmetric, so for every pair in one colour singlet, but not for pairs symmetric in both. At
> generic `q`, no crossing other than a scalar that keeps the symmetries of the three labels gives one factor to all
> such pairs.

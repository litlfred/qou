# Three missing definitions: shell condensation, the DT invariant, the BPS space

Thread "Settle the Archimedean mass conjectures", 2027-01-02. It follows
[the note on six open conjectures](2027-01-02-six-open-archimedean-conjectures.md). This is a proposal: no page of the paper
is changed. The Lean is on this branch.

| Conjecture | Proposed definition | What the conjecture becomes | Proved in Lean | Still open |
|---|---|---|---|---|
| `homological-shell-condensation` | the lowest fixed component of a Grassmannian graded by the shell energies | a definition and a proposition | the lowest filling is unique exactly when the shells close | why the shells have their sizes (an input here) |
| `stokes-dt-bps-bridge`, DT invariant | the coefficients of the 3D index of the knot | the first equality becomes Conjecture 4 of Garoufalidis, Gu and Mariño, with both sides defined independently | for the figure-eight knot, at fugacity 1, one entry in every degree (already on main) | every other knot; the full matrix |
| `stokes-dt-bps-bridge`, BPS space | the glued states of the tetrahedra | the second equality becomes a proposition | the Euler characteristic of the states is the index, for one tetrahedron and for the figure-eight knot | a homology theory that does not depend on the triangulation |

## 1. Shell condensation

**Definition.** Let `V = V_1 + ... + V_N` be the sum of the shells, with `dim V_k = d_k` and energies `E_1 < ... < E_N`. The
multiplicative group acts on `V_k` with weight `E_k` (take the energies to be integers), and so on the Grassmannian `Gr(n, V)` of
`n`-dimensional subspaces. Its fixed components are the products `Gr(n_1, V_1) x ... x Gr(n_N, V_N)` with `n_1 + ... + n_N = n`. By
Białynicki-Birula each of them has an attracting cell bundle, and the cohomology of `Gr(n, V)` is the sum of theirs, shifted.
Let `F_0(n)` be the component with the least energy. *Level `n` is condensed* if `H^q(F_0(n)) = 0` for every `q > 0`.

**Proposition.** Level `n` is condensed if and only if `n = d_1 + ... + d_K` for some `K`.

*Proof.* Filling from below gives `F_0(n) = Gr(r, V_K)`, where `V_K` is the shell being filled and `r` is the number of particles in
it. Its cohomology is free of rank `binomial(d_K, r)`, with one generator for each Schubert cell, and `H^0` has rank 1. So it has
nothing above degree 0 exactly when `r = 0` or `r = d_K`.

Lean (`QOU/Nuclear/LowestFilling.lean`) proves the counting: a choice of `n` states has the least energy exactly when no empty state
lies below an occupied one (`lowest_iff`), and this choice is unique exactly when `n` is a partial sum of the `d_k`
(`unique_iff_closed`). That the choices of least energy are the Schubert cells of `F_0(n)` is classical and not in Lean.

**The magic numbers.** With the capacities `2, 6, 12, 8, 22, 32, 44` the condensed levels are `0` and the seven magic numbers
(`magic_iff`). The paper has these capacities in `prop:framing-spin-orbit-belt-scale`.

**How it compares with the page.**
* It keeps the action, the stratification and the condition "no cohomology for `q > 0`". It meets the requirement of the audit of
  2026-11-20: the set of levels is closed neither upward nor downward.
* `n` is the number of nucleons of one kind and not a level of the brane tower. The algebra `A_n` and the map `tau-hat` are not used.
* The vanishing is asked for the lowest component only. For all components together it fails at the magic numbers
  `2, ..., 82` as soon as one more shell is present, because other components then have cohomology.
* **It explains nothing new.** Any increasing list of numbers is the list of partial sums of some capacities. The physics is in the
  capacities. So the conjecture was a way of saying "the shell is full", and the proposition makes that exact.

## 2. The DT invariant

**Definition.** The *DT invariants* of a hyperbolic knot `K` are the integer coefficients of its rotated 3D index
`Ind_K(m, x; q)` (Dimofte, Gaiotto, Gukov), a lattice sum of products of tetrahedron indices.

**Why this one.** Garoufalidis, Gu and Mariño write that the BPS invariants of the theory `T_M` "are encoded in the 3D-index" and make
their Conjecture 3(d) precise through it. This is their Conjecture 4: the matrix `S^+(x; q)` is the matrix of rotated indices
`Ind_K(j - i, q^{(i+j)/2} x; q)`, up to multiplication on the left and on the right by invertible matrices over `Z(x, q)`, and
`S^+_11(x; q) = Ind_K(0, x; q)` exactly. The index does not mention Borel summation or a Stokes constant.

**What the first equality becomes.** Conjecture 4, for every hyperbolic knot. Known on main, at `x = 1`, for the formal
series `S^+` of the source:
* figure-eight knot: `S^+_11 = Ind(0, 1; q)` in every degree, and `S^+_12 = 2 L_0 - L_{-1}`, where the `L_i` are shifted
  index sums (`prop:figure-eight-index-stokes-entry`);
* `5_2`: the constants `4` and `-3` come from index sums, in a normalisation that is an input (`prop:fivetwo-constants-from-index`).

That these series are the Stokes matrices of the resummed perturbative series is checked numerically in the source and not proved.

**A quiver does not do it.** The other candidate is the DT invariants of a symmetric quiver (Kontsevich and Soibelman; Efimov), which
have a canonical BPS space. For the figure-eight knot, Euler's identity turns the series `sum (-1)^n q^{n(n+1)/2} t^n/(q)_n^2` into
the series of the quiver with two nodes and all four entries equal to 1. Its invariants in the charges of total degree up to 8 are, up to
sign, `0, 1, 2, 4, 6, 9, 11, 12, 25, 49, 76` (computed, exact). The constant `3` is not among them, and no rule says which charge it should belong
to. So the equality with one number has no reading there that was found.

## 3. The BPS space

**Definition, one tetrahedron with charges `(m, e)`.** For `m <= 0` the states are triples: a number `n >= max(0, -e)`, a partition into
parts of size at most `n`, and a partition into parts of size at most `n + e`. These are the states of `n` fermions and `n + e`
bosons. The degree in `t = q^{1/2}` is `n(n+1) - (2n + e)m` plus twice the size of the two partitions, and the parity is `n`. For `m > 0` use the
charges `(e, -e-m)` if `e <= 0`, and `(-e-m, m)` if `e > 0`, with the shift of degree and parity of the triality of the index.

**Definition, a triangulated knot complement.** Take the tensor product over the tetrahedra and the direct sum over the lattice of
charges of the gluing, with the shifts that the index has.

**Proposition.** If for every `k` only finitely many charges have total lowest degree at most `k`, every degree of this space is finite
dimensional, and its Euler characteristic is the index.

Lean (`QOU/Nuclear/TetrahedronStates.lean`): no state lies below Garoufalidis's degree of the index (`tet_low`); the Euler
characteristic is the tetrahedron index (`tet_euler`); Euler characteristics multiply under tensor products and add under
such direct sums (`euler_prod`, `euler_sigma`); and for the two tetrahedra of the figure-eight knot the space is finite in every degree
and its Euler characteristic is `Ind(0, 1; q)` and the series `S^+_11` (`figureEight_euler`).

**What the second equality becomes.** This proposition. It also settles the sign: the coefficient of `q` in `S^+_11` is `-8`, an Euler
characteristic and not a dimension.

**What it is not.**
* The space depends on the triangulation and on the choice of frame. Only the Euler characteristic is claimed. A space that
  depends on the knot alone would be the homology of a differential on these states. No such differential is given here, and the search
  found none in the literature.
* The change of frame is needed. Without it a charge with large `m > 0` has states far below the degree of the index, which
  cancel, and one degree of the glued sum would hold infinitely many states.
* It is not the space of Gukov, Pei, Putrov and Vafa, which is defined by physics for closed manifolds.

## 4. What changes downstream

`prop:aomega-fourone-dt-count` says, if the bridge holds, `A_omega(4_1) = dim H_BPS = 3`. With these definitions it holds without a
hypothesis but reads differently: `3 = S^+_12(0) = 2 * 1 - (-1)`, from the lowest terms of two index sums
(`prop:figure-eight-constant-from-index`). The number is a combination of two Euler characteristics and not the dimension of one space.
`prop:dt-spectrum-bar-eigenspace` cites the bridge in its discussion and would be reworded. The Lean class `StokesDTBPSBridge`, whose
last two fields were free, would go to the Recycle Bin together with the theorem that uses it.

## 5. Proposed page changes

1. `conj:homological-shell-condensation` becomes a definition (Selected: the choice of this reading) and a proposition with proof. The motivation and the
   interpretation pages are shortened to match. Pages that call the magic numbers `50, 82, 126` conditional on this conjecture point
   to the capacities instead.
2. `conj:stokes-dt-bps-bridge` keeps its label and becomes Conjecture 4 of the source. Two new blocks: the definition of the
   DT invariants and the states, and the proposition on the Euler characteristic.
3. `prop:aomega-fourone-dt-count` becomes the unconditional statement of section 4.

No number changes. The row labels that name these conjectures are to be read before the edit.

## Literature

* A. Białynicki-Birula (1973): cells of a torus action. H. Schubert: cells of a Grassmannian.
* T. Dimofte, D. Gaiotto, S. Gukov, arXiv 1112.5179: the tetrahedron index as the index of one free chiral field, and the gluing.
* S. Garoufalidis, arXiv 1208.1663: degree, triality, convergence. S. Garoufalidis, C. Hodgson, H. Rubinstein, H. Segerman
  (2015): the index is an invariant of cusped hyperbolic manifolds.
* S. Garoufalidis, J. Gu, M. Mariño, arXiv 2012.00062, Conjectures 3 and 4 (read in the source).
* A. Efimov, arXiv 1103.2736, Theorem 1.1; P. Kucharski, arXiv 2005.13394, and T. Ekholm and others, arXiv 2110.13768: quivers of knot
  complements.
* Searches on 2027-01-02 for a categorified 3D index, and for closed shells as a Białynicki-Birula statement, found neither. That is one
  search each and not a proof of novelty. Both propositions are short consequences of known facts.

## What was checked

Both Lean files compile with no `sorry`; the axioms are `propext`, `Classical.choice`, `Quot.sound`. The full build was not run.

# Three missing definitions: shell condensation, the DT invariant, the BPS space

Thread "Settle the Archimedean mass conjectures", 2027-01-02. It follows
[the note on six open conjectures](2027-01-02-six-open-archimedean-conjectures.md). This is a proposal: no page of the paper
is changed. The Lean is on this branch.

| Conjecture | Proposed definition | What the conjecture becomes | Proved in Lean | Still open |
|---|---|---|---|---|
| `homological-shell-condensation` | the lowest fixed component of a Grassmannian graded by the shell energies | a definition and a proposition | the lowest filling is unique exactly when the shells close | why the shells have their sizes and group as they do (inputs here) |
| `stokes-dt-bps-bridge`, DT invariant | none for a single number. The coefficients of the 3D index take its place | Conjecture 4 of Garoufalidis, Gu and Mariño, which replaces their Conjecture 3(d) on the page | for the figure-eight knot, at fugacity 1, `S^+_11` in every degree (already on main) | every knot except `4_1` and `5_2`, where the source proves it |
| `stokes-dt-bps-bridge`, BPS space | the states of a triangulation, a model and not the physical BPS space | the second equality leaves the conjecture; a proposition on the Euler characteristic stands in its place | for one tetrahedron and for the figure-eight knot | a homology theory that does not depend on the triangulation |

## 1. Shell condensation

**Definition.** Let `V = V_1 + ... + V_N` be the sum of the shells, with `dim V_k = d_k` and energies `E_1 < ... < E_N`. The
multiplicative group acts on `V_k` with weight `E_k` (take the energies to be integers), and so on the Grassmannian `Gr(n, V)` of
`n`-dimensional subspaces. Its fixed components are the products `Gr(n_1, V_1) x ... x Gr(n_N, V_N)` with `n_1 + ... + n_N = n`. By
Białynicki-Birula each of them has an attracting cell bundle, and the cohomology of `Gr(n, V)` is the sum of theirs, shifted.
Let `F_0(n)` be the component with the least energy. *Level `n` is condensed* if `H^q(F_0(n)) = 0` for every `q > 0`.

**Proposition.** Let `0 <= n <= dim V`. Level `n` is condensed if and only if `n = d_1 + ... + d_K` for some `K`.

*Proof.* Filling from below gives `F_0(n) = Gr(r, V_K)`, where `V_K` is the shell being filled and `r` is the number of particles in
it. Its cohomology is free of rank `binomial(d_K, r)`, with one generator for each Schubert cell, and `H^0` has rank 1. So it has
nothing above degree 0 exactly when `r = 0` or `r = d_K`.

Lean (`QOU/Nuclear/LowestFilling.lean`) proves the counting: a choice of `n` states has the least energy exactly when no empty state
lies below an occupied one (`lowest_iff`), and this choice is unique exactly when `n` is a partial sum of the `d_k`
(`unique_iff_closed`). That the choices of least energy index the Schubert cells of `F_0(n)` is classical and not in Lean.

**The magic numbers.** With the capacities `2, 6, 12, 8, 22, 32, 44` the condensed levels are `0` and the seven magic numbers
(`magic_iff`). They are the differences of the closures in
`prop:framing-spin-orbit-belt-scale`.

**How it compares with the page.**
* It keeps a Białynicki-Birula stratification and the condition "no cohomology for `q > 0`". The action is a new one: it comes from the
  energies, and not from the map `tau-hat` of the page.
* The audit of 2026-11-20 asked for a set of levels that is closed neither upward nor downward, and for purity instead of mere
  vanishing. The first is met. The second is not: this is a vanishing statement for one component.
* `n` is the number of nucleons of one kind and not a level of the brane tower. The algebra `A_n` is not used.
* The vanishing is asked for the lowest component only. For all components together it fails at every
  closure as soon as one more shell is present, because other components then have cohomology.
* **It explains nothing new.** Any increasing list of numbers is the list of partial sums of some capacities. The physics is in the
  capacities and in the grouping into shells: every state of a shell gets one energy. If the subshells are separated, their
  closures are condensed too, for example `n = 6`. So the conjecture was a way of saying "the shell is full", and the proposition makes that exact.

## 2. The DT invariant

**What the page says.** One Stokes constant of a knot equals one DT invariant. Neither the charge nor the DT theory is named.

**What the source says.** Garoufalidis, Gu and Mariño collect the Stokes constants in two steps. The matrix `S^+(x; q)` is the product of
elementary factors, and the Stokes constants are the entries of the factors (their Lemma 8 and eq. (35)). Conjecture 3(d) says that
the constants correspond to DT invariants in the sense of Kontsevich and Soibelman, and gives no theory. They add that the BPS invariants
of the theory `T_M` "are encoded in the 3D-index", and that this makes the conjecture more precise. The precise form is
Conjecture 4: `S^+(x; q)` is the matrix of rotated indices `Ind_K(j - i, q^{(i+j)/2} x; q)`, up to multiplication on the left and on the
right by invertible matrices over `Z(x, q)`, and `S^+_11(x; q) = Ind_K(0, x; q)` exactly.

**Proposal.** Conjecture 4 replaces Conjecture 3(d) on the page. The object on its right side, the 3D index (Dimofte, Gaiotto, Gukov), is a
lattice sum of products of tetrahedron indices and mentions neither Borel summation nor a Stokes constant. To call its
coefficients "DT invariants" would be a convention of this paper and not of the source, so the page should say *index coefficients*.
The two conjectures are not the same. Conjecture 4 is about the matrix `S^+`. For the figure-eight knot the constants in the upper left corner are
`S^+_11 - 1`, so they are index coefficients. The other constants are not linear in `S^+`: eq. (190) divides by `S^+_11`.

**What is known.** The source proves the relation of Conjecture 4 for `4_1` and `5_2`, for its explicit series `S^+`. In Lean on main, at `x = 1`:
* figure-eight knot: `S^+_11 = Ind(0, 1; q)` in every degree, and `S^+_12 = 2 L_0 - L_{-1}`, where the `L_i` are shifted
  index sums (`prop:figure-eight-index-stokes-entry`);
* `5_2`: the constants `4` and `-3` come from index sums, in a normalisation that is an input (`prop:fivetwo-constants-from-index`).

That these series are the Stokes matrices of the resummed perturbative series is checked numerically in the source and not proved.

**One quiver that was tried.** A symmetric quiver has DT invariants and a canonical BPS space (Kontsevich and Soibelman; Efimov). By
Euler's identity, `(q)_oo` times `sum (-1)^n q^{n(n+1)/2} y^n/(q)_n^2` is the series of the quiver with two nodes and all four
entries 1, with the second variable set to `q^{1/2}`. Its numerical invariants (`q = 1`) in the charges of total degree up to 8 are, up to
sign, `0, 1, 2, 4, 6, 9, 11, 12, 25, 49, 76`. The constant `3` is not among them, and no rule says which charge it should belong
to. The quivers of knot complements in arXiv 2110.13768 were not tested.

## 3. The states of a triangulation

**Definition, one tetrahedron with charges `(m, e)`.** For `m <= 0` the states are triples: a number `n >= max(0, -e)`, a partition into
parts of size at most `n`, and a partition into parts of size at most `n + e`. These are the states of `n` fermions and `n + e`
bosons. The degree in `t = q^{1/2}` is `n(n+1) - (2n + e)m` plus twice the size of the two partitions, and the parity is `n`. For `m > 0` use the
charges `(e, -e-m)` if `e <= 0`, and `(-e-m, m)` if `e > 0`, with the shift of degree and parity of the triality of the index.

**Definition, the figure-eight knot.** The direct sum over `(a, b)` in `Z^2` of the tensor product of the states with charges `(a, b)` and
`(b, a)`. For another triangulation the index is a sum over a lattice of charges `l` of a sign times `t^{c(l)}` times a product
of tetrahedron indices. The states are the direct sum over `l` of the tensor products, with degree shifted by `c(l)` and that sign.

**Proposition.** If for every `k` only finitely many `l` have lowest degree at most `k`, then every degree of this space is finite
dimensional, and its Euler characteristic is the index. For the figure-eight knot this condition holds.

Lean (`QOU/Nuclear/TetrahedronStates.lean`): no state lies below Garoufalidis's degree of the index (`tet_low`); the Euler
characteristic is the tetrahedron index (`tet_euler`); Euler characteristics multiply under tensor products and add under
such direct sums (`euler_prod`, `euler_sigma`); and for the two tetrahedra of the figure-eight knot the space is finite in every degree
and its Euler characteristic is `Ind(0, 1; q)` and the series `S^+_11` (`figureEight_euler`).

**What it is not.**
* It is not the BPS space of the theory `T[K]`. The states are read off the series that defines the index, so the Euler characteristic is
  the index by construction. What needs proof is that the sums are finite, which takes the change of frame: without it
  infinitely many charges have a state in degree 0. The second equality of the page, about the BPS space, therefore leaves the conjecture and is not proved.
* The space depends on the triangulation and on the choice of frame. A space that
  depends on the knot alone would be the homology of a differential on these states. No such differential is given here, and the search
  found none in the literature.
* It explains a negative coefficient such as the `-8` in `S^+_11`. The constant `-3` of `5_2` is a combination of several index sums with
  rational factors, and no space is built for it.

## 4. What changes downstream

`prop:aomega-fourone-dt-count` says, if the bridge holds, `A_omega(4_1) = dim H_BPS = 3`. Without the second equality this statement has no
support. What is proved is another one: `3 = S^+_12(0) = 2 * 1 - (-1)`, from the lowest terms of two index sums. It is already on main,
without a hypothesis, as `prop:figure-eight-constant-from-index`. So the conditional proposition is not needed.
`prop:dt-spectrum-bar-eigenspace` cites the bridge in its discussion and would be reworded. The Lean class `StokesDTBPSBridge`, whose
last two fields were free, would go to the Recycle Bin together with the theorem that uses it.

## 5. Proposed page changes

1. `conj:homological-shell-condensation` becomes a definition (Selected: the choice of this reading) and a proposition with proof. The motivation and the
   interpretation pages are shortened to match. Pages that call the magic numbers `50, 82, 126` conditional on this conjecture say
   instead that the capacities, and so these numbers, are inputs.
2. `conj:stokes-dt-bps-bridge` keeps its label and becomes Conjecture 4 of the source. A new definition gives the
   states of a triangulation, and a new proposition their Euler characteristic.
3. `prop:aomega-fourone-dt-count`, its proof and the Lean of the old bridge go to the Recycle Bin, and the links go to
   `prop:figure-eight-constant-from-index`.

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

An independent reviewer read this note and both Lean files. They found the shell part and the Lean right. They found that an earlier version
mixed up the matrix `S^+` and the Stokes constants, and claimed too much for the states. Both are corrected here.

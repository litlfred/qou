# The nucleon bond moves a proton from site to site (2026-12-27)

**Beans:** `qou-v0gn`, `qou-cojh` (both stay open). **Issue:** #20321. **Scope:** Lean and this note. Nothing is wired; no number,
scorecard row or paper text changes. No measured value is used. Follows `2026-12-26-dirac-operator-links-no-sites.md`. The hopping
rule offered there was not adopted (ruling of 2026-12-26, 21:40:38Z).

**Lean:** `QOU/Nuclear/BondMovesProton.lean`: `bond_bond` (e^2 = [2] e), `bond_oneProton`, `sum_bond_oneProton`,
`sum_weighted_bond_oneProton`, `triangle_det`, `casimir_eq_bonds`. Any commutative ring. No `sorry`; axioms at most `propext`,
`Classical.choice`, `Quot.sound`. That `bond` is the paper's e in the doublet basis is by hand, up to the sign convention of the basis.

## Result

The ruled bond between two nucleons is e = q - sigma. On a proton and a neutron it does two things: it gives each order an energy, and it **exchanges** them. So a proton surrounded by neutrons moves from one touching site to the next, and no new rule is needed for that motion.

Write e on a pair as (pn) -> a (pn) - (np), (np) -> b (np) - (pn), and zero on two equal nucleons. Here {a, b} = {q, 1/q}, so ab = 1 and a + b = [2].

1. **At q = 1 this is the Laplacian of the contacts.** Add the bonds over the contacts of any set of sites. On the position of a single proton among neutrons the sum is exactly the graph Laplacian of the contacts, with weight 1 on every contact (`sum_bond_oneProton`).
2. **The surface is free.** A site with no neighbour on one side has no bond there, so no term. This is derived, given the sum over contacts.
3. **At general q the order of the strands enters.** On a triangle of touching nucleons, with the bonds in the order 01, 12, 02, the determinant is [2] - 2 = (q - 1)^2/q (`triangle_det`). So for q not 1 no wave of the proton on a triangle is free of energy. On a chain of nucleons there is always one, with values in the ratio q from site to site (by hand).

## What is used

| Input | Status |
|---|---|
| e = q - sigma on two nucleons, each a doublet | given (rulings of 2026-12-07) |
| One nucleon on each site of N47 | the reading of N47 |
| The operator is the sum of the bonds over touching pairs | **an assumption** in items 1 to 3. The Wigner coefficient result already names contact counting as its one assumption (ruling of 2026-12-22). A weight that falls with distance can take its place, see below |
| How a bond between strands that are not neighbours passes the strands between | **not fixed.** Item 3 uses the bare e on each contact. Bridge A shows that over and under differ by c h^3 (e1 e2 - e2 e1). At q = 1 there is no difference |

## What it does not do

* It moves **charge**, not nucleons. No nucleon steps onto an empty site. The operator for a whole nucleon, needed for shells and alpha decay, is still missing.
* It has no energy unit and no sign: the sum still has to be multiplied by a bond energy.
* Two neutrons or two protons get zero from e, so the number of moving charges is the smaller of Z and N. That makes this motion depend on N - Z. The ruling of 2026-12-24 allows exactly a change with N - Z beside the bond energies, but here the motion is part of the bond itself, so adding it again would count it twice.

## Can the same bond move a whole nucleon to an empty site?

By hand, not in Lean. Give each site the states "empty" (the unit object 1) and "nucleon" (the doublet V).

* **Isospin leaves two numbers.** The maps V (x) 1 to 1 (x) V that respect isospin are multiples of one swap, by Schur's lemma, and the same holds for V (x) 1 to itself. So a contact between a nucleon and an empty site can carry only a hop h and a cost d. If they are the same on every contact, the operator is d times the number of empty neighbours, minus h times the sum over those neighbours. The hop cannot depend on proton or neutron. That much is derived; h and d are not.
* **Reading e = q - sigma on that contact would give both**, with the braiding of V past 1 equal to the swap: d = q and h = 1 in units of the bond. At q = 1 this is again the Laplacian, by the same Lean theorem with "proton" read as "nucleon" and "neutron" as "empty".
* **But the sign is open.** The bond binds, so its energy is -g e with g > 0. Read this way, the energy of motion is -g times the Laplacian: the constant wave is then the highest state, not the lowest. If the nucleon is taken as odd (a fermion) in the braiding, the swap changes sign and the constant wave is the lowest state. The face-centred cubic lattice has triangles, so the two signs are truly different and cannot be exchanged by relabelling waves.
* So this is one statement in place of the three statements of the earlier note, but it is still a statement: the bond is defined between two nucleons, and nothing says that it acts on an empty site. It is **not** a derivation and is not proposed for adoption.

**Answered in `2026-12-27-empty-site-as-unit-object.md`:** with the empty site read as the unit object, e is zero there and moves no nucleon.

What would settle it is a definition of the empty site inside the paper's own objects, with the parity of the nucleon against it.

## Where the sum over touching pairs could come from

By hand, the main term P of the operator from the frame coaction is, to leading order in q - 1 and without its factor 1/[2], (q - 1)^2 times 4T(T+1). The isospin operator is a sum of the same bonds, which is proved in Lean (`casimir_eq_bonds`, any commutative ring):

4T(T+1) = 3A + sum over ordered pairs i != j of (1 - 2 e_ij), with e at q = 1.

So the derived operator contains the bond, but on **every** pair with the same weight, near or far. The sum over touching pairs is a part of it, and "only touching pairs count" is the single missing statement for the motion of charge.

Two ways to get it do not work (by hand):

* **Symmetry.** Each e_ij commutes with isospin, so every weighted sum of bonds does. Symmetry cannot prefer the touching pairs.
* **Linking of strands.** For a pure braid the linking number of two strands is fixed by the class, up to renaming strands. But a pair with linking number zero can still be held by a third: in the Borromean rings no two are linked and the three do not come apart. So "linked pairs" does not define the pieces that hold together. And the word of a nucleus is written from its contacts, so reading contacts off the word would be circular.

**What is already adopted does supply a range.** The ruling of 2026-12-04 names the hypothesis that the amplitude of each crossing strand falls multiplicatively with distance, with the pion length as range (`CrossingStrandBondRangeHypothesis`). N47 takes two strands per pair (a is half the pion length). Put that weight on each bond of the all-pairs sum. Then:

* The motion of a proton is the Laplacian of all pairs, each weighted by its amplitude (`sum_weighted_bond_oneProton`, for any weights).
* "Only touching pairs count" is then not needed, and not quite true: with two strands and d = 3/2 of the pion length, a pair at the next distance (d times the square root of 2) has exp(-3 (sqrt 2 - 1)) = 0.29 of the weight of a touching pair. There are 6 such pairs to 12 touching ones. This is a consequence of the two adopted numbers, not a measured value.
* The weighted sum is no longer a function of total isospin: the identity above holds only for equal weights. So this is not the derived operator P. It is P changed by the hypothesis.
* Up to four nucleons all pairs can touch, so all weights are equal and the range changes nothing but an overall factor. It matters from five nucleons on.
* So the motion of **charge** needs no new rule. It follows given N47 and that named hypothesis, and must be called conditional on them. Applying the weight to e as a factor is a reading of the hypothesis.

The motion of a **whole nucleon** to an empty site is still not derived.

## Literature

* P. Caputo, T. Liggett, T. Richthammer, *Proof of Aldous' spectral gap conjecture*, arXiv 0906.1238 (title checked; content from memory): the sum of exchanges over the edges of a graph acts on one marked particle as the graph Laplacian, and that sector has the smallest gap.
* The sum of e over a chain is the quantum-group symmetric XXZ chain (Pasquier and Saleur 1990, from memory). The paper already states this for strands: `rem:tl-is-the-xxz-chain`, `neg_two_sum_tlGen` (`BraidKnotOctonion/TemperleyLiebXXZChain.lean`). New here are the sum over any set of contacts, its value on one proton, and the triangle.
* Nucleon plus empty site with one bond strength for both is the pattern of the supersymmetric t-J model (from memory).
* The two-strand case of the isospin identity is already in the corpus, as the split-Casimir swap identity on `V (x) V` (`QOU/BraidsAndKnots/HAdicDrinfeld/Sl2HeckeAndMassTrace.lean`). New here is the sum over any number of nucleons.

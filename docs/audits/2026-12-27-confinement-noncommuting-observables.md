# Area law when the link observables do not commute

Date: 2026-12-27. Bean qou-cfn1. This follows `2026-12-26-confinement-volume-uniform-area-law.md`. Lean, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`: `MathlibExt/{LocalWeightAreaBound,NoncommutingAreaBound,GroupRingLinkModel}.lean`, `QOU/StandardModel/CubicalNoncommutingAreaLaw.lean`.

**Status.** The area law is proved at strong coupling without assuming that observables on a common link commute, uniformly in the size of the lattice. SU_q(3) with q ≠ 1 satisfies the hypotheses by standard facts that are not formalised here (last section but one). Weak coupling stays open.

## Which step needed commutativity

The earlier proof (`CentreModel.centre_area_bound`) expands ∏(a + r) over the sets S of plaquettes where r is chosen.

* **Selection still works.** A term whose plaquettes do not fill the loop has mean 0. The proof uses only that the ℤ/p symmetry is multiplicative, so it holds for any order of the factors (`LocalModel.word_eq_zero`).
* **Comparison by positivity fails.** The surviving terms were compared with the partition function by I(r f) ≤ x I(a f) for f ≥ 0. This needs products of positive observables to be positive. That is false for operators. For example, let P and Q be the projections of the plane onto the lines at angles 120° and 240° to a unit vector ξ. Then ⟨ξ, PQξ⟩ = cos 120° · cos 120° · cos 240° = −1/8.

A bound on norms alone does not repair this. It compares the loop with (1 + x)^{#Λ} and not with the partition function, so it depends on the volume.

## The result

The observables form a ring, not assumed commutative, with values of the functional I in a commutative ring R that has an absolute value. Each plaquette q has a weight 1 + r_q. The hypotheses (`LocalModel`) are:

1. **Locality.** Observables on disjoint sets of links commute, and I(fg) = I(f)I(g) for them.
2. **Smallness.** ‖r_q‖ ≤ x in a submultiplicative seminorm with |I(f)| ≤ ‖f‖.
3. **A ℤ/p symmetry** that preserves I, fixes each r_q up to the charge of its boundary, and averages the Wilson loop W to 0.

Nothing is assumed about two observables on the same link, about positivity, or about I being a trace.

**Theorem** (`noncommuting_area_law_dim_four`). On every finite part of the four-dimensional cubic lattice, for any fixed order of the factors, if x = ρ/109 with 0 ≤ ρ ≤ 1, then

|I(∏(1 + r_q) W)| ≤ ‖W‖ (21/20)^{12(R_t + R_x)} ρ^{R_t R_x} |I(∏(1 + r_q))|.

The partition function on the right is not 0 (`LocalModel.partition_ne_zero`), so this bounds the mean of W. The constants do not depend on the lattice. The theorem for other dimensions is `noncommuting_area_law`, and for general cells `noncommuting_area_bound`.

## Why it holds

Let Z(U) be the sum of the terms over sets of plaquettes S ⊆ U, and call two plaquettes neighbours when they share a link. In four dimensions a plaquette has at most Δ = 20 neighbours.

Explore S starting from the loop. Take a plaquette b that touches what has been explored. If b is not in S, remove it. If b is in S, pay x, and look next at its neighbours, at most Δ of them. When nothing is left to look at, the rest of S shares no link with the explored part. By locality the term is then a product, and the rest sums to Z of the plaquettes that remain. So the sum is bounded by a factor β for each plaquette that touches the loop, times a value of Z on a smaller set (`explore`).

It remains to compare Z on a smaller set with Z on the full one. Removing one plaquette b changes Z(U) by the sum of the terms that contain b, and the same exploration started at b bounds that sum by u|Z(U ∖ b)| with u = xβ^Δ. Hence (1 − u)|Z(U ∖ b)| ≤ |Z(U)| (`total_erase_le`). The two bounds support each other in one induction on the number of plaquettes. It closes when 1 + u ≤ β(1 − u). In four dimensions β = 21/20, u = 1/41 and x = 1/109 satisfy both conditions.

A term that survives selection has at least R_t R_x plaquettes, so x = ρ/109 leaves ρ^{R_t R_x} to spare. This is the area law (`area_le`).

No sign or reality of the weights is used. So the bound also covers complex weights in the commutative case, for example a small imaginary part of the coupling.

**Cost.** For positive commuting weights in four dimensions the earlier theorem allows x ≤ 7/50. Here x ≤ 1/109.

## A case where the observables do not commute, in Lean

Let G be any group with a homomorphism to ℤ/p. Its group ring is the function algebra of a quantum group, the dual of G, and the Haar functional is the coefficient of 1. With one copy on each link all the hypotheses hold (`LocalModel.groupRing`). Two terms commute only if their values at every link commute in G (`GroupRingLink.not_commute`), so for nonabelian G two plaquettes that share a link can carry weights that do not commute.

## SU_q(3) with 0 < q < 1

This section is not formalised. Take the C*-algebra C(SU_q(3)) on each link, the minimal tensor product over the links, and I the product of the Haar states (Woronowicz 1987).

* Locality holds by construction of the tensor product. The Haar state is not a trace for q ≠ 1, which does not matter.
* The product of the fundamental unitaries around a plaquette is a unitary 3 × 3 matrix over the algebra, so its trace has norm at most 3. With r = exp((β/3) Re tr U) − 1 this gives ‖r‖ ≤ e^β − 1, and ‖W‖ ≤ 3 for the loop.
* Multiplying the generators on a link by a cube root of unity is an automorphism, because the relations of SU_q(3) are homogeneous and the determinant has degree 3. It preserves the Haar state by uniqueness.

So the area law holds there for e^β − 1 < 1/109, uniformly in q.

**Gauge invariance.** In this tensor product the quantum gauge group does not act by algebra maps. The algebra with that property (Alekseev, Grosse and Schomerus; Buffenoir and Roche) makes links with a common vertex satisfy exchange relations. There observables without a common vertex commute, and the invariant functional is a product over link sets that do not meet. `noncommuting_area_bound` applies with vertices as sites, provided there is a seminorm as in hypothesis 2. Such a seminorm is a hypothesis here, and I have not found it proved for that algebra in dimension four.

## Literature

* K. Osterwalder and E. Seiler, "Gauge field theories on a lattice", Ann. Physics 110 (1978) 440–471: the area law at strong coupling for compact gauge groups, by a cluster expansion.
* R. L. Dobrushin, "Estimates of semi-invariants for the Ising model at low temperatures" (1996), and R. Kotecký and D. Preiss, "Cluster expansion for abstract polymer models", Comm. Math. Phys. 103 (1986) 491–498: comparison of partition functions with one element removed. The induction here is of this kind, organised so that connected sets are never counted.
* D. V. Boulatov, "q-deformed lattice gauge theory and 3-manifold invariants", arXiv hep-th/9210032.
* E. Buffenoir and P. Roche, "Two dimensional lattice gauge theory based on a quantum group", arXiv hep-th/9405126: exact results in two dimensions. Higher dimensions are listed there as open.
* A. Yu. Alekseev, H. Grosse and V. Schomerus, "Combinatorial quantization of the Hamiltonian Chern–Simons theory I", arXiv hep-th/9403066.
* S. L. Woronowicz, "Compact matrix pseudogroups", Comm. Math. Phys. 111 (1987) 613–665.

The search found no area law for a quantum gauge group in dimension three or four. It was not exhaustive, and the method is a standard one, so no novelty is claimed.

## Not proved

* Any statement at weak coupling or in the continuum.
* The SU_q(3) instance in Lean. It needs C*-algebra tensor products and the Haar state of SU_q(3).
* The seminorm for the braided lattice algebra.

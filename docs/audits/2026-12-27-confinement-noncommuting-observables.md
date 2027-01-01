# Area law when the link observables do not commute

Date: 2026-12-27. Bean qou-cfn1. This follows `2026-12-26-confinement-volume-uniform-area-law.md`. Lean, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`: `MathlibExt/{LocalWeightAreaBound,NoncommutingAreaBound,GroupRingLinkModel}.lean`, `QOU/StandardModel/CubicalNoncommutingAreaLaw.lean`.

**Status.** The area law is proved at strong coupling without assuming that observables on a common link commute, uniformly in the size of the lattice. It holds for SU_q(3) with any real q, for every state on a link that is invariant under the centre, with constants that do not depend on q. The Haar state is such a state. Its existence and uniqueness for q ≠ 0 are proved in Lean. Weak coupling stays open.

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

## SU_q(3), in Lean

Files: `MathlibExt/{StateOnWords,WordLinkModel}.lean`, `QOU/QuantumGroup/{SUqThreeStarAlgebra,SUqThreeHaarState}.lean`, `QOU/StandardModel/SUqThreeAreaLaw.lean`.

`SUq3 q` is the *-algebra over ℂ generated by the entries of a 3 × 3 matrix u and their adjoints, where u is unitary and preserves the q-antisymmetric tensor (Woronowicz 1988). Each link carries one copy, different links commute, and I is the product over the links of a state h on `SUq3 q`.

**Theorem** (`suq3_area_law`). Let q be any real number and h any state on `SUq3 q` that is invariant under the centre ℤ/3. Give each plaquette the weight exp((β/3) Re tr U), cut off after degree n. If 0 ≤ 27β ≤ ρ/110 and ρ ≤ 1, then on every finite part of the four-dimensional cubic lattice

|I(∏ weights · tr U(loop))| ≤ 3^{2(R_t + R_x) + 1} (21/20)^{12(R_t + R_x)} ρ^{R_t R_x} |I(∏ weights)|,

and the right-hand side is not 0. The bound does not depend on q, on n or on the lattice. `suq3_haar_area_law` is the case where h is the Haar state.

Each hypothesis reduces to one fact about one link.

* **Smallness.** An observable is a combination of words in the entries of u and u*, one word on each link, and its size is the sum of the absolute values of the coefficients. The size bounds I because |h(w)| ≤ 1 for every word w (`norm_word_le`). To see this, remove the letters one at a time. The squares g*g of the entries in one column of a unitary matrix add up to 1, so removing a letter can only increase h(w*w), and Cauchy–Schwarz gives |h(w)|² ≤ h(w*w) ≤ 1. Only positivity of h is used.
* **Symmetry.** Multiplying u by a cube root of unity ω preserves the relations, because the invariant tensor has degree 3. It multiplies a word by ω to the power (number of u's minus number of u*'s). A state that does not change therefore vanishes on w unless that number is divisible by 3 (`deg_eq_one`). The Haar state does not change: apply the character u ↦ ω·1 to one factor of its invariance (`IsHaarState.isCentral`).
* **Locality.** Words on different links commute, and I is a product over the links by definition.

**How states are written.** A state is a function that is additive and compatible with scalars, with h(1) = 1 and h(a*a) ≥ 0 (`IsState`). The comultiplication enters only through its values on words: Δ(u_ij) = Σ_k u_ik ⊗ u_kj, the same for the adjoints, and Δ of a product is the product. Invariance of h says that Σ h(b) a = h(w)·1 = Σ h(a) b for every word w with Δ(w) = Σ a ⊗ b (`IsHaarState`, `conv`). Words span the algebra, so this is the usual invariance.

**The Haar state exists** (`exists_haarState`, `haarState_unique`, for every real q ≠ 0). So `suq3_wilson_area_law` has no assumption on the state. The next section gives the proof. States invariant under the centre also exist for q = 0 (`isCentral_average`, the mean of the three characters u ↦ ω·1).

**Cost.** The size of a plaquette trace is 81, where the C*-norm would give 3. This is why the range is β ≤ 1/2970 and the prefactor has a power of 3 for each edge of the loop. With the C*-tensor product of the C(SU_q(3)) in place of words, the general theorem gives the range e^β − 1 < 1/109 and the prefactor 3. That improvement is not formalised.

## Why the Haar state exists

Files: `MathlibExt/{CoordinateProjection,InvariantVectors,PresentedFunctional,InvariantFunctionalPositive}.lean`, `QOU/QuantumGroup/{SUqThreeConjugate,SUqThreeHaarWords,SUqThreeHaarExists}.lean`.

Woronowicz (1987) proves existence for every compact matrix quantum group, with C*-algebras and a limit of convolution powers. Dijkhuizen and Koornwinder (1994) give an algebraic treatment. The proof here is algebraic too, and it uses no norm.

**The conjugate matrix.** The matrix v with entries u_ij* is not unitary for q ≠ 1, but it is unitary up to the weights w = (q², 1, q⁻²): Σ_a w_a v_ia u_la = w_i δ_il (`sum_v_u`), and a similar relation in the other order (`sum_u_v`). The reason is that v is a quadratic expression in u, its matrix of cofactors, and that a cyclic rotation of the indices multiplies the q-antisymmetric tensor by w. After a diagonal rescaling v is unitary.

**The definition.** Fix a type of word, for example u u* u. All words of this type are the entries of one finite array W, the tensor product of the matrices, and W is unitary. Let P be the orthogonal projection onto the invariant vectors of W, the vectors ξ with Wξ = ξ. The value of h on the word with indices i, j is P_ij.

**It is well defined.** A defining relation says that W'T = TW for a complex array T. Then T maps invariant vectors to invariant vectors. Because W and W' are unitary, the adjoint of T does the same in the other direction. Hence P'T = TP, which says that h satisfies the relation (`respects`).

**It is invariant.** This is WP = P = PW.

**It is positive** (`InvariantFunctional.Data.nonneg`). For an array Y let E(Y) have entries Σ Y_ik h(W_ij* W_kl). By invariance E(Y) commutes with W. Take Y_ik = c̄_i c_k, which is positive, and let p be the projection onto an eigenspace of E(Y), with eigenvalue t. Then p also commutes with W, so pE(Y)p = E(pYp). The weighted trace does not change under E, so t · tr(ρp) = tr(ρ pYp) ≥ 0. Hence t ≥ 0. So E(Y) is a positive matrix, and the numbers h(a*a) are values of its quadratic form.

**It is unique.** For two Haar states h and h', evaluate Σ h(b) h'(a) in two ways, where the comultiplication of w is Σ a ⊗ b. Invariance of h gives h(w), and invariance of h' gives h'(w).

**Gauge invariance.** For q ≠ 1 the quantum gauge group does not act by algebra maps on this product over the links. The algebra with that property (Alekseev, Grosse and Schomerus; Buffenoir and Roche) makes links with a common vertex satisfy exchange relations. There observables without a common vertex commute, and the invariant functional is a product over link sets that do not meet. `noncommuting_area_bound` applies with vertices as sites, provided there is a seminorm as in hypothesis 2. Such a seminorm is a hypothesis here, and I have not found it proved for that algebra in dimension four.

## Literature

* K. Osterwalder and E. Seiler, "Gauge field theories on a lattice", Ann. Physics 110 (1978) 440–471: the area law at strong coupling for compact gauge groups, by a cluster expansion.
* R. L. Dobrushin, "Estimates of semi-invariants for the Ising model at low temperatures" (1996), and R. Kotecký and D. Preiss, "Cluster expansion for abstract polymer models", Comm. Math. Phys. 103 (1986) 491–498: comparison of partition functions with one element removed. The induction here is of this kind, organised so that connected sets are never counted.
* D. V. Boulatov, "q-deformed lattice gauge theory and 3-manifold invariants", arXiv hep-th/9210032.
* E. Buffenoir and P. Roche, "Two dimensional lattice gauge theory based on a quantum group", arXiv hep-th/9405126: exact results in two dimensions. Higher dimensions are listed there as open.
* A. Yu. Alekseev, H. Grosse and V. Schomerus, "Combinatorial quantization of the Hamiltonian Chern–Simons theory I", arXiv hep-th/9403066.
* S. L. Woronowicz, "Compact matrix pseudogroups", Comm. Math. Phys. 111 (1987) 613–665: existence and uniqueness of the Haar state.
* M. S. Dijkhuizen and T. H. Koornwinder, "CQG algebras: a direct algebraic approach to compact quantum groups", Lett. Math. Phys. 32 (1994) 315–330, arXiv hep-th/9406042.
* S. L. Woronowicz, "Tannaka–Krein duality for compact matrix pseudogroups. Twisted SU(N) groups", Invent. Math. 93 (1988) 35–76: SU_q(N) by the unitary u and the invariant tensor.

The search found no area law for a quantum gauge group in dimension three or four. It was not exhaustive, and the method is a standard one, so no novelty is claimed.

## Not proved

* Any statement at weak coupling or in the continuum.
* The C*-norm in Lean, which would give the larger range of β.
* The limit n → ∞ of the cut-off exponential. The bound is uniform in n.
* The seminorm for the braided lattice algebra.

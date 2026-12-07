# N18 from locality? Cluster locality on link pieces (2026-12-07)

Issue #12692. Scope (a): diagnostic, nothing is wired, and no measured value enters any statement. Lean:
`QOU/MassTheory/MTower/ClusterLocality.lean`, sorry-free and division-free over an Archimedean ordered commutative ring. Exact check:
`computations/probes/n18_cluster_locality/`, whose preregistration was committed first (7841febd8).

## 1. Question

N18 says that the cost is additive over independent parts: the pieces of a link under `#` and `⊔`, and the
levels of a slot. PR #12656 proved that a bond sum with bounded coordination is extensive (`O(A) + O(T²/A)`),
and PR #12649 proved the cable cut and exact renewal. Do these give N18?

## 2. Literature first

- **Cluster decomposition.** In quantum field theory, additivity of energies of distant subsystems is derived from
  the requirement that the connected part of an amplitude vanishes when its clusters are pulled far apart:
  Wichmann and Crichton, Phys. Rev. 132 (1963) 2788; Weinberg, *The Quantum Theory of Fields* I (1995) §4.3. The
  clustering of Wightman functions is Araki, Hepp and Ruelle, Helv. Phys. Acta 35 (1962) 164.
- **Extensivity in statistical mechanics.** The free energy is extensive for tempered, stable interactions, and
  it is additive exactly when the interaction across the boundary is zero: Ruelle, *Statistical Mechanics:
  Rigorous Results* (1969) ch. 2.
- **Additive equations.** A function additive over products and bounded on a set closed under products is zero
  there: Aczél, *Lectures on Functional Equations and Their Applications* (1966) §2.1 (Cauchy's equation).
- **Knots.** Invariants additive under `#` (genus, Schubert 1949) and multiplicative ones (the Jones polynomial;
  Lickorish, *An Introduction to Knot Theory* (1997) ch. 3) are standard. A connected sum does not depend on the
  length of the band, and a split union does not depend on the separation.
- **Corpus.** `QOU/Core/WholeWordRatioBound.lean` (`0 ≤ f(x) ≤ f(1)` on the averaged chart); `CableCut.lean`
  (`cable_cut`); `LocalityRenewal.lean` (`observation_renewal`); `BondCountExtensivity.lean`
  (`bounded_of_coordination`); `SlotLogTiedFugacity.lean` (`tied_eq_smul_log`, the former N17).

## 3. Result

| statement | Lean | prereg |
|---|---|---|
| An invariant cross term that gets below every positive bound at some separation is zero | `additive_of_cluster` | P1 |
| The same with `\|K_d\| ≤ C ρᵈ`, `0 ≤ ρ < 1` (division-free, via a Bernoulli bound) | `additive_of_geometric` | P1 |
| For a mass with a composition at separation `d` (`⊔` or `#`): invariance plus cluster locality give `M(A ∘ B) = M(A) + M(B)` | `PieceComposition.additive` | P1 |
| A bounded function, nonzero somewhere on a set closed under products, is not additive there | `not_additive_of_bounded` | P2 |
| `n ↦ n + [n ≥ 1]` has unit 0 and `n ≤ M(n) ≤ 2n` but is not additive | `growth_not_additive` | P3 |

The exact check confirms P2 on the actual slot product: with `Z(x) = Π_{m<20}(1 + x q^{−(2m+1)})`, `q = 11/10`,
`Z(xy)·Z(1) > Z(x)·Z(y)` strictly at all 15 pairs from `{1/10, 1/4, 1/2, 3/4, 9/10}`, so the whole-word slot value
is not additive on two pieces (C1, 15/15, exact).

## 4. What this settles and what it does not

- **#12656 alone does not give N18.** Bond-count extensivity gives growth bounds. P3 shows that linear upper and
  lower bounds in the number of pieces, a zero unit and invariance all hold for a functional that is not additive.
- **The link half of N18 follows from cluster locality.** Cluster locality says that the cross cost of two
  pieces tends to zero as they are pulled apart, at any rate. Because the mass is a link invariant (ruled) and
  pulling pieces apart does not change the link, the cross term is constant in the separation, so it is zero.
  This is the cluster-decomposition argument, made exact by invariance.
- **Cluster locality is not weaker than N18 once invariance is assumed.** Given invariance, the two are
  equivalent: N18 gives a zero cross term, which clusters. So restating N18 as cluster locality does not lower
  the count of choices. It changes the form of the choice from an algebraic rule to the locality statement
  that the physics literature derives additivity from, and it names what a future theorem would have to prove:
  that the mass tower's cross term decays with separation.
- **What locality on the corpus does give.** The cable cut makes the fidelity multiplicative across a cut,
  `x(A ⊔ B) = x(A) x(B)`, at every separation. Then the cross term of the whole-word form,
  `g(x(A) x(B)) − g(x(A)) − g(x(B))`, is constant in the separation and is not zero (P2, C1). So the whole-word form
  violates cluster locality, and cluster locality sends the slot value to the pieces: N18's "apply per piece"
  is what cluster locality picks among the two forms the corpus has (item 3 of the assumed principles).
- **The slot-level half is not reached.** The levels of a slot cannot be pulled apart, so P1 does not apply.
  `slot_renewal` is an exact `q`-shift of a sum that is additive by its definition; it does not derive the
  additivity. The former N17 part stays a choice, as predicted (P4).

## 5. Register options (owner card 2026-12-07: option 1 chosen)

1. Keep N18 as it is and add one line: "equivalent, given invariance, to cluster locality on link pieces
   (`ClusterLocality.PieceComposition.additive`); not given by bond-count extensivity
   (`growth_not_additive`)". Count stays 24.
2. Split N18: restate its link half as cluster locality (the cross cost of two pieces tends to 0 as they are
   pulled apart), with additivity under `#` and `⊔` derived, and keep the slot-level half as stated. Count stays 24.
3. No register change. The audit and the Lean file stand on their own.

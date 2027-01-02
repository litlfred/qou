# The Euclidean field with the Reeb thermal circle as time (2027-01-02)

Bean qou-64kc, `conj:os-reflection-positivity-from-reeb`. Lean: `QOU/Core/ThermalPoissonField.lean`.

## Verdict

**Proved, once condition 4 is made precise; and the precise form shows how little the old statement asked.**

The conjecture asked for Schwinger functions on the thermal circle times ℝ³ that are symmetric, invariant and reflection
positive (1, 2), whose time translation is the Reeb step (3), and that use the product of O_q(SU(2)) (4). Conditions 1
to 3 were met by a Gaussian field that sees only the weights of the flow. Condition 4 was open as to its meaning.

Precise form taken here: **the connected functions of the field are the thermal functions of the quantum group.** With it
the field exists, is unique, and has all the properties asked for.

| part | status |
|---|---|
| a field on any set of sites with weights ≥ 0: existence, uniqueness, reflection positivity, closing of the circle, invariance, independence | Lean, `thermal_field`, over an ordered commutative ring with every q^n − 1 a unit |
| ℝ³ as the limit of lattices εℤ³ with weight ε³ | by hand: finite sums of finite products of Riemann sums; also a case of Chen–Junge for the weight h ⊗ dx |
| the literal target L²(h) of the old condition 2 | by hand, below |
| a limit to ℝ⁴; a field that propagates | open; no candidate |

## The smallest missing premise for more

The field has no propagation: its connected functions vanish unless all insertions are at one point. To have an
excitation move one needs a relation between the Reeb step and a distance in space, for instance a transfer operator
that couples neighbouring sites and for which the coupled state is thermal. The quantum group does not supply one. A
coupled system has a different thermal flow (the modular group of its state), so "the Reeb flow at each site is
the time evolution" and "the sites are coupled" exclude each other. This last sentence is an argument, not a theorem:
if the thermal flow of a faithful state on a tensor product of two algebras is a product flow φ¹ ⊗ φ², the state need not be
a product in general; it is when each flow has only one thermal state (a factor, for von Neumann algebras).

## The target L²(h)

The old condition 2 asked for a map with dense image in L²(h). The space built from the field is the symmetric Fock
space of L²(ℝ³) ⊗ L²(h) (Chen–Junge, Theorem 1.1 (3)). The Reeb flow acts on it with integer weights. It is separable, and each integer weight has infinite
multiplicity, already in L²(ℝ³) ⊗ L²(h)_n. L²(h) has the same weights with the same multiplicities. A unitary that matches weights
gives the map asked for. It carries no more information than that, so the page names the larger space, which contains L²(ℝ³) ⊗ L²(h) canonically.

## Method

Operators on a polynomial ring: N(b) = creation of b + multiplication by b + absorption + mean. The form with squares
∏ m_i! d_i^{m_i} makes N(b)* = N(b*). No division is needed, so the theorem holds over an ordered ring.

## Literature

- Y. Chen and M. Junge, *Noncommutative Poisson random measure and its applications*, arXiv:2303.14580 (2023). Read: the
  introduction, Lemma 3.5 (moment formula over set partitions with ordered products), Theorem 1.1. They construct the
  state for a von Neumann algebra with a weight, show that it is compatible with the modular automorphism group, and point out that it gives
  field theories that are not generalised free fields. **The construction is theirs (and older: they refer to Parthasarathy 1992 and Junge–Parcet);** what is added here is the
  algebraic proof over an ordered ring, the thermal identity without analysis, and the use for O_q(SU(2)).
- A. Klein and L. Landau, *Stochastic processes associated with KMS states*, J. Funct. Anal. 42 (1981): reflection positivity on a circle and KMS states. Known from
  its title and citations only; the text was not available.
- M. Schürmann, *White noise on bialgebras*, LNM 1544 (1993): general theory of such states. Not read.
- Osterwalder–Schrader 1973, 1975; Glimm–Jaffe 1981: as on the page before.

## Checks

`thermal_field` uses only `propext`, `Classical.choice`, `Quot.sound`. The full library was not built. No measured value is used.

## Independent check

Pending.

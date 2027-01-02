Introduce a compact notation to express the knot content of composite particles. A dictionary assigning elementary particles to knots has precedent in Avrin's model \cite{avrin-2012}, which reduces fermions and bosons, leptons and hadrons, to two knots on a torus, the unknot and the trefoil. The notation below takes only the idea of such a dictionary from that work; the knot assignments and the Hecke-algebra content are this paper's.

**Compact notation.**

See [Table 1](#tbl:knot-formula-table-table1-data).

**Derived shorthand for quarks.** 
The up and down quarks are not independent generators. Each is an unknot strand of the Borromean braid $\mathcal{B}_3$ ([up quark](#meqou-standard-model:def:up-quark)), distinguished by crossing orientation, and each has a lepton partner in the [knot–particle dictionary](#meqou-standard-model:rem:knot-particle-dictionary):

$$
  \mathfrak{u} \leftarrow  T_{2,3}, \qquad
  \mathfrak{d} \leftarrow  T_{2,3}^{\sigma}.
$$

Here $T_{2,3}^{\sigma}$ is the mirror trefoil $T_{2,-3}$; the mirror marks the down-type member of the doublet, not an antiparticle. The arrow names the lepton partner, not the quark's knot type. The heavier quarks follow a similar pattern:
$\mathfrak{s} \leftarrow T_{2,5}^{\sigma}$, $\mathfrak{c} \leftarrow T_{2,5}$,
$\mathfrak{b} \leftarrow T_{2,7}^{\sigma}$, and the $\mathrm{Hopf}^2$ colour carrier $\leftarrow T_{3,4}$.

**Nucleon shorthand.** 
The :refterm[proton]{#meqou-standard-model:categorical-proton} and :refterm[neutron]{#meqou-standard-model:categorical-neutron} are triples of quark strands joined by the Borromean word $(\sigma_0\sigma_1^{-1})^3$ ([Borromean baryon](#meqou-standard-model:def:borromean-baryon)):

$$
  \mathfrak{p} =  [\mathfrak{u}, \mathfrak{u}, \mathfrak{d}]_p,
  \qquad
  \mathfrak{n} =  [\mathfrak{u}, \mathfrak{d}, \mathfrak{d}]_p.
$$

**Nuclear composites.**
Nuclear composites are iterated Hopf linkings of nucleons. For a :refterm[nucleus]{#meqou-standard-model:stable-nucleus} with $Z$ protons and $N$ neutrons:

$$
  {}^A_Z\!\mathcal{K}
  = 
  \underbrace{\mathfrak{p} \oplus \cdots \oplus \mathfrak{p}}_{Z}
   \oplus 
  \underbrace{\mathfrak{n} \oplus \cdots \oplus \mathfrak{n}}_{N}
$$

where $A = Z + N$. A neutral atom appends $Z$ electrons:

$$
  {}^A_Z\!\mathcal{K}^0
  = 
  {}^A_Z\!\mathcal{K}
   \oplus 
  Z \cdot e^-.
$$

**Table 1: Topological knot formulas.**

This table lists each particle's knot content in the compact notation. The content is built from $T_{m,n}$ generators via the three knot-particle generation operations. All entries satisfy the embeddability closure and descend to the base manifold.

*Fundamental fermions* (knots, 1 component).

See [Table 2](#tbl:knot-formula-table-table2-data).

*Fundamental bosons* (links, 2 components).
The :refterm[fermion--boson decomposition]{#meqou-foundations:fermion-boson-decomposition} assigns bosons to the even-$n$ members of the $T(2,n)$ family:

See [Table 3](#tbl:knot-formula-table-table3-data).

The Higgs *field* (mass mechanism) is the figure-eight knot $4_1$ ($\mathrm{Vol} = 2.0299$, amphichiral: $H = H^{\sigma}$). The Higgs *boson* excitation ($\approx 125$ GeV) has the torus link $T(2,8)$ as its mass word. This link is the unique genus-$3$ link spanning all three colour-tube sheets $(c_r, c_g, c_b)$ on :refterm[Bring's surface]{#meqou-foundations:brings-surface}.

*Hadrons.*

See [Table 4](#tbl:knot-formula-table-table4-data).

*Light nuclei and atoms.*

See [Table 5](#tbl:knot-formula-table-table5-data).

For heavier nuclei, the formula $Z\mathfrak{p} \oplus N\mathfrak{n} \oplus Z e^-$ remains valid. The Skein polynomial $Q(q)$ of the multi-body link grows combinatorially in $A$. The binding energy at each Hopf junction is computable from the pair Skein mass formula, but requires tracking $\binom{A}{2}$ crossing pairs.

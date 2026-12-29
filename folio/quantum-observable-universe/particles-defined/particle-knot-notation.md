This block fixes the symbols used for particles in the rest of the volume. In short, each particle is a closed braid, its antiparticle has every crossing reversed, and [Table 1](#tbl:knot-notation-convention-table1-data) lists the assignments. The details follow and can be skipped on a first reading.

Particles in this framework are identified with braid closures, written in the knot and link notation of [Volume I](#sec:knot-notation-convention). Write $\mathfrak{K}_x^{\pm}$, where $x$ designates the particle and $\pm$ designates chirality under **mirror reflection** (braid inversion / crossing reversal, $T_{m,n}^{\sigma} = T_{m,-n}$). What that mirror means physically depends on the sector.

**Leptons.** In the charged-lepton sector, the primary working ladder consists of the two-component torus-link closures $T(2,2k)$ of odd three-braids in $B_3$, with linking number $k$ equal to the generation: $\mathfrak{K}_e^- = 2^2_1 = T(2,2)$ ($\sigma_0\sigma_1\sigma_0$), $\mathfrak{K}_\mu^- = 4^2_1 = T(2,4)$ ($\sigma_0^4\sigma_1^{-1}$), and $\mathfrak{K}_\tau^- = 6^2_1 = T(2,6)$ ($\sigma_0^6\sigma_1^{-1}$). The single-component two-strand torus knots $T_{2,3}, T_{2,5}, T_{2,7}$ ($\sigma_0^{2m+1} \in B_2$) serve as a two-strand comparison model. In both ladders, mirror reflection sends a lepton to the word of its antilepton: the mirror is the parity part of the antiparticle map, which also dualises the strand weights.

**Quarks.** Quarks are not torus knots: each quark is an unknot strand of $\mathcal{B}_3$ carrying one positive crossing letter $\sigma_i$, and its generation is that of the charged lepton it descends from ([Table 4](#tbl:knot-particle-dictionary-table4-data): $\mathfrak{u}, \mathfrak{d} \leftarrow T(2,2)$; $\mathfrak{c}, \mathfrak{s} \leftarrow T(2,4)$; $\mathfrak{t}, \mathfrak{b} \leftarrow T(2,6)$). The up-type and down-type quark of a generation differ by the [flavour weight](#def:nuclear-isospin) of their strand, $+\tfrac12$ or $-\tfrac12$, not by crossing orientation. As for leptons, reversing every crossing is the antiparticle map, and it also dualises the weight. Reading up and down as mirror images would make the down quark the anti-up, identifying charge $-1/3$ with charge $-2/3$.

See [Table 1](#tbl:knot-notation-convention-table1-data).

For amphichiral knots like $\mathfrak{K}_H = 4_1$, the sign is trivial since $K \cong K^{\sigma}$; these are the entries whose mirror column reads *(self)*. The muon carrier $\mathfrak{K}_\mu = T(2,4)$ (and its two-strand backup $T_{2,5}$) is **not** among them: oriented positive and negative torus links/knots are chiral mirrors ($T(2,4) \neq T(2,-4)$ and $T_{2,5} \neq T_{2,-5}$), so $\mu^-$ and $\mu^+$ carry mirror-distinct closures just as $e^-$ and $e^+$ do, and likewise for $\tau^-$ ($T(2,6) \neq T(2,-6)$) under oriented three-strand mirror inversion of $\sigma_0^6\sigma_1^{-1}$. The antileptons $\mu^+$, $\tau^+$, $e^+$ carry the mirror closures of their leptons, with dual weights.

While the unknot $\mathfrak{K}_\nu$ is amphichiral unoriented, the left-handed :refterm[neutrino]{#neutrino-knot} $\nu_L$ and right-handed antineutrino $\nu_R^{\sigma}$, drawn as mirror pictures of each other, are distinguished by framing rather than knot type.

A :refterm[hadron]{#hadron} is written $[\mathfrak{K}_1, \mathfrak{K}_2, \mathfrak{K}_3]_p \oplus \mathcal{L}_H$, where the subscript designates colour-tube coupling and $\oplus$ denotes linking. The :refterm[proton]{#categorical-proton} is:
$$
  \mathfrak{p} = [\mathfrak{K}_u, \mathfrak{K}_u, \mathfrak{K}_d]_p
  \oplus \mathcal{L}_H.
$$

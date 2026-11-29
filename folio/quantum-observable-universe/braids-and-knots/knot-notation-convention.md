Particles in this framework are identified with braid closures. Write $\mathfrak{K}_x^{\pm}$, where $x$ designates the particle and $\pm$ designates chirality under **mirror reflection** (braid inversion / crossing reversal, $T_{m,n}^{\sigma} = T_{m,-n}$). What that mirror means physically depends on the sector. In the charged-lepton sector, the primary working ladder consists of the least-crossing non-split prime two-component closures of odd three-braids in $B_3$: $\mathfrak{K}_e^- = 2^2_1 = T(2,2)$ ($\sigma_0\sigma_1\sigma_0$), $\mathfrak{K}_\mu^- = 4^2_1 = T(2,4)$ ($\sigma_0^4\sigma_1^{-1}$), and $\mathfrak{K}_\tau^- = 5^2_1$ (the Whitehead link $L5a1$, closure of $\sigma_0^2\sigma_1^{-1}\sigma_0\sigma_1^{-1}$), while the single-component two-strand torus knots $T_{2,3}, T_{2,5}, T_{2,7}$ ($\sigma_0^{2m+1} \in B_2$) are retained as a two-strand comparison model; in both ladders, mirror reflection exchanges a lepton with its antiparticle (charge conjugation). Quarks are not torus knots: each quark is an unknot strand of $\mathcal{B}_3$ carrying one crossing letter, and $T_{2,n}$ names its two-strand **generation-partner winding label**. In the quark sector the mirror exchanges a quark with its **weak-isospin partner**, not with its antiquark: $\mathfrak{u} \leftarrow T_{2,3}$ and $\mathfrak{d} \leftarrow T_{2,3}^{\sigma}$ are the up and down quarks of one doublet, and likewise $(\mathfrak{c}, \mathfrak{s})$ at $n = 5$, where the arrow reads "has winding partner". Concretely the mirror flips the quark strand's crossing orientation, and the weak isospin is that sign: $T_3 = \tfrac{1}{2}\mathrm{sgn}\,\kappa$ with $\kappa(\mathfrak{u},\mathfrak{c},\mathfrak{t}) = +(3,5,7)$ and $\kappa(\mathfrak{d},\mathfrak{s},\mathfrak{b}) = -(3,5,7)$. The magnitude $|\kappa|$ is the two-strand generation winding count; the sign is the quark's own crossing orientation. Reading the quark rows as charge conjugation instead would assert $\mathfrak{d} = \bar{\mathfrak{u}}$, identifying charge $-1/3$ with charge $-2/3$.

See [Table 1](#tbl:knot-notation-convention-table1-data).

For amphichiral knots like $\mathfrak{K}_H = 4_1$, the sign is trivial since $K \cong K^{\sigma}$; these are the entries whose antiparticle column reads *(self)*. The muon carrier $\mathfrak{K}_\mu = T(2,4)$ (and its two-strand backup $T_{2,5}$) is **not** among them: oriented positive and negative torus links/knots are chiral mirrors ($T(2,4) \neq T(2,-4)$ and $T_{2,5} \neq T_{2,-5}$), so $\mu^-$ and $\mu^+$ carry mirror-distinct closures just as $e^-$ and $e^+$ do, while $\tau^-$ and $\tau^+$ are distinguished by oriented three-strand mirror inversion of $\sigma_0^2\sigma_1^{-1}\sigma_0\sigma_1^{-1}$. 

While the unknot $\mathfrak{K}_\nu$ is amphichiral unoriented, the left-handed :refterm[neutrino]{#neutrino-knot} $\nu_L$ and right-handed antineutrino $\nu_R^{\sigma}$ are distinguished by framing rather than knot type.

Torus knots are denoted $T_{m,n}$, with mirror image $T_{m,n}^{\sigma} = T_{m,-n}$.

See [Table 2](#tbl:knot-notation-convention-table2-data).

The connected sum is $\mathfrak{K}_1 \mathbin{\#} \mathfrak{K}_2$. A :refterm[hadron]{#hadron} is written $[\mathfrak{K}_1, \mathfrak{K}_2, \mathfrak{K}_3]_p \oplus \mathcal{L}_H$, where the subscript designates colour-tube coupling and $\oplus$ denotes linking. The :refterm[proton]{#categorical-proton} is:
$$
  \mathfrak{p} = [\mathfrak{K}_u, \mathfrak{K}_u, \mathfrak{K}_d]_p
  \oplus \mathcal{L}_H.
$$

The symbol $\sigma_i$ denotes both the braid generator and its image in $H_n(R, q)$, which satisfies $\sigma_i^{2} = (q - q^{-1})\sigma_i + 1$. The Jones polynomial is always denoted $J_K(q)$. Topological masses are evaluated via $\mathfrak{m}(K) = \mathrm{Vol}(K) / \hbar_q^{2}$, where $\hbar_q = 1 - q^{-1}$.

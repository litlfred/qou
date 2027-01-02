Let $\beta$ be a braid word on $n \ge 2$ strands that is **pure**: each crossing $\sigma_i^{\pm 1}$ exchanges the strands in positions $i$ and $i + 1$, and $\beta$ is pure when, after all its crossings, every strand is back in the position where it started. A **:defterm[hadron]{#hadron}** is such a word $\beta$ together with its closure

$$
  \mathfrak{H}_p = [K_1, \ldots, K_n]_p \oplus \mathcal{L} = \widehat{\beta},
$$

where the closure is required to be **non-split**: no $2$-sphere in $S^3 \setminus \mathfrak{H}_p$ separates its components into two nonempty groups. The subscript $p$ specifies the localization point, and $\mathcal{L}$ records how the constituents are linked; the operator $\oplus$ denotes linking.

Because $\beta$ is pure, each strand closes onto itself, so $\widehat{\beta}$ has exactly $n$ components, one for each strand. Each component, taken alone, is the closure of a braid on one strand, which is an unknot. The constituents $K_1, \ldots, K_n$ are therefore $n$ unknots, and all of the structure of a hadron lies in their linking $\mathcal{L}$, which is recorded by $\beta$.

Non-splitness is the confinement condition: no constituent, and no group of constituents, can be pulled free of the rest. A hadron is **:defterm[crossing-stable]{#crossing-stable-hadron}** if, in addition, its :refterm[crossing energy]{#crossing-energy} is negative, $\mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}_p) < 0$.

**Examples.** The mass word $\sigma_0^{\pm 2}$ of a charged [meson](#def:categorical-meson) is pure, since its two crossings exchange the two strands twice, and it closes to the Hopf link, which is non-split, so this closure is a hadron. The Borromean word $(\sigma_0\sigma_1^{-1})^3$ of the [proton](#def:categorical-proton) and the [neutron](#def:categorical-neutron) is pure: $\sigma_0\sigma_1^{-1}$ moves the three strands cyclically, and three such moves return each strand to its place. It closes to the Borromean rings, which are non-split although no two of their components are linked, so the nucleons are hadrons. They are not crossing-stable: the word has three positive and three negative crossings, so $\mathfrak{E}_{\mathrm{cross}} = 3(q - q^{-1}) > 0$ for $q > 1$.

**Leptons are not hadrons.** The word $\sigma_0\sigma_1\sigma_0 \in B_3$ of the [electron](#def:electron-knot), the generation-$1$ lepton, is not pure: it exchanges the strands in positions $0$ and $2$ and fixes the middle one. Its closure, the Hopf link, is non-split, so the electron is excluded by the purity of its word, not by confinement.

Let $K_1, \ldots, K_n$, $n \ge 2$, be knot types, the constituents. A **:defterm[hadron]{#hadron}** with these constituents is a link

$$
  \mathfrak{H}_p = [K_1, \ldots, K_n]_p \oplus \mathcal{L}
$$

with $n$ components, the $i$-th of type $K_i$, that is **non-split**: no $2$-sphere in $S^3 \setminus \mathfrak{H}_p$ separates its components into two nonempty groups. The subscript $p$ specifies the localization point, and $\mathcal{L}$ records how the constituents are linked; the operator $\oplus$ denotes linking.

Non-splitness is the confinement condition: no constituent, and no group of constituents, can be pulled free of the rest. A hadron is **:defterm[crossing-stable]{#crossing-stable-hadron}** if, in addition, its :refterm[crossing energy]{#crossing-energy} is negative, $\mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}_p) < 0$.

**Examples.** The mass word $\sigma_0^{\pm 2}$ of a charged [meson](#def:categorical-meson) closes to the Hopf link, which is non-split, so this closure is a hadron. The Borromean word $(\sigma_0\sigma_1^{-1})^3$ of the [proton](#def:categorical-proton) and the [neutron](#def:categorical-neutron) closes to the Borromean rings, which are non-split although no two of their components are linked, so the nucleons are hadrons. They are not crossing-stable: the word has three positive and three negative crossings, so $\mathfrak{E}_{\mathrm{cross}} = 3(q - q^{-1}) > 0$ for $q > 1$.

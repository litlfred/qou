Noble gases have closed sub-Hopf links. Metals have an incomplete outermost sub-Hopf link with low :refterm[crossing energy]{#meqou-standard-model:crossing-energy}. This allows neighbouring atoms to share sites.

**Metallic bonding.**
In a metallic lattice, adjacent residual sub-links $R_a$ and $R_b$ merge their open linking sites. Outermost electrons Hopf-link to the neighbour offering the lowest crossing energy. This models :refterm[electron]{#meqou-standard-model:electron-knot} delocalisation:

$$
  R_a \oplus R_b
   \leadsto 
  \text{shared sub-link } R_{ab}
  = 
  R_a \cup R_b \text{ with merged linking sites.}
$$

Delocalised electrons form a lattice-spanning sub-Hopf chain. This acts as a conduction band. Electrons slide along this chain via Reidemeister II moves. These crossing exchanges conserve the total linking number.

**Strategy.**
Macroscopic properties translate into structural conditions on sub-Hopf links. Macroscopic conductivity corresponds to Reidemeister II mobility. Shared bonding becomes merged linking sites. Energetic inequalities derive from crossing energies, parametrized by the residual index $\lambda(R)$.

**Classification.**
The residual sub-link size $|R|$ and :refterm[shell capacity]{#meqou-standard-model:electron-shell-braid-capacity} $2n_{k+1}^2$ govern metallic behaviour.

| $\lvert R\rvert$ vs. capacity | Character | Examples |
|--------------------:|-----------|----------|
| $\lvert R\rvert = 1$ | Strong metal (alkalis) | Li, Na, K |
| $\lvert R\rvert = 2$ | Strong metal (alkaline earths) | Mg, Ca, Sr |
| $\lvert R\rvert \approx \tfrac{1}{2} \cdot 2n^2$ | Transition metal | Fe, Cu, Ni |
| $\lvert R\rvert = 2n^2 - 1$ | Weak nonmetal (halogens) | F, Cl, Br |
| $\lvert R\rvert = 2n^2$ | Noble gas (no residual) | He, Ne, Ar |

Alkali metals ($|R| = 1$) contain one loose electron. The minimal crossing energy to detach this electron matches their low ionization energy and high reactivity.

Transition metals have partially filled $d$-sub-links. These have $\ell = 2$, Seifert genus $2$, and $10$ linking sites. For $|R_d|$ between $1$ and $9$, multiple open sites exist at similar crossing energies. This yields:
- Variable oxidation states: Electrons detach or share at similar energy costs.
- Catalytic activity: Open $d$-sites temporarily Hopf-link to :refterm[aether]{#meqou-annexes:aether} electrons.
- Magnetic behaviour: Unpaired electrons carry uncompensated writhe ($+3$ each), producing a net magnetic moment.

**Conductivity.**
Electrical conductivity requires electron mobility along the lattice-spanning chain. An external field biases Reidemeister II moves. This produces a net drift of electrons.

Resistance arises from pinning sites. These local energy barriers impede crossing exchanges. The barriers derive from:
- Lattice defects that disrupt chain topology.
- Thermal fluctuations that induce transient Reidemeister I moves.
- Phonons that modulate crossing energies via periodic compressions.

Low temperatures minimize crossing disruptions and lower resistance.

**Residual linking number.**
Noble gases have $R = \varnothing$; with an empty residual sub-link, they have no open linking sites for delocalisation. The residual linking number $\lambda(R)$ parametrizes the chemical spectrum:

$$
  \lambda(R) = 0 \Longleftrightarrow \text{noble gas},
  \qquad
  \lambda(R) > 0 \Longleftrightarrow \text{non-inert}.
$$

Metallic character is strongest when $\lambda(R)$ is small relative to shell capacity. It weakens as $\lambda(R)$ approaches the closure threshold $2n^2$.

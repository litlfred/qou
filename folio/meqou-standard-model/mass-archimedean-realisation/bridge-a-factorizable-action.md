Let $(\mathbf{C}, A, \tau)$ be a two-strand chiral [quantum observable universe](#meqou-foundations:def:quantum-observable-universe)
with fundamental object $V$ of rank two and braiding $\beta$. We work in the transcribed category $\mathcal{D}_R$. The *$n$-body sector of the action* is the object $V^{\otimes n}$. The half-twist
$\sigma_i$ of the points $i$ and $i+1$ acts on it by the braiding of the factors $i$ and $i+1$,
$$
  \rho(\sigma_i) \;=\; \mathrm{id}_{V^{\otimes (i-1)}} \otimes \beta_{V,V} \otimes \mathrm{id}_{V^{\otimes (n-i-1)}} .
$$

By the braid relations, which hold in every braided category, and Artin's presentation of the braid group \cite{artin1925},
$\rho$ is a representation of $B_n = \pi_1(\mathrm{Conf}_n(\mathbb{C})/S_n)$. So the sector is a local system on the configuration space of
$n$ unordered points. It is factorizable by construction: when the points $i$ and $i+1$ meet far from the others, it is the
two-body system of this pair, tensored with the identity on the other strands. What the crossings satisfy is the
[proposition on the Hecke relations of this sector](#prop:action-sector-hecke-relations).

**This is a choice.** The action is an endomorphism of one object of $\mathbf{C}$. It does not name $V$, and it has no $n$-body
sector of its own. The object on which it acts cannot replace $V$: there are two-strand chiral universes in which the crossing of
that object with itself is an involution, while the crossing of $V$ is not. Nor can the sector be built from one-body
insertions. Those commute with each other, and then neighbouring half-twists would be equal.

For the Knizhnik–Zamolodchikov connection, whose form is a sum of pair terms $\Omega_{ij}\,d\log(z_i - z_j)$, the monodromy is a system of
this kind \cite{kohno1987, drinfeld1990}. For three strands the model uses [that connection](#def:aether-connection-three-strands), pulled
back along the roots of the colour cubic.

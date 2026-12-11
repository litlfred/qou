*Let $k$ be a field of characteristic zero, $A$ a $k$-algebra and $M_{ij} = M_{ji} \in A$ for $i \ne j$ in $\{0, \dots, n-1\}$. The connection form $\omega = \sum_{i<j} M_{ij}\, d\log(z_i - z_j)$ on the configuration space of $n$ distinct points satisfies $\omega \wedge \omega = 0$ if and only if*

$$
  [M_{ij}, M_{kl}] = 0 \ \ (\{i,j\} \cap \{k,l\} = \varnothing), \qquad [M_{ij}, M_{ik} + M_{jk}] = 0 \ \ (i, j, k \text{ distinct}).
$$

*If $L$ is a Lie algebra, $\Omega \in L \otimes L$ is invariant, and $M_{ij} = \Omega_{ij}$ is $\Omega$ placed in slots $i$ and $j$ of commuting representations, these relations hold, for every $n$.*

**Proof.** The relations follow from invariance: $\Omega_{ik} + \Omega_{jk}$ is $\Omega$ evaluated on the coproduct in slots $i, j$, which commutes with $\Omega_{ij}$. For flatness, the curvature collapses onto sums over triples of indices, and on each triple it vanishes by the relations and the Arnold relation among the forms $d\log(z_i - z_j)$. The converse reads the relations off the residues of the curvature. $\square$

This is the differential side of the Drinfeld–Kohno correspondence: the Lie algebra elements $M_{ij}$ are the residues of a first-order system of differential equations, the [KZ connection](#def:kz-connection-sl2). Its monodromy turns them into braid generators. That step is proved here for two strands only ([Hecke monodromy](#conj:hecke-monodromy-step-two)).

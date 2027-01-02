**Braiding non-symmetry.** For $N \geq 3$ the generating object $\mathbf{V}_1$ of $\mathbf{C}_{\mathrm{any}}(N)$ satisfies

$$
  c_{\mathbf{V}_1, \mathbf{V}_1} \circ c_{\mathbf{V}_1, \mathbf{V}_1}
    \neq  \mathrm{id}_{\mathbf{V}_1 \otimes \mathbf{V}_1}
$$

by [item 5 of modularity](#prop:observable-mtc-modular). The same holds for every $\mathbf{V}_i$ with $0 < i < N - 2$: on the summand $\mathbf{V}_j$ of $\mathbf{V}_i \otimes \mathbf{V}_i$ the square of the braiding is the twist of $\mathbf{V}_j$ divided by the square of the twist of $\mathbf{V}_i$, and the summands $\mathbf{V}_0$ and $\mathbf{V}_2$ have the different twists $1$ and $q^4$. The last object $\mathbf{V}_{N-2}$ is special. Its square $\mathbf{V}_{N-2} \otimes \mathbf{V}_{N-2}$ is $\emptystrand$, and the square of its braiding is the sign $(-1)^N$. So for even $N$ it is a non-trivial simple object whose braiding does square to the identity. At $N = 4$ this is the fermion of the Ising category \cite{kitaev2006}.

This non-symmetry is the defining feature of a modular (non-symmetric) tensor category and the prerequisite for anyonic statistics.

**Relation to the commutative limit.** Passing to the :refterm[classical limit]{#meqou-foundations:classical-limit-functor} $q \to 1$ corresponds to sending the root-of-unity level $N \to \infty$: the truncation cutoff recedes to infinity and the braiding degenerates to the symmetric swap. The two specialisations therefore separate:

| Specialisation | $q$ | Braiding | Anyons |
|---|---|---|---|
| Commutative limit | $q = 1$ | strictly symmetric | no |
| Root-of-unity $\mathrm{MTC}$ | $q = e^{i\pi/N}$ ($N \geq 3$) | non-symmetric | yes |

On the genus-$2$ [hyperelliptic quintic](#def:hyperelliptic-quintic) $\mathcal{X}_5$, the fifth-roots-of-unity branch locus separates the two regimes: at $q = 1$ the points $\zeta_5^{k}$ mark classical phase defects on a single $\mathrm{U}(1)$ tube, whereas at $q = e^{i\pi/5}$, where $q^2 = \zeta_5$, they label the anyonic fusion channels of $\mathbf{C}_{\mathrm{any}}(5)$.

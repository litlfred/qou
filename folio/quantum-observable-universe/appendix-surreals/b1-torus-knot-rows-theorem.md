Every torus-knot row of [GS-depth $\leftrightarrow$ Goncharov period-depth correspondence](#conj:gb-depth-period-correspondence) holds, and needs no part of Goncharov's or Beilinson's conjectures.

Among the Bring-natural torus-knot generators of [Bring-embeddable knots: genus-bounded table and per-knot witness targets for the depth correspondence](#rem:bring-embeddable-knots), seven entries naming six distinct knots since $T(2, 5) \cong T(5, 2)$:

$$
  \{T(2, 3),\; T(2, 5),\; T(2, 7),\; T(2, 9),\; T(3, 4),\; T(3, 5),\; T(5, 2)\}
$$

none are hyperbolic (torus-knot complements are Seifert-fibred). Thus, the depth-2 row's volume claim is by definition zero for each: $\mathrm{Vol}(T(p, q)) = 0$ in $\mathcal{P}_2 / \mathcal{P}_1$. This depth-2 row of the depth correspondence holds trivially.

The remaining content is the Chern–Simons invariant, which has depth 2 like the volume: for a hyperbolic knot the complexified volume $\mathrm{CS}(K) + i\,\mathrm{Vol}(K)$ is a single value of the Rogers dilogarithm on the extended Bloch group \cite{neumann2004}, and here it is elementary. A torus knot has no hyperbolic structure to single out one representation, so the invariant takes one value on each of the $(p-1)(q-1)/2$ components of irreducible $\mathrm{SL}(2, \mathbb{C})$-characters. Such a component meets the abelian characters at two points, indexed by integers $0 < k < pq$ divisible by neither $p$ nor $q$, and its value is \cite{dubois-kashaev2007}

$$
  \mathrm{CS}_k(T(p, q)) = -\frac{k^2}{p q} \cdot \pi^2 \pmod{\pi^2 \mathbb{Z}},
$$

which is the same for both choices of $k$. These are rational multiples of $\pi^2$, hence decomposable depth-2 periods: $\pi^2 = -(i\pi)^2$ is a product of two depth-1 periods. The value at $k = 1$ is $-\pi^2/(pq)$, so every torus knot has a non-zero value. If $p$ or $q$ is squarefree, as for the six knots above, all its values are non-zero; on $T(4, 9)$ the value at $k = 6$ vanishes.

For each torus-knot row $K = T(p, q)$ in the depth correspondence:
1. **Volume**: $\mathrm{Vol}(K) = 0 \in \mathcal{P}_2 / \mathcal{P}_1$ by definition in the period filtration.
2. **Chern–Simons**: $\mathrm{CS}_k(T(p, q)) \in \pi^2 \cdot \mathbb{Q} \subset \mathcal{P}_2$ for every $k$, decomposable.
3. **Volume Conjecture for torus knots**: Discharged by Kashaev–Tirkkonen \cite{kashaev-tirkkonen2014}. The Kashaev invariant $J_{T(p,q)}^{(N)}(e^{2\pi i/N})$ grows only like $N^{3/2}$, so its exponential growth rate is $0 = \mathrm{Vol}(K)$. The oscillating terms of its expansion carry the phases $e^{-i\pi N k^2/(2pq)}$, which are the Chern–Simons values above \cite{dubois-kashaev2007}.

Combining these: the depth correspondence holds at every torus-knot row and is degenerate there. No dilogarithm value and no trilogarithm value arises here.

The figure-8 row of the depth correspondence realises a non-trivial depth-2 period $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$. Torus-knot rows realise zero (volume) or a rational multiple of $\pi^2$ (Chern–Simons), both at depth 2. For the correspondence's predictive content, the figure-8 row provides the cleaner test; torus-knot rows confirm the framework on degenerate cases.

See [Table](#tbl:b1-torus-knot-rows-theorem-table-data) for per-knot CS values. Note $T(2, 5) \cong T(5, 2)$.

Two classes of rows of the depth correspondence rest only on cited theorems and explicit inputs: the six distinct torus knots above (volume zero, Chern–Simons a rational multiple of $\pi^2$), and figure-8 (depth-2 non-trivial), given the depth-2 identification assumed in [the figure-8 row](#rem:b1-figure-8-row-depth-reading). Together these are 7 specific rows of the depth correspondence. Remaining rows of the Bring-embeddable atlas (other hyperbolic knots) are conditional on the Volume Conjecture asymptotic, and their Chern–Simons part is open.

At every torus knot the volume and the Chern–Simons values lie in the step of the period filtration that the [GS-depth $\leftrightarrow$ Goncharov period-depth correspondence](#conj:gb-depth-period-correspondence) predicts, and this needs no part of Goncharov's or Beilinson's conjectures. Here $\mathcal{P}_\bullet$ is the complex version of the filtration, so that $i\pi = \log(-1)$ belongs to it.

Among the Bring-natural torus-knot generators of [Bring-embeddable knots: genus-bounded table and per-knot witness targets for the depth correspondence](#rem:bring-embeddable-knots), seven entries naming six distinct knots since $T(2, 5) \cong T(5, 2)$:

$$
  \{T(2, 3),\; T(2, 5),\; T(2, 7),\; T(2, 9),\; T(3, 4),\; T(3, 5),\; T(5, 2)\}
$$

none are hyperbolic, because [torus links are not hyperbolic](#prop:torus-links-not-hyperbolic). Thus, the volume is zero for each: $\mathrm{Vol}(T(p, q)) = 0$ in $\mathcal{P}_2 / \mathcal{P}_1$. This depth-2 row of the depth correspondence holds trivially.

The remaining content is the Chern–Simons invariant, which has depth 2 like the volume: for a hyperbolic knot the number $i(\mathrm{Vol}(K) + i\,\mathrm{CS}(K))$ is a single value of the Rogers dilogarithm on the extended Bloch group \cite{neumann2004}, [proved when the complement has a geometric ideal triangulation](#thm:complex-volume-rogers), and here it is elementary. A torus knot has no hyperbolic structure to single out one representation, so the invariant is evaluated on each of the $(p-1)(q-1)/2$ components of irreducible $\mathrm{SL}(2, \mathbb{C})$-characters, at the characters whose meridian has trace $\pm 2$. Such a component meets the abelian characters at two points, indexed by integers $0 < k < pq$ divisible by neither $p$ nor $q$. Up to the sign, which depends on orientation conventions, its value is \cite{dubois-kashaev2007}

$$
  \mathrm{CS}_k(T(p, q)) = -\frac{k^2}{p q} \cdot \pi^2 \pmod{\pi^2 \mathbb{Z}}.
$$

The sign here is the one of the phases in the expansion of the Kashaev invariant below. The value is the same for both choices of $k$ and for both signs of the trace. These are rational multiples of $\pi^2$, hence decomposable depth-2 periods: $\pi^2 = -(i\pi)^2$ is a product of two depth-1 periods. The value at $k = 1$ is $-\pi^2/(pq)$, so every torus knot has a non-zero value. If $p$ or $q$ is squarefree, as for the six knots above, all its values are non-zero; on $T(4, 9)$ the value at $k = 6$ vanishes.

For each torus-knot row $K = T(p, q)$ in the depth correspondence:
1. **Volume**: $\mathrm{Vol}(K) = 0 \in \mathcal{P}_2 / \mathcal{P}_1$, since $0$ lies in every step.
2. **Chern–Simons**: $\mathrm{CS}_k(T(p, q)) \in \pi^2 \cdot \mathbb{Q} \subset \mathcal{P}_2$ for every $k$, decomposable.
3. **Volume Conjecture for torus knots**: This is [proved](#thm:torus-knot-kashaev-invariants); it is the theorem of Kashaev and Tirkkonen \cite{kashaev-tirkkonen2014}. The Kashaev invariant $J_{T(p,q)}^{(N)}(e^{2\pi i/N})$ grows at most like $N^{3/2}$, so its exponential growth rate is $0 = \mathrm{Vol}(K)$. The oscillating terms of its expansion carry, up to the sign $(-1)^k$, the phases $e^{-i\pi N k^2/(2pq)} = e^{iN c_k/(2\pi)}$ with $c_k = -k^2\pi^2/(pq)$, and $c_k$ represents the value $\mathrm{CS}_k$ above.

Combining these: the periods of a torus-knot row lie in the predicted step, and the row is degenerate. No dilogarithm value and no trilogarithm value arises here.

The figure-8 row of the depth correspondence realises a non-trivial depth-2 period $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$. Torus-knot rows realise zero (volume) or a rational multiple of $\pi^2$ (Chern–Simons), both in $\mathcal{P}_2$. For the correspondence's predictive content, the figure-8 row provides the cleaner test; torus-knot rows confirm the framework on degenerate cases.

See [Table](#tbl:b1-torus-knot-rows-theorem-table-data) for per-knot CS values. Note $T(2, 5) \cong T(5, 2)$.

Two classes of rows of the depth correspondence rest only on proved theorems, one cited theorem and explicit inputs: the six distinct torus knots above (volume zero, Chern–Simons a rational multiple of $\pi^2$), and figure-8 (depth-2 non-trivial), given the depth-2 identification assumed in [the figure-8 row](#rem:b1-figure-8-row-depth-reading). Together these are 7 specific rows of the depth correspondence. Remaining rows of the Bring-embeddable atlas (other hyperbolic knots) are conditional on the Volume Conjecture asymptotic, and their Chern–Simons part is open.

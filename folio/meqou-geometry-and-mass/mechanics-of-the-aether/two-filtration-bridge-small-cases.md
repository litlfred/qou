The two-filtration bridge conjecture ([Two-filtration bridge map](#meqou-standard-model:conj:two-filtration-bridge-general)) predicts an iterated-integral depth $d_{\mathrm{II}}(\lambda)$ for each partition $\lambda$:

$$
  d_{\mathrm{II}}(\lambda) =
  \begin{cases}
    2 & \lambda \text{ self-conjugate} \\
    3 & \lambda, \lambda' \text{ chiral pair}
  \end{cases}
$$

*For the partitions $\lambda \vdash n$ with $n \leq 4$ the prediction is compared here with the known volumes and Chern–Simons invariants of small knots. The self-conjugate cell $(2, 2)$ agrees with the figure-8 volume. No chiral pair has a depth-3 period to compare with.*

*Scope: this table records a comparison rather than a proof.* No map from cells to
knots is defined, so the knot attached to each cell below is chosen, not
derived. At $n=1,2$ both periods vanish and nothing is witnessed; the trefoil
$\sigma_1^3$ is a 2-strand closure, not an $H_3$ object; and the $(2,1)$ row has
no witness. The proved part of the bridge is item 4 of
[Cell-depth filtration of $Z(H_n(q))$](#meqou-standard-model:prop:cellular-depth-filtration), which is
conditional on two named hypotheses and does not give the depth values.

**Details**

**Self-conjugate $\lambda = (2, 2)$, $n = 4$ (figure-8 row)**

The figure-8 knot $4_1$ is amphichiral, and $\mathrm{CS}(4_1) = 0 \pmod{\pi^2 \mathbb{Z}}$ [by its ideal triangulation](#meqou-annexes:prop:figure-eight-chern-simons-zero). Its volume is non-trivial: $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3) \in \mathcal{P}_2 / \mathcal{P}_1$. Pairing of $e_{(2, 2)}$ with $\mathrm{Li}_2^q(\zeta_6)$ via Markov trace produces $\mathrm{Vol}(4_1) \neq 0$. This agrees with the predicted value $d_{\mathrm{II}}((2, 2)) = 2$.

**Chiral pair $(3) + (1, 1, 1)$, $n = 3$ (trefoil row)**

Trefoil $T(2, 3) = 3_1$ is chiral. Its volume is 0 and $\mathrm{CS}(3_1) = -\pi^2/6$. That value has depth 2, not 3: it is a rational multiple of $\pi^2 = -(i\pi)^2$, a product of two depth-1 periods. The same holds for hyperbolic knots, where the complexified volume $i(\mathrm{Vol}(K) + i\,\mathrm{CS}(K))$ is [a single value of the Rogers dilogarithm on the extended Bloch group](#meqou-annexes:thm:complex-volume-finite-volume). The trefoil therefore gives no evidence for the predicted value $d_{\mathrm{II}} = 3$ on a chiral pair.

**Self-conjugate $\lambda = (2, 1)$, $n = 3$**

Self-conjugate but no hyperbolic 3-strand knot has $(2, 1)$ alone as dominant cell. The predicted value $d_{\mathrm{II}}((2, 1)) = 2$ has no witness.

**Result**

At $n \leq 4$ one row, the figure-8 row, agrees with the prediction by a non-zero period. The chiral rows have no witness, so the bridge conjecture is open already at $n = 2$.

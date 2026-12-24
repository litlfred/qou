*Step 1 (count starting generators).* The cyclotomic Galois orbit
of $\zeta_K$ consists of $\varphi(K) = K - 1$ primitive $K$th roots
of unity. Grouped by complex-conjugate pairs (since $\overline{\zeta_K^j} = \zeta_K^{K-j}$),
the orbit yields $(K - 1)/2$ pairs.

For each pair $\{\zeta_K^j, \zeta_K^{K-j}\}$, the corresponding
$\mathrm{Li}_3$ values give:

- One **real part** $\mathrm{Cl}_3(2\pi j/K) = \mathrm{Re}\,\mathrm{Li}_3(\zeta_K^j)$
  (bar-fixed in $\mathcal{P}_3^+$).
- One **imaginary part** $S_3(2\pi j/K) = \mathrm{Im}\,\mathrm{Li}_3(\zeta_K^j)$
  (bar-twisted in $\mathcal{P}_3^-$, related to its conjugate by sign).

Total: $(K - 1)/2$ real parts $+$ $(K - 1)/2$ imaginary parts =
$K - 1$ candidate generators.

*Step 2 (the imaginary parts are Tate).* For $1 \leq j \leq K - 1$ the Fourier series $\sum_{m \geq 1} \sin(m\theta)/m^3 = \pi^2\theta/6 - \pi\theta^2/4 + \theta^3/12$ on $[0, 2\pi]$, evaluated at $\theta = 2\pi j/K$, gives

$$
  \mathrm{Im}\,\mathrm{Li}_3(\zeta_K^j)
  \;=\;
  \frac{j\,(K - j)(K - 2j)\,\pi^3}{3\,K^3},
$$

which at $j = 1$ is the closed form of
[Trilogarithm imaginary part at $\zeta_n$: closed form $(n - 1)(n - 2)\pi^3 / (3 n^3)$ for every root of unity](#prop:cyclotomic-trilog-imaginary-closed-form).
So **every imaginary part is a rational multiple of $\pi^3$**: it lies in
the one-dimensional Tate line $\pi^3 \mathbb{Q} \subset \mathcal{P}_3$.

Under the Beilinson regulator quotient $\mathcal{P}_3 \to \mathcal{P}_3 / \mathrm{Tate}$,
**all $(K - 1)/2$ imaginary parts collapse to zero**. They contribute
**zero dimensions** to $\mathcal{V}_K$.

*Step 3 (count residual real-part dimensions).* The $(K - 1)/2$ real
parts $\{\mathrm{Cl}_3(2\pi j/K) : 1 \leq j \leq (K - 1)/2\}$ satisfy:

- **Orbit-sum relation** by
  [General orbit-sum identity: $\sum_k \mathrm{Cl}_3(2\pi k/N) = -(N^2-1)/N^2 \cdot \zeta(3)$ at every $N \geq 2$](#prop:cyclotomic-cl3-orbit-sum-general):

  $$
    \sum_{j=1}^{(K - 1)/2} \mathrm{Cl}_3(2\pi j/K)
    \;=\;
    -\frac{K^2 - 1}{2K^2}\,\zeta(3).
  $$

  This is **one** linear relation modulo $\mathcal{V}_K$ — it pulls a
  1-dim component into the $\zeta(3)$-line, which projects to zero
  in $\mathcal{P}_3 / (\mathcal{P}_2 + \mathbb{Q}\zeta(3))$.

Therefore the *remaining* $\mathbb{Q}$-rank of the real parts modulo
$\mathcal{V}_K$ is at most:

$$
  \frac{K - 1}{2} - 1 \;=\; \frac{K - 3}{2}.
$$

*Step 4.* Combining Steps 2 (imaginary parts contribute 0) and 3
(real parts contribute at most $(K - 3)/2$):

$$
  \dim_{\mathbb{Q}} \mathcal{V}_K \;\leq\; \frac{K - 3}{2}.
$$

$\square$

**Lower bound — conditional on Beilinson**

**Claim.** $\dim_{\mathbb{Q}} \mathcal{V}_K \geq (K - 3)/2$, conditional
on Beilinson's conjecture at $\mathbb{Q}(\zeta_K)$.

**Argument.** Borel's theorem:
for prime $K$, $\mathbb{Q}(\zeta_K)$ is totally complex with $r_2 = (K - 1)/2$.
For $n = 3$ (odd):

$$
  \dim_{\mathbb{Q}} K_5^{\mathrm{ind}}(\mathbb{Q}(\zeta_K)) \otimes \mathbb{Q}
  \;=\;
  r_2 \;=\; \frac{K - 1}{2}.
$$

This $\frac{K - 1}{2}$-dim space includes the $\zeta(3)$-line
(rank 1, traces from $K_5(\mathbb{Z}) \otimes \mathbb{Q}$); modding out
gives a Borel-predicted **$(K - 3)/2$**-dim "genuinely-new"
component.

Beilinson's conjecture at $\mathbb{Q}(\zeta_K)$ asserts that the
Beilinson regulator image saturates this Borel rank — i.e., the
$(K - 3)/2$ genuinely-new dimensions are *all realised* in
$\mathcal{V}_K$. Combined with the upper bound:

$$
  \dim_{\mathbb{Q}} \mathcal{V}_K \;=\; \frac{K - 3}{2}
  \quad \text{(conditional on Beilinson).}
$$

**Integer-relation search at $K = 5, 7$**

See [Table 1](#tbl:cyclotomic-depth3-dimension-synthesis-table1-data).

The search finds no integer relation with coefficients up to the bound in the
table, which is what the conjecture predicts. It is evidence and not a proof:
a relation with larger coefficients is not excluded.

**Predictions at higher primes**

See [Table 2](#tbl:cyclotomic-depth3-dimension-synthesis-table2-data).

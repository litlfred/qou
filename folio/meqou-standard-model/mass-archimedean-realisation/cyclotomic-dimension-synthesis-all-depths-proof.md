**Sketch — upper bound**

**Step 1 (count starting generators).** The Galois orbit of $\zeta_K$
yields $(K - 1)/2$ complex-conjugate pairs (for prime $K \geq 3$).
Each pair gives 2 real numbers: $\mathrm{Re}\,\mathrm{Li}_n(\zeta_K^j)$
and $\mathrm{Im}\,\mathrm{Li}_n(\zeta_K^j)$. Total: $K - 1$ candidate
generators per depth.

**Step 2 (eliminate wrong-parity via Jonquière).** By
[General Jonquière Tate-rationality](#meqou-geometry-and-mass:prop:jonquiere-cyclotomic-bernoulli-rationality):

- *$n$ odd:* All $(K - 1)/2$ imaginary parts are Tate-rational
  ($\in \pi^n \mathbb{Q}$) $\to$ collapse to 0 in
  $\mathcal{P}_n / \mathrm{Tate}$. Right-parity = Re, giving
  $(K - 1)/2$ real-part candidates.
- *$n$ even:* All $(K - 1)/2$ real parts are Tate-rational $\to$ collapse
  to 0. Right-parity = Im, giving $(K - 1)/2$ imaginary-part
  candidates.

After this step: $(K - 1)/2$ candidate generators in either case.

**Step 3 (apply orbit-sum relation).** By
[General orbit-sum at every depth](#prop:cyclotomic-orbit-sum-all-depths):

- *$n$ odd:* $\sum_{k} \mathrm{Cl}_n(2\pi k/N) = (N^{1 - n} - 1)\,\zeta(n)$.
  This is **one linear relation** pulling 1 dim into the
  $\zeta(n)$-line.  The genuinely new content is counted modulo that
  line, so this relation eliminates **1 dim**, whether or not $\zeta(n)$ is
  itself a rational multiple of $\pi^n$. (That it is not is expected for every
  odd $n \geq 3$ and is open.)
- *$n$ even:* $\sum_{k} \mathrm{Cl}_n(2\pi k/N) = 0$. Trivial — gives
  no relation. But also no $\zeta(n)$ subtraction is needed:
  $\zeta(2k) \in \pi^{2k} \mathbb{Q}$ is **Tate-rational**, hence
  already in the Tate-line ignored at Step 2.

**Step 4 (count residual).**

- $n$ odd: $(K - 1)/2 - 1 = (K - 3)/2$ genuinely-new dimensions.
- $n$ even: $(K - 1)/2$ genuinely-new dimensions (no subtraction).

$\square$

**Lower bound (open)**

Borel's theorem:
for prime $K$, $\mathbb{Q}(\zeta_K)$ is totally complex with $r_2 =
(K - 1)/2$.

- $n$ odd: $\dim K_{2n - 1}^{\mathrm{ind}}(\mathbb{Q}(\zeta_K)) \otimes \mathbb{Q} = r_1 + r_2 = (K - 1)/2$, since $r_1 = 0$.
  Modding the $\zeta(n)$-line gives $(K - 3)/2$ predicted.
- $n$ even: $\dim K_{2n - 1}^{\mathrm{ind}}(\mathbb{Q}(\zeta_K)) \otimes \mathbb{Q} = r_2 = (K - 1)/2$.
  No $\zeta(n)$ subtraction (it is already Tate). All $(K - 1)/2$
  predicted.

These ranks are the numbers in the conjecture, but they do not prove it.
Borel's theorem is about the vectors of values at all complex places; the
conjecture says that the values at one place, as real numbers, satisfy no
further $\mathbb{Q}$-linear relation. The period conjecture predicts this.

**Depth 2**

The upper bound $\dim_{\mathbb{Q}} \mathcal{V}_{2, K} \leq (K - 1)/2$ is proved in :ref[prop:cyclotomic-dimension-upper-bound]. Bloch–Suslin and Borel give the rank of the regulator lattice, a statement about vectors in $\mathbb{R}^{(K-1)/2}$; they do not give the $\mathbb{Q}$-linear independence of the individual values $\mathrm{Cl}_2(2\pi j/K)$, so equality is open here too.

The bound and the numbers that span, for small primes $K$:

| $K$ | $\dim_{\mathbb{Q}} \mathcal{V}_{2, K} \leq$ | Generators |
|---|---|---|
| 3 | 1 | $\mathrm{Cl}_2(2\pi/3)$ |
| 5 | 2 | $\mathrm{Cl}_2(2\pi/5),\, \mathrm{Cl}_2(4\pi/5)$ |
| 7 | 3 | $\mathrm{Cl}_2(2\pi/7),\, \mathrm{Cl}_2(4\pi/7),\, \mathrm{Cl}_2(6\pi/7)$ |
| 11 | 5 | 5 distinct $\mathrm{Cl}_2$ values |
| 13 | 6 | 6 distinct $\mathrm{Cl}_2$ values |

**Predictions at general $n \geq 3$**

The values predicted by the conjecture:

| Prime $K$ | $n = 3$ (odd, $(K-3)/2$) | $n = 4$ (even, $(K-1)/2$) | $n = 5$ (odd, $(K-3)/2$) |
|---|---|---|---|
| 5 | 1 | 2 | 1 |
| 7 | 2 | 3 | 2 |
| 11 | 4 | 5 | 4 |
| 13 | 5 | 6 | 5 |

**Generalises the depth-3 conjecture**

The [depth-3 dimension synthesis conjecture](#conj:cyclotomic-depth3-dimension-synthesis)
predicts $(K - 3)/2$ at $n = 3$.  This conjecture extends the prediction to:

- All odd $n$: same $(K - 3)/2$ formula.
- All even $n$: $(K - 1)/2$ — one MORE dimension than the odd case.

The parity difference comes from the orbit sum. At even depth $\zeta(2k)$ is a
rational multiple of $\pi^{2k}$ and the orbit sum of the imaginary parts is zero, so nothing is subtracted.
At odd depth the orbit sum of the real parts is a non-zero rational multiple of $\zeta(2k + 1)$, which removes
one dimension.

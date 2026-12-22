Everything follows from one fact about the sequence $[k]_q$: it grows at least geometrically. For $k \ge 1$ the sum defining $[k]_q$ has non-negative terms and its top term is $q^{k-1}$, so $[k]_q \ge q^{k-1}$. Moreover $[k+1]_q = q\,[k]_q + q^{-k} > [k]_q$, so the values $[k]_q^2$, $k \ge 0$, are distinct and increase to infinity.

*(a)* A diagonal operator with real entries is self-adjoint on its maximal domain, and it is non-negative because its entries $[k]_q^2$ are. Its spectrum is the closure of the set of entries, which is the set $\{[k]_q^2 : k \ge 0\}$ itself, because that set has no finite accumulation point. Since $[k]_q = [-k]_q$ and the values for $k \ge 0$ are distinct, the eigenspace of $[k]_q^2$ is spanned by $z^k$ and $z^{-k}$ when $k \ge 1$, and by $z^0$ when $k = 0$. For $\lambda$ off the spectrum the resolvent is diagonal with entries $(\lambda - [k]_q^2)^{-1}$. These tend to $0$ as $|k| \to \infty$, so the resolvent is the norm limit of its finite-rank truncations, and it is compact.

*(c)* Let $v \in H^1_q$. Writing $|\hat v_k| = (1 + [k]_q^2)^{-1/2} \cdot (1 + [k]_q^2)^{1/2} |\hat v_k|$ and applying Cauchy--Schwarz to the sum over $k$ gives

```tex
\[
  \sum_k |\hat v_k|
  \;\le\;
  \Bigl(\sum_k \frac{1}{1 + [k]_q^2}\Bigr)^{1/2}
  \Bigl(\sum_k (1 + [k]_q^2)\,|\hat v_k|^2\Bigr)^{1/2}
  \;=\; C_q\,\lVert v \rVert_{H^1_q}.
\]
```

The first factor is finite: for $k \ge 1$, $(1 + [k]_q^2)^{-1} \le q^{-2(k-1)}$, a convergent geometric series. So the Fourier series $\sum_k \hat v_k z^k$ converges absolutely and uniformly in $s$, its sum is continuous, and $|v(s)| \le \sum_k |\hat v_k| \le C_q \lVert v \rVert_{H^1_q}$ for every $s$. $\square$

**What the Lean covers.** `QOU.FluidDynamics.QFourierModel.q_fourier_model_spectral_sobolev` proves, for real $q > 1$: that $[k]_q^2 \to \infty$, from the bound $q^{k-1} \le [k]_q$ (`qInt_ge_pow`); that $\sum_{k \ge 0} (1 + [k]_q^2)^{-1}$ converges; and the Cauchy--Schwarz inequality of part (c) on every finite set of modes. In the Lean, $[k]_q$ is the ring-first sum $\sum_{j<k} q^j p^{k-1-j}$ over $k \in \mathbb{N}$, with $p$ standing for $q^{-1}$; the theorems hold for every $p \ge 0$, and the case $pq = 1$ is the one used here. Not formalised, and argued only in the prose above: that this sum equals $[k]_q$ for $p = q^{-1}$; the negative modes, which enter through $[k]_q = [-k]_q$; the recursion $[k+1]_q = q[k]_q + q^{-k}$ and the monotonicity it gives; self-adjointness, non-negativity, the spectrum and the multiplicities; compactness of the resolvent of a diagonal operator whose entries tend to infinity; and the passage from finite sums to the full series, with continuity of the sum.

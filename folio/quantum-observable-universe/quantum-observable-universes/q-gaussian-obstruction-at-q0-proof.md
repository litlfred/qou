**Step 1 — maximal crossings.** A perfect matching of $[2n]$ has at most
$\binom{n}{2}$ crossings, attained by
$M^\star = \{(i,\, n+i) : 1 \le i \le n\}$. For $i < j \le n$ the arcs
interleave, $i < j < n+i < n+j$, so all $\binom{n}{2}$ arc-pairs cross; and no
matching can exceed $\binom{n}{2}$ because that is the total number of arc-pairs.

**Step 2 — super-exponential lower bound.** Each summand $q_0^{\mathrm{cr}(\pi)}$
is positive, so retaining only the $M^\star$ term,
$$
  T_n(q_0) \;\ge\; q_0^{\binom{n}{2}}
  \;=\; \exp\!\Big( \tfrac{n(n-1)}{2}\,\ln q_0 \Big)
  \;=\; \exp\!\big(\Theta(n^2)\big),
$$
since $\ln q_0 > 0$. The exponent is **quadratic** in $n$, so $T_n(q_0)$
outgrows $c^{\,n}$ for every constant $c$ — super-exponential divergence.

**Step 3 — no $q$-Fock realisation.** By Bożejko–Speicher \cite{bozejko-speicher1991}, the $q$-deformed
commutation relations $a_i a_j^{\dagger} - q\, a_j^{\dagger} a_i = \delta_{ij}$
admit a positive (Fock-space) representation **iff** $-1 \le q \le 1$. At
$q_0 > 1$ the associated Gram form fails to be positive semi-definite, so no
$q$-Gaussian state on the $q$-Fock space exists.

**Step 4 — a measure still exists.** The moments $T_n$ are those of the
three-term recurrence $x\,p_k = p_{k+1} + [k]_{q}\, p_{k-1}$ with
$[k]_q = 1 + q + \cdots + q^{k-1}$ (the Touchard–Riordan expansion of the
$q$-Hermite moments). For $q_0 > 1$ every coefficient $[k]_{q_0}$ is positive, so
the Hankel determinants equal $\prod_{k=1}^{n-1}[k]_{q_0}^{\,n-k} > 0$ and, by
Favard's theorem (equivalently, the solvability of the Hamburger moment problem for a positive-definite sequence \cite{simon1998}), probability measures with moments $T_n(q_0)$ exist (for
example $\det H_3 = 1 + q_0$). None of them has a finite moment-generating function: if
$\mathbb{E}\,e^{t|x|} < \infty$ for some $t > 0$, then
$T_n = \mathbb{E}\,x^{2n} \le (2n)!\,t^{-2n}\,\mathbb{E}\,e^{t|x|} = \exp(O(n \ln n))$,
contradicting the quadratic exponent of Step 2. The obstruction
is therefore to the Fock-space construction, not to the existence of a
measure. $\square$

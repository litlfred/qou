Let $R$ be a nontrivial commutative ring, and for every $n \in \mathbb{N}$ let $T(2, n)$ denote the closure of $\sigma_1^n \in B_2$ ([flavour dictionary supplement](#rem:dictionary-flavor-layer)) with component count $c(n) := \gcd(2, n)$ and minimal Seifert surface genus $g_{\mathrm{Seifert}}(T(2, n)) = (n - 1)/2$ for odd $n \ge 1$ ([the genus of $T(2,n)$](#prop:torus-link-t2n-genus)):

1. *Unbounded Bring genus-$4$ Seifert ceiling.* Across all $n \in \mathbb{N}$, $T(2, n)$ is a single-component non-unknot carrier ($c(n) = 1$ and $g_{\mathrm{Seifert}}(T(2, n)) \ge 1$) whose minimal Seifert genus does not exceed the genus $g(\Sigma_{\mathrm{Bring}}) = 4$ of Bring's curve \cite{edge1978, braden-disney-hogg-2022} if and only if $n$ lies in the four-element odd window

$$
  \bigl\{\,n \in \mathbb{N} \;\big|\; \gcd(2, n) = 1 \;\wedge\; 1 \le g_{\mathrm{Seifert}}\bigl(T(2, n)\bigr) \le 4\,\bigr\}
  \;=\;
  \{3, 5, 7, 9\}.
$$

2. *Chebyshev--Adams trace cabling semigroup over $R[X]$.* Define the normalized Lucas--Chebyshev trace polynomials $V_n(X) \in R[X]$ by $V_0(X) := 2$, $V_1(X) := X$, and $V_{n+2}(X) := X\,V_{n+1}(X) - V_n(X)$. For every invertible :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q \in R^\times$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)), $V_n(q + q^{-1}) = q^n + q^{-n}$; for every $n \ge 1$, $V_n$ is monic of degree $n$; and for all $a, b \in \mathbb{N}$ and $n \le m$, $V_n$ satisfies the product-to-sum and exact cabling composition laws:

$$
  V_m(X)\cdot V_n(X) \;=\; V_{m+n}(X) + V_{m-n}(X),
  \qquad
  \bigl(V_a \circ V_b\bigr)(X) \;=\; V_{a\cdot b}(X).
$$

3. *Cabling indecomposability derives $\{3, 5, 7\}$ ($N_{\mathrm{gen}} = 3$) and isolates $9 = 3 \times 3$.* Call $n \ge 2$ *Adams-cabling decomposable* over $R$ if $V_n = V_a \circ V_b$ in $R[X]$ for some integers $a, b \ge 2$. Without postulating number-theoretic primality as an external rule, $n \ge 2$ is Adams-cabling decomposable over $R$ if and only if $n$ is composite; moreover, for $n \in \{3, 5, 7\}$, $V_n$ admits no functional decomposition $P \circ Q$ into monic polynomials $P, Q \in R[X]$ of degrees $\ge 2$ (and over an integral domain $R$, into any polynomials $P, Q \in R[X]$ of degrees $\ge 2$). At $n = 9$, $V_3(X) = X^3 - 3X$ self-cables identically as

$$
  V_9(X) \;=\; \bigl(V_3 \circ V_3\bigr)(X) \;=\; (X^3 - 3X)^3 - 3(X^3 - 3X) \;=\; X^9 - 9X^7 + 27X^5 - 30X^3 + 9X.
$$

Intersecting the unbounded Bring genus-$4$ Seifert window with Adams-cabling indecomposability partitions $\{3, 5, 7, 9\}$ into three cabling-indecomposable indices and one composite $3 \times 3$ self-cabled carrier:

$$
  \{3, 5, 7, 9\} \;=\; \{3, 5, 7\} \;\sqcup\; \{9\},
  \qquad
  \bigl|\{3, 5, 7\}\bigr| \;=\; 3,
  \qquad
  \bigl|\{9\}\bigr| \;=\; 1.
$$

Reading $\{3, 5, 7\}$ as the three fermion generations rests on the odd-winding ladder :refterm[N39]{#meqou-foundations:named-choice-n39}, which is retired; the lepton ladder in use is the even ladder :refterm[N5]{#meqou-foundations:named-choice-n5}.

4. *Seifert satellite Alexander factorisation and Hecke continuant specialization.* The alternating two-strand Alexander polynomial $\widetilde{\Delta}_{T(2, n)}(X) := \sum_{k=0}^{n-1}(-1)^k X^k \in R[X]$ satisfies $(X + 1)\,\widetilde{\Delta}_{T(2, 2g+1)}(X) = X^{2g+1} + 1$ and evaluates at $X = -q^2$ to the Hecke continuant $\widetilde{\Delta}_{T(2, n)}(-q^2) = \sum_{k=0}^{n-1} q^{2k} = [n]_{q^2}$. At $n = 9$, $\widetilde{\Delta}_{T(2, 9)}(X)$ splits over $R[X]$ into the trefoil factor times its $X \mapsto X^3$ satellite companion \cite{seifert1950},

$$
  \widetilde{\Delta}_{T(2, 9)}(X)
  \;=\;
  \widetilde{\Delta}_{T(2, 3)}(X)\cdot\widetilde{\Delta}_{T(2, 3)}(X^3)
  \;=\;
  (X^2 - X + 1)\,(X^6 - X^3 + 1),
$$

whereas under the unimodular shift $X = -(1 + U)$ in $\mathbb{Z}[U]$, $\widetilde{\Delta}_{T(2, p)}(-(1 + U)) = \sum_{j=0}^{p-1}\binom{p}{j+1} U^j$ satisfies the Eisenstein irreducibility criterion at each $p \in \{3, 5, 7\}$.

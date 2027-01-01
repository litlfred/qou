*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the three-tier rational saddle and five-knot separation theorem](#meqou-geometry-and-mass:thm:all-orders-saddle-knot-cuts); this annex entry preserves the original cross-reference target and annex context.

**Making exponential growth and all-orders saddle jets purely rational**

Informal statements that a quantum invariant "grows exponentially like $\exp\bigl(\mathrm{Vol}(K) N / (2\pi)\bigr)$" conflate three distinct levels of asymptotic precision: a crude linear slope bracket up to $o(N)$ error, a sharp one-loop saddle formula pinning the logarithmic exponent and constant term up to $O(N^{-1})$, and a full Poincaré expansion in powers of $N^{-1}$ \cite{zagier2010,bettin-drappeau2019}. Formulated directly over $\mathbb{Q}$ atop [staged rational Lawvere cuts](#thm:staged-surreal-lawvere-cuts), all three tiers admit constructive uniqueness proofs without invoking real limits, while separating canonical knots and links pairwise by strict volume-bracket gaps.

*Let $L \colon \mathbb{N} \to \mathbb{Q}$ be a staged rational logarithmic observable, and call $f \colon \mathbb{N} \to \mathbb{Q}$ constructively sublinear ($f(N) = o_{\mathbb{Q}}(N)$) if $\forall \varepsilon \in \mathbb{Q}_{>0},\;\exists M_0,\;\forall N \ge M_0,\; f(N) \le \varepsilon N$. Then:*

1. ***Three-tier growth hierarchy and constructive jet uniqueness over $\mathbb{Q}$.*** *Consider the nested hierarchy:*
   - *crude slope bracket: $V^- N - e^-(N) \le L(N) \le V^+ N + e^+(N)$ with $e^\pm = o_{\mathbb{Q}}(N)$;*
   - *one-loop saddle equivalence: $\lvert L(N) - (V N + p\,\ell_N + c_0)\rvert \le C_0 / N$ for $N \ge N_0$, where $\ell_N = o_{\mathbb{Q}}(N)$ satisfies $\ell_N \to \infty$;*
   - *all-orders Poincaré jet: for every $K \ge 0$, there exist $C_K \in \mathbb{Q}_{\ge 0}$ and $N_K \ge 1$ such that*

$$
  \left\lvert L(N) - \left(V N + p\,\ell_N + c_0 + \sum_{k=1}^K \frac{\omega_k}{N^k}\right)\right\rvert
  \;\le\;
  \frac{C_K}{N^{K+1}}
  \qquad (\forall N \ge N_K).
$$

   *Every all-orders Poincaré jet induces a one-loop saddle equivalence, which in turn induces a crude slope bracket $[V, V]$; moreover, the volume slope $V$, the constant term $c_0$, and every loop coefficient $\omega_k$ ($k \ge 1$) are uniquely determined in $\mathbb{Q}$.*

2. ***Amphichiral Galois parity of the $4_1$ loop tower.*** *On any commutative ring $R$, the Planck-sign reflection $\hbar \mapsto -\hbar$ splits formal conjugate-saddle sums and differences into purely even and purely odd power sub-towers. In the quadratic trace ring $\mathbb{Q}[\sqrt{3}]$ with Galois conjugation $\tau(a + b\sqrt{3}) = a - b\sqrt{3}$, the normalized figure-eight saddle cumulants $\widehat{\omega}_k = \omega_k(4_1)/\pi^k$ for $1 \le k \le 8$,*

$$
  \widehat{\omega}_1 = \frac{11\sqrt{3}}{108},\quad
  \widehat{\omega}_2 = \frac{2}{27},\quad
  \widehat{\omega}_3 = \frac{1081\sqrt{3}}{21870},\quad
  \widehat{\omega}_4 = \frac{98}{729},
$$

$$
  \widehat{\omega}_5 = \frac{110011\sqrt{3}}{688905},\quad
  \widehat{\omega}_6 = \frac{207892}{295245},\quad
  \widehat{\omega}_7 = \frac{32729683\sqrt{3}}{26572050},\quad
  \widehat{\omega}_8 = \frac{139418294}{18600435},
$$

*obey strict Galois parity: $\tau(\widehat{\omega}_{2m}) = +\widehat{\omega}_{2m} \in \mathbb{Q}_{>0}$ for $m \in \{1, 2, 3, 4\}$ (so $\omega_2(4_1) = 2\pi^2/27 > 0$ survives in the bar-even channel), $\tau(\widehat{\omega}_{2m+1}) = -\widehat{\omega}_{2m+1} \in \mathbb{Q}_{>0}\sqrt{3}$ for $m \in \{0, 1, 2, 3\}$, and $288\,\widehat{\omega}_1^2 = 121\,\widehat{\omega}_2$.*

3. ***Strict slope-gap obstruction and pairwise five-knot separation.*** *Equipping staged rational cuts with unit-rate pro-morphisms $(N \mapsto \rho(N) \le N + D_{\mathrm{lag}})$ that allow arbitrary bounded colour lag $D_{\mathrm{lag}} \in \mathbb{N}$ and sublinear one-loop torsion overhead $o_{\mathbb{Q}}(N)$, no unit-rate morphism $K_1 \to K_2$ exists whenever $0 \le V^+(K_1) < V^-(K_2)$. Across the certified rational volume brackets*

$$
  3_1\colon [0, 0], \quad
  4_1\colon \left[\frac{202}{100}, \frac{203}{100}\right], \quad
  5_2\colon \left[\frac{282}{100}, \frac{283}{100}\right], \quad
  5^2_1\colon \left[\frac{366}{100}, \frac{367}{100}\right], \quad
  \mathcal{B}_3\colon \left[\frac{732}{100}, \frac{733}{100}\right],
$$

*the five canonical knot and link cuts $(K_0, K_1, K_2, K_3, K_4) = (3_1, 4_1, 5_2, 5^2_1, \mathcal{B}_3)$ satisfy $\mathrm{Hom}_{\mathrm{unit}}(K_i, K_j) = \varnothing$ for every $0 \le i < j \le 4$ and are pairwise non-isomorphic.*

**Constructive uniqueness of loop coefficients and amphichiral cancellation**

If two Poincaré expansions agree on $L(N)$ through order $K - 1$ and differ first at index $K$ with gap $\Delta = \lvert\omega_K - \omega'_K\rvert > 0$, multiplying the triangle inequality by $N^K$ yields $\Delta \le (C_K + C'_K)/N$ for all large $N$; evaluating at any integer $N > (C_K + C'_K)/\Delta$ contradicts $\Delta > 0$ inside $\mathbb{Q}$. Every coefficient $\omega_k$ is therefore a canonical invariant of the rational sequence $L(N)$ prior to any Borel resummation.

For an amphichiral knot such as $4_1$, orientation reversal exchanges the two geometric conjugate saddles $\sigma_\pm$ with opposite signs of $\sqrt{-3}$ while inverting $\hbar \mapsto -\hbar$. Summing or subtracting the conjugate saddle expansions cancels alternating powers of $\hbar$, which is why the odd cumulants $\widehat{\omega}_{2m+1}$ lie purely in $\mathbb{Q}\sqrt{3}$ (anti-invariant under $\tau$) while the even cumulants $\widehat{\omega}_{2m}$ lie purely in $\mathbb{Q}_{>0}$ (invariant under $\tau$). In particular, amphichirality never forces the even loop coefficients $\omega_{2m}(4_1)$ to vanish: $\omega_2(4_1) = 2\pi^2/27$ is strictly positive and satisfies $288\,\omega_1(4_1)^2 = 121\,\omega_2(4_1)$, since $288\,(11\sqrt{3}/108)^2 \pi^2 = (242/27)\pi^2 = 121\,(2/27)\pi^2$.

**Scope**

The all-orders saddle expansion of $J_N(4_1)$ and its modular properties are due to Zagier \cite{zagier2010} and Bettin and Drappeau \cite{bettin-drappeau2019}, with enriched cut categories due to Lawvere \cite{lawvere1973} and Diophantine root exclusion to Bugeaud \cite{bugeaud2004}. What is supplied here is the $\mathbb{Q}$-valued asymptotic hierarchy with constructive uniqueness of $(V, c_0, \omega_k)$, the exact Galois parity of $\widehat{\omega}_1, \dots, \widehat{\omega}_8 \in \mathbb{Q}[\sqrt{3}]$, and the categorical non-isomorphism of $(3_1, 4_1, 5_2, 5^2_1, \mathcal{B}_3)$ from strict rational slope gaps.

Providing a certified rational volume bracket $[V^-, V^+]$ as input to a staged cut separates distinct volume classes constructively, whereas establishing that the colored Jones or Kashaev sequence of an arbitrary hyperbolic knot actually enters that slope bracket is Kashaev's volume conjecture itself, which is proved in the literature only for specific low-crossing families such as $4_1$ and $5_2$.

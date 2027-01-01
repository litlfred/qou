*Let $L \colon \mathbb{N} \to \mathbb{Q}$ be a rational logarithmic observable, and call $f \colon \mathbb{N} \to \mathbb{Q}$ constructively sublinear ($f(N) = o_{\mathbb{Q}}(N)$) if $\forall \varepsilon \in \mathbb{Q}_{>0},\;\exists M_0,\;\forall N \ge M_0,\; f(N) \le \varepsilon N$ \cite{zagier2010,bettin-drappeau2019,lawvere1973}. Then:*

1. **Three-tier rational growth hierarchy and constructive jet uniqueness.** *Consider: (i) a crude slope bracket $V^- N - e^-(N) \le L(N) \le V^+ N + e^+(N)$ with $e^\pm = o_{\mathbb{Q}}(N)$; (ii) a one-loop saddle equivalence $|L(N) - (VN + p\ell_N + c_0)| \le C_0/N$ ($N \ge N_0$) with $\ell_N = o_{\mathbb{Q}}(N)$, $\ell_N \to \infty$; and (iii) an all-orders Poincaré jet satisfying, for every $K \ge 0$,*
   $$
     \left\lvert L(N) - \left(V N + p\,\ell_N + c_0 + \sum_{k=1}^K \frac{\omega_k}{N^k}\right)\right\rvert \;\le\; \frac{C_K}{N^{K+1}} \qquad (\forall N \ge N_K).
   $$
   *Then (iii) $\implies$ (ii) $\implies$ (i) with $[V, V]$, and the slope $V$, constant $c_0$, and every loop coefficient $\omega_k$ ($k \ge 1$) are uniquely determined in $\mathbb{Q}$.*
2. **Amphichiral Galois parity of the $4_1$ loop tower.** *Over any commutative ring $R$, $\hbar \mapsto -\hbar$ splits formal conjugate-saddle sums and differences into even and odd sub-towers. In $\mathbb{Q}[\sqrt{3}]$ with Galois involution $\sigma(a + b\sqrt{3}) = a - b\sqrt{3}$, the normalized figure-eight saddle cumulants $\widehat{\omega}_k = \omega_k(4_1)/\pi^k$ ($1 \le k \le 8$),*
   $$
     \widehat{\omega}_1 = \frac{11\sqrt{3}}{108},\;
     \widehat{\omega}_2 = \frac{2}{27},\;
     \widehat{\omega}_3 = \frac{1081\sqrt{3}}{21870},\;
     \widehat{\omega}_4 = \frac{98}{729},\;
     \widehat{\omega}_5 = \frac{110011\sqrt{3}}{688905},\;
     \widehat{\omega}_6 = \frac{207892}{295245},\;
     \widehat{\omega}_7 = \frac{32729683\sqrt{3}}{26572050},\;
     \widehat{\omega}_8 = \frac{139418294}{18600435},
   $$
   *satisfy $\sigma(\widehat{\omega}_{2m}) = +\widehat{\omega}_{2m} \in \mathbb{Q}_{>0}$ ($m = 1, 2, 3, 4$), $\sigma(\widehat{\omega}_{2m+1}) = -\widehat{\omega}_{2m+1} \in \mathbb{Q}_{>0}\sqrt{3}$ ($m = 0, 1, 2, 3$), and $288\,\widehat{\omega}_1^2 = 121\,\widehat{\omega}_2$.*
3. **Strict slope-gap obstruction and pairwise five-knot separation.** *Under unit-rate pro-morphisms $(N \mapsto \rho(N) \le N + D_{\mathrm{lag}})$ with arbitrary bounded index lag $D_{\mathrm{lag}} \in \mathbb{N}$ and $o_{\mathbb{Q}}(N)$ overhead, no unit-rate morphism $K_1 \to K_2$ exists whenever $0 \le V^+(K_1) < V^-(K_2)$. Across the rational volume brackets $3_1\colon [0, 0]$, $4_1\colon [\frac{202}{100}, \frac{203}{100}]$, $5_2\colon [\frac{282}{100}, \frac{283}{100}]$, $5^2_1\colon [\frac{366}{100}, \frac{367}{100}]$, and $\mathcal{B}_3\colon [\frac{732}{100}, \frac{733}{100}]$ \cite{garoufalidis2018,bugeaud2004}, the five cuts $(3_1, 4_1, 5_2, 5^2_1, \mathcal{B}_3)$ satisfy $\mathrm{Hom}_{\mathrm{unit}}(K_i, K_j) = \varnothing$ for all $0 \le i < j \le 4$ and are pairwise non-isomorphic.*

**Scope.** The all-orders saddle expansion of $J_N(4_1)$ and its modular properties are due to Zagier \cite{zagier2010} and Bettin and Drappeau \cite{bettin-drappeau2019}, with enriched cut categories due to Lawvere \cite{lawvere1973} and Diophantine root exclusion to Bugeaud \cite{bugeaud2004}. What is supplied here is the $\mathbb{Q}$-valued asymptotic hierarchy with constructive uniqueness of $(V, c_0, \omega_k)$, the exact Galois parity of $\widehat{\omega}_1, \dots, \widehat{\omega}_8 \in \mathbb{Q}[\sqrt{3}]$, and the categorical non-isomorphism of $(3_1, 4_1, 5_2, 5^2_1, \mathcal{B}_3)$ from strict rational slope gaps. Providing a certified rational volume bracket $[V^-, V^+]$ as input to a staged cut separates distinct volume classes constructively, whereas establishing that the colored Jones or Kashaev sequence of an arbitrary hyperbolic knot actually enters that slope bracket is Kashaev's volume conjecture itself, proved in the literature only for specific low-crossing families such as $4_1$ and $5_2$.

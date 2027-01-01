> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:thm:frobenius-euler-polyjets-q-perturbations](#meqou-geometry-and-mass:thm:frobenius-euler-polyjets-q-perturbations); here we record its Standard Model reading.

**Differential-decimation categories and $q = 1 + \varepsilon$ perturbation jets**

The Hahn–Exton $q$-Bessel summands of [the state-integral holomorphic-block residue identity](#thm:state-integral-residue-holomorphic-blocks) and the central-binomial kernel $B(X)$ of [the Huygens–Abel–Catalan period bridge](#thm:huygens-abel-catalan-period-bridge) sit on opposite sides of Eisenstein's algebraic power-series theorem \cite{schmidt1990-eisenstein}: algebraic series have denominators controlled by a single integer multiplier $M^n$, whereas polylogarithmic, exponential, and Bessel series accumulate unbounded prime divisors across their coefficients \cite{kontsevich-zagier2001,zagier-dilogarithm}. Packaging formal power series into a Frobenius–Euler category over $R$ and lifting to the bi-graded ring $R[[\varepsilon]][[X]]$ at $q = 1 + \varepsilon$ captures both the prime-denominator obstructions and the semiclassical $\varepsilon$-expansions of $q$-Bessel and little $q$-Jacobi operators \cite{koelink-swarttouw-1994,koekoek-lesky-swarttouw2010}.

*Let $R$ be a commutative ring, let $\vartheta_X = X\,\partial_X$ be the formal Euler derivation on $R[[X]]$, and for $N \ge 1$ let $\Delta_N \colon R[[X]] \to R[[X]]$ be the Kubert–Kummer decimation operator $[X^n](\Delta_N f) = [X^{N n}]f$ (cf. the distributions of \cite[Ch.~12]{washington1997}). Then:*

1. ***Frobenius–Euler jet category and Kubert–Kummer weight separation.*** *The intertwining identity $\Delta_N(\vartheta_X f) = N\,\vartheta_X(\Delta_N f)$ equips $R[[X]]$ with a category whose morphisms $f \to g$ are pairs $(N, P) \in \mathbb{N}_{\ge 1} \times R[\theta]$ satisfying $g = P(\vartheta_X)\bigl(\Delta_N f\bigr)$ (decimate first, then apply the Euler polynomial), composing by $(M, Q) \circ (N, P) = \bigl(M N,\, Q(\theta)\,P(M\theta)\bigr)$. Over $\mathbb{Q}$, iterated quadratic decimation satisfies $\Delta_2^{\circ r}\,\mathrm{Li}_w(X) = 2^{-r w}\,\mathrm{Li}_w(X)$ for every $w \ge 0$ and $r \ge 1$, forcing the family $\{\mathrm{Li}_w(X)\}_{w \ge 0}$ to be $\mathbb{Q}$-linearly independent while annihilating $\arctan(X)$ ($\Delta_2\arctan X = 0$).*

2. ***Simultaneous non-Eisenstein obstruction, formal transcendence, and Bombieri–Siegel remainder transfer.*** *Call $f \in \mathbb{Q}[[X]]$ Eisenstein if there exist integers $C, M \ge 1$ such that $C M^n [X^n]f \in \mathbb{Z}$ for all $n \ge 1$. While $(1 - X)^{-1}$ and $B(X) = \sum \binom{2n}{n} X^n$ are Eisenstein (with $(1 - 4X)B(X)^2 = 1$), Euclid's infinitude of primes rules out the Eisenstein property simultaneously for $\exp(X)$, $-\ln(1 - X)$, $\arctan(X)$, every polylogarithm $\mathrm{Li}_w(X)$ ($w \ge 1$), and every classical Bessel Siegel series $J_\nu^{\mathrm{S}}(X) = \sum_{k=0}^\infty \frac{(-1)^k}{k!\,(\nu + k)!} X^k$ ($\nu \in \mathbb{N}$); moreover, $-\ln(1 - X)$ and $\exp(X)$ are transcendental over $\mathbb{Q}[X]$. At finite truncation order $M$ and rational point $p/q$ ($q \ge 1$), if an integer polynomial of degree $d$ evaluated on the stage-$M$ jet truncation clears with multiplier $D_M^d q^{d M}$ to a nonzero integer and the tail error $\varepsilon_{\mathrm{tot}}$ satisfies*

$$
  D_M^d q^{d M} \varepsilon_{\mathrm{tot}} \;<\; 1,
$$

*then the exact archimedean evaluation is strictly nonzero \cite{beukers1979}; cf. \cite{nesterenko1996}.*

3. ***Bi-graded $R[[\varepsilon]][[X]]$ transcendence lift, Jackson $q$-Bessel harmonic shift, and little $q$-Jacobi spectrum.*** *In $R[[\varepsilon]][[X]]$, let $\mathrm{ev}_{\varepsilon=0} \colon F(\varepsilon, X) \mapsto F(0, X)$ be the classical specialization homomorphism. Over $\mathbb{Q}$, whenever $\mathrm{ev}_{\varepsilon=0}(F) \in \mathbb{Q}[[X]]$ is transcendental over $\mathbb{Q}[X]$, $F(\varepsilon, X)$ satisfies no nonzero polynomial relation over $\mathbb{Q}[\varepsilon, X]$. Expanding $q = 1 + \varepsilon$ gives $(q;q)_k = (-1)^k \varepsilon^k \prod_{j=1}^k [j]_{1+\varepsilon}$ with $[k]!_{1+\varepsilon} = k!\bigl(1 + \frac{k(k-1)}{4}\varepsilon + O(\varepsilon^2)\bigr)$, so the rescaled Jackson $q$-Bessel series $\mathcal{J}_\nu(\varepsilon, X) \in \mathbb{Q}[[\varepsilon]][[X]]$ specializes at $\varepsilon = 0$ to $J_\nu^{\mathrm{S}}(X)$ and has linear perturbation mode*

$$
  [X^k]\bigl([\varepsilon^1]\mathcal{J}_\nu\bigr)
  \;=\;
  -\frac{(-1)^k}{k!\,(\nu + k)!}\,\frac{k(k - 1) + (\nu + k)(\nu + k - 1)}{4},
$$

*while the little $q$-Jacobi eigenvalue $\lambda_n(1 + \varepsilon) = [n]_{(1+\varepsilon)^{-2}}[n + 1]_{(1+\varepsilon)^2} \in \mathbb{Q}[[\varepsilon]]$ expands for every $n \in \mathbb{N}$ as*

$$
  \lambda_n(1 + \varepsilon)
  \;=\;
  n(n + 1) \;+\; n(n + 1)\,\varepsilon \;+\; \frac{n(n + 1)(2n^2 + 2n - 1)}{6}\,\varepsilon^2 \;+\; O(\varepsilon^3).
$$

**Automatic lift of $\varepsilon = 0$ transcendence to $q = 1 + \varepsilon$**

Because $\mathbb{Q}[[\varepsilon]][[X]]$ is an integral domain, any hypothetical nonzero polynomial relation $\sum_{j=0}^d A_j(\varepsilon, X) F(\varepsilon, X)^j = 0$ with $A_j \in \mathbb{Q}[\varepsilon, X]$ can be divided by the highest common power $\varepsilon^r$ dividing every coefficient $A_j$. After stripping $\varepsilon^r$, at least one reduced coefficient $\widetilde{A}_{j_0}(0, X) \in \mathbb{Q}[X]$ is nonzero, and applying the ring homomorphism $\mathrm{ev}_{\varepsilon=0}$ projects the relation onto $\sum_{j=0}^d \widetilde{A}_j(0, X) F(0, X)^j = 0$ in $\mathbb{Q}[[X]]$. Thus formal transcendence of $\exp(X)$ immediately forces perturbative transcendence of the $q$-exponential $\exp_{1+\varepsilon}(X)$, and any classical Siegel $E$-function transcendence input for $J_\nu^{\mathrm{S}}(X)$ lifts without extra differential-Galois work to $\mathcal{J}_\nu(\varepsilon, X)$.

For the little $q$-Jacobi Casimir eigenvalue $\lambda_n(q) = [n]_{q^{-2}}[n+1]_{q^2}$ on the quantum two-sphere \cite{podles1987}, there is a closed form with nothing left over: $\lambda_n(q) = q\,[n]_q[n+1]_q$ in the balanced $q$-integers $[n]_q = (q^n - q^{-n})/(q - q^{-1})$. The single factor $q$ is the only part that is not bar-invariant. Setting $q = 1 + \varepsilon$ recovers the classical spherical Laplacian spectrum $n(n + 1)$ at $\varepsilon^0$, an identical linear shift $n(n + 1)\varepsilon$ from that factor $q$, and a quartic Casimir curvature $\frac{1}{6}n(n + 1)(2n^2 + 2n - 1)\varepsilon^2$.

**Scope**

Kubert–Kummer distribution relations are classical \cite{washington1997}, Diophantine remainder nonvanishing criteria underlie the irrationality and independence methods of Siegel, Bombieri, Beukers, and Nesterenko \cite{beukers1979,nesterenko1996}, and Jackson $q$-Bessel and little $q$-Jacobi orthogonal functions are treated in \cite{gasper-rahman-2004,koekoek-lesky-swarttouw2010}, with the zeros of the Hahn–Exton $q$-Bessel function in \cite{koelink-swarttouw-1994}. What is assembled here is the purely algebraic jet apparatus: the Frobenius–Euler category over $R$, simultaneous prime-divisor exclusion of Eisenstein bounds across exponential, logarithmic, polylogarithmic, and Bessel jets, the $\varepsilon$-factorization lift from $\mathbb{Q}[[X]]$ to $\mathbb{Q}[[\varepsilon]][[X]]$, and the exact $\varepsilon^1$ and $\varepsilon^2$ Casimir coefficients.

Crucially, the Bombieri–Siegel inequality $D_M^d q^{d M} \varepsilon_{\mathrm{tot}} < 1$ is a conditional transfer lemma: for slowly converging or naive Taylor truncations, $D_M^d q^{d M} \varepsilon_{\mathrm{tot}}$ diverges as $M \to \infty$, so obtaining unconditional irrationality at an archimedean point requires constructing Padé or hypergeometric approximants (such as Beukers's Legendre-polynomial integrals \cite{beukers1979}) that compress denominators exponentially below the naive Taylor least common multiple.

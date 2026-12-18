Let $R$ be a strict linearly ordered commutative ring. On any locally varying deformed patch with invertible :refterm[aether parameter]{#aether-parameter} $q \in R^\times$ satisfying $q > 1$ ([aether parameter](#def:aether-parameter)) and deformation quantum $\hbar_q := 1 - q^{-1} > 0$, let $\Lambda > 0$ be a screening scale in $R$, let $a_q := \hbar_q\,\ell_0 > 0$ be the lattice spacing for $\ell_0 > 0$, and let $\widehat{\Delta}_{\mathrm{lat}} \ge 0$ be a non-negative discrete graph-Laplacian symbol on the Brillouin zone:

1. *Brillouin-zone resolvent positivity versus compact-support $q$-Gaussian sign obstruction.* Because $q > 1$, the compact-support parameter $1 - q < 0$ (and $1 - q^2 < 0$) violates the positivity domain $|q_{\mathrm{BS}}| < 1$ of the one-dimensional Bożejko--Speicher $q_{\mathrm{BS}}$-Gaussian state \cite{bozejko-speicher1991}. By contrast, for every pole order $k \ge 1$ and every $\widehat{\Delta}_{\mathrm{lat}} \ge 0$, the cleared $k$-pole Helmholtz--Yukawa resolvent denominator satisfies

$$
  0 \;<\; \Lambda^{2k} \;\le\; \bigl(\Lambda^2 + \widehat{\Delta}_{\mathrm{lat}}\bigr)^k.
$$

2. *Exact lattice-spacing invariance of the second radial moment and quadratic fourth-moment shift.* For any second-order nearest-neighbour dispersion jet $\widehat{\Delta}_{\mathrm{lat}}(u; a_q) = u - c_{\mathrm{lat}}\,a_q^2\,u^2$ in $u = Q^2$ with cleared second-order resolvent coefficients over $R$, the extracted second radial charge moment $M_2^{(k)}$ is independent of $a_q$, $c_{\mathrm{lat}}$, and $\hbar_q$, while discretization enters first at fourth order:

$$
  M_2^{(k)} \;=\; 6k\,\Lambda^{-2},
  \qquad
  M_{4,\mathrm{lat}}^{(k)} - M_{4,\mathrm{cont}}^{(k)} \;=\; 120\,k\,c_{\mathrm{lat}}\,\ell_0^2\,\hbar_q^2\,\Lambda^{-2},
  \qquad
  3k\,M_{4,\mathrm{cont}}^{(k)} \;=\; 5(k + 1)\,\bigl(M_2^{(k)}\bigr)^2.
$$

3. *Minimal cusp-free three-dimensional origin regularity at $k = 3$.* Representing an exponentially damped radial charge envelope $(a_0 + a_1 s + a_2 s^2)e^{-s}$ ($s = \Lambda r$) by its second-order origin jet $(a_0, a_1, a_2) \in R^3$, the radial derivative at the origin has cleared slope $S_1 := a_1 - a_0$ and cleared second derivative $S_2 := 2a_2 - 2a_1 + a_0$. The monopole order $k = 1$ carries a $1/r$ pole; the dipole order $k = 2$ with jet $(1, 0, 0)$ is finite at the origin with a non-zero conical cusp slope $S_1 = -1$; and $k = 3$ with jet $(1, 1, 0)$ is the smallest positive integer pole order that is finite and cusp-free at the origin with a strictly concave maximum:

$$
  S_1(1, 1, 0) \;=\; 0,
  \qquad
  S_2(1, 1, 0) \;=\; -1 \;<\; 0.
$$

4. *Rational-square Wallis Coulomb shape hierarchy, universal strict descent, and Helmholtz pair-potential ladder.* Define the scale-free rational shape squares

$$
  f_{(k)}^2 \;:=\; \frac{6k\,\binom{4k - 2}{2k - 1}^2}{2^{8k - 2}} \;\in\; \mathbb{Q}
  \qquad (k \ge 1).
$$

Then $f_{(1)}^2 = \tfrac{3}{8}$, $f_{(2)}^2 = \tfrac{75}{256}$, $f_{(3)}^2 = \tfrac{35721}{131072}$ (corresponding in $\mathbb{R}$ to $f_{(3)} = \tfrac{189\sqrt{2}}{512}$), $f_{(4)}^2 = \tfrac{552123}{2097152}$, and $f_{(5)}^2 = \tfrac{2216160375}{8589934592}$. Across all $k \ge 1$, the sequence obeys strict monotone descent in $R$ \cite{nolen-schiffer1969, koelink-swarttouw-1994}:

$$
  f_{(k+1)}^2 \;<\; f_{(k)}^2,
  \qquad
  \frac{1}{12} \;<\; \frac{27}{125} \;<\; \frac{1}{4} \;<\; f_{(5)}^2 \;<\; f_{(4)}^2 \;<\; f_{(3)}^2 \;<\; f_{(2)}^2 \;<\; f_{(1)}^2.
$$

Moreover, the cleared two-center screening polynomials $P_{[2]}(x) := 2 + x$, $P_{[4]}(x) := 48 + 33x + 9x^2 + x^3$, and $P_{[6]}(x) := 3840 + 2895x + 975x^2 + 185x^3 + 20x^4 + x^5$ in $R[x]$ step down under the shifted radial Helmholtz operator $\mathcal{D}(F) := 2F' - F''$ via

$$
  \mathcal{D}^2\bigl(P_{[6]}\bigr) \;=\; 80\,P_{[4]},
  \qquad
  \mathcal{D}^2\bigl(P_{[4]}\bigr) \;=\; 24\,P_{[2]},
  \qquad
  \mathcal{D}\bigl(P_{[2]}\bigr) \;=\; 2.
$$

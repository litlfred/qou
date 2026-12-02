Let $A$ be a commutative ring, let $A\langle\langle u\rangle\rangle$ be the Hurwitz divided-power formal series ring with basis $\gamma_n = u^{[n]}$, product $(f \star g)_n = \sum_{i=0}^n \binom{n}{i}\, f_i\, g_{n-i}$, derivative $(\partial_{\mathrm{DP}} f)_n = f_{n+1}$, and shift-right integral $(\int_{\mathrm{DP}} f)_0 = 0$, $(\int_{\mathrm{DP}} f)_{n+1} = f_n$, and let $\mathfrak{m}_A = \{ f \in A\langle\langle u\rangle\rangle : f_0 = 0 \}$ be its augmentation ideal.

1. *(Canonical divided-power structure and composition on $\mathfrak{m}_A$.) Define $\Gamma_0(f) = 1$ and $\Gamma_{m+1}(f) = \int_{\mathrm{DP}}\bigl(\Gamma_m(f) \star \partial_{\mathrm{DP}} f\bigr)$ for $f \in \mathfrak{m}_A$. Then $(\Gamma_m(f))_n = 0$ whenever $n < m$, $\Gamma_m$ equips $\mathfrak{m}_A$ with a Grothendieck--Berthelot divided-power structure over $A$ with iterated composition law $\Gamma_m(\Gamma_n(f)) = \mathrm{Bell}_{m,n}\,\Gamma_{mn}(f)$ ($n \ge 1$), and for every $F \in \mathfrak{m}_A$ the substitution $(G \circ_{\mathrm{DP}} F)_n = \sum_{m=0}^n G_m\,(\Gamma_m(F))_n$ defines a unital ring homomorphism $A\langle\langle u\rangle\rangle \to A\langle\langle u\rangle\rangle$ obeying $\partial_{\mathrm{DP}}(G \circ_{\mathrm{DP}} F) = \bigl((\partial_{\mathrm{DP}} G) \circ_{\mathrm{DP}} F\bigr) \star \partial_{\mathrm{DP}} F$.*

2. *(Exponential--logarithm mutual inverses and power-series realisation.) Set $\exp_{\mathrm{DP}}(K) = \sum_{m \ge 0} \Gamma_m(K)$ and $\log_{\mathrm{DP}}(1 + F) = \sum_{m \ge 1} (-1)^{m-1} (m - 1)!\,\Gamma_m(F)$ for $K, F \in \mathfrak{m}_A$. Then*

$$
  \exp_{\mathrm{DP}}(K_1 + K_2) \;=\; \exp_{\mathrm{DP}}(K_1) \star \exp_{\mathrm{DP}}(K_2),
  \qquad
  \exp_{\mathrm{DP}}\bigl(\log_{\mathrm{DP}}(1 + F)\bigr) \;=\; 1 + F,
  \qquad
  \log_{\mathrm{DP}}\bigl(\exp_{\mathrm{DP}}(K)\bigr) \;=\; K .
$$

*Whenever $\gamma$ is a divided-power structure on an ideal $I \subset A$ and $a \in I$, the evaluation homomorphism $\Phi_a(f) = \sum_{n \ge 0} f_n\,\gamma_n(a)\,X^n \in A[[X]]$ carries $\exp_{\mathrm{DP}}(K)$ and $\log_{\mathrm{DP}}(1 + F)$ to mutually inverse power series in $A[[X]]$; over a $\mathbb{Q}$-algebra, $\Phi_a(\exp_{\mathrm{DP}}(K)) = \exp\bigl(\sum_{n \ge 1} K_n\,(aX)^n/n!\bigr)$ and $\Phi_a(\log_{\mathrm{DP}}(1 + F)) = \log\bigl(1 + \sum_{n \ge 1} F_n\,(aX)^n/n!\bigr)$.*

3. *(Double divided-power Bessel--Siegel series and cleared $q$-Bessel Casimir shift.) For $a, b \in I$ and $\nu \in \mathbb{N}$, the series $E_\nu(a, b; X) = \sum_{k \ge 0} (-1)^k \gamma_k(a)\,\gamma_{\nu + k}(b)\,X^k \in A[[X]]$ satisfies*

$$
  \frac{d}{dX} E_\nu(a, b; X) \;=\; -a\, E_{\nu + 1}(a, b; X),
  \qquad
  X\,\frac{d^2}{dX^2} E_\nu(a, b; X) + (\nu + 1)\,\frac{d}{dX} E_\nu(a, b; X) + ab\, E_\nu(a, b; X) \;=\; 0,
$$

*while in $\mathbb{Z}[\varepsilon]$ the product $[k]_{1+\varepsilon}!\,[\nu + k]_{1+\varepsilon}!$ has constant term $k!\,(\nu + k)!$ and $4$-cleared linear coefficient $k!\,(\nu + k)!\,\bigl(k(k - 1) + (\nu + k)(\nu + k - 1)\bigr)$. Over $\mathbb{Q}$ at $a = b = 1$, $E_\nu(1, 1; X) = \sum_{k \ge 0} (-1)^k X^k / (k!\,(\nu + k)!)$.*

4. *(Divided-power Chen segment signatures and Drinfeld flow.) For $t \in I$ and $x : \mathcal{A} \to A$, the segment signature $S_{t,x}(w) = \gamma_{|w|}(t)\,\prod_{i=1}^{|w|} x(w_i)$ is shuffle-group-like ($\langle S_{t,x}, u \sqcup\!\sqcup v\rangle = S_{t,x}(u)\,S_{t,x}(v)$) and satisfies $(S_{s,x} \star S_{t,x})(w) = S_{s+t,x}(w)$ for $s, t \in I$; in the free algebra $A\langle X_0, X_1\rangle$, the truncated flow $\sum_{k < K} \gamma_k(t)\, L_y^k(1)$ satisfies $(k + 1)\,\gamma_{k+1}(t)\,L_y^{k+1}(1) = t\,L_y\bigl(\gamma_k(t)\,L_y^k(1)\bigr)$, recovering $\sum_{k < K} L_y^k(1)/k!$ over $\mathbb{Q}$ at $t = 1$.*

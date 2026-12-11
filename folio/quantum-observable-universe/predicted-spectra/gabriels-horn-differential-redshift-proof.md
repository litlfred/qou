Each clause reduces to a ring or ordered-ring identity over $R$ and its first-order extension $R[\varepsilon]/(\varepsilon^2)$.

**Clause 1 (hyperbolic composition and Cayley saturation).** Symmetry of $X_1 Y_2 + X_2 Y_1$ and $Y_1 Y_2 + \kappa X_1 X_2$ in the indices $(1, 2)$ gives commutativity, and substituting $(X_2, Y_2) = (0, 1)$ returns $(X_1, Y_1)$. Expanding $((X_1, Y_1) \oplus_\kappa (X_2, Y_2)) \oplus_\kappa (X_3, Y_3)$ yields numerator $X_1 Y_2 Y_3 + X_2 Y_1 Y_3 + X_3 Y_1 Y_2 + \kappa X_1 X_2 X_3$ and denominator $Y_1 Y_2 Y_3 + \kappa(X_1 X_2 Y_3 + X_1 X_3 Y_2 + X_2 X_3 Y_1)$, both symmetric in the three pairs, proving associativity. Setting $\kappa = 1$ gives

$$
  Y_{\mathrm{comp}} \pm X_{\mathrm{comp}} \;=\; (Y_1 Y_2 + X_1 X_2) \pm (X_1 Y_2 + X_2 Y_1) \;=\; (Y_1 \pm X_1)(Y_2 \pm X_2),
$$

which is the multiplicative homomorphism property of $\mathcal{C}$. When $|X_i| < Y_i$ for $i = 1, 2$, both factors $Y_i - X_i$ and $Y_i + X_i$ are strictly positive in $R$; their products $Y_{\mathrm{comp}} - X_{\mathrm{comp}} > 0$ and $Y_{\mathrm{comp}} + X_{\mathrm{comp}} > 0$ give $-Y_{\mathrm{comp}} < X_{\mathrm{comp}} < Y_{\mathrm{comp}}$, so $|X_{\mathrm{comp}}| < Y_{\mathrm{comp}}$.

**Clause 2 (logarithmic Euler lift and Hecke lever arm).** In $R[\varepsilon]/(\varepsilon^2)$ with $\varepsilon^2 = 0$, multiplying $q + \varepsilon q$ by $q^{-1} - \varepsilon q^{-1}$ yields $q\,q^{-1} + \varepsilon(q(-q^{-1}) + q\,q^{-1}) = 1 + 0\varepsilon = 1$. Taking sums and differences of these two lifted units gives $(q + \varepsilon q) - (q^{-1} - \varepsilon q^{-1}) = h_q + \varepsilon d_q$ and $(q + \varepsilon q) + (q^{-1} - \varepsilon q^{-1}) = d_q + \varepsilon h_q$, establishing $D_{\ln}(h_q) = d_q$ and $D_{\ln}(d_q) = h_q$, while $d_q^2 - h_q^2 = (q + q^{-1})^2 - (q - q^{-1})^2 = 4\,q\,q^{-1} = 4$. Induction on $n \in \mathbb{N}$ via $(q^n + \varepsilon\,n q^n)(q + \varepsilon q) = q^{n+1} + \varepsilon\,(n + 1)q^{n+1}$ gives $D_{\ln}(q^n) = n\,q^n$, and specialising $n = 2\ell + 1$ yields $D_{\ln}(q^{2\ell+1}) = (2\ell + 1)\,q^{2\ell+1}$. For the lever-arm threshold, multiplying $2\,d_q - 19\,h_q = 21\,q^{-1} - 17\,q$ by $q > 0$ produces

$$
  q\,(2\,d_q - 19\,h_q) \;=\; 21\,(q\,q^{-1}) - 17\,q^2 \;=\; 21 - 17\,q^2 .
$$

Because $q > 0$ in a strictly ordered ring, $2\,d_q - 19\,h_q > 0$ holds if and only if $17\,q^2 < 21$. Under $1 < q$ and $108\,(q - 1) < 12$, dividing the integer coefficient $12$ into $108$ gives $9\,q < 10$ with $9\,q > 0$, whence $81\,q^2 = (9\,q)^2 < 100$ and therefore $17 \cdot 81\,q^2 < 1700 < 1701 = 21 \cdot 81$, forcing $17\,q^2 < 21$ and $2\,d_q > 19\,h_q$.

**Clause 3 (conformal lapse cancellation).** In $R[\varepsilon]/(\varepsilon^2)$, multiplying $L = L_0 + \varepsilon L'$ by $E_i = e_i + \varepsilon\,\kappa_i e_i$ gives $(L E_i)_{\mathrm{val}} = L_0 e_i$ and $(L E_i)_{\mathrm{der}} = (L_0 \kappa_i + L') e_i$. Expanding the Wronskian gives

$$
  (L_0 e_2)\bigl((L_0 \kappa_1 + L') e_1\bigr) - (L_0 e_1)\bigl((L_0 \kappa_2 + L') e_2\bigr) \;=\; L_0^2\,e_1\,e_2\,(\kappa_1 - \kappa_2),
$$

in which the $L_0 L' e_1 e_2$ cross-terms cancel identically. When $L_0 \neq 0$, either $L_0 > 0$ or $-L_0 > 0$, so $L_0^2 > 0$; combining $L_0^2 > 0$ with $e_1 > 0$, $e_2 > 0$, and $\kappa_1 - \kappa_2 > 0$ yields $\mathcal{W}_{\ln}(L E_1,\, L E_2) > 0$.

**Clause 4 (Gabriel's-horn sum and Balmer cascade).** Induction on $K \in \mathbb{N}$ gives the cleared geometric telescoping identity: at $K = 0$ both sides vanish, and passing from $K$ to $K + 1$ separates the $m = K$ summand $a^K$ from $b \sum_{m=0}^{K-1} a^m b^{K-1-m}$ so that

$$
  (b - a)\sum_{m=0}^{K} a^m\,b^{K-m} \;=\; b\,(b^K - a^K) + (b - a)\,a^K \;=\; b^{K+1} - a^{K+1} .
$$

When $0 < a < b$ and $K \ge 1$, positivity gives $a^K > 0$, so $b^K - a^K < b^K$, whereas summing the constant $\Delta s > 0$ over $K$ shells gives $K\,\Delta s = N\,\Delta s + (K - N)\,\Delta s > N\,\Delta s$ whenever $N < K$. Finally, summing $F_{\mathrm{blue,out}}$, $F_{\mathrm{red,out}}$, and $F_{\mathrm{soft,out}}$ cancels $-(\delta_{2,\mathrm{red}} + \delta_{2,\mathrm{soft}}) - (\delta_{3,\mathrm{red}} + \delta_{3,\mathrm{soft}})$ against $+(\delta_{2,\mathrm{red}} + \delta_{3,\mathrm{red}}) + (\delta_{2,\mathrm{soft}} + \delta_{3,\mathrm{soft}})$ identically, while $\delta_{2,\mathrm{soft}}, \delta_{3,\mathrm{soft}} \ge 0$ and $\delta_{2,\mathrm{red}} + \delta_{3,\mathrm{red}} > 0$ imply $(\delta_{2,\mathrm{red}} + \delta_{2,\mathrm{soft}}) + (\delta_{3,\mathrm{red}} + \delta_{3,\mathrm{soft}}) > 0$, hence $F_{\mathrm{blue,out}} < F_{\mathrm{blue,in}}$ and $F_{\mathrm{red,in}} < F_{\mathrm{red,out}}$. $\square$

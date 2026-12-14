*Let $R$ be a strictly ordered commutative ring carrying an invertible modulus pair $(q, q^{-1}) \in R \times R$ with $q\,q^{-1} = 1$, reduced quantum $\hbar_q := 1 - q^{-1}$, Hecke skein step $h_q := q - q^{-1}$, and unknot loop weight $d_q := q + q^{-1}$.*

1. ***Cleared hyperbolic velocity addition and sub-luminal saturation.*** *For any curvature parameter $\kappa \in R$, the homogeneous composition law on $R \times R$ defined by*

$$
  (X_1, Y_1) \oplus_\kappa (X_2, Y_2) \;:=\; \bigl(X_1 Y_2 + X_2 Y_1,\; Y_1 Y_2 + \kappa X_1 X_2\bigr)
$$

*is commutative and associative with two-sided identity $(0, 1)$. At $\kappa = 1$, the Cayley light-cone map $\mathcal{C}(X, Y) := (Y + X,\, Y - X)$ satisfies $\mathcal{C}(p_1 \oplus_1 p_2) = \bigl(\mathcal{C}(p_1)_1\,\mathcal{C}(p_2)_1,\; \mathcal{C}(p_1)_2\,\mathcal{C}(p_2)_2\bigr)$, and whenever $|X_1| < Y_1$ and $|X_2| < Y_2$, the composite pair $(X_{\mathrm{comp}}, Y_{\mathrm{comp}}) := (X_1, Y_1) \oplus_1 (X_2, Y_2)$ satisfies strict sub-luminal saturation $X_{\mathrm{comp}} < Y_{\mathrm{comp}}$ and $|X_{\mathrm{comp}}| < Y_{\mathrm{comp}}$.*

2. ***Logarithmic Euler skein duality and Hecke lever-arm bound.*** *In the first-order dual-number ring $R[\varepsilon]/(\varepsilon^2)$, the logarithmic Euler lift $q \mapsto q + \varepsilon q$, $q^{-1} \mapsto q^{-1} - \varepsilon q^{-1}$ satisfies $(q + \varepsilon q)(q^{-1} - \varepsilon q^{-1}) = 1$ and induces the derivation $D_{\ln}$ with*

$$
  D_{\ln}(h_q) = d_q, \qquad D_{\ln}(d_q) = h_q, \qquad d_q^2 - h_q^2 = 4, \qquad D_{\ln}\!\bigl(q^{2\ell+1}\bigr) = (2\ell + 1)\,q^{2\ell+1}
$$

*for every spin-orbit index $\ell \in \mathbb{N}$. Moreover, for $q > 0$, the cleared lever-arm inequality $2\,d_q > 19\,h_q$ holds if and only if $17\,q^2 < 21$; in particular, $2\,d_q > 19\,h_q$ holds across the entire ordered window $1 < q$ and $108\,(q - 1) < 12$.*

3. ***Conformal lapse cancellation versus differential $q$-elasticity persistence.*** *For any conformal or gravitational metric lapse jet $L = L_0 + \varepsilon L' \in R[\varepsilon]/(\varepsilon^2)$ multiplying two co-spatial transition jets $E_1 = e_1 + \varepsilon\,\kappa_1 e_1$ and $E_2 = e_2 + \varepsilon\,\kappa_2 e_2$ with logarithmic $q$-elasticities $\kappa_1, \kappa_2 \in R$, the primal cross-difference against any observer reference frame $(L_{\mathrm{ref}}, e_{1,\mathrm{ref}}, e_{2,\mathrm{ref}})$ factors as $(L_0 e_1)(L_{\mathrm{ref}} e_{2,\mathrm{ref}}) - (L_0 e_2)(L_{\mathrm{ref}} e_{1,\mathrm{ref}}) = (L_0 L_{\mathrm{ref}})(e_1 e_{2,\mathrm{ref}} - e_2 e_{1,\mathrm{ref}})$, while the lapse gradient $L'$ cancels identically from the cleared logarithmic ratio Wronskian:*

$$
  \mathcal{W}_{\ln}(L E_1,\, L E_2) \;:=\; (L E_2)_{\mathrm{val}}\,(L E_1)_{\mathrm{der}} - (L E_1)_{\mathrm{val}}\,(L E_2)_{\mathrm{der}} \;=\; L_0^2\,e_1\,e_2\,(\kappa_1 - \kappa_2),
$$

*which satisfies $\mathcal{W}_{\ln}(L E_1,\, L E_2) > 0$ whenever $L_0 \neq 0$, $e_1 > 0$, $e_2 > 0$, and $\kappa_2 < \kappa_1$.*

4. ***Gabriel's-horn volume bound and dust-free three-phase Balmer conservation.*** *For shell contraction parameters $0 < a < b$, axial depth step $\Delta s > 0$, and shell count $K \ge 1$, the cleared cumulative horn volume satisfies*

$$
  (b - a)\sum_{m=0}^{K-1} a^m\,b^{K-1-m} \;=\; b^K - a^K \;<\; b^K,
$$

*whereas the cumulative axial throat depth $\sum_{m=0}^{K-1} \Delta s = K\,\Delta s$ strictly exceeds $N\,\Delta s$ for every $N < K$. Across a three-phase $L_{-1}$ down-conversion cascade with incident fluxes $(F_{\mathrm{blue,in}}, F_{\mathrm{red,in}}, F_{\mathrm{soft,in}}) \in R^3$ and non-negative soft transfers $\delta_{2,\mathrm{soft}}, \delta_{3,\mathrm{soft}} \ge 0$ accompanied by positive Balmer transfer $\delta_{2,\mathrm{red}} + \delta_{3,\mathrm{red}} > 0$, the emergent fluxes $F_{\mathrm{blue,out}} := F_{\mathrm{blue,in}} - (\delta_{2,\mathrm{red}} + \delta_{2,\mathrm{soft}}) - (\delta_{3,\mathrm{red}} + \delta_{3,\mathrm{soft}})$, $F_{\mathrm{red,out}} := F_{\mathrm{red,in}} + \delta_{2,\mathrm{red}} + \delta_{3,\mathrm{red}}$, and $F_{\mathrm{soft,out}} := F_{\mathrm{soft,in}} + \delta_{2,\mathrm{soft}} + \delta_{3,\mathrm{soft}}$ conserve total bolometric flux identically,*

$$
  F_{\mathrm{blue,out}} + F_{\mathrm{red,out}} + F_{\mathrm{soft,out}} \;=\; F_{\mathrm{blue,in}} + F_{\mathrm{red,in}} + F_{\mathrm{soft,in}},
$$

*while simultaneously depleting the super-Balmer blue continuum ($F_{\mathrm{blue,out}} < F_{\mathrm{blue,in}}$) and amplifying the red-side Balmer flux ($F_{\mathrm{red,in}} < F_{\mathrm{red,out}}$) without dust absorption.*

Let $R$ be a commutative ring with $30 \in R^{\times}$ (i.e. $\mathrm{char}(R) \nmid 30$). Let $x_j$, $j\in\{0,\dots,4\}$, be the degree-$1$ homogeneous generators of the graded polynomial algebra $R[x_0,\dots,x_4]$ on $\mathbb{P}^4_R$. **:defterm[Bring's surface]{#brings-surface}** is the algebraic variety

$$
  \Sigma_4 =  \mathrm{Proj}\!\left(
    R[x_0,\dots,x_4]\Big/\bigl(\textstyle\sum x_j,
    \textstyle\sum x_j^2, \textstyle\sum x_j^3\bigr)
  \right),
$$

defined by the vanishing of the first three power sums. Over every commutative ring $R$, the Koszul complete-intersection identity $(1 - t)^3 (1 + 2t + 2t^2 + t^3) = (1 - t)(1 - t^2)(1 - t^3)$ factors the Hilbert--Poincaré series of $\Sigma_4$ identically as

$$
  H_{\mathrm{Bring}}(t) \;=\; \frac{(1 - t)(1 - t^2)(1 - t^3)}{(1 - t)^5} \;=\; \frac{1 + 2t + 2t^2 + t^3}{(1 - t)^2} \;=\; \frac{H_{H_3}(t)}{(1 - t)^2},
$$

pairing the three-strand Hecke Poincaré polynomial $H_{H_3}(t)$ in the numerator with the two-letter quadratic Koszul Euler factor $(1 - t)^2$ in the denominator ($h^0(\mathcal{O}_{\Sigma_4}(k)) = 6k - 3$ for all $k \ge 2$, degree $6$, arithmetic genus $4$, the unique minimal-positive-genus curve in the symmetric complete-intersection family $\{e_1 = \dots = e_m = 0\} \subset \mathbb{P}^{m+1}$).

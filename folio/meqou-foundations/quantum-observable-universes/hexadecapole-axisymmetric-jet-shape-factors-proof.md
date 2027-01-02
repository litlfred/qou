The idea is that a shape with no monopole part changes every energy only at second order, so each claim is one coefficient of $b^2$. Two integrals give all of them. Since $P = 8P_4$ and $\int_{-1}^1 P_4^2\,dx = \tfrac{2}{9}$, one has $\int_{-1}^1 P^2\,dx = \tfrac{128}{9}$, and $\int_{-1}^1 P\,dx = 0$. By Legendre's equation, $\int_{-1}^1 (1 - x^2)P'(x)^2\,dx = 4\cdot 5\int_{-1}^1 P^2\,dx = \tfrac{2560}{9}$; the formal proof finds the same number from the moments. Put $R_0 = 1$.

**Item 1.** Modulo $b^3$, $r^3 = 1 + 3bP + b^2(3c + 3P^2)$. The linear term integrates to $0$, and the second-order term to $6c + \tfrac{128}{3} = \tfrac{2}{3}(9c + 64)$. So the volume is unchanged exactly when the radius shrinks by $c = -\tfrac{64}{9}$.

**Item 2.** The surface integrand is $r\sqrt{r^2 + (1 - x^2)(bP')^2}$. Because $b^3 = 0$, the root is $r + \tfrac{1}{2}b^2(1 - x^2)P'^2$, so
$$
  2r\sqrt{r^2 + (1 - x^2)(bP')^2} \;=\; 2 + 4bP + b^2\bigl(4c + 2P^2 + (1 - x^2)P'^2\bigr).
$$
The constant term integrates to $4$ and the second-order term to $8c + \tfrac{256}{9} + \tfrac{2560}{9} = 8c + \tfrac{2816}{9}$. At $c = -\tfrac{64}{9}$ this is $256 = 64 \cdot 4$. The slope term is large enough to outweigh the smaller radius, so the area grows.

**Item 3.** Modulo $b^3$, $R_1^5 = 1 + 5cb^2$, $\langle h\rangle = 0$ and $\langle h^2\rangle = \tfrac{64}{9}b^2$. Hence $45\,\hat{E} = 3 + \bigl(15c + \tfrac{640}{9}\bigr)b^2 = 3 - \tfrac{320}{9}b^2$ at $c = -\tfrac{64}{9}$. Dividing by $3$ gives the factor $1 - \tfrac{320}{27}b^2 = 1 - \tfrac{5}{27}\alpha_4^2$.

**Item 4.** Add the two: $E_s(1 + \alpha_4^2) + E_{\mathrm{pot}}(1 - \tfrac{5}{27}\alpha_4^2) - E_s - E_{\mathrm{pot}} = (E_s - \tfrac{5}{27}E_{\mathrm{pot}})\alpha_4^2$. The square of a nonzero amplitude is positive, so the sign is that of $27E_s - 5E_{\mathrm{pot}}$.

**Item 5.** With both shapes present, a term that contains both amplitudes comes from a product $P_2P_4$ in the volume, the surface and $\langle h^2\rangle$, or from $(1 - x^2)P_2'P_4'$ in the surface. Up to scale the two integrands are $-3 + 39x^2 - 125x^4 + 105x^6$ and $-360x^2 + 1200x^4 - 840x^6$, and both integrate to $0$. So there is no mixed term at second order. $\square$

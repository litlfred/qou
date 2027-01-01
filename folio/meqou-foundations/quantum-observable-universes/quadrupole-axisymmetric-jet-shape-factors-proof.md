Normalise $R_0 = 1$; every geometric functional scales homogeneously in $R_0$ and the azimuthal factor $2\pi$ cancels out of each ratio.

**Jet square-root identity.** Modulo $b^3 = 0$, every element $1 + b\,u$ satisfies
$$
  \bigl(2(1 + b\,u) + b^2 w\bigr)^2 \;=\; 4(1 + b\,u)^2 + 4b^2 w,
$$
because the cross-term $4b^3 u w$ and quartic term $b^4 w^2$ vanish modulo $b^3$; dividing by $4$ gives $\sqrt{(1 + b\,u)^2 + b^2 w} = 1 + b\,u + \tfrac{1}{2}b^2 w$.

**Item 1 (Volume).** Modulo $b^3$, $r(x)^3 = 1 + 3b\,P(x) + b^2\bigl(3c + 3P(x)^2\bigr)$. Applying the even-quartic functional gives $\int_{-1}^1 P(x)\,dx = 0$ and $5\int_{-1}^1 P(x)^2\,dx = 8$, so $5\int_{-1}^1 (3c + 3P(x)^2)\,dx = 30c + 24 = 6(5c + 4)$, which vanishes if and only if $5c + 4 = 0$.

**Item 2 (Surface area).** With $x = \cos\theta$, $r_\theta^2 = (1 - x^2)r'(x)^2 = 36b^2 x^2(1 - x^2)$. Applying the jet square-root identity with $1 + b\,u = r$ and $w = 36x^2(1 - x^2)$ gives
$$
  2r\sqrt{r^2 + r_\theta^2} \;=\; 2 + 4b\,P(x) + b^2\bigl(4c + 2P(x)^2 + 36x^2(1 - x^2)\bigr).
$$
The constant term integrates to $4$, the linear term to $0$, and using $15\int_{-1}^1 x^2(1 - x^2)\,dx = 4$ together with $5\int_{-1}^1 P^2\,dx = 8$ gives
$$
  5\int_{-1}^{1}\bigl(4c + 2P(x)^2 + 36x^2(1 - x^2)\bigr)\,dx \;=\; 40c + 16 + 48 \;=\; 8(5c + 4) + 32.
$$
At $5c + 4 = 0$ this equals $32 = 8 \cdot 4$, so the $b^2$ ratio to the constant term $4$ is $\tfrac{32}{5 \cdot 4} = \tfrac{8}{5}$.

**Items 3 and 4 (Potential and stiffness).** Modulo $b^3$, $(1 + c\,b^2)^5 = 1 + 5c\,b^2$, $\langle h \rangle = b\langle P \rangle = 0$, and $\langle h^2 \rangle = b^2\langle P^2 \rangle = \tfrac{4}{5}b^2$. Normalising the spherical reference to $15\,\hat{E}_0 = 1$, substituting into $15\,\hat{E} = R_1^5 + 5R_1^4\langle h \rangle + 4\langle h^2 \rangle$ gives $1 + \bigl(5c + \tfrac{16}{5}\bigr)b^2$; at $c = -\tfrac{4}{5}$, the quadratic coefficient is $-4 + \tfrac{16}{5} = -\tfrac{4}{5}$, proving item 3. Adding $E_s(1 + \tfrac{8}{5}b^2) + E_{\mathrm{pot}}(1 - \tfrac{4}{5}b^2) - (E_s + E_{\mathrm{pot}}) = \tfrac{1}{5}(8E_s - 4E_{\mathrm{pot}})b^2 = (\tfrac{2}{5}E_s - \tfrac{1}{5}E_{\mathrm{pot}})\alpha_2^2$ proves item 4. $\square$

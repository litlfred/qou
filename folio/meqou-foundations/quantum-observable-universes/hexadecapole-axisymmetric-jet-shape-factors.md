Let $b^3 = 0$ in a commutative $\mathbb{Q}$-algebra, and consider the axisymmetric body whose polar radius as a function of $x = \cos\theta \in [-1, 1]$ is
$$
  r(x) \;=\; R_0\bigl(1 + c\,b^2 + b\,P(x)\bigr), \qquad P(x) := 35x^4 - 30x^2 + 3 = 8P_4(x),
$$
with hexadecapole amplitude $\alpha_4 := 8b$. This is the next even shape after [the quadrupole](#prop:quadrupole-axisymmetric-jet-shape-factors).

1. *(Volume.)* The body has the volume of the ball of radius $R_0$ modulo $b^3$ if and only if $9c + 64 = 0$.
2. *(Surface area.)* When $9c + 64 = 0$, the surface area is $S = S_0(1 + 64\,b^2) = S_0(1 + \alpha_4^2)$.
3. *(Inverse-distance self-energy.)* Write the body as a uniform ball of radius $R_1 = R_0(1 + c\,b^2)$ with an $\ell = 4$ surface layer of thickness $h(x) = R_0\,b\,P(x)$, whose energy is $45\,\hat{E} = 3(R_1/R_0)^5 + 15(R_1/R_0)^4\langle h/R_0\rangle + 10\langle(h/R_0)^2\rangle$ with $\langle\cdot\rangle = \tfrac{1}{2}\int_{-1}^1 \cdot\,dx$ \cite{jackson1999}. When $9c + 64 = 0$, the energy is $E_{\mathrm{pot}} = E_{\mathrm{pot},0}\bigl(1 - \tfrac{5}{27}\alpha_4^2\bigr)$.
4. *(Cost.)* With surface weight $E_s$ and potential weight $E_{\mathrm{pot}}$, the energy changes by $\Delta E = \bigl(E_s - \tfrac{5}{27}E_{\mathrm{pot}}\bigr)\alpha_4^2$. For $\alpha_4 \neq 0$ over an ordered ring this is positive if and only if $5E_{\mathrm{pot}} < 27E_s$.
5. *(No mixing.)* If the body has a quadrupole part as well, the two second-order energies add: the integrals of $P_2P_4$ and of $(1 - x^2)P_2'P_4'$ over $[-1, 1]$ vanish.

*Scope.* The coefficients $1$ and $\tfrac{5}{27}$ are the case $\ell = 4$ of the classical formula \cite{bohr-wheeler1939,hasse-myers1988}. The decomposition in item 3 is cited, not proved here. In the formal proof the integral enters only through its moments $\int_{-1}^1 x^{2k}\,dx = \tfrac{2}{2k+1}$ for $k \le 4$.

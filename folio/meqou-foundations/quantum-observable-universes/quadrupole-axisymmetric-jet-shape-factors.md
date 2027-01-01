Let $b$ be a deformation parameter satisfying $b^3 = 0$ in a commutative $\mathbb{Q}$-algebra (or modulo $b^3$), and consider the axisymmetric body whose polar radius as a function of $x = \cos\theta \in [-1, 1]$ is
$$
  r(x) \;=\; R_0\bigl(1 + c\,b^2 + b\,P(x)\bigr), \qquad P(x) := 3x^2 - 1 = 2P_2(x),
$$
with quadrupole amplitude $\alpha_2 := 2b$ and second-order radial offset $c\,b^2$ \cite{bohr-wheeler1939,hasse-myers1988}. Under the even-quartic polar integral functional $15\int_{-1}^{1}(a_0 + a_2 x^2 + a_4 x^4)\,dx = 30a_0 + 10a_2 + 6a_4$:

1. *(Volume conservation.)* The body has the same volume as the ball of radius $R_0$ modulo $b^3$ if and only if $5c + 4 = 0$.
2. *(Surface area.)* When $5c + 4 = 0$, the first-order surface change vanishes and the surface area equals $S = S_0\bigl(1 + \tfrac{8}{5}b^2\bigr) = S_0\bigl(1 + \tfrac{2}{5}\alpha_2^2\bigr)$, where $S_0 = 4\pi R_0^2$.
3. *(Inverse-distance harmonic self-energy.)* Under the classical harmonic shell-and-layer decomposition \cite{jackson1999} of a uniform ball of radius $R_1 = R_0(1 + c\,b^2)$ dressed by an $\ell = 2$ surface layer of thickness $h(x) = R_0\,b\,P(x)$ ($15\,\hat{E} = (R_1/R_0)^5 + 5(R_1/R_0)^4\langle h/R_0\rangle + 4\langle(h/R_0)^2\rangle$ with angular mean $\langle\cdot\rangle = \tfrac{1}{2}\int_{-1}^1 \cdot\,dx$), imposing $5c + 4 = 0$ gives $E_{\mathrm{pot}} = E_{\mathrm{pot},0}\bigl(1 - \tfrac{4}{5}b^2\bigr) = E_{\mathrm{pot},0}\bigl(1 - \tfrac{1}{5}\alpha_2^2\bigr)$.
4. *(Quadrupole stiffness.)* Combining surface weight $E_s$ and inverse-distance potential weight $E_{\mathrm{pot}}$ gives $\Delta E = \tfrac{1}{5}(8E_s - 4E_{\mathrm{pot}})b^2 = \bigl(\tfrac{2}{5}E_s - \tfrac{1}{5}E_{\mathrm{pot}}\bigr)\alpha_2^2$, which is strictly positive for $\alpha_2 \neq 0$ if and only if $E_{\mathrm{pot}} < 2E_s$ \cite{hasse-myers1988}.

*Scope.* The algebraic identities hold over any commutative ring equipped with a polar-mean functional satisfying $15\,I(a_0, a_2, a_4) = 30a_0 + 10a_2 + 6a_4$, with the Archimedean interval integral over $[-1, 1]$ providing the real realisation. Item 3 is conditional on the cited classical harmonic shell-and-layer decomposition \cite{jackson1999}.

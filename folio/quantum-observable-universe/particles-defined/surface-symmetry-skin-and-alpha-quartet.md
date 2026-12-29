Let $R$ be a commutative ring (an algebraic system with associative addition and commutative multiplication). Write $K_{\mathrm{kin}}(D) = D^2$ for the Fermi-gas kinetic symmetry numerator and $W_{\mathrm{pot}}(D) = D(D + 2)$ for the potential numerator, whose shape and coefficient are a Reading (virial), not derived (it is $4T(T+1)$, not the $\mathrm{SU}(4)$ Casimir $T(T+4)$ \cite{wigner1937}), with $L_{\mathrm{lump}}(D) = 2 W_{\mathrm{pot}}(D)$ and $L_{\mathrm{2ch}}(D) = K_{\mathrm{kin}}(D) + W_{\mathrm{pot}}(D) = 2 D^2 + 2 D$. Write $\mathcal{F}_{\mathrm{FS}}(z) = z^4 - z^3$ for the cleared Fermi-hole exchange excess, $E_{\mathrm{def}}(S, C, b_{\mathrm{eq}}, b) = S + 2 C b_{\mathrm{eq}} b - C b^2$ for the quadratic deformation functional, and $u(f) = 4 f(1 - f)$ for the open-subshell pair-condensation envelope \cite{bardeen-cooper-schrieffer1957,mayer1949}. Finally, write $P_1(f) = 1 - 6 f(1 - f)$ and $P_2(f) = -4 f(1 - f)(1 - 2 f)$ for the first two Strutinsky polynomials \cite{strutinsky1967}, with antiderivatives $F_1(f) = f - 3 f^2 + 2 f^3$, $F_2(f) = -2 f^2 + 4 f^3 - 2 f^4$, and $F_{12}(f) = -2 f^2 + 12 f^3 - 26 f^4 + 24 f^5 - 8 f^6$.

1. **Two-component isobaric steps and Danielewicz $\alpha$-peel skin softening.** For every $D \in R$, stepping $D \mapsto D - 2$ satisfies
   $$
     K_{\mathrm{kin}}(D) - K_{\mathrm{kin}}(D - 2) = 4 D - 4,
     \qquad
     W_{\mathrm{pot}}(D) - W_{\mathrm{pot}}(D - 2) = 4 D,
   $$
   $$
     \bigl(L_{\mathrm{lump}}(D) - L_{\mathrm{lump}}(D - 2)\bigr)
     - \bigl(L_{\mathrm{2ch}}(D) - L_{\mathrm{2ch}}(D - 2)\bigr) = 4,
     \qquad
     K_{\mathrm{kin}}(1) - K_{\mathrm{kin}}(-1) = 0.
   $$
   For every $(Z, N) \in \mathbb{Z}^2$, the integer difference satisfies $(N - 2) - (Z - 2) = N - Z$. If $R$ is a strict linearly ordered commutative ring (equipped with a translation- and positive-product-preserving total order) and $0 < S_{\mathrm{prev}} < S_{\mathrm{curr}}$ with $0 < C_{\mathrm{sym}}$ \cite{myers-swiatecki1969,danielewicz2003}, then
   $$
     4 < (A + S_{\mathrm{curr}}) - \bigl((A - 4) + S_{\mathrm{prev}}\bigr) = 4 + (S_{\mathrm{curr}} - S_{\mathrm{prev}}),
     \qquad
     4 C_{\mathrm{sym}} < \Bigl[(A + S_{\mathrm{curr}}) - \bigl((A - 4) + S_{\mathrm{prev}}\bigr)\Bigr] C_{\mathrm{sym}}.
   $$
2. **Self-interaction-free Fock--Slater excess and Myers--Swiatecki neutron-skin volume balance.** The exchange excess satisfies $\mathcal{F}_{\mathrm{FS}}(0) = \mathcal{F}_{\mathrm{FS}}(1) = 0$ and $\mathcal{F}_{\mathrm{FS}}(z) = z^3(z - 1)$, with $0 < \mathcal{F}_{\mathrm{FS}}(z)$ for all $z \ge 2$ \cite{nolen-schiffer1969}. For any $A, D, R_0, \delta_{\mathrm{skin}} \in R$ with $0 < D < A$ and $0 < \delta_{\mathrm{skin}}$,
   $$
     (A - D)\bigl(R_0 - (A + D)\delta_{\mathrm{skin}}\bigr)
     + (A + D)\bigl(R_0 + (A - D)\delta_{\mathrm{skin}}\bigr)
     = 2 A R_0,
     \qquad
     R_0 - (A + D) D\,\delta_{\mathrm{skin}} < R_0.
   $$
3. **Orthogonal $k \in \{1, 2\}$ Strutinsky polynomials and discrete Hellmann--Feynman midpoint cancellation.** The endpoint values satisfy $P_1(0) = P_1(1) = 1$ and $P_2(0) = P_2(1) = 0$. The Taylor remainders satisfy $F_1(f + h) - F_1(f) \equiv h\,P_1(f) \pmod{h^2}$, $F_2(f + h) - F_2(f) \equiv h\,P_2(f) \pmod{h^2}$, and $F_{12}(f + h) - F_{12}(f) \equiv h\,P_1(f)P_2(f) \pmod{h^2}$, with
   $$
     F_1(1) - F_1(0) = 0,
     \qquad
     F_2(1) - F_2(0) = 0,
     \qquad
     F_{12}(1) - F_{12}(0) = 0.
   $$
   Furthermore, $E_{\mathrm{def}}(S_i, C_i, b_{\mathrm{eq}}, b_{\mathrm{eq}}) - E_{\mathrm{def}}(S_i, C_i, b_{\mathrm{eq}}, b) = C_i(b - b_{\mathrm{eq}})^2$, and for $b_i = b_{\mathrm{mid}} - \delta$, $b_f = b_{\mathrm{mid}} + \delta$,
   $$
     \bigl[E_{\mathrm{def}}(S_f, C_f, b_f, b_f) - E_{\mathrm{def}}(S_i, C_i, b_i, b_i)\bigr]
     - \bigl[E_{\mathrm{def}}(S_f, C_f, b_f, b_{\mathrm{mid}}) - E_{\mathrm{def}}(S_i, C_i, b_i, b_{\mathrm{mid}})\bigr]
     = (C_f - C_i)\,\delta^2.
   $$
4. **Surface $K_4$ quartet closure vanishing and pre-lead vs.\ post-lead peel dichotomy.** The envelope $u(f) = 4 f(1 - f)$ satisfies $u(0) = u(1) = 0$, $u(1 - f) = u(f)$, $1 - u(f) = (1 - 2 f)^2$, and $u(f') - u(f) = 4(f - f')(f + f' - 1)$. For $0 \le f \le 1$, the bounds $0 \le u(f) \le 1$ hold; moreover, $f' < f$ gives $0 < u(f') - u(f)$ when $1 < f + f'$ and $u(f') - u(f) < 0$ when $f + f' < 1$.

**Historical note.** The Hellmann–Feynman theorem named in item 3 was proved earlier by Güttinger \cite{guttinger1932} and by Pauli.

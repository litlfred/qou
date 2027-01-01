Let $\mathbf{C}$ be a preadditive monoidal category equipped with a coalgebra and normalized bi-invariant Haar datum $(A, \eta, \Delta, \varepsilon, h)$ modelling the function Hopf algebra of Woronowicz \cite{woronowicz1987-twisted-su2,woronowicz1989}, Vaksman and Soibelman \cite{vaksman-soibelman1988,vaksman-soibelman1990}, and Levendorskii and Soibelman \cite{levendorskii-soibelman1991} over the base quantum sphere of Podleś \cite{podles1987}, and let $E$ be an $R$-algebra over a commutative ring $R$, coordinate-free and without field inversion.

1. **Coalgebra left-invariant transport and internal Haar--Frobenius spinor idempotent.** For every functional $\varphi \colon A \to \emptystrand$ in $\mathbf{C}$, define the left-invariant coalgebra shift $X_\varphi := \rho_A \circ (\mathrm{id}_A \otimes \varphi) \circ \Delta \colon A \to A$, and for $\psi, \varphi \colon A \to \emptystrand$ define the convolution functional $\psi \star \varphi := \rho_{\emptystrand} \circ (\psi \otimes \varphi) \circ \Delta \colon A \to \emptystrand$. Then
   $$
   X_\varepsilon = \mathrm{id}_A, \qquad X_h \circ X_h = X_h, \qquad X_\psi \circ X_\varphi = X_{\psi \star \varphi}.
   $$
   Moreover, for any rank-two orthogonal Haar--Frobenius state--costate pair $(u_\pm \colon \emptystrand \to A,\; v_\pm \colon A \to \emptystrand)$ satisfying $v_+ \circ u_+ = \mathrm{id}_{\emptystrand}$, $v_- \circ u_- = \mathrm{id}_{\emptystrand}$, and $v_- \circ u_+ = 0 = v_+ \circ u_-$, the sum $\Pi_{1/2} := u_+ \circ v_+ + u_- \circ v_- \colon A \to A$ is idempotent, and the internal spinor tensor endomorphism $e_{\mathrm{spin}} := \mathrm{id}_A \otimes \Pi_{1/2} \colon A \otimes A \to A \otimes A$ satisfies $e_{\mathrm{spin}} \circ e_{\mathrm{spin}} = e_{\mathrm{spin}}$.

2. **Radical-free Woronowicz three-dimensional zero-drift $q$-Kostant and $q$-Levi-Civita Dirac identities.** Let $P \in E$ be a chiral projector ($P^2 = P$, $Q := 1 - P$), let $q_2, q_2^{-1} \in R$ satisfy $q_2 q_2^{-1} = 1$, and let $\partial_0, D_+, D_- \in E$ satisfy $P \partial_0 = \partial_0 P$, $P D_+ = D_+ = D_+ Q$, $Q D_- = D_- = D_- P$, and the three-dimensional calculus $q$-commutation laws
   $$
   \partial_0 D_+ - q_2^{-2} D_+ \partial_0 = q_2^{-1} D_+, \qquad D_- \partial_0 - q_2^{-2} \partial_0 D_- = q_2^{-1} D_-.
   $$
   In the four-parameter first-order family $D_q^{3\mathrm{D}}(\alpha_+, \alpha_-, \beta_+, \beta_-) := (\alpha_+ + \beta_+ \partial_0) P + (\alpha_- + \beta_- \partial_0) Q + D_+ + D_-$ comparing the cubic operator of Kostant \cite{kostant1999} with the equivariant spinor lifts of Dąbrowski and Sitarz \cite{dabrowski-sitarz2003} and of Dąbrowski, Landi, Sitarz, van Suijlekom, and Várilly \cite{dabrowski-landi-sitarz-vansuijlekom-varilly2005}, the $q$-Kostant specialization $D_{q,\mathrm{Kostant}}^{3\mathrm{D}} := D_q^{3\mathrm{D}}(1, 1, -2 q_2, 2 q_2^{-1})$ eliminates both off-diagonal first-order Reeb drift blocks identically,
   $$
   P \bigl(D_{q,\mathrm{Kostant}}^{3\mathrm{D}}\bigr)^2 Q = 0, \qquad Q \bigl(D_{q,\mathrm{Kostant}}^{3\mathrm{D}}\bigr)^2 P = 0,
   $$
   and the fraction-free doubled $q$-Levi-Civita operator $2 D_{q,\mathrm{LC}}^{3\mathrm{D}} := 2 D_{q,\mathrm{Kostant}}^{3\mathrm{D}} + 1$ satisfies
   $$
   \bigl(2 D_{q,\mathrm{LC}}^{3\mathrm{D}} - 1\bigr)^2 = 4 \bigl(D_{q,\mathrm{Kostant}}^{3\mathrm{D}}\bigr)^2.
   $$
   At the classical limit $q_2 = 1$, for every integer spherical polynomial degree $n = 2 j_{\mathrm{SU}(2)} \in R$ and doubled magnetic weight $\mu = 2 m_{\mathrm{SU}(2)} \in R$, the classical Kostant Casimir polynomial $\Lambda_{\mathrm{Kostant}}(n, \mu; 1) := (1 - \mu)^2 + (n + \mu)(n - \mu + 2)$ equals $(n + 1)^2$ independently of $\mu$, and the cleared doubled Levi-Civita characteristic polynomial factors without square roots or fitted parameters as
   $$
   (\Lambda_{2\mathrm{LC}} - 1)^2 - 4\,\Lambda_{\mathrm{Kostant}}(n, \mu; 1) = \bigl(\Lambda_{2\mathrm{LC}} - (2n + 3)\bigr)\bigl(\Lambda_{2\mathrm{LC}} + (2n + 1)\bigr), \qquad (2n + 3)^2 = 4 n(n + 3) + 9.
   $$

3. **Quillen--Bismut $\mathbb{Z}_2$-graded superconnection square.** Let $\Gamma \in E$ satisfy $\Gamma^2 = 1$, let $D, F_{\mathrm{curv}} \in E$ be $\Gamma$-odd ($\Gamma D + D \Gamma = 0$ and $\Gamma F_{\mathrm{curv}} + F_{\mathrm{curv}} \Gamma = 0$), and for $q_{\mathrm{inv}}, \hbar_q, m \in R$ form the $q$-deformed superconnection of Quillen \cite{quillen1985}, Bismut \cite{bismut1986}, and Bismut and Zhang \cite{bismut-zhang1992} extending the spinor square of Lichnerowicz \cite{lichnerowicz1963} for [the categorical Dirac operator](#def:categorical-dirac-operator):
   $$
   \mathbb{A}_q := q_{\mathrm{inv}} D + (\hbar_q m)\Gamma + F_{\mathrm{curv}}.
   $$
   Then $\mathbb{A}_q^2$ is $\Gamma$-even and decomposes as
   $$
   \mathbb{A}_q^2 = q_{\mathrm{inv}}^2 D^2 + (\hbar_q m)^2 \cdot 1 + q_{\mathrm{inv}} (D F_{\mathrm{curv}} + F_{\mathrm{curv}} D) + F_{\mathrm{curv}}^2,
   $$
   and for every cyclic $R$-linear trace $\tau \colon E \to R$ ($\tau(a b) = \tau(b a)$) and every $Y \in E$, the $\mathbb{Z}_2$-graded supertrace $\mathrm{str}_\tau(X) := \tau(\Gamma X)$ satisfies $\mathrm{str}_\tau(D Y + Y D) = 0$.

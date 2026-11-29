Due to (Rmk. 1) we will need to redefine the notion for a deformation to be skew Poisson and strictly non-commutative.

**Definition 6.2.4.** Let $H$ be a 1-geometric formal group which is isomorphic to $\prod_i H_i$, where $H_i$ are one dimensional formal groups. Choose a coordinate $x_i$ for each $H_i$ and define $X := \{\delta_{x_i^{p^r}} \mid 1\le i\le n,\ r\ge 0\}$ and let $\iota_<\colon\mathrm{Dist}(H)\hookrightarrow TX$ be as in [Remark 5.2.1](#rem:dist-quotient-setup). Let $\star_1$ be first order deformation data on $\mathrm{Dist}(H)$.

**6.2.4.1** We say $\star_1$ is *skew Poisson* if:

(a) the set $\{F_\eta,\ G_{\eta,\zeta} := \eta\zeta - \zeta\eta - \iota_<(\star_1(\eta,\zeta)) \mid \eta > \zeta\in X\}$ forms a Gröbner–Shirshov basis for the ideal it generates in $TX$;

(b) recalling the multiplicative basis of (Def. 2), we have that the bi-derivation law

$$
\star_1(\delta^I_<\cdot\delta^J_<, \delta^K_<) = \delta^I_<\cdot\star_1(\delta^J_<, \delta^K_<) + \star_1(\delta^I_<, \delta^K_<)\cdot\delta^J_< \tag{6.2.4.1.1}
$$

holds whenever $\binom{I+J}{I}\ne 0$.

**6.2.4.2** Suppose that $\star_1$ is skew Poisson. We say that $\star_1$ is *strictly non-commutative* with respect to $X$ if $\star_1(\eta,\zeta) = \star_1(\zeta,\eta) \Longrightarrow \star_1(\eta,\zeta) = 0$ for all $\eta,\zeta\in X$. Note that in particular $\star_1 = 0$ is strictly non-commutative.

Denote by $q$ the quotient map $q\colon TX\to C_x$.

> **Erratum E6.11.** "(Rmk. 1)" is [Remark 6.2.1](#rem:no-biderivation), 6.2.1.1; "(Def. 2)" is [Definition 5.1.2](#def:multiplicative-basis), 5.1.2.2. With 6.2.4.2 the note "$\star_1 = 0$ is strictly non-commutative" is now true, which repairs the contradiction in [Definition 3.2.4](#def:first-order-conditions), 3.2.4.2. Only the left-slot law is required in (6.2.4.1.1).

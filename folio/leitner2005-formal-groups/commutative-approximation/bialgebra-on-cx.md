**6.2.10.1.** We impose a $k$-bialgebra structure on $C_x$ as follows. We first consider the restriction of the co-multiplication $\Delta$ on $\mathrm{Dist}(G)$ to the set $X$,

$$
X\xrightarrow{\ \Delta\ }\mathrm{Dist}(G)\otimes\mathrm{Dist}(G)\xrightarrow{\ \iota_<\otimes\iota_<\ } TX\otimes TX,
$$

which induces a $k$-algebra map $\tilde\Delta\colon TX\to TX\otimes TX$. Let us denote the quotient map $q\colon TX\to C_x$. To show that this descends to a $k$-algebra map $C_x\to C_x\otimes C_x$, we must verify first that $q\otimes q\circ\tilde\Delta(\eta\zeta - \zeta\eta) = 0$, which is trivial as $C_x$ is a quotient of the symmetric algebra on $X$. Second, we must verify that $q\otimes q\circ\tilde\Delta(\eta^p - R_<(\eta)) = 0$. This follows immediately from the assumption of geometric coordinates $x_i$, which imply that $\mathrm{Dist}(H_i)$ forms a commutative $k$-sub-bialgebra of $\mathrm{Dist}(G)$.

**6.2.10.2.** Our final step is to give a DVPS structure to $C_x$. For this we use the $k$-module isomorphism $\Gamma_<^{-1}\colon k\langle\delta^J_<\rangle\to k\langle\delta_I\rangle$ of (Rmk. 1). Again, by the assumption that $\mathrm{Dist}(H_i)$ is a $k$-sub-bialgebra of $\mathrm{Dist}(G)$ it follows that $\Gamma_<$ restricts to a $k$-module isomorphism of $\mathrm{Dist}(H_i)$, so that under this identification we have $\Delta(\delta_{x_i^n}) = \sum_{a+b=n}\delta_{x_i^a}\otimes\delta_{x_i^b}$. Denote by $\star$ the multiplication of $\mathrm{Dist}(G)$. For a general multi-index $I$ we note that in $\mathrm{Dist}(G)$ we have by definition $\delta^I_< = \delta_<^{I_1\epsilon_1}\star\dots\star\delta_<^{I_n\epsilon_n}$, so that

$$
\Delta(\delta^I_<) = \Delta(\delta_<^{I_1\epsilon_1})\star\dots\star\Delta(\delta_<^{I_n\epsilon_n}). \tag{6.2.10.2.1}
$$

As each term $\Delta(\delta_<^{I_i\epsilon_i})$ is expressible in the $<$-expansion as sums of terms of the form $\alpha_{\omega,\omega'}\,\omega\otimes\omega'$, $\alpha_{\omega,\omega'}\in k$, for $\omega$ and $\omega'$ words in $X_i$, it follows that the right hand side of (6.2.10.2.1) is already expressed in terms of its $<$-expression modulo the $F_\eta$'s. In other words, we never had to apply the relations $\eta\zeta - \zeta\eta = \pi(\eta,\zeta)$ when $\pi(\eta,\zeta)\ne 0$. From this it follows that on $C_x$ we have $\Delta(\delta_I) = \sum_{A+B=I}\delta_A\otimes\delta_B$, and thus we have a DVPS structure, and so we may identify $C_x$ as the distribution bialgebra of a commutative formal group, which we denote $H_{x_<}$.

To show that $H_{x_<}$ may be identified with $\mathfrak{g}_c$ as defined at the beginning of this subsection, we will need the following lemma.

> **Erratum E6.19.** "(Rmk. 1)" is [Remark 5.1.4](#rem:change-of-basis-remarks), 5.1.4.1. Typographical: "(Eqn. 6.2.10.2.1) it is already expressed". The step "$\Delta(\delta_I) = \sum_{A+B=I}\delta_A\otimes\delta_B$ on $C_x$" also uses that in $\mathrm{Dist}(G)$ the additive basis element $\delta_I$ is the ordered product $\delta_{x_1^{I_1}}\star\dots\star\delta_{x_n^{I_n}}$, which holds because the coordinates come from the product map $\prod_i H_i\to G$ of [Definition 6.1.1](#def:one-geometric); the thesis does not say this.

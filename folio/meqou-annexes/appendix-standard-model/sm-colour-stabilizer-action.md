**Proposition.** *Let $K$ be a field of characteristic $0$ containing an element $i$ with $i^2 = -1$, and let $\mathfrak{g} \subset \mathrm{End}(K^3)$ be the colour algebra over $K$: the Lie algebra spanned by the action of the stabilizer $\mathfrak{su}(3) = \ker(\mathrm{ev}_e) \subset \mathrm{Der}(\mathbb{O})$ of the unit imaginary octonion $e = e_1$ on its colour triplet. Realise the colour strand of [axiom S0](#meqou-standard-model:def:standard-model) as $W = K^3$. There is an injective Lie map*

$$
  \Phi \colon \mathfrak{g} \longrightarrow \mathrm{End}(W^{\otimes 3}),
  \qquad
  \Phi(x) = x\otimes 1\otimes 1 + 1\otimes x\otimes 1 + 1\otimes 1\otimes x,
$$

*whose image commutes with both strand crossings $\check R_1$, $\check R_2$ at $q = 1$.*

The stabilizer is the Günaydin–Gürsey colour subalgebra \cite{baez2002} \cite{dubois-violette2016}. It is closed under the commutator, because $[D_1,D_2]\,e = D_1(D_2 e) - D_2(D_1 e) = 0$, so it is a Lie subalgebra of $\mathrm{Der}(\mathbb{O}) = \mathfrak{g}_2$. The colour subgroup of $G_2$ fixing $e_7$, acting with the electromagnetic number operator on the minimal left ideals of $\mathbb{C}\otimes\mathbb{O}$, is constructed in \cite[§§6.2, 6.7–6.8]{furey2016}.

The strand $W$ is supplied by the axiom and not derived. A pure colour strand carries no fibre gauge operators, so there is no further condition. At generic $q$ the classical algebra is replaced by the Jimbo action of $U_q(\mathfrak{sl}_3)$, which commutes with both crossings ([the three-strand colour action](#meqou-foundations:prop:rank-three-octonion-and-jimbo-three-strand-commutation)) and whose commutant is exactly the algebra the crossings generate ([the Schur–Weyl commutant](#meqou-foundations:prop:three-strand-sl3-schur-weyl-commutant)). Why the rank-$2$ fibre does not carry it, and what happens when one strand carries flavour and colour together, is in [the remark on strand modules](#rem:sm-colour-strand-module).

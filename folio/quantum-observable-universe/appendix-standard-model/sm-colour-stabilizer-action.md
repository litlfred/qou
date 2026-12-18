Let $\mathfrak{g}$ be the colour algebra: the stabilizer $\mathfrak{su}(3) = \ker(\mathrm{ev}_e) \subset \mathrm{Der}(\mathbb{O})$ of a unit imaginary octonion, the Günaydin–Gürsey colour subalgebra \cite{baez2002} \cite{dubois-violette2016}. It is closed under the commutator, because $[D_1,D_2]\,e = D_1(D_2 e) - D_2(D_1 e) = 0$, so it is a Lie subalgebra of $\mathrm{Der}(\mathbb{O}) = \mathfrak{g}_2$. Let $V_3$ be the model's three-strand state space, with strand crossings $\check R_1, \check R_2$ and the fibre gauge algebra acting on each strand. *The conjecture is that there is an injective Lie map*

$$
  \Phi \colon \mathfrak{g} \longrightarrow \mathrm{End}(V_3)
$$

*whose image commutes with both crossings $\check R_1$, $\check R_2$ and with the fibre gauge algebra.* This is the missing $\mathrm{SU}(3)$ ingredient of [the truncation conjecture](#conj:sm-gauge-truncation) at the infinitesimal level. The colour subgroup of $G_2$ fixing $e_7$, acting with the electromagnetic number operator on the minimal left ideals of $\mathbb{C}\otimes\mathbb{O}$, is constructed in \cite[§§6.2, 6.7–6.8]{furey2016}; what is open is its action on the model's own states.

The three conditions are what give the statement content. An injective *linear* map alone exists as soon as $\dim \mathfrak{g} \le (\dim V_3)^2$, so it says nothing about colour. Commuting with the crossings alone is also too weak. On the single fibre $(\mathbb{Q}^2)^{\otimes 3}$, the operators that commute with the crossings form $\mathrm{End}(V_{3/2}) \oplus \mathrm{End}(V_{1/2})$, of dimensions $16$ and $4$, and $\mathfrak{su}(3)$ embeds in the first block.

**What is proved.** Three cases are settled; which strand module the model uses is left open.

1. *A dimension bound.* Any injective map needs $\dim \mathfrak{g} \le (\dim V_3)^2$. Since $2^2 = 4 < 8 \le 3^2$, an $8$-dimensional colour algebra needs a state space of dimension at least $3$.
2. *The rank-2 fibre fails.* On $(\mathbb{Q}^2)^{\otimes 3}$, at $q = 1$, the operators commuting with the slot swaps and with $\mathfrak{sl}_2$ form a two-dimensional algebra, because $V^{\otimes 3} = S^{(3)} \otimes V_{3/2} \oplus S^{(2,1)} \otimes V_{1/2}$ is multiplicity free. No injective map from the eight-dimensional colour algebra lands there.
3. *A rank-3 colour strand works.* If a strand carries the colour triplet $W = K^3$ with the $\mathfrak{gl}_3$ braiding and no fibre gauge operators, the colour algebra acts on $W^{\otimes 3}$ by $x \mapsto x\otimes 1\otimes 1 + 1\otimes x\otimes 1 + 1\otimes 1\otimes x$. This map is injective, preserves brackets, and commutes with both crossings at $q = 1$. At generic $q$, the commuting operators are the Jimbo action of $U_q(\mathfrak{sl}_3)$ ([the three-strand colour action](#prop:sm-colour-three-strand-action)), whose commutant is exactly the algebra the crossings generate ([the Schur–Weyl commutant](#prop:sm-colour-schur-weyl-commutant)).

The tensor-product reading, in which one strand carries isospin and colour together, is not covered by these cases.

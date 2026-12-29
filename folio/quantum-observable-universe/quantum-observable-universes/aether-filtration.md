Let $R$ be a commutative ring, $s \in R$ a unit and $q = s^2$. Let $A$ be the braided form of $\mathcal{O}_q(\mathrm{SU}(2))$, with the adjoint coaction and the transmuted product $\mathbin{\underline{\cdot}}$ \cite{majid1995}, in the category of comodules of $\mathcal{O}_q(\mathrm{SU}(2))$, as in the [comodule universe](#thm:comodule-universe). For $n \geq 0$ let the *level* $F_n \subset A$ be the span of the ordinary products of at most $n$ generators $u_{ij}$.

1. *Levels are finite.* The level $F_n$ is a subcomodule of $A$, its underlying module is finitely generated and projective, and it has a left and a right dual. Every element of $A$ lies in some $F_n$.
2. *The duals agree.* For $m \leq n$ let $F_n^{\vee} \to F_m^{\vee}$ be the dual of the inclusion $F_m \subset F_n$. On $F_n^{\vee} \otimes F_m$ the evaluation of $F_n$ equals the evaluation of $F_m$ after this map. For $k \leq m \leq n$ the map $F_n^{\vee} \to F_k^{\vee}$ is the composite $F_n^{\vee} \to F_m^{\vee} \to F_k^{\vee}$.
3. *The product adds levels.* The transmuted product restricts to a map of comodules $F_m \otimes F_n \to F_{m+n}$. For the ordinary product, the products of an element of $F_m$ and an element of $F_n$ span $F_{m+n}$.
4. *Separate parts of one level meet at the next.* Let $B$ be the span of the four generators. Then $B \cap F_0 = 0$, and $F_0$ lies in the span of the products of two elements of $B$.
5. *Levels are self-dual.* If every $q^k - 1$, $k \geq 1$, is a unit of $R$, then the Haar pairing $(a, b) \mapsto h(a \mathbin{\underline{\cdot}} b)$ is perfect on every $F_n$.

So $A$ is an increasing union of objects with duals. If $R \neq 0$, the object $A$ itself [has no dual](#prop:objects-with-duals).

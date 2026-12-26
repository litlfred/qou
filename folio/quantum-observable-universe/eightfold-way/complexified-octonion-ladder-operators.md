*Let $R$ be a commutative ring, $R[i] = R[x]/(x^2 + 1)$, and $\mathbb{O}_{R[i]}$ the [octonions](#def:octonion-algebra) with coefficients in $R[i]$, with the multiplication table fixed there. Put*

$$
  \beta_1 = -e_6 + i e_5,\quad \beta_2 = -e_4 + i e_2,\quad \beta_3 = -e_7 + i e_3, \qquad
  \beta_1^\dagger = e_6 + i e_5,\quad \beta_2^\dagger = e_4 + i e_2,\quad \beta_3^\dagger = e_7 + i e_3,
$$

*and let each act on $\mathbb{O}_{R[i]}$ by left multiplication. Let $\Omega_u = 1 + i e_1$, $\Omega_d = 1 - i e_1$ and $G(x) = i(e_1x)$.*

1. *As operators, $\beta_a\beta_b + \beta_b\beta_a = 0$, $\beta_a^\dagger\beta_b^\dagger + \beta_b^\dagger\beta_a^\dagger = 0$ and $\beta_a\beta_b^\dagger + \beta_b^\dagger\beta_a = 4\delta_{ab}$.*
2. *$\beta_a\Omega_u = 0$ for each $a$. The eight elements obtained from $\Omega_u$ by applying distinct $\beta_a^\dagger$, $k$ at a time, satisfy $\sum_a \beta_a^\dagger\beta_a\,x = 4k\,x$. There are $1, 3, 3, 1$ of them for $k = 0, 1, 2, 3$, and those at level $k$ are multiples of $2^k$.*
3. *$G^2 = 1$, $G\Omega_u = \Omega_u$ and $G\Omega_d = -\Omega_d$.*
4. *The $R[i]$-linear maps $A$, with $A e_2 = -e_4$, $A e_4 = e_2$, $A e_5 = e_6$, $A e_6 = -e_5$, and $B$, with $B e_2 = e_4$, $B e_4 = -e_2$, $B e_3 = -e_7$, $B e_7 = e_3$, both zero on the other basis elements, are derivations of the algebra. An element is killed by both exactly when it lies in the span of $1$ and $e_1$.*
5. *If $2 \neq 0$ in $R$, no map $F\colon \mathbb{O}_{R[i]} \to \mathbb{O}_{R[i]}$ that commutes with $G$ satisfies $F(\Omega_u) = \Omega_d$.*

This is Furey's construction of one generation from left multiplication on the complexified octonions \cite{furey2016}, with denominators cleared so that it holds over any commutative ring. There $\Omega_u$ is read as a neutrino, the levels $k = 1, 2, 3$ as an anti-down triplet, an up triplet and a positron. $A$ and $B$ span a Cartan subalgebra of the $\mathfrak{su}(3)$ of derivations that kill $e_1$, the colour algebra of [the octonionic proposition](#prop:color-su3-from-g2).

Items 4 and 5 are obstructions to connecting this model with the rest of the paper. A map from the paper's data into the octonions whose image is killed by $A$ and $B$ reaches only the span of $1$ and $e_1$, that is, no quark. A map that commutes with $G$ cannot send $\Omega_u$ to $\Omega_d$. In Furey's model these two elements label the vacua of the two weak-isospin families, which are separate ideals of the algebra of left multiplications. Inside $\mathbb{O}_{R[i]}$ itself the families are not separate, since $\Omega_d$ is proportional to the state at level $3$ above $\Omega_u$.

> **Scope.** The octonions are an external input, as in [their definition](#def:octonion-algebra), and the particle names belong to Furey's reading. The square root $i$ has to be adjoined, since in an ordered commutative ring no square equals $-1$. The Lean class `FureyTowerFlavourBridgePremise` names a possible bridge by three elements of $\mathbb{O}_{R[i]}$, the first with a nonzero $e_5$ component, and a map that sends $\Omega_u$ to $\Omega_d$ and anticommutes with $G$. The conditions are weak, since complex conjugation $i \mapsto -i$ is already such a map. The class does not connect the elements to the aether, and no instance is given.

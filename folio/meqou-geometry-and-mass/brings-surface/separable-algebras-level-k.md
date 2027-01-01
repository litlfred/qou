Let $K$ be an algebraically closed field and let $\mathcal{C}$ be a $K$-linear monoidal category with finite-dimensional morphism spaces in which idempotents split and every morphism $f$ has a generalised inverse, a morphism $g$ with $f = f g f$. Every semisimple category has this property. Let $k \geq 1$, and suppose that $\mathcal{C}$ contains self-dual objects $L_0 = \emptystrand, L_1, \dots, L_k$ with the fusion rules of quantum $SU(2)$ at level $k$,
$$L_j \otimes L_1 \cong L_{j+1} \oplus L_{j-1} \quad (1 \leq j \leq k), \qquad L_{k+1} = 0.$$

Let $A$ be an algebra in $\mathcal{C}$ that is *connected*, $\dim \operatorname{Hom}(\emptystrand, A) = 1$, and *separable*: the multiplication $A \otimes A \to A$ has a section that is a morphism of bimodules. Suppose that $L_j$ occurs in $A$ only when its conformal weight $h_j = \frac{j(j+2)}{4(k+2)}$ is an integer. Then the multiplicities $m_j = \dim \operatorname{Hom}(L_j, A)$ are $0$ or $1$, and the set $\{j : m_j = 1\}$ is one of the following.

| Type | Level | Labels |
|---|---|---|
| $A$ | every $k$ | $0$ |
| $D$ | $4 \mid k$ | $0, k$ |
| $E_6$ | $k = 10$ | $0, 6$ |
| $E_8$ | $k = 28$ | $0, 10, 18, 28$ |

The condition on the weights holds when $\mathcal{C}$ has a time operator $T$ that acts on $L_j$ by $\zeta^{j(j+2)}$, for a primitive root of unity $\zeta$ of order $4(k+2)$, and $T_A = \mathrm{id}_A$.

This is the list of Kirillov and Ostrik \cite{kirillov-ostrik2002}. It holds without assuming that $A$ is commutative. The proposition does not say that an algebra of each type exists. For type $A$ it is the unit object, type $D$ is [constructed next](#prop:type-d-algebra-level-k), and types $E_6$ and $E_8$ are [constructed after it](#prop:exceptional-algebras-level-k).

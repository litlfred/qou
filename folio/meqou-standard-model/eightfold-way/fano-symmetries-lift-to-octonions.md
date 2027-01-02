The seven imaginary units of the :refterm[octonion algebra]{#octonion-algebra} multiply along the seven lines of the Fano plane. A symmetry of the plane permutes the units, but in general it does not respect the signs of the products. The signs can be repaired unit by unit. They cannot be repaired for all symmetries at once.

Write $V = (\mathbb{Z}/2)^3$ and index the eight units by $V$, with $e_0 = 1$, and with $e_1, \dots, e_7$ at the points
$$(1,0,0),\ (0,1,0),\ (0,0,1),\ (1,1,0),\ (0,1,1),\ (1,1,1),\ (1,0,1).$$
Then $e_a e_b = (-1)^{F(a,b)}\, e_{a+b}$ for a function $F : V \times V \to \mathbb{Z}/2$, and the lines of the Fano plane are the triples of nonzero points with sum $0$. So a symmetry of the plane is the same as an additive bijection $g : V \to V$. Let $R$ be a commutative ring and $\mathbb{O}_R$ the octonion algebra over $R$.

1. *There are $168$ symmetries. For every symmetry $g$ there is a function $s : V \to \mathbb{Z}/2$ such that*
$$
  e_a \longmapsto (-1)^{s(a)}\, e_{g(a)}
$$
*is an automorphism of the algebra $\mathbb{O}_R$, for every $R$. The other functions with this property, for the same $g$, are the $s + \chi$ with $\chi : V \to \mathbb{Z}/2$ additive. So each symmetry has $8$ systems of signs, and there are $1344$ in all. If $2 \ne 0$ in $R$, they give $1344$ different automorphisms, and every automorphism of $\mathbb{O}_R$ that permutes the units $e_a$ up to sign is one of them.*
2. *Let $a, g(a), g^2(a)$ be linearly independent and $g^3(a) = a + g(a) + g^2(a)$. Then the fourth power of every lift of $g$ sends $e_a$ to $-e_a$.*
3. *Let $2 \neq 0$ in $R$. It is not possible to choose one lift for each symmetry so that the lift of a product is the product of the lifts. So the $1344$ lifts form a group that is an extension of $\mathrm{GL}(3, \mathbb{F}_2) \cong \mathrm{PSL}(2,7)$ by $(\mathbb{Z}/2)^3$, and this extension does not split.*
4. *The stabiliser of a point $p$ has order $24$. It acts on the four lines that do not contain $p$, and through this action it is the full symmetric group $S_4$. It is transitive on the six other points, and so on the three lines through $p$, which divide these six points into three pairs.*

Over the real numbers the automorphism group of $\mathbb{O}$ is the compact group $G_2$ \cite{baez2002}. So $\mathrm{PSL}(2,7)$ is a quotient of a subgroup of $G_2$ of order $1344$. That subgroup contains no copy of $\mathrm{PSL}(2,7)$: such a copy is a simple group, so it meets the normal subgroup $(\mathbb{Z}/2)^3$ only in $1$, and it would split the extension. Other subgroups of $G_2$ are isomorphic to $\mathrm{PSL}(2,7)$, for instance inside $\mathrm{SU}(3)$, but they do not permute the units $\pm e_a$.

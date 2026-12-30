The idea is to let the category act on the paths of a Dynkin diagram. Closed paths at one vertex can be composed, and this composition is the multiplication of the algebra. The summands $V_j$ of the algebra are read from the numbers of closed paths. Commutativity is then a statement about the braiding on a few channels, and separability a statement about a sum of quantum dimensions.

*Step 1: diagrams act on paths.* Let $\Gamma$ be the diagram $E_6$ for $k = 10$ and $E_8$ for $k = 28$. Its adjacency matrix has the eigenvalue $\delta$, with an eigenvector $\mu$ whose entries are invertible. The entries are built from quantum integers, and the last eigenvalue equation follows from
$$
\delta^4 - 4\delta^2 + 1 = 0 \ (E_6), \qquad \delta^8 - 7\delta^6 + 14\delta^4 - 8\delta^2 + 1 = 0 \ (E_8). \tag{1}
$$
The polynomial for $E_8$ is the characteristic polynomial of the diagram, and the one for $E_6$ is a factor of it. Both equations hold because the left side times invertible quantum integers is a multiple of $[k+2] = 0$. A planar diagram with $n$ points below and $m$ points above sends functions on the paths with $m$ steps to functions on the paths with $n$ steps. A cup inserts a step and its reverse. A cap sums over the ways to step from $a$ to a neighbour $x$ and back, with the weight $\mu_x / \mu_a$. A closed loop gives the sum of these weights, which is $\delta$ by the eigenvector equation. So the relations of the Temperley–Lieb category hold.

*Step 2: the action passes to the semisimple quotient.* The Jones–Wenzl idempotent on $n$ strands acts on the paths from $a$ to $b$ with $n$ steps as an idempotent of constant rank. The fusion rules give a recursion for the rank, and its solution is the entry $U_n(\Gamma)_{ab}$, where $U_0 = 1$, $U_1 = \Gamma$ and $U_{n+1} = \Gamma U_n - U_{n-1}$. For both diagrams $U_{k+1}(\Gamma) = 0$, because $k + 2$ is the Coxeter number, $12$ or $30$. So the idempotent on $k + 1$ strands acts by zero. All negligible morphisms are obtained from it, by induction on the number of strands, and hence they act by zero as well.

*Step 3: the closed paths represent an algebra.* Fix the vertex $v$ at the tip of the longest arm. For an object $X$, the image of an idempotent on $n$ strands, let $F(X)$ be the module of functions on the closed paths at $v$ with $n$ steps that are fixed by this idempotent. This is a contravariant functor to $R$-modules, and composition of closed paths gives a product $F(X) \otimes F(Y) \to F(X \otimes Y)$. The product is natural and associative, and the constant path is a unit. By step 2 the module $F(V_n)$ is projective of constant rank $U_n(\Gamma)_{vv}$. Computing this number for $0 \leq n \leq k$ gives $1$ for
$$n \in \{0, 6\} \ (E_6), \qquad n \in \{0, 10, 18, 28\} \ (E_8),$$
and $0$ for every other $n$. The module is also stably free, by the fusion rules, and a stably free module of constant rank at most one is free. So $F(V_n)$ is free of rank one or zero.

Let $A$ be the direct sum of the $V_n$ with $F(V_n) \neq 0$. It exists because all these $V_n$ occur in $V_{k/2} \otimes V_{k/2}$ and there are no nonzero morphisms between different ones. The identity of every object is a sum of morphisms that factor through the $V_n$, and the endomorphisms of $V_n$ are the scalars. So $F(X) = \operatorname{Hom}(X, A)$ for all $X$. By the Yoneda lemma the product of $F$ is an associative unital multiplication on $A$. Let $u_n \in F(V_n)$ be a generator. The product $u_n u_n$ restricts to the unit along some morphism $\emptystrand \to V_n \otimes V_n$: a closed path followed by its reverse contracts to the constant path, with an invertible weight.

*Step 4: when elements commute.* The algebra is commutative exactly when, for all summands $V_i$ and $V_j$, the braiding turns $u_j u_i$ into $u_i u_j$. An element over $V_i \otimes V_j$ is determined by its restrictions along the morphisms $V_l \to V_i \otimes V_j$ with $F(V_l) \neq 0$; call these the channels in use. For $i = j \geq 1$ the braiding acts on the channel $V_{2m}$ of $V_i \otimes V_i$ by a scalar $\rho$ with
$$
\rho\, B^{i(i+2)} = (-1)^{i-m} B^{2m(m+1)}, \qquad B = \iota q. \tag{2}
$$
This is proved by induction on $i$. The channel for $i + 1$ is obtained from the one for $i$ by adding a cup of one strand, and the double crossing of the new strand with the old ones is known from the twists of $V_{i+1}$, $V_i$ and $V_1$.

The hypothesis says that $B^{2(k+2)} = -1$. For $E_6$ one has $B^{24} = -1$ and $i = 6$. The channels in use are $m = 0$ and $m = 3$, and (2) gives $\rho = 1$ for both. For $E_8$ one has $B^{60} = -1$. The channels in use are $m = 0, 5, 9$ for $i = 10$ and $i = 18$, and $m = 0$ for $i = 28$. Again (2) gives $\rho = 1$ every time. So each $u_i$ commutes with itself. Everything commutes with the unit, and this finishes the case $E_6$.

*Step 5: different summands of $E_8$.* Write $a = u_{10}$ and $c = u_{28}$. The fusion rules give $V_{28} \otimes V_{10} \cong V_{18}$. The element $c\,a$ generates $F(V_{28} \otimes V_{10})$, since $c$ can be cancelled by pairing it with another $c$. So the elements over $V_{18}$ are the restrictions of multiples of $c\,a$, and moving $c$ past $a$ gives $c\,a$ times a scalar $s$.

Now move $c$ past the product $a\,a$. This gives the factor $s^2$. The channels in use for $a\,a$ are $V_0$, $V_{10}$ and $V_{18}$. On $V_0$ some restriction of $a\,a$ is the unit, so $s^2 = 1$. On $V_{10}$ the product restricts to a multiple of $a$, and on $V_{18}$ to a restriction of a multiple of $c\,a$. The element $c$ passes both with the factor $s$. So $(s^2 - s)\,a\,a$ vanishes on these two channels, and it is a multiple of the evaluation $V_{10} \otimes V_{10} \to \emptystrand$. Put this into the associative law $(a\,a)\,a = a\,(a\,a)$ and close the first two factors with the coevaluation. On one side this makes a loop, which has the value $[11]$, and on the other side it straightens a strand. Since $a$ is a generator,
$$(s^2 - s)\,([11] - 1) = 0.$$
Here (1) gives $[11] = \delta^4 - 2\delta^2 + 1$ and
$$([11] - 1)(-\delta^4 + 5\delta^2 - 4) = 1,$$
so $[11] - 1$ is invertible. Together with $s^2 = 1$ this gives $s = 1$, and $c$ commutes with $a$.

If an element commutes with two others, it commutes with their product. Every element over $V_{18}$ is a restriction of a product of elements over $V_{28}$ and $V_{10}$, so it commutes with $a$ and with $c$. The twists of the four summands are $1$, so the double braiding is trivial on every channel in use, and the order of two elements does not matter. This proves commutativity for $E_8$.

*Step 6: separability.* The multiplication followed by the projection $A \to V_0 = \emptystrand$ is a pairing on $A$. It is nondegenerate, because different summands do not pair and each $u_n$ pairs with itself. By associativity its copairing $e : \emptystrand \to A \otimes A$ is central, $x\,e = e\,x$. The multiplication sends $e$ to the unit times the sum of the loop values of the summands. As the twists and the braiding on the channel $V_0$ are trivial, these are the quantum dimensions $[n+1]$. So $A$ is separable when their sum is invertible. By (1) the sums are
$$1 + [7] = \delta^2 + 1, \qquad 1 + [11] + [19] + [29] = 2\delta^4 - 4\delta^2 + 4,$$
and
$$(\delta^2 + 1)(5 - \delta^2) = 6, \qquad (2\delta^4 - 4\delta^2 + 4)(2\delta^6 - 13\delta^4 + 19\delta^2 + 6) = 30.$$
The numbers $6$ and $30$ are invertible, because they divide $2(k+2)$, which is $24$ or $60$.

*The conditions at a primitive root of unity.* Let $R$ be a field with $2(k+2) \neq 0$, let $\zeta = -q^2$ have order exactly $2(k+2)$, and put $n = k+2$. Then $\zeta^n$ has square $1$ and is not $1$, so $\zeta^n = -1$. With $\delta = q^2 + q^{-2}$ we have $(q^2 - q^{-2})\,[j]\,q^{2j} = q^{4j} - 1 = \zeta^{2j} - 1$. Since $\zeta^2$ has order $n$, the right side is nonzero for $0 < j < n$ and is $0$ for $j = n$. The case $j = 1$ shows that $q^2 - q^{-2} \neq 0$. So $[1], \dots, [k+1]$ are invertible and $[k+2] = 0$. $\blacksquare$

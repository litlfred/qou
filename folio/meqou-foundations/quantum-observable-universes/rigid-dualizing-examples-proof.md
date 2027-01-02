In both cases the complex has one nonzero term. So each condition of the definition can be read on groups $\mathrm{Ext}^i$ of bimodules or modules. The conditions of rigidity and duality hold over every commutative ring. Only the finite injective dimension depends on $R$, and the main step is to compare injective dimension over the algebra with injective dimension over $R$.

**How the conditions read for $W[d]$.** Let $W$ be a bimodule that is projective over $R$, and $W[d]$ the complex with $W$ in degree $-d$. Then $W \otimes_R W$ is also the derived tensor product.

- The complex $W[d] \otimes_R W[d]$ is $W \otimes_R W$ in degree $-2d$, so $R\mathrm{Hom}_{A^e}(A, W[d] \otimes_R W[d])$ has cohomology $\mathrm{Ext}^i_{A^e}(A, W \otimes_R W)$ in degree $i - 2d$. A complex with cohomology in one degree is isomorphic to that cohomology in the derived category. Therefore condition 2 holds if these groups are zero for $i \neq d$ and the group for $i = d$ is $W$ as a bimodule.
- The shifts cancel in $R\mathrm{Hom}_A(W[d], W[d])$, whose cohomology is $\mathrm{Ext}^i_A(W, W)$ in degree $i$. So the first half of condition 3 says that $\mathrm{Ext}^i_A(W, W) = 0$ for $i > 0$ and that every endomorphism of the left module $W$ is right multiplication by exactly one element of $A$. The second half is the same statement for right modules and left multiplication.

**Step 1: induced modules.** Let $L$ be an $R$-algebra that is flat over $R$, let $W$ be a left $L$-module and $M$ an $R$-module. For $i > 0$ the claim is that
$$
\mathrm{Ext}^i_L(L \otimes_R M, W) = 0 \quad\Longleftrightarrow\quad \mathrm{Ext}^i_R(M, W) = 0. \tag{1}
$$
Choose an exact sequence $0 \to K \to F \to M \to 0$ with $F$ free over $R$. Since $L$ is flat, $0 \to L \otimes_R K \to L \otimes_R F \to L \otimes_R M \to 0$ is exact, and $L \otimes_R F$ is free over $L$. Let $i = 1$. The group on the right is zero exactly when every $R$-linear map $K \to W$ extends to $F$, and the group on the left is zero exactly when every $L$-linear map $L \otimes_R K \to W$ extends to $L \otimes_R F$. These two conditions are the same, because $L$-linear maps $L \otimes_R K \to W$ are $R$-linear maps $K \to W$. For $i > 1$ the groups for $M$ are the groups for $K$ in degree $i - 1$, and one uses induction.

By (1), if $W$ has finite injective dimension over $L$, then it has finite injective dimension over $R$. This is the direction "only if" in items 1 and 2: for $L = A$ and $W = \omega$, which is $A$ as an $R$-module, and for $L = B$ and $W = B^*$.

**Step 2: the Koszul complex for every module.** Let $A = \mathcal{O}_q(\mathrm{SU}(2))$ and let $M$ be a left $A$-module. The free resolution of the bimodule $A$ of length $3$, from the proof of [the theorem on $\mathcal{O}_q(\mathrm{SU}(2))$](#thm:rigid-dualizing-oq-su2), gives by $\,\cdot \otimes_A M$ a complex of left $A$-modules
$$
0 \to A \otimes_R M \to (A \otimes_R M)^3 \to (A \otimes_R M)^3 \to A \otimes_R M \to M \to 0. \tag{2}
$$
One needs that it is exact for *every* $M$. If $M$ is projective over $R$, then $A \otimes_R M$ is, as a right module over the Hopf algebra $A$, a direct summand of a sum of copies of $A$, and (2) is exact by the regular sequence $\beta, \gamma, \alpha - 1$. For every $M$ it is exact at $M$ and at the last $A \otimes_R M$, because $\beta, \gamma, \alpha - 1$ generate the kernel of the counit.

For the other places choose an exact sequence $0 \to K \to F \to M \to 0$ of $A$-modules with $F$ free. The complexes (2) for $K$, $F$ and $M$ form an exact sequence of complexes, because $A$ is flat over $R$. The one for $F$ is exact, since $F$ is projective over $R$. Let $v$ be a cycle for $M$ at one of the three remaining places. Lift it to $y$ in the complex for $F$. The boundary of $y$ comes from an element $x$ of the complex for $K$, one place further to the right, and $x$ is a cycle. If the complex for $K$ is exact there, then $x$ is the boundary of some $z$, and $y - z$ is a cycle for $F$, hence a boundary, and so is its image $v$. So exactness at one place for all modules gives exactness at the next place to the left for all modules. One starts at the last $A \otimes_R M$ and go left three times.

**Step 3: injective dimension for the quantum group.** Let $W$ be a left $A$-module of finite injective dimension over $R$, say $\mathrm{Ext}^i_R(M, W) = 0$ for all $M$ and all $i > n$. By (1) the groups $\mathrm{Ext}^i_A(A \otimes_R M, W)$ are zero for $i > n$. Cut (2) into three short exact sequences. Each raises the bound by one, so $\mathrm{Ext}^i_A(M, W) = 0$ for all $i > n + 3$. Hence a left $A$-module has finite injective dimension over $A$ if and only if it has finite injective dimension over $R$. The same holds for right modules, because $A^{\mathrm{op}}$ is isomorphic to $\mathcal{O}_{q^{-1}}(\mathrm{SU}(2))$.

**Step 4: item 1.** Let $W = \omega$ and $d = 3$. As an $R$-module $\omega$ is $A$. So condition 1 holds, by step 3 for left and right modules, if and only if $A$ has finite injective dimension over $R$. The other conditions hold for every $R$.

*Condition 2* is item 5 of the theorem on $\mathcal{O}_q(\mathrm{SU}(2))$.

*Condition 3.* As a left module $\omega$ is $A$. As a right module it is free of rank one too: $x \mapsto \nu^{-1}(x)$ is an isomorphism from the right module $A$ to $\omega$, because $\nu^{-1}(x)\,\nu^{-1}(y) = \nu^{-1}(xy)$. Free modules are projective, so the higher groups $\mathrm{Ext}^i(\omega, \omega)$ are zero on both sides. An endomorphism $f$ of the left module satisfies $f(w) = w\,f(1)$, and $w\,f(1) = w \cdot \nu(f(1))$, so it is right multiplication by $\nu(f(1))$, and by no other element, as one sees at $w = 1$. An endomorphism $f$ of the right module satisfies $f(w) = f(1 \cdot \nu(w)) = f(1)\,w$, so it is left multiplication by $f(1)$ and by no other element.

**Step 5: injective dimension of the dual.** Let $B$ be as in item 2 and $M$ a left $B$-module. The claim is that for $i > 0$
$$
\mathrm{Ext}^i_R(M, B^*) = 0 \quad\Longrightarrow\quad \mathrm{Ext}^i_B(M, B^*) = 0. \tag{3}
$$
Choose $0 \to K \to F \to M \to 0$ with $F$ free over $B$; then $F$ is projective over $R$. Let $i = 1$ and let $g \colon K \to B^*$ be $B$-linear. By hypothesis $g$ extends to an $R$-linear map $h \colon F \to B^*$. Put $f(x)(b) = h(bx)(1)$. This is a $B$-linear map $F \to B^*$, and for $x \in K$ one gets $f(x)(b) = g(bx)(1) = (b \cdot g(x))(1) = g(x)(b)$. So $g$ extends to a $B$-linear map, and the group on the right is zero. For $i > 1$ both groups for $M$ are the groups for $K$ in degree $i - 1$, and one uses induction. By (3) and step 1, $B^*$ has finite injective dimension over $B$ if and only if it has finite injective dimension over $R$.

**Step 6: item 2.** Let $W = B^*$ and $d = 0$. One uses [the theorem on the dual of a finite algebra](#thm:dual-rigid-bimodule) for $B$ and for $B^{\mathrm{op}}$. The dual of $B^{\mathrm{op}}$ is the same module $B^*$ with left and right exchanged, so what holds for the left module $B^*$ holds for the right module too.

*Condition 1* holds on both sides if and only if $B^*$ has finite injective dimension over $R$, by step 5.

*Condition 2.* By item 2 of that theorem, the groups $\mathrm{Ext}^i_{B^e}(B, B^* \otimes_R B^*)$ are zero for $i > 0$, and the map $\rho_0$ is an isomorphism of bimodules from $B^*$ to the group for $i = 0$, which is $\mathrm{Hom}_{B^e}(B, B^* \otimes_R B^*)$.

*Condition 3.* The module $B^*$ is projective over $R$, so $\mathrm{Ext}^i(B^*, B^*) = 0$ for $i > 0$ on both sides by item 1 of that theorem. By the same item every endomorphism of the left module $B^*$ is right multiplication by exactly one element of $B$. For $B^{\mathrm{op}}$ this is the statement for right modules.

Finally, let $R$ have finite injective dimension over itself. The $R$-module $B^*$ is finitely generated and projective, so it is a direct summand of some $R^k$. Then $\mathrm{Ext}^i_R(M, B^*)$ is a direct summand of $\mathrm{Ext}^i_R(M, R)^k$, and $B^*$ has finite injective dimension over $R$.

**Step 7: item 3.** If all $R$-modules have projective dimension less than $n$, then $\mathrm{Ext}^i_R(M, W) = 0$ for all $M$, all $W$ and all $i \geq n$. So every $R$-module has finite injective dimension, and items 1 and 2 apply. $\square$

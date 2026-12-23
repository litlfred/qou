In both cases the complex has one nonzero term. So each condition of the definition can be read on groups $\mathrm{Ext}^i$ of bimodules or modules. Over $k$ every module is projective, hence $W \otimes_k W$ is also the derived tensor product, and the two theorems used below apply to all modules.

**How the conditions read for $W[d]$.** Let $W$ be a bimodule and $W[d]$ the complex with $W$ in degree $-d$.

- The complex $W[d] \otimes_k W[d]$ is $W \otimes_k W$ in degree $-2d$, so $R\mathrm{Hom}_{A^e}(A, W[d] \otimes_k W[d])$ has cohomology $\mathrm{Ext}^i_{A^e}(A, W \otimes_k W)$ in degree $i - 2d$. A complex with cohomology in one degree is isomorphic to that cohomology in the derived category. Therefore condition 2 holds if these groups are zero for $i \neq d$ and the group for $i = d$ is $W$ as a bimodule.
- The shifts cancel in $R\mathrm{Hom}_A(W[d], W[d])$, whose cohomology is $\mathrm{Ext}^i_A(W, W)$ in degree $i$. So the first half of condition 3 says that $\mathrm{Ext}^i_A(W, W) = 0$ for $i > 0$ and that every endomorphism of the left module $W$ is right multiplication by exactly one element of $A$. The second half is the same statement for right modules and left multiplication.

**The quantum group.** Let $W = \omega$ and $d = 3$.

*Condition 1.* By [the theorem on $\mathcal{O}_q(\mathrm{SU}(2))$](#thm:rigid-dualizing-oq-su2), item 1, all left and all right $A$-modules have projective dimension at most $3$. So $\mathrm{Ext}^i_A(M, \omega) = 0$ for every $M$ and every $i \geq 4$, which means that $\omega$ has injective dimension at most $3$. The same holds on the right.

*Condition 2* is item 5 of that theorem.

*Condition 3.* As a left module $\omega$ is $A$. As a right module it is free of rank one too: $x \mapsto \nu^{-1}(x)$ is an isomorphism from the right module $A$ to $\omega$, because $\nu^{-1}(x)\,\nu^{-1}(y) = \nu^{-1}(xy)$. Free modules are projective, so the higher groups $\mathrm{Ext}^i(\omega, \omega)$ are zero on both sides. An endomorphism $f$ of the left module satisfies $f(w) = w\,f(1)$, and $w\,f(1) = w \cdot \nu(f(1))$, so it is right multiplication by $\nu(f(1))$, and by no other element, as one sees at $w = 1$. An endomorphism $f$ of the right module satisfies $f(w) = f(1 \cdot \nu(w)) = f(1)\,w$, so it is left multiplication by $f(1)$ and by no other element.

**The finite-dimensional algebra.** Let $W = B^*$ and $d = 0$. We use [the theorem on the dual of a finite algebra](#thm:dual-rigid-bimodule) for $B$ and for $B^{\mathrm{op}}$. The dual of $B^{\mathrm{op}}$ is the same space $B^*$ with left and right exchanged, so what the theorem says about the left module $B^*$ holds for the right module too.

*Condition 1.* By item 1 of that theorem, $\mathrm{Ext}^i_B(M, B^*) = 0$ for all $M$ and all $i > 0$. So $B^*$ is injective, on the left and on the right.

*Condition 2.* By item 2, the groups $\mathrm{Ext}^i_{B^e}(B, B^* \otimes_k B^*)$ are zero for $i > 0$, and the map $\rho_0$ is an isomorphism of bimodules from $B^*$ to the group for $i = 0$, which is $\mathrm{Hom}_{B^e}(B, B^* \otimes_k B^*)$.

*Condition 3.* Since $B^*$ is injective on both sides, $\mathrm{Ext}^i(B^*, B^*) = 0$ for $i > 0$ on both sides. By item 1 the bimodule $B^*$ is balanced: every endomorphism of the left module is right multiplication by exactly one element of $B$. For $B^{\mathrm{op}}$ this is the statement for right modules. $\square$

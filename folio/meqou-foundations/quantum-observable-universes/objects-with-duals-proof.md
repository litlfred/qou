A dual writes the identity of $F(W)$ as a finite sum of maps of rank one, and a module with this property is a direct summand of a free module of finite rank. The polynomials in the generators of $\mathcal{O}_q(\mathrm{SU}(2))$ are too many for this.

**Item 1.** Let $W^{\vee}$ be a right dual of $W$, with coevaluation $\emptystrand \to W \otimes W^{\vee}$ and evaluation $W^{\vee} \otimes W \to \emptystrand$. The functor $F$ is strong monoidal, so it carries them to maps
$$
  c \colon R \to F(W) \otimes_R F(W^{\vee}), \qquad e \colon F(W^{\vee}) \otimes_R F(W) \to R
$$
that satisfy the same snake identity. The element $c(1)$ of the tensor product is a finite sum $\sum_{i=1}^{n} x_i \otimes y_i$. The snake identity says that every $x \in F(W)$ is recovered from its values under the $n$ linear functionals $e(y_i \otimes -)$:
$$
  x = \sum_{i=1}^{n} e(y_i \otimes x)\, x_i . \tag{1}
$$
So the $x_i$ generate $F(W)$. Moreover, the map $F(W) \to R^n$, $x \mapsto (e(y_i \otimes x))_i$, followed by the map $R^n \to F(W)$ that sends the $i$-th basis vector to $x_i$, is the identity. Hence $F(W)$ is a direct summand of $R^n$, which means that it is finitely generated and projective.

If $W$ has a left dual instead, the braiding of $\mathcal{D}_R$ turns the two structure maps around and makes the same object a right dual. So the argument applies.

**Item 2.** One direction is item 1. The other is the rigidity condition.

**Item 3.** The monomials $\alpha^k \beta^m \gamma^n$ and $\delta^{k+1} \beta^m \gamma^n$ with $k, m, n \geq 0$ form a basis of $\mathcal{O}_q(\mathrm{SU}(2))$ over every commutative ring, by the relations and the determinant equation. There are infinitely many of them. Over a nonzero ring a free module with an infinite basis is not finitely generated: finitely many elements involve only finitely many basis vectors. So by item 1 the object $A_R$ has no dual. $\square$

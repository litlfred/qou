A map into $A^*$ carries no more information than a linear form, so questions about $A$-modules become questions about $R$-modules, where the sequences that matter split. Items 1, 2 and 4 follow from this. Item 3 reconstructs $W$ from its rigidifying isomorphism.

**Item 1.** Given $v \colon M \to R$, set $g(m)(b) = v(bm)$. This is $A$-linear, $g(m)(1) = v(m)$, and it is the only such map, since $g(m)(b) = (b \cdot g(m))(1) = g(bm)(1)$.

*Extension.* Let $i \colon K \to F$ be a map of left $A$-modules with an $R$-linear retraction $p$, and let $g \colon K \to A^*$ be $A$-linear with linear form $v$. The map $F \to A^*$ with linear form $v \circ p$ extends $g$. With $K = A^*$ and $g$ the identity, this is relative injectivity.

*Balance.* Let $g$ be an endomorphism of the left module $A^*$. Its linear form on $A^*$ is evaluation at one element $c$, because $A$ is finitely generated and projective. Then $g(f)(b) = (b \cdot f)(c) = f(cb) = (f \cdot c)(b)$.

*Higher Ext.* Let $M$ be projective over $R$ and take a short exact sequence $0 \to K \to F \to M \to 0$ of $A$-modules with $F$ free. It splits over $R$, and $F$ is projective over $R$ because $A$ is, so $K$ is projective over $R$ too. As $F$ is projective over $A$, the connecting maps $\mathrm{Ext}^i_A(K, A^*) \to \mathrm{Ext}^{i+1}_A(M, A^*)$ are onto. For $i = 0$ the connecting map is zero, because every map $K \to A^*$ extends to $F$; so $\mathrm{Ext}^1_A(M, A^*) = 0$. For $i > 0$ the source vanishes by induction, applied to $K$.

**Item 2.** Let $e_1, \dots, e_n \in A$ and $e^1, \dots, e^n \in A^*$ satisfy $a = \sum_i e^i(a)\,e_i$ for all $a$. They show that $f \otimes g \mapsto \bigl((a, b) \mapsto f(a)g(b)\bigr)$ is an isomorphism from $A^* \otimes_R A^*$ to the bilinear forms on $A$. The outer action becomes $(x h y)(a, b) = h(ax, yb)$ and the inner one $(x h y)(a, b) = h(ya, bx)$.

A homomorphism $A \to A^* \otimes_R A^*$ over $A^e$ is determined by the image $h$ of $1$, and $h$ can be any element with $xh = hx$ for the outer action. That is the condition $h(ax, b) = h(a, xb)$, and it holds exactly when $h(a, b) = f(ab)$ for a linear form $f$, namely $f(b) = h(1, b)$. So $\rho_0$ is an isomorphism. It is linear for the inner action: both $\rho_0(x \cdot f \cdot y)$ and $x\,\rho_0(f)\,y$ take $(a, b)$ to $f(y\,a\,b\,x)$.

For the outer action, the same formula identifies $A^* \otimes_R A^*$ with the dual of the algebra $A^e$, as left $A^e$-modules. The algebra $A^e$ is finitely generated and projective over $R$, and the $A^e$-module $A$ is projective over $R$. So item 1, for $A^e$ in place of $A$, gives $\mathrm{Ext}^i_{A^e}(A, A^* \otimes_R A^*) = 0$ for $i > 0$.

**Item 3.** Identify $\rho(w)$ with its value at $1$, an element of $W \otimes_R W$ that is central for the outer action. For a linear form $v$ on $W$, the map $w \mapsto (v \otimes 1)\rho(w)$ is an endomorphism of the left module $W$, since $\rho$ is linear for the inner action. As $W$ is balanced there is exactly one $j(v) \in A$ with
$$
(v \otimes 1)\,\rho(w) = w\,j(v) \qquad (w \in W).
$$
This defines a linear map $j \colon W^* \to A$. Inner linearity on the right gives $j(v(\,\cdot\,y)) = y\,j(v)$, and centrality of $\rho(w)$ gives $j(v(x\,\cdot\,)) = j(v)\,x$. The proof consists in showing that $j$ is a bijection; its dual is then the isomorphism.

*A formula for $w$.* The linear forms $w \mapsto v(w)$ of a finite dual basis of $W$ over $R$ give a map of left $A$-modules from $W$ to a finite power of $A^*$ with an $R$-linear retraction. By relative injectivity it has an $A$-linear one. So there are $A$-linear maps $i_l \colon W \to A^*$ and $p_l \colon A^* \to W$ with $\sum_l p_l\,i_l = 1$. Let $v_l(w) = i_l(w)(1)$, so that $i_l(w)(b) = v_l(bw)$. For $y \in W$ let $c(y) \in A^* \otimes_R W$ be the element whose value at $a \in A$ is $ya$. The element $(p_l \otimes 1)c(y)$ is central for the outer action, so it is $\rho(q_l(y))$ for exactly one $q_l(y) \in W$. The value of $(i_l \otimes 1)\rho(w)$ at $b$ is $(v_l(b\,\cdot\,) \otimes 1)\rho(w) = w\,j(v_l)\,b$, so $(i_l \otimes 1)\rho(w) = c(w\,j(v_l))$. Applying $p_l \otimes 1$, summing over $l$, and using that $\rho$ is injective, one gets
$$
w = \sum_l q_l\bigl(w\,j(v_l)\bigr) \qquad (w \in W).
$$

*$j$ is injective.* Let $j(v) = 0$. The form $v \circ p_l$ on $A^*$ is evaluation at some $b \in A$, and
$$
y\,b = (v\,p_l \otimes 1)\,c(y) = (v \otimes 1)\,\rho(q_l(y)) = q_l(y)\,j(v) = 0
$$
for all $y \in W$. As $W$ is balanced, $b = 0$. So $v\,p_l = 0$ for every $l$, and $v = \sum_l v\,p_l\,i_l = 0$.

*$j$ is surjective.* For $v \in W^*$ let $T_v \colon W \to A^*$ be the $A$-linear map with linear form $v$. The endomorphism $p_l\,T_v$ of $W$ is right multiplication by one element $d_l(v)$, and $d_l(v(\,\cdot\,y)) = y\,d_l(v)$. Since $T_{v_l} = i_l$, one has $\sum_l d_l(v_l) = 1$. Apply $v_l$ to the formula for $w$: it says that $v_l = \sum_k (v_l\,q_k)(\,\cdot\,j(v_k))$. Therefore
$$
1 = \sum_l d_l(v_l) = \sum_{l,k} j(v_k)\,d_l(v_l\,q_k) = j\Bigl(\sum_{l,k} v_k\bigl(d_l(v_l\,q_k)\,\cdot\,\bigr)\Bigr).
$$
So $1$ is in the image of $j$. The image is closed under right multiplication, hence it is all of $A$.

*The isomorphism.* Since $W$ is its own double dual, there is exactly one $\phi \colon A^* \to W$ with $v(\phi(f)) = f(j(v))$ for all $v \in W^*$. It is bijective because $j$ is, and a map of bimodules by the two rules for $j$. Now let $\phi' \colon A^* \to W$ be any isomorphism of bimodules. For $v \in W^*$ the form $v\,\phi'$ is evaluation at some $a \in A$, and
$$
(v \otimes 1)(\phi' \otimes \phi')\rho_0(f) = \phi'(f \cdot a) = \phi'(f)\,a, \qquad (v \otimes 1)\,\rho(\phi'(f)) = \phi'(f)\,j(v).
$$
So $\phi'$ is compatible with $\rho_0$ and $\rho$ exactly when $a = j(v)$ for every $v$, that is, when $v(\phi'(f)) = f(j(v))$. This holds for $\phi$ and for no other map.

**Item 4.** By item 2 of the [self-duality theorem](#thm:aether-self-duality), $A$ and $A^*$ are isomorphic as left $A$-modules, so item 1 applies. $\square$

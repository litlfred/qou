The Temperley–Lieb category has a strand with the right loop value, but it has no Hopf–Haar object of the kind one needs. The model $Q$ has one, but its fundamental object may have the wrong loop value. So one puts the two categories next to each other and takes each object from the category that has it. Almost every condition of the definition involves only one member of the pair, and there it is known. Two points need an argument: the functor to the $R$-modules must be faithful, and the kernels and monomorphisms of $\mathcal{D}$ must stay what they are.

Write $f \boxtimes g$ for the morphism of $\mathcal{T} \boxtimes \mathcal{D}$ given by a morphism $f$ of $\mathcal{T}$ and a morphism $g$ of $\mathcal{D}$. Every morphism is a sum of such morphisms.

**Step 1: the structure on $\mathcal{T}$.** The category $\mathcal{T}$ is monoidal: strands are put side by side. Let $\cup \colon 0 \to 2$ and $\cap \colon 2 \to 0$ be the cup and the cap. The crossing of two strands is
$$
  \beta = a \cdot \mathrm{id} + a^{-1} \cdot \cup \circ \cap, \qquad \beta^{-1} = a^{-1} \cdot \mathrm{id} + a \cdot \cup \circ \cap . \tag{1}
$$
The product of the two is $\mathrm{id} + (a^2 + a^{-2} + \delta)\,\cup \circ \cap = \mathrm{id}$, by the choice of $\delta$. The crossing of $n$ strands with $m$ strands is built from it, and the diagrams slide through it, so $\mathcal{T}$ is braided. One strand is its own dual by the cup and the cap, so $n$ strands are their own dual.

*There is a time operator $T$ with $T_1 = a^3$.* It has to satisfy $T_{X \otimes Y} = (T_X \otimes T_Y) \circ \beta_{Y,X} \circ \beta_{X,Y}$. One defines $T_n$ by this rule, one strand at a time, starting with $T_0 = 1$ and $T_1 = a^3$. The rule then holds for all $X$ and $Y$. This is an induction on the number of strands in $Y$. In the step both sides are the same product of two double crossings, by the hexagon identities. It remains to see that $T$ is natural. The naturality passes to tensor products and compositions, and all diagrams are built from identities, cups and caps. For the cap one computes with (1):
$$
  \cap \circ \beta = (a + a^{-1}\delta)\,\cap = -a^{-3}\,\cap . \tag{2}
$$
So $\cap \circ T_2 = a^3 \cdot a^3 \cdot (-a^{-3})^2\,\cap = \cap = T_0 \circ \cap$. The cup is treated in the same way.

**Step 2: the structure on the pairs.** All operations on $\mathcal{T} \boxtimes \mathcal{D}$ are given on the morphisms $f \boxtimes g$ and extended linearly. This is possible because the operations of $\mathcal{T}$ and of $\mathcal{D}$ are linear in each morphism. An identity between the operations is checked on the morphisms $f \boxtimes g$, and there it is the pair of the two identities in $\mathcal{T}$ and in $\mathcal{D}$. So $\mathcal{T} \boxtimes \mathcal{D}$ is a balanced braided $R$-linear monoidal category in which $(n, X)$ has duals whenever $X$ has them.

**Step 3: the functor to the modules.** Let $\rho$ be the functor from $\mathcal{T}$ to the $R$-modules in which the diagrams act by the [cup and the cap on $R^2$](#prop:temperley-lieb-comodule-maps) with $q = a^2$. Put
$$
  P(n, X) = \rho(n) \otimes_R \tau(X), \qquad P(f \boxtimes g) = \rho(f) \otimes \tau(g) .
$$
This is an $R$-linear functor. It is monoidal, since $(M \otimes M') \otimes (N \otimes N') \cong (M \otimes N) \otimes (M' \otimes N')$ and both $\rho$ and $\tau$ are monoidal.

*$P$ is faithful.* A morphism from $(n, X)$ to $(m, Y)$ can be written as $\sum_D D \boxtimes g_D$, with one $g_D \colon X \to Y$ for each noncrossing diagram $D$ from $n$ to $m$ strands. Suppose that $P$ sends it to zero. Let $\rho(D)_{xy}$ be the entries of the matrix of $\rho(D)$ in the standard bases. Then
$$
  \sum_D \rho(D)_{xy}\,\tau(g_D) = 0 \quad \text{for all } x \text{ and } y . \tag{3}
$$
The linear maps $\tau(X) \to \tau(Y)$ form an $R$-module $N$. *Claim: if elements $n_D$ of an $R$-module $N$ satisfy $\sum_D \rho(D)_{xy}\,n_D = 0$ for all $x$ and $y$, then all $n_D$ are zero.* For $N = R$ this says that the matrices $\rho(D)$ are linearly independent, and this is [known](#prop:temperley-lieb-comodule-maps) over every commutative ring. The general case follows by a change of the ring. Let $R' = R \oplus N$ be the commutative ring in which the product of two elements of $N$ is zero. The unit $q$ of $R$ is a unit of $R'$, and the matrices $\rho(D)$ over $R'$ are the images of those over $R$. The relation says that the elements $n_D \in R'$ are the coefficients of a linear relation between these matrices over $R'$. So they are zero. This proves the claim.

By the claim $\tau(g_D) = 0$ for all $D$. Since $\tau$ is faithful, $g_D = 0$ for all $D$. So the morphism is zero.

*Rigidity.* Suppose that the fibre $P(n, X)$ is finitely generated and projective. The module $\rho(n)$ is free of rank $2^n \ge 1$, so $\tau(X)$ is a direct summand of $P(n, X)$ and is finitely generated and projective too. By rigidity of $Q$ the object $X$ has duals, and then so has $(n, X)$ by Step 2.

*An antiparticle keeps the time of its particle.* Consider $\mathcal{T}$ first. There every object has a dual, and $T'_X = (T_{X^{\vee}})^{\vee}$ is again natural and obeys the rule for the time of a pair, since taking duals reverses tensor products and compositions and sends a double crossing to a double crossing. On one strand, which is its own dual, $T'_1 = a^3 = T_1$. By the rule for a pair two time operators that agree on one strand agree on $n$ strands, so $T' = T$. Now let $(n, X)$ have a dual. The functor $P$ takes it to a dual of $P(n, X)$, so this module is finitely generated and projective, and $X$ has a dual by the argument above. The dual of $(n, X)$ is the pair of the duals, its time operator is $T_n \boxtimes T_X$, and the rule holds in both members of the pair, in $\mathcal{D}$ by axiom W0 for $Q$.

**Step 4: kernels.** Let $i$ be an isomorphism in $\mathcal{T}$, and let $g$ be a morphism in $\mathcal{D}$. Consider a morphism $t = \sum_D D \boxtimes k_D$ into the source of $i \boxtimes g$. Then
$$
  (i \boxtimes g) \circ t = \sum_D (i \circ D) \boxtimes (g \circ k_D) .
$$
The $i \circ D$ are again a basis of a module of morphisms of $\mathcal{T}$. So the composition is zero exactly if $g \circ k_D = 0$ for all $D$. This has two consequences. If $g$ is a monomorphism, so is $i \boxtimes g$. If $\iota$ is a kernel of $g$, then $\mathrm{id} \boxtimes \iota$ is a kernel of $i \boxtimes g$, because each $k_D$ factors through $\iota$ in one way.

**Step 5: item 5.** The only noncrossing diagram from $0$ to $0$ strands is the empty one, so $\operatorname{End}_{\mathcal{T}}(0) = R$. Hence $g \mapsto \mathrm{id}_0 \boxtimes g$ is a bijection from $\operatorname{Hom}_{\mathcal{D}}(X, Y)$ to the morphisms from $(0, X)$ to $(0, Y)$. The double crossing of $(1, \emptystrand)$ with $(0, X)$ is the pair of the double crossings of $1$ with $0$ and of $\emptystrand$ with $X$. A double crossing with a unit object is the identity.

**Step 6: item 1, the Hopf–Haar object.** All structure maps of $(0, A)$ are those of $A$, with a structure isomorphism of the unit object $0$ in front. The equations between them are pairs of an equation between structure isomorphisms of $0$, which holds by coherence, and the equation for $A$. In $\mathcal{T}$ the crossing of $0$ with $0$ is the identity, so the equations for the antipode hold too. The frame of $Q$ gives one of $Q_a$, namely $\delta_{(n, X)} = \mathrm{id}_n \boxtimes \delta_X$ up to structure isomorphisms of $\mathcal{T}$. It is natural, because $(\mathrm{id}_m \boxtimes \delta_Y) \circ (f \boxtimes g)$ is $f \boxtimes (\delta_Y \circ g)$, and its two laws are those of $\delta_X$. The integral of $(0, A)$ is that of $A$, and it is invariant. Also $\operatorname{End}(0, \emptystrand) = \operatorname{End}_{\mathcal{D}}(\emptystrand) = R$. The multiplication of $(0, A)$ has a kernel by Step 4. For causal chirality descent give every causal prefix the ring $R$ with the loop value $\delta$, and every restriction the identity. Two roots of $u^2 + \delta u + 1$ that agree on $a \wedge b$ are then equal, so roots glue.

The module $P(0, A) = \rho(0) \otimes_R \tau(A) \cong \tau(A)$ carries the pairing of $A$, so its left radical is zero, which is axiom W1.

**Step 7: item 1, the fundamental object.** The cap gives a morphism $\epsilon \colon V_{\mathrm f} \otimes V_{\mathrm f} \to \emptystrand$ and the cup a morphism $\eta$ in the other direction, and they satisfy both snake identities. One takes $\Lambda^2 V_{\mathrm f} = \emptystrand$ with the quotient map $\epsilon$. By (2) and Step 1,
$$
  \epsilon \circ \beta_{V_{\mathrm f},V_{\mathrm f}} = -s^{-1}\,\epsilon, \qquad T_{V_{\mathrm f}} = s \cdot \mathrm{id}, \qquad s = a^3 .
$$
This is axiom W2.

The module $P(V_{\mathrm f}) = R^2 \otimes_R \tau(\emptystrand)$ is free of rank two. In a basis $e_0, e_1$ of it let $\eta(1) = \sum c_{ij}\,e_i \otimes e_j$. The snake identity says
$$
  \sum_j c_{ij}\,\epsilon(e_j \otimes e_k) = \begin{cases} 1 & \text{if } i = k, \\ 0 & \text{if } i \neq k. \end{cases} \tag{4}
$$
For $i = k$ this shows that $P(\epsilon)$ is surjective. Since $P$ is faithful, $\epsilon$ is an epimorphism. In the standard basis $\eta(1) = e_1 \otimes e_0 - a^2\, e_0 \otimes e_1$, and a state of $V_{\mathrm f} \otimes V_{\mathrm f}$ is a multiple of $\eta$, as the next paragraph shows. The volume form has degree two, so [axioms N0 and N2 hold](#prop:fundamental-strand-degree).

*Axiom N1.* The strand $V_{\mathrm f}$ is its own dual, with evaluation $\cap$. A state of $V_{\mathrm f} \otimes V_{\mathrm f}$ is a multiple $r\,\cup$ of the cup, since $\cup$ is the only noncrossing diagram from $0$ to $2$ strands and $\operatorname{End}_{\mathcal{D}}(\emptystrand) = R$. Its evaluation is $r\,\delta$. So the only state with evaluation zero is zero exactly if $\delta$ is not a zero divisor. The cap is not a monomorphism: $\cap \circ (\delta\,\mathrm{id} - \cup \circ \cap) = 0$, and $\delta\,\mathrm{id} - \cup \circ \cap \neq 0$ because the two diagrams are part of a basis. So item 1 is proved.

**Step 8: items 2, 3 and 4.** The rank and the time operator were found in Step 7. The loop $\epsilon \circ \eta$ is $\cap \circ \cup = \delta$.

By (1), the difference of the two crossings of a strand in $\mathcal{T}$ is $(a - a^{-1})(\mathrm{id} - \cup \circ \cap)$. The two diagrams $\mathrm{id}$ and $\cup \circ \cap$ are part of a basis. So the crossings are equal exactly if $a = a^{-1}$, that is, $a^2 = 1$. In $\mathcal{T} \boxtimes \mathcal{D}$ the crossings of $V_{\mathrm f}$ are the pairs of these crossings with the identity of $\emptystrand \otimes \emptystrand$. The functor $P$ sends them to $\rho(\beta^{\pm 1}) \otimes \mathrm{id}$ on $\rho(2) \otimes_R \tau(\emptystrand \otimes \emptystrand)$, and the second module is isomorphic to $R$. Since $\rho$ is faithful, they are equal exactly if the crossings in $\mathcal{T}$ are. This is item 3.

Finally $\delta^2 - 4 = (a^2 + a^{-2})^2 - 4 = (a^2 - a^{-2})^2 = a^{-4}(a^4 - 1)^2$. A product is not a zero divisor exactly if none of its factors is one. This is item 4.

**The example.** For $R = \mathbb{Q}$ and $q = 2$ the conditions for the [weight model](#prop:weight-model) hold, and it satisfies W0 and W1: $\mathbb{Q}$ is Noetherian and $2^2 \neq 1$. For $a = 2$ one has $\delta = -(4 + \frac14) = -\frac{17}{4}$, which is a unit, and $\delta^2 - 4 = \frac{289}{16} - 4 = \frac{225}{16}$.

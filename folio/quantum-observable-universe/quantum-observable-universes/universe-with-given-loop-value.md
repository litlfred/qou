Let $R \neq 0$ be a commutative ring. Let $Q$ be a [model over $R$ with a chosen frame](#def:quantum-universe-model) that satisfies axioms N0, N1, W0, W1 and W2 of a [quantum observable universe](#def:quantum-observable-universe), and whose category is already $R$-linear: $\mathbf{C} = \mathcal{D}$ is its own transcribed category. It has a faithful $R$-linear monoidal functor $\tau$ to the $R$-modules, Hopf–Haar object $A$ and reduced adjoint object $\mathrm{Ad}(A)$. Let $a \in R$ be a unit, and put
$$
  \delta = -(a^2 + a^{-2}) .
$$
Let $\mathcal{T}$ be the Temperley–Lieb category over $R$ with loop value $\delta$. Its objects are the numbers $n \ge 0$ of strands, and its morphisms are the $R$-linear combinations of noncrossing diagrams. Let $\mathcal{T} \boxtimes \mathcal{D}$ be the category whose objects are the pairs $(n, X)$ of an object of $\mathcal{T}$ and an object of $\mathcal{D}$, with
$$
  \operatorname{Hom}\bigl((n, X), (m, Y)\bigr) = \operatorname{Hom}_{\mathcal{T}}(n, m) \otimes_R \operatorname{Hom}_{\mathcal{D}}(X, Y) .
$$
Compositions, tensor products, crossings, balancing twists and duals are formed in each member of the pair.

1. The category $\mathcal{T} \boxtimes \mathcal{D}$ has a faithful $R$-linear monoidal functor to the $R$-modules. With the Hopf–Haar object $(0, A)$, the reduced adjoint object $(0, \mathrm{Ad}(A))$ and the fundamental object $V_{\mathrm f} = (1, \emptystrand)$ it is a model $Q_a$ over $R$ with a chosen frame that satisfies the same axioms. The volume form and the coform are the cap and the cup.
2. The fibre of $V_{\mathrm f}$ is free of rank two. The loop value of $Q_a$ is $\delta$, and the balancing twist on $V_{\mathrm f}$ is $a^3$.
3. The two crossings $\beta_{V_{\mathrm f},V_{\mathrm f}}$ and $\beta_{V_{\mathrm f},V_{\mathrm f}}^{-1}$ are different exactly if $a^2 \neq 1$.
4. One has $\delta^2 - 4 = a^{-4}(a^4 - 1)^2$. So $\delta^2 - 4$ is not a zero divisor exactly if $a^4 - 1$ is not a zero divisor.
5. The functor $X \mapsto (0, X)$ from $\mathcal{D}$ to $\mathcal{T} \boxtimes \mathcal{D}$ is bijective on morphisms. The double crossing of $V_{\mathrm f}$ with every object $(0, X)$ is the identity.

So one such model over $R$ gives a model with a chosen frame, the same axioms and the loop value $-(a^2 + a^{-2})$ for every unit $a$. By item 3 it also satisfies chirality, axiom W3, when $a^2 \neq 1$. If $2 \neq 0$ in $R$, the frame of $Q_a$ is not universal, even if that of $Q$ is: the maps $(-1)^n$ on the objects $(n, X)$ are natural, and the frame of $(0, A)$ does not see the number $n$ of strands. If $a^4 - 1$ is not a zero divisor, then $Q_a$ satisfies the hypothesis on $\delta^2 - 4$ in the theorems on [the form of the crossing](#thm:crossing-from-loop-value) and on [the maps between strands](#thm:maps-between-strands-basis). The second theorem has further conditions on $\delta$ when there are many strands. For $R = \mathbb{Q}$ and $a = 2$ all of them hold. In the model of the [existence proposition](#prop:quantum-observable-universe-exists) the loop value is $-2$, and $\delta^2 - 4 = 0$.

By item 5 the fundamental object and the Hopf–Haar object of $Q_a$ do not see each other: a strand passes freely around $A$. The construction puts the two next to each other, and it gives no relation between $a$ and the parameters of $Q$.

The crossing in $\mathcal{T}$ is the one of the Kauffman bracket \cite{kauffman1987}, and balancing twists are studied in \cite{joyal1993}.

**Example.** Let $R = \mathbb{Q}$, let $Q$ be the model of the existence proposition for $q = 2$, and let $a = 2$. Then $Q_a$ has two different crossings, the loop value $\delta = -\frac{17}{4}$ and $\delta^2 - 4 = \frac{225}{16}$.

**Remark.** The following is not part of the proved statement. The measurability condition $c_1 = c_2 = 0$ is a condition on a bundle realisation of the reduced adjoint object, not an axiom. By item 5 this object and its morphisms are the same in $Q$ and in $Q_a$.

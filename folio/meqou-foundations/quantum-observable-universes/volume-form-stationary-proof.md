Everything rests on one expansion, Euler's formula for a form, which holds over any ring because no degree has to be divided out.

**The expansion.** A tensor is the sum of its partials in the first factor, each times its letter, and the same holds at the last factor:
$$
  t(x) = \sum_a x(e_a)\, (\partial_a t)(x) = \sum_a (t \partial_a)(x)\, x(e_a) .
$$
This is item 4. It also shows that a tensor which is stationary at $x$ has the value $0$ at $x$.

**Item 1.** A partial of a mixed partial is a mixed partial. For $m < k$, every generator of $P_m$ omits at least one factor of $\omega$ at one end, so it is a partial, in the first or the last factor, of a generator of $P_{m+1}$. So $P_m$ is spanned by the partials of the elements of $P_{m+1}$ in their first and last factors. All of $P_m$ has the value $0$ at $x$ exactly when all these partials do, which is the claim.

**Item 2.** By item 1 and the expansion, if $P_m$ has the value $0$ at $x$ then so has $P_{m+1}$. So the ideals are nested,
$$
  (P_k) \subseteq (P_{k-1}) \subseteq \dots \subseteq (P_2), \qquad
  \mathsf{T}(M) \to \mathsf{T}(M)/(P_k) \to \dots \to \mathsf{T}(M)/(P_2) ,
$$
and the condition at one stage contains those before it. By induction, stage $i$ says that $P_{k-i}$ has the value $0$ at $x$. Stage $k - 2$ is the statement for the laws. A linear map $x$ extends uniquely to $\mathsf{T}(M)$, and the extension factors through $\mathsf{T}(M)/(P_2)$ exactly when it kills $P_2$.

**Item 3.** Taking a partial is linear, so a unit factor goes through and does not change a span. A functional on $M'$ applied to a factor of $g^{\otimes k}(\omega)$ is a functional on $M$ applied to that factor of $\omega$. So the $P_m$ of $g^{\otimes k}(\omega)$ lies in $g^{\otimes m}(P_m)$, and the inverse of $g$ gives the other inclusion.

**Item 5.** Call $t \in M^{\otimes n}$ *lawful* if $t \in M^{\otimes i} \otimes \partial_2\omega \otimes M^{\otimes (n-2-i)}$ for all $i$. *A lawful $t$ of length $n$, with $2 \le n \le k + 1$, lies in $\partial_n\omega$.* For $n = 2$ this is the definition. For the step from $n$ to $n + 1$, the partials of $t$ in the first factor are lawful of length $n$, so $t \in M \otimes \partial_n\omega$. Also $t \in \partial_2\omega \otimes M^{\otimes (n-1)}$, and the hypothesis gives $t \in \partial_{n+1}\omega$.

First, $P_2 = \partial_2\omega$. A mixed partial of length two arises from an element of some $\partial_{m+1}\omega$ by applying functionals to its last $m - 1$ factors. For $m = 1$ nothing is applied. For $m \ge 2$ the hypothesis says that the first two factors of that element obey $\partial_2\omega$. Hence every element of $P_m$ is lawful, and $P_m = \partial_m\omega$.

If $\omega'$ has the same laws, it is lawful of length $k$, so $\omega' \in \partial_k\omega = R\,\omega$. If the factor were $0$, the laws of $\omega'$ and so those of $\omega$ would be zero. But a form of degree $k \ge 2$ without laws is zero, since its coefficients are the coefficients of its partials of length two.

The third statement is the case $n = k + 1$, where $\partial_{k+1}\omega = 0$.

**Item 6.** The mixed partials of length two of $x \otimes x \otimes x \pm y \otimes y \otimes y$ span $x \otimes x$ and $y \otimes y$ for both signs. A common factor would have to be $1$ on $x \otimes x \otimes x$ and $-1$ on $y \otimes y \otimes y$.

**Item 7.** For $2 \le m \le k$ the chain contains, in total degree $m + 1$, the exact piece
$$
  \partial_{m+1}\omega \to M \otimes \partial_m\omega \to B_2 \otimes \partial_{m-1}\omega , \qquad B_2 = M^{\otimes 2}/\partial_2\omega .
$$
Here $B_0 = R$ and $B_1 = M$, because the relations of $\mathsf{T}(M)/(\partial_2\omega)$ start in degree two. The first map takes a tensor to itself, with its first factor split off. Over a field $B_2 \otimes \partial_{m-1}\omega$ embeds in $B_2 \otimes M^{\otimes (m-1)}$. So an element of $M \otimes \partial_m\omega$ goes to $0$ exactly when it lies in $\partial_2\omega \otimes M^{\otimes (m-1)}$, and by exactness exactly when it comes from $\partial_{m+1}\omega$.

For a strand, $M \ne 0$: a fibre of rank $0$ would make $\tau(\beta_{Y_{\mathrm f},Y_{\mathrm f}})^2$ the identity, against W3. Hence $\omega \ne 0$: otherwise all $\partial_m\omega$ are zero, and the chain is not exact at $\mathsf{T}(M)$. $\square$

Let $R$ be a commutative ring, let $M$ and $N$ be free $R$-modules of finite nonzero rank, and let $\omega \in M^{\otimes k}$ and $\eta \in N^{\otimes l}$ with $k, l \ge 1$. Partials, laws and points are those of [the stationary action](#thm:volume-form-stationary); a form of degree one has no laws. Assume that the partials of length one of $\omega$, taken from the first factors only, span $M$, and that those of $\eta$ span $N$.

Let $c \colon M \otimes N \to N \otimes M$ be linear. Say that $c$ *slides through* $\omega$ and $\eta$ if

- carrying $n \in N$ from right to left through $\omega$ by $c$ sends $\omega \otimes n$ to $n \otimes \omega$, and carrying $m \in M$ from left to right through $\eta$ sends $m \otimes \eta$ to $\eta \otimes m$;
- $c$ is invertible, and so are the two maps $N \otimes M^* \to M^* \otimes N$ and $N^* \otimes M \to M \otimes N^*$ obtained from $c$ by turning $M$ or $N$ around.

The crossing of two strands with duals has the first property for any two coforms, because it is natural, and the second because the strands can be turned around.

Suppose that $c$ slides through $\omega$ and $\eta$. Let $\Omega \in (M \oplus N)^{\otimes (k+l)}$ be the sum of all interleavings of $\omega$ and $\eta$: start from $\omega \otimes \eta$, carry factors of $N$ to the left past factors of $M$ in every possible way, and apply $-c$ each time two factors cross.

1. ***(The form.)*** $\Omega$ has degree $k + l$. Its component in $M^{\otimes k} \otimes N^{\otimes l}$ is $\omega \otimes \eta$. At every two neighbouring places, its component with $N \otimes M$ there is the image under $-c$ of its component with $M \otimes N$ there.
2. ***(The laws.)*** The laws of $\Omega$ are spanned by the laws of $\omega$, the laws of $\eta$, and the tensors $m \otimes n - c(m \otimes n)$ with $m \in M$ and $n \in N$.
3. ***(The points.)*** Let $B$ be an $R$-algebra. A linear map $z \colon M \oplus N \to B$ satisfies the laws of $\Omega$ if and only if its restriction to $M$ satisfies those of $\omega$, its restriction to $N$ satisfies those of $\eta$, and for all $m$ and $n$
$$
  z(m)\, z(n) = \sum_i z(n_i)\, z(m_i) , \qquad \text{where } c(m \otimes n) = \sum_i n_i \otimes m_i .
$$
4. ***(Uniqueness.)*** Let $t$ be a tensor on $M \oplus N$ that satisfies the last sentence of item 1 and whose sorted components, those in $M^{\otimes i} \otimes N^{\otimes j}$ for all $i$ and $j$, together equal $a\,(\omega \otimes \eta)$ with $a \in R$. Then $t = a\,\Omega$.
5. ***(No free phase.)*** Let $k$ and $l$ be coprime, and let $s \in R$ be such that $s\,c$ slides through $\omega$ and $\eta$ too. Then $s = 1$.
6. ***(The plain exchange.)*** The map $m \otimes n \mapsto n \otimes m$ slides through every pair of forms.

**For two strands.** Take two [independent](#def:independent-strands) strands with only scalar endomorphisms, one of degree two and one of degree three, each with a coform. Suppose that their fibres are free of finite nonzero rank and that the images of the two coforms satisfy the assumption on partials above. Every morphism that exchanges the two strands is a multiple of their crossing, by item 4 of [the exterior states of a sum](#prop:exterior-states-of-a-sum). By item 5, applied to the image of the crossing, no other multiple of it slides through both coforms. So their joint form, of degree five, is fixed by the two coforms and the crossing. It gives the law of each strand and the law by which their letters cross.

A related form, for a skew polynomial ring whose extra letter crosses with a twist, is constructed in \cite{he-vanoystaeyen-zhang2013}. Here a form $\eta$ of degree one forces $c$ to be the plain exchange.

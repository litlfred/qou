> *General Volume 0 foundation:* The Conway--Gonshor bijection between ordinal sign sequences and $\mathbf{No}$, the dyadic-rational characterisation of finite birthdays, and the natural-sum birthday bounds are proved in Volume 0 ([Conway--Gonshor sign expansions](#meqou-foundations:thm:surreal-conway-gonshor-expansion)).

Let $\mathbf{No}$ be the ordered field of Conway's surreal numbers and $b(x)$ the birthday of $x \in \mathbf{No}$. For an ordinal $\alpha$ and a sequence of signs $s \colon \alpha \to \{+, -\}$ define $v_s(\beta)$ for $\beta \le \alpha$ by recursion:

$$
  v_s(\beta) = \bigl\{\, v_s(\gamma) : \gamma < \beta,\ s(\gamma) = + \ \bigm|\ v_s(\gamma) : \gamma < \beta,\ s(\gamma) = - \,\bigr\}.
$$

The number $v_s(\alpha)$ is the **value** of $s$. For a finite word $w$ let $g(w) \in \mathbb{Q}$ be the result of the walk that starts at $0$ without bounds; a sign $+$ moves to the midpoint of the current value and the upper bound, or up by $1$ if there is no upper bound; a sign $-$ moves to the midpoint of the lower bound and the current value, or down by $1$ if there is no lower bound; the value that is left becomes the new lower bound (after $+$) or the new upper bound (after $-$).

1. The map $(\alpha, s) \mapsto v_s(\alpha)$ is a bijection from the pairs of an ordinal $\alpha$ and a sequence of signs of length $\alpha$ to $\mathbf{No}$, and $b(v_s(\alpha)) = \alpha$.
2. For a finite word $w$ the value in $\mathbf{No}$ is $g(w)$. So $b(g(w)) = |w|$.
3. The map $g$ is injective, and its image is the set of dyadic rationals $m/2^k$, $m \in \mathbb{Z}$, $k \in \mathbb{N}$.
4. The map that sends a real number $r$ to the cut of the dyadic rationals below $r$ and those above $r$ is an embedding of the ordered field $\mathbb{R}$ into $\mathbf{No}$. A real number that is not a dyadic rational has birthday $\omega$ in $\mathbf{No}$.
5. A surreal number has a finite birthday if and only if it is a dyadic rational.

The first item is due to Gonshor \cite{gonshor1986} and the others to Conway \cite{conway1976}. The numbers $\sqrt{2}$ and $\pi$ are not dyadic rationals, so by item 4 they have the same birthday. Birthdays of sums satisfy $b(x + y) \le b(x) \oplus b(y)$ with the natural sum of ordinals, and midpoints of numbers with finite birthdays satisfy $b\bigl(\tfrac{x+y}{2}\bigr) \le b(x) \oplus b(y) + 1$. The second bound does not hold in general: $\omega/2 = \{0, 1, 2, \dots \mid \omega, \omega - 1, \omega - 2, \dots\}$ is born on day $\omega \cdot 2$.

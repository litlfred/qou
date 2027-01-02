Let $\mathbf{No}$ be the ordered field of Conway's surreal numbers and $b(x)$ the birthday of $x \in \mathbf{No}$. For an ordinal $\alpha$ and a sign sequence $s \colon \alpha \to \{+, -\}$, define $v_s(\beta)$ recursively for $\beta \le \alpha$ by

$$
  v_s(\beta) = \bigl\{\, v_s(\gamma) : \gamma < \beta,\ s(\gamma) = + \ \bigm|\ v_s(\gamma) : \gamma < \beta,\ s(\gamma) = - \,\bigr\},
$$

and for a finite word $w \in \{+, -\}^*$ let $g(w) \in \mathbb{Q}$ denote the dyadic walk starting at $0$ without bounds (stepping up/down by $1$ until bounded on both sides, then stepping to the midpoint).

1. The map $(\alpha, s) \mapsto v_s(\alpha)$ is a bijection from ordinal-indexed sign sequences to $\mathbf{No}$, with $b(v_s(\alpha)) = \alpha$ \cite{gonshor1986}.
2. For every finite word $w$, the surreal value equals $g(w)$ and satisfies $b(g(w)) = |w|$.
3. The map $g$ is injective with image precisely the dyadic rationals $\{m / 2^k : m \in \mathbb{Z},\, k \in \mathbb{N}\}$ \cite{conway1976}.
4. Sending $r \in \mathbb{R}$ to the cut of dyadic rationals below and above $r$ embeds the ordered field $\mathbb{R}$ into $\mathbf{No}$; every non-dyadic real has birthday $\omega$.
5. A surreal number has finite birthday ($b(x) < \omega$) if and only if it is a dyadic rational.
6. Birthdays of sums satisfy $b(x + y) \le b(x) \oplus b(y)$ (natural ordinal sum), and finite-birthday midpoints satisfy $b\bigl(\frac{x+y}{2}\bigr) \le b(x) \oplus b(y) + 1$, whereas in general $\omega / 2 = \{0, 1, 2, \dots \mid \omega, \omega - 1, \dots\}$ has birthday $\omega \cdot 2$.

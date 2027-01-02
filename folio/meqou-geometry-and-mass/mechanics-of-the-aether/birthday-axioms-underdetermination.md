*In the six-axiom birthday-field interface abstracting Conway's surreal birthday \cite{conway1976,gonshor1986}:*

1. *The hyperreal field $\mathbb{R}^*$ equipped with the flat two-valued function*
   $$
     \mathrm{birthday}_{\flat}(x) \;=\; \begin{cases} 0 & x = 0, \\ 1 & x \neq 0 \end{cases}
   $$
   *satisfies all six birthday axioms, obeys $\mathrm{birthday}_{\flat}(x) \le 1$ for every $x \in \mathbb{R}^*$, and falsifies $\forall n \in \mathbb{N},\; \mathrm{birthday}(n) = n$. Consequently, no unbounded lower bound on birthdays is derivable from those six axioms alone.*
2. *In every model $K$ of the six birthday axioms, natural numbers satisfy the upper bound $\mathrm{birthday}(n) \le n$ for every $n \in \mathbb{N}$.*

**No lower bound on birthday is derivable from the six axioms.** Any statement $\mathrm{birthday}(x) \ge f(x)$ with $f$ unbounded is refuted by the flat model $\mathrm{birthday}_\flat(0) = 0$, $\mathrm{birthday}_\flat(x) = 1$ ($x \neq 0$), which satisfies all six axioms while failing the mixin $\mathrm{birthday}(n) = n$ at $n = 2$.

**What is not claimed.** This does not claim that the mixin is sufficient to characterise Conway's birthday. It rules out the flat model; it does not rule out every degenerate model, and whether the strengthened axiom set is categorical is open and untouched here. Nor does any of this bear on the standard-part theory, which never mentions birthdays.

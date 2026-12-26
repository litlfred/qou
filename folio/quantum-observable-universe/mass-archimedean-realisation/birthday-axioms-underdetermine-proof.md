The idea is that five of the six axioms are upper bounds on a birthday, and $\beta$
never exceeds $1$. Each of those bounds therefore holds as soon as its right-hand side
is at least $1$, and in every case it is, either outright or because the only way to
make it smaller forces the left-hand side to be $0$. The remaining axioms, the values at
$0$ and $1$ and invariance under negation, are read off from the definition. The model
already differs from Conway's birthday at $2$ and at $\omega$, which is enough to show
the axioms do not characterise it.

Recall $\beta(x) = 0$ for $x = 0$ and $\beta(x) = 1$ otherwise, on the hyperreals
$\mathbb{R}^*$, with values in the ordinals. Write $\oplus$ for the natural (Hessenberg)
sum of ordinals, which is commutative and satisfies $a \le a \oplus b$. One fact is used
throughout: $\beta(x) \le 1$ for every $x$, since both possible values are $0$ and $1$.

*Values at $0$ and $1$.* $\beta(0) = 0$ by definition, and $\beta(1) = 1$ because
$1 \ne 0$ in the field $\mathbb{R}^*$.

*Negation.* $-x = 0$ exactly when $x = 0$, so $\beta(-x)$ and $\beta(x)$ fall in the
same case of the definition and agree.

*Sum bound, $\beta(x + y) \le \beta(x) \oplus \beta(y)$.* If $x + y = 0$ the left side
is $0$ and there is nothing to prove. Otherwise $x$ and $y$ are not both $0$; say
$x \ne 0$, the other case being symmetric because $\oplus$ is commutative. Then
$\beta(x) = 1$, so the right side is at least $1 \oplus \beta(y) \ge 1$, while the left
side is at most $1$.

*Average bound, $\beta\bigl(\tfrac{x+y}{2}\bigr) \le \beta(x) \oplus \beta(y) + 1$.*
Since ordinals are nonnegative, the right side is at least $0 + 1 = 1$, for every $x$
and $y$; the left side is at most $1$. No case analysis is needed. This is the axiom
that the unintended model satisfies by slack alone, as the statement observes.

*Real numbers are born by day $\omega$.* For a real $r$ viewed in $\mathbb{R}^*$,
$\beta(r) \le 1 < \omega$.

So $\beta$ satisfies all six axioms. It is not Conway's birthday \cite{conway1976}: under
Conway's construction $2$ is born on day $2$ and $\omega$ on day $\omega$, whereas
$\beta(2) = \beta(\omega) = 1$. The second witness can be stated without reference to
Conway's values: $\omega$ exceeds every natural number in $\mathbb{R}^*$, yet $\beta$
assigns it the birthday $1 < \omega$. Hence the six axioms admit a model other than
the intended one. ∎

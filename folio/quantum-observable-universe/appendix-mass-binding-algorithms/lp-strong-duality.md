Let $A \in \mathbb{R}^{m \times n}$, $a \in \mathbb{R}^m$ and $c \in \mathbb{R}^n$, with primal program $\min\, c^{\top} x$ subject to $Ax = a$, $x \ge 0$, and dual program $\max\, a^{\top}\lambda$ subject to $\lambda^{\top} A \le c$, as in Proposition \ref{prop:lp-weak-duality-ordered-ring}.

1. If the primal program is feasible and $v \in \mathbb{R}$ is a lower bound for $c^{\top} x$ on its feasible set, then there is a dual-feasible $\lambda$ with $v \le a^{\top} \lambda$.
2. If $x$ is primal optimal, there is a dual-optimal $\lambda$ with $a^{\top} \lambda = c^{\top} x$.
3. In particular the duality gap $c^{\top} x - a^{\top} \lambda$ of that pair is $0$.

Weak duality is an identity and a sign check over any ordered ring. Strong duality needs one more input, part 1: a lower bound on the primal is reached by the objective of some dual point. Over $\mathbb{R}$ this is proved from Farkas' lemma; parts 2 and 3 then follow from part 1 and weak duality alone.

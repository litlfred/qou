Let $R$ be a commutative ring and $A$ an $R$-algebra that contains $R$. Let $R = F_0 \subseteq F_1 \subseteq \cdots$ be $R$-submodules of $A$ with union $A$ and $F_m F_n \subseteq F_{m+n}$, each finitely generated and projective over $R$. Suppose that the Rees algebra $\tilde A = \bigoplus_{n \ge 0} F_n\, t^n \subseteq A[t]$, graded by the powers of $t$, is noetherian on the left and on the right.

Let $X$ be a complex of graded $\tilde A$-bimodules. Invert the action of $t$ on the left and on the right, and let $X_{(1)}$ be the part of internal degree $0$. It is a complex of $A$-bimodules: $a \in F_n$ acts from the left as $(a t^n)\,t^{-n}$, and in the same way from the right. Put $X' = X_{(1)}[-1]$. We use the notions of [the definition of dualizing complexes](#def:graded-dualizing-complexes) for the graded algebra $\tilde A$ and for the algebra $A$ without a grading.

1. If $X$ is a rigid dualizing complex over $\tilde A$, then $X'$ is a rigid dualizing complex over $A$.
2. If moreover $X$ satisfies the Auslander condition, then so does $X'$.
3. Let $R$ be a field and $X$ a rigid dualizing complex over $\tilde A$. If $X$ is Macaulay on the left, then so is $X'$, and the same holds on the right.
4. Let $R$ be a field and $X$ a balanced dualizing complex over $\tilde A$. Then $X$ is rigid, so items 1 to 3 hold for $X$.

Item 4 is a theorem of \cite{yekutieli-zhang1999-auslander-dualizing}; its first part goes back to Van den Bergh. No finiteness of $A$ over $R$ is assumed. When $A$ is finitely generated as an $R$-module, [the dual of the Rees algebra](#thm:rees-rigid-dual) gives the complex explicitly.

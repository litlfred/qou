**Idea.** With $t = 3$ the seven numbers are a direct count. For the converse, each wrong threshold already spoils one of the first four closures.

**The closed form.** Summing the shell sizes gives $C_N = \sum_{k=0}^{N}(k+1)(k+2) = (N+1)(N+2)(N+3)/3$, so the unmodified closures are $2, 8, 20, 40, 70, 112, 168$.

**If $t = 3$.** The levels $0, 1, 2$ keep $2, 8, 20$. The levels $3, 4, 5, 6$ give $20 + 8$, $40 + 10$, $70 + 12$ and $112 + 14$, that is $28, 50, 82, 126$.

**Only if.** If $t \geq 4$, the closure at $N = 3$ is the unmodified $40$, not $28$. If $t = 2$, the closure at $N = 2$ is $8 + 6 = 14$, not $20$. If $t = 1$, the closure at $N = 1$ is $2 + 4 = 6$, not $8$. So $t = 3$. $\square$

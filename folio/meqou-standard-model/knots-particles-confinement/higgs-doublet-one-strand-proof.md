**Proof.** The idea is that a crossing exchanges the two strands, so it can respect isospin only if isospin does not tell them apart.

*Items 1 and 2.* A strand up counts $+1$ and a strand down counts $-1$. One such term is $\pm 1$, and the sum of two is $2$, $0$ or $-2$.

*Item 3.* The crossing sends a state to a combination of that state and of the state with the two strands exchanged. The exchange does not change a sum taken over both strands. So $a\sigma + b$ joins only states with the same $2T_3$, and it commutes with $K$. Each power of $\sigma$ has the form $a\sigma + b$, by $\sigma^2 = h\sigma + 1$.

*Item 4.* Write $\sigma^k = a_k\sigma + b_k$. The quadratic relation gives $a_{k+1} = h a_k + b_k$ and $b_{k+1} = a_k$, starting from $a_0 = 0$ and $b_0 = 1$. Since $q > 1$ gives $h > 0$, induction gives $a_k > 0$ for $k \ge 1$. Take the state with $V_L$ up and $V_R$ down. The power $\sigma^k$ sends it, with coefficient $a_k \neq 0$, to the state with $V_L$ down and $V_R$ up. Counted on $V_L$ alone, $2T_3$ goes from $1$ to $-1$. If $\sigma^k$ commuted with $K$, then $q\,a_k = q^{-1}a_k$, so $(q^2 - 1)\,a_k = 0$. Both factors are positive, which is a contradiction. $\square$

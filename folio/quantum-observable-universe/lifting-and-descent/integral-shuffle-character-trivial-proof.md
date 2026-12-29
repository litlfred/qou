*Part 1.* Extend $\mathbin{\sqcup\!\sqcup}$ bilinearly to formal combinations of words. It is commutative and associative, and on words beginning with letters $a$ and $b$ it satisfies $(aw) \mathbin{\sqcup\!\sqcup} (bw') = a\,(w \mathbin{\sqcup\!\sqcup} bw') + b\,(aw \mathbin{\sqcup\!\sqcup} w')$. For $k = 0$: $u \mathbin{\sqcup\!\sqcup} \varnothing = u = a\,(v \mathbin{\sqcup\!\sqcup} \varnothing) = u^{[1]}$. For $k \ge 1$ write $u^{[k]} = a\,Q$ with $Q = v \mathbin{\sqcup\!\sqcup} u^{[k-1]}$. Then
$$
  u \mathbin{\sqcup\!\sqcup} u^{[k]} = (av) \mathbin{\sqcup\!\sqcup} (aQ) = a\,(v \mathbin{\sqcup\!\sqcup} aQ) + a\,(u \mathbin{\sqcup\!\sqcup} Q) = u^{[k+1]} + a\,\bigl(v \mathbin{\sqcup\!\sqcup} (u \mathbin{\sqcup\!\sqcup} u^{[k-1]})\bigr),
$$
using associativity and commutativity in the last term. By induction $u \mathbin{\sqcup\!\sqcup} u^{[k-1]} = k\,u^{[k]}$, so the last term is $k\,a\,(v \mathbin{\sqcup\!\sqcup} u^{[k]}) = k\,u^{[k+1]}$, and the sum is $(k+1)\,u^{[k+1]}$.

*Part 2.* Group-likeness extends linearly to $\langle S, u \mathbin{\sqcup\!\sqcup} c \rangle = S(u)\langle S, c \rangle$ for any combination $c$. By part 1, $(k+1)\langle S, u^{[k+1]} \rangle = S(u)\langle S, u^{[k]} \rangle$, and $\langle S, u^{[0]} \rangle = 1$. Induction gives $k!\,\langle S, u^{[k]} \rangle = S(u)^k$.

*Part 3.* Let $n = S(w) \in \mathbb{Z}$. By part 2, $k!$ divides $n^k$ for every $k$; the factorial grows faster than any power, and one prime makes this exact. Take a prime $p > |n|$. Then $p$ divides $p!$, which divides $n^p$, so $p$ divides $n$ because $p$ is prime. Since $|n| < p$, this forces $n = 0$.

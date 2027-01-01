Two recursions over $R$ do the work: $[N+2]_q = q^{N+1} + q^{-(N+1)} + [N]_q$ (obtained from $[n+1]_q = q^n + q^{-1}[n]_q$ and its $q \leftrightarrow q^{-1}$ mirror), and $[2N+2]_q = [N+1]_q\,(q^{N+1} + q^{-(N+1)})$ (by splitting the balanced $q$-integer sum for $[2N+2]_q$ into two halves of length $N+1$).

*Item 1.* Induct on $N$. At $N = 0$ both sides vanish. For the inductive step, add $[2N+2]_q$ to $P_N$, expand $[2N+2]_q$ with the second recursion, and rewrite $[N+2]_q$ with the first; both sides agree by ring arithmetic.

*Item 2.* The factorial identity follows directly from $[N+2]_q! = [N]_q![N+1]_q[N+2]_q$, and the symmetric-square identity follows from $\dim_q \mathrm{Sym}^2_q V_N = [N]_q[N+1]_q / [2]_q$ cleared of denominators.

*Item 3.* At $q = 1$ we have $[n]_1 = n$, so $P_N|_{q=1} = N(N+1)$. Because $N \mapsto N(N+1)$ is strictly increasing on $\mathbb{N}$, equality of values forces $N = M$, and in characteristic zero this lifts to $R$.

*Item 4.* Specialise items 1 and 3 to $N = 9$ and $N = 3$; in characteristic zero $12 \ne 90$. $\square$

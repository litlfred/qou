The decomposition itself is quantum Schur–Weyl duality \cite{jimbo1986}, taken here as
cited ([knot eigenbasis completeness](#prop:knot-eigenbasis-complete)(1)). Jimbo's
$R$-operator on $V \otimes V$, placed on the factors $i, i{+}1$, makes the generators
$\sigma_i$ act on $V^{\otimes n}$ through the Hecke algebra $H_n(R, q)$; that action
commutes with $U_q(\mathfrak{sl}_2)$, and for $q$ not a root of unity each of the two
images is the full centraliser of the other. A double-centraliser pair of semisimple
algebras splits the space as $\bigoplus V_\lambda \otimes S_\lambda$ over a common index
set, and with $\dim V = 2$ the index set is the partitions of $n$ with at most two rows;
$V_\lambda$ has highest weight $\lambda_1 - \lambda_2$, that is spin
$j = (\lambda_1 - \lambda_2)/2$. Since $B_n$ acts only through the $\sigma_i$, a braid
acts on each $S_\lambda$ through its image in $H_n(R,q)$.

What remains is to count the summands. A partition of $n$ with at most two rows is a pair
of row lengths $\lambda_1 \ge \lambda_2 \ge 0$ with $\lambda_1 + \lambda_2 = n$. It is fixed
by its second row: given $\lambda_2 = k$, the first row is $n - k$, and the condition
$\lambda_1 \ge \lambda_2$ reads $n - k \ge k$, i.e. $k \le \lfloor n/2 \rfloor$. So
$\lambda \mapsto \lambda_2$ is a bijection onto $\{0, 1, \ldots, \lfloor n/2 \rfloor\}$,
and there are $\lfloor n/2 \rfloor + 1$ summands. Under this bijection
$2j = \lambda_1 - \lambda_2 = n - 2k$, so as $k$ runs from $0$ to $\lfloor n/2 \rfloor$ the
spin runs from $n/2$ down by steps of one to $(n \bmod 2)/2$, each value once. $\square$

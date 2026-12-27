*Let $R$ be a commutative ring with $q \in R$ invertible, and let $\sigma_0, \sigma_1, \dots$ generate a tower of $R$-algebras with the braid relations, with $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ for all $i$, and with a Markov trace $\mathrm{tr}$ of parameter $z$: $\mathrm{tr}(1) = 1$, $\mathrm{tr}(xy) = \mathrm{tr}(yx)$, and $\mathrm{tr}(x\sigma_i) = z\,\mathrm{tr}(x)$ if $x$ is made of $\sigma_0, \dots, \sigma_{i-1}$.*

*For $k \ge 0$ let $N_k = (\sigma_{3k}\sigma_{3k+1}^{-1})^3$, the [nucleon word](#prop:nucleon-word-sector-trace) on the strands of nucleon $k$. Let $u_k$ be an invertible element such that $u_k$ and $u_k^{-1}$ are made of the generators $\sigma_i$ with $i \le 3k + 4$ and $i \ne 3k + 2$. Put*
$$
  B_k = u_k\,(q - \sigma_{3k+2})\,u_k^{-1}, \qquad X_0 = N_0, \qquad X_{k+1} = X_k\,N_{k+1}\,B_k .
$$

*(a) $B_k^2 = (q + q^{-1})\,B_k$ and $\mathrm{tr}(B_k) = q - z$.*

*(b) $\mathrm{tr}(X_n) = (q - z)^n\,\mathrm{tr}(N_0)^{n+1}$ for every $n \ge 0$ and every choice of the $u_k$.*

*(c) If $(q^2 + 1)\,z = q^3$, then $(q^2 + 1)^n\,\mathrm{tr}(X_n) = q^n\,\mathrm{tr}(N_0)^{n+1}$.*

The element $X_n$ describes $n + 1$ nucleons in which each nucleon after the first is tied to the earlier ones by one bond. The bond is the cup–cap $q - \sigma$. The generator $\sigma_{3k+2}$ is the only one that crosses from the first $k + 1$ nucleons to the next one. The factor $u_k$ carries the bond to other strands. It decides which earlier nucleon is bonded, through which strands, and which strands the bond passes over. By (b) none of this changes the trace, and by (c) each bond contributes the factor $q/(q^2+1) = 1/[2]_q$ if $q^2 + 1$ is invertible. The nucleon words do not depend on the flavour, so for equal routings the triton and the helion have the same element.

This extends [the statement on tree bonds](#prop:bond-factor-tree-vs-cycle) from single crossings to cup–caps between whole nucleons. It says nothing about bonds that close a cycle, where the trace can depend on the routing.

Let $R$ be a commutative ring, $n \ge 0$, and $E_{ij}$ the matrix units of the matrix algebra $\mathrm{M}_n(R)$.

1. For every $M \in \mathrm{M}_n(R)$,
$$
  \sum_{i,j=1}^{n} E_{ij}\,M\,E_{ji} = \mathrm{tr}(M)\,\mathbf{1} .
$$
2. For a unit $u \in R$ let $\tau_u(M) = u\,\mathrm{tr}(M)$. Then $\tau_u(MN) = \tau_u(NM)$, and the families $E_{pq}$ and $u^{-1}E_{qp}$, indexed by pairs $(p, q)$, are dual bases for $\tau_u$:
$$
  \sum_{p,q} \tau_u\bigl(M\,u^{-1}E_{qp}\bigr)\,E_{pq} = M
  \qquad\text{and}\qquad
  \sum_{p,q} \tau_u\bigl(E_{pq}\,M\bigr)\,u^{-1}E_{qp} = M .
$$
3. For any $c \in R$, put $N_c(M) = \sum_{i,j} E_{ij}\,M\,(c\,E_{ji})$. Then $N_c(M) = c\,\mathrm{tr}(M)\,\mathbf{1}$, and in particular $N_c(\mathbf{1}) = c\,n\,\mathbf{1}$. Moreover $N_0(M) = 0$ for every $M$, and $N_c(\mathbf{1}) = 0$ whenever $n = 0$ in $R$, whatever $c$ is.

Part 1 is the [Higman norm map](#lem:higman-norm-map) for the symmetric form $\mathrm{tr}$ on a matrix algebra, computed: it lands in the centre $R\,\mathbf{1}$ and kills commutators because the trace does. In a split semisimple algebra each Wedderburn block is such a matrix algebra and the symmetrising form restricts on it to a multiple of the trace; part 3 with $c$ playing the role of the Schur element of the block then says how the block's central idempotent is scaled \cite{higman1955, geckpfeiffer2000}. That identification with Schur elements is the standard setting and is not part of the statement here. Part 3 needs no inverse of $c$, so the formula remains meaningful when $c$ is not a unit, as at a root of unity.

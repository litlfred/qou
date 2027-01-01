The structural correspondence between the Feynman path-integral formalism and the categorical Hecke--Markov trace separates local history branching from sector block collapse and commutative subalgebra diagonalisation.

See [Table](#tbl:feynman-qou-dictionary-table-data).

**Three algebraic tiers of the discrete transition amplitude.**
By [folded-walk history sum vs two-row Schur--Weyl sector collapse](#meqou-geometry-and-mass:thm:hecke-folded-walk-spectral-collapse), evaluating the Markov trace of a braid word $W \in B_n$ of crossing length $L$ organises into three exact tiers:

1. **Local-crossing folded-history sum (permutation basis).**
   Expanding $\rho(W) = \sum_{u \in S_n} c_u(h_A)\,T_u$ via $\sigma_i^2 = h_A \sigma_i + 1$ ($h_A = q - q^{-1}$) generates a discrete Feynman sum over up to $2^{\lfloor L/2 \rfloor}$ positively and negatively folded Coxeter walks weighted by $(\pm h_A)^m$ \cite{ram2006}, mirroring continuum time-slice insertion in a local configuration basis that does not commute with the generator ($[x, H] \neq 0$). In the $N$-th jet quotient $R_N$ where $h_A^{N+1} = 0$, walks with $m > N$ folds vanish identically.

2. **Schur--Weyl and Ocneanu two-row block collapse.**
   Passing from $\{T_u\}_{u \in S_n}$ to the irreducible $H_n(R, q)$-modules collapses the $2^{\lfloor L/2 \rfloor}$ folded-history sum to $\lfloor n/2 \rfloor + 1$ finite $d_\lambda \times d_\lambda$ matrix traces over two-row partitions $\lambda = (n-k, k) \vdash n$ ($d_{(n-k,k)} = \binom{n}{k} - \binom{n}{k-1}$), independent of crossing length $L$ and finite at fixed strand count $n$ because $\operatorname{rank}_R V = 2$. Along the surface $\Sigma$ swept by a :refterm[photon]{#photon} threading a :refterm[hadron]{#hadron} braid, this trace coincides with the ribbon Reshetikhin--Turaev evaluation \cite{reshetikhin-turaev1990} and, in this framework, with the multiplicative surface holonomy of \cite{yekutieli2015}.

3. **Gelfand--Tsetlin $1 \times 1$ eigenbasis dichotomy.**
   Because $H_n(R, q)$ is non-commutative for $n \ge 3$, no single basis diagonalises all braids simultaneously. On the maximal commutative Gelfand--Tsetlin subalgebra $\mathcal{A}_n = \langle J_1, \dots, J_n \rangle$ (all $2$-strand braids, Jucys--Murphy observables, and central full twists), the Young seminormal basis $\{v_T\}_{T \in \mathrm{SYT}(\lambda)}$ is an exact simultaneous $1 \times 1$ eigenbasis ($J_m v_T = q^{2 c_T(m)} v_T$) \cite{hoefsmit1974,okounkov-vershik1996}. Outside $\mathcal{A}_n$ (such as the figure-eight braid $(\sigma_1 \sigma_2^{-1})^2 \in B_3$), off-diagonal Hoefsmit transitions mix distinct tableaux $T \neq T'$ inside each fixed $d_\lambda \times d_\lambda$ block while leaving the block trace finite and length-independent.

**Photon threading as sequential skein resolution.**
When a photon strand $\gamma$ threads a hadron braid $\beta_{\mathfrak{H}}$, each crossing encounter applies a local Hecke step $\sigma_i^{\pm 1}$: in the permutation basis each descent branches into an unfolded walk and an $h_A$-weighted fold, whereas in the two-row Schur--Weyl decomposition the entire $L$-crossing sequence multiplies inside fixed $d_\lambda \times d_\lambda$ blocks.

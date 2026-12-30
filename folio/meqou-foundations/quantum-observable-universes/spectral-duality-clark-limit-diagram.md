[The cleared Cauchy--Clark spectral duality theorem](#thm:spectral-duality-and-cleared-clark-saddles) ties together [the categorical $q$-resolvent](#def:q-resolvent), [the $q$-Laplacian spectral tower](#prop:q-laplacian-spectral-tower), and [the quantum-projective chart correspondence](#prop:spectral-chart-correspondence) into a single commutative square across the Archimedean functor $\tau_{\mathrm{Arch}}$:

```tex
\[
\begin{tikzcd}[row sep=3.2em, column sep=3.4em]
  R[T]/\bigl(P_N(T)\bigr) \;\ \&\ \; T_{i,j} = c(i - j)
    \ar[r, "{\text{cleared cofactor sum}}"]
    \ar[d, "{z\,w = q^{-1}}"']
  & P_N(z) R_{q,N}(z) = S_N(z),\quad S_N(a_k) S_N(a_{k+1}) < 0
    \ar[d, "{w^{N-1} S_N(z)}"]
  \\
  \varprojlim_K R[w]/(w^{K+1})\;:\; (1 - \alpha\theta)\Psi_\alpha \equiv 1 + \alpha\theta
    \ar[r, "{\mathcal{C}_{\le M}[\mu_{a,w}](w)}"]
    \ar[d, "{\tau_{\mathrm{Arch}}}"']
  & \bigl(\prod_i (1 - a_i w)\bigr)\mathcal{C}_{\le M} \equiv \sum_i w_i \prod_{j \neq i} (1 - a_j w)
    \ar[d, "{\tau_{\mathrm{Arch}}\;(\lvert\Theta_N\rvert \le 1)}"]
  \\
  \sigma_N = \sum_{k=1}^N w_k \delta_{\lambda_k} \;\xrightarrow{\;w^*\;}\; \sigma_\infty
    \ar[r, "{\mathcal{C}\sigma_N(z) = \int (z - \lambda)^{-1} d\sigma_N}"']
  & \tau_F\bigl(R_{q,N}(z)\bigr) \;\xrightarrow{\;N \to \infty\;}\; \mathcal{C}\sigma_\infty(z)
\end{tikzcd}
\]
```

Three structural separations govern the arrows of this diagram:

1. *Pre-Archimedean pullback of compressed Toeplitz persymmetry versus Horner--Hankel cyclic-quotient self-duality and real pole ordering.* On the upper-left corner, Item 4 of [the cleared Cauchy--Clark spectral duality theorem](#thm:spectral-duality-and-cleared-clark-saddles) pulls the finite-dimensional compressed Toeplitz structure (cf. \cite{cima-ross-wogen2008,cima-garcia-ross-wogen2010,garcia-putinar2005}) back across $\tau_{\mathrm{Arch}}$ over any commutative ring $R$: every kernel $T_{i,j} = c(i - j)$ is invariant under reversal-transpose conjugation $T_{\rho_N(i),\,\rho_N(j)} = T_{j,i}$ without complex conjugation and is uniquely determined by its $2N - 1$ first-row and first-column boundary entries via $T_{i+1,\,j+1} - T_{i,j} = 0$. The $(2N - 1)$-parameter Toeplitz persymmetry ($J_N T^{\mathsf{T}} J_N = T$ under monomial order-reversal $J_N \colon T^k \mapsto T^{N-1-k}$) must be distinguished from $N$-parameter transpose self-duality on the cyclic quotient $Q = R[T]/\bigl(P_N(T)\bigr)$ for a general monic polynomial $P_N(T) = T^N + \sum_{k=0}^{N-1} p_k T^k$: in the monomial basis $b_i = T^i \bmod P_N$, naive reversal intertwines the companion shift $S_{P_N}$ ($J_N S_{P_N}^{\mathsf{T}} J_N = S_{P_N}$) only when $P_N(T) = T^N + p_0$ (failing already at $N = 3$ for $P_3(T) = T^3 + c T^2 + c T + 1$ whenever $c \neq 0$), whereas multiplication operators $M_f(g) = f g$ on $Q$ are always transpose self-adjoint over every commutative ring $R$ with respect to the unimodular Horner--Hankel Frobenius bilinear form $B_{P_N}(g, h) = \ell_{N-1}(g h)$ extracting the $T^{N-1}$ coordinate, which pairs $b_i$ dually ($B_{P_N}(b_i, w_k) = \delta_{i,k}$) against the Horner basis $w_{N-1-j} = \sum_{m=0}^j p_{N-j+m} T^m \bmod P_N$. Neither Toeplitz persymmetry nor Horner--Hankel transpose symmetry forces real eigenvalues on its own (general complex-symmetric operators admit arbitrary complex spectra \cite{garcia-putinar2005, cima-garcia-ross-wogen2010}); strict real pole ordering $a_0 < a_1 < \dots < a_{N-1}$ enters independently from strict positivity of the Wenzl--Hoefsmit inner product \cite{wenzl1988} and the ordered-ring monotonicity $0 < [1]_q^2 < [2]_q^2 < \dots < [N]_q^2$ for $q > 1$.

2. *Exact polynomial saddle isolation without root-finding approximations.* Along the top row, clearing denominators in $\sum_{i=0}^{N-1} w_i (z - a_i)^{-1}$ produces the degree-$(N - 1)$ polynomial $S_N(z) \in R[z]$, which reduces to the formal derivative $P_N'(z)$ at uniform weights and does not vanish at a pole $a_i$ with $w_i \neq 0$ when no difference of two poles is a zero divisor. Over a strict ordered commutative ring with $a_0 < \dots < a_{N-1}$ and $w_i > 0$, the alternating endpoint signs $(-1)^{N-1-i} S_N(a_i) > 0$ enforce $S_N(a_k) S_N(a_{k+1}) < 0$ on every gap $(a_k, a_{k+1})$, isolating each stationary point algebraically by an exact polynomial $S_N$ and a rational-pole bracket.

3. *Pre-Archimedean pullback of the Aleksandrov--Clark correspondence and weak-$*$ spectral limits.* Along the middle row, [the projective chart transition](#prop:spectral-chart-correspondence) $z\,w = q^{-1}$ exchanges exterior resolvent expansion ($q > 1$) with interior power-series jets ($q^{-1} < 1$), identifying the reciprocal polynomial numerator $\sum_i w_i \prod_{j \neq i} (q^{-1} - a_j w)$ with the $(w)^{M+1}$-adic reduction of the formal Cauchy--Clark moment pairing $\mathcal{C}_{\le M}[\mu_{a,w}](w)$. Item 3 pulls both the Cayley--Clark moment correspondence and weak-$*$ spectral continuity (cf. the Aleksandrov–Clark correspondence of \cite{cima-matheson-ross2006}) back across $\tau_{\mathrm{Arch}}$ into the projective tower $\varprojlim_K R[w]/(w^{K+1})$: because $(1 - \alpha\theta)\Psi_\alpha \equiv 1 + \alpha\theta \pmod{w^{K+1}}$ is solved by a division-free triangular recurrence depending only on degrees $\le K$, stabilization of transfer symbols in the $(w)$-adic filtration forces stabilization of all Clark--Herglotz spectral moments prior to $\tau_{\mathrm{Arch}}$. Only Carathéodory--Herglotz Borel positivity ($\lvert\Theta\rvert \le 1 \implies \sigma_\infty \ge 0$) resides on the analytic side of $\tau_{\mathrm{Arch}}$, where $N \to \infty$ (and cyclotomic root-of-unity limits $\zeta_r \to 1$ along [the $q$-Laplacian spectral tower](#prop:q-laplacian-spectral-tower)) become weak-$*$ convergence $\sigma_N \xrightarrow{w^*} \sigma_\infty$ of positive Aleksandrov--Clark measures \cite{cima-matheson-ross2006}.

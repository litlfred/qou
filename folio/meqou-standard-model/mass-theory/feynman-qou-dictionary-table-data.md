| Feynman formalism | QOU categorical trace | Reference |
|:---|:---|:---|
| Configuration space of histories | :refterm[Braid group]{#meqou-foundations:braid-group} $B_n$ acting on $V^{\otimes n}$ via $H_n(R, q)$ | [braid action](#meqou-foundations:prop:braid-action-tensor) |
| Time-slice branching ($[x, H] \neq 0$) | Folded-walk sum in $\{T_u\}_{u \in S_n}$ via $\sigma_i^2 = h_A \sigma_i + 1$ (up to $2^{\lfloor L/2 \rfloor}$ walks weighted by $(\pm h_A)^m$) | [history vs spectral collapse](#meqou-geometry-and-mass:thm:hecke-folded-walk-spectral-collapse) |
| Path measure $\mathcal{D}\phi$ | Markov trace $\mathrm{tr}_M$ at $z = q^3/(q^2+1)$ on $H_n(R, q)$ | [Jones--Markov trace](#meqou-foundations:thm:jones-markov-trace) |
| Action functional $S[\phi]$ | $q$-energy $\mathfrak{E}_q(\varrho) = \mathrm{tr}_M(\rho(\beta))$ | [$q$-energy](#meqou-geometry-and-mass:def:q-energy) |
| Transition amplitude $\langle\psi_f|\psi_i\rangle$ | Two-row Ocneanu-weighted trace $\sum_{\ell(\lambda) \le 2} w_\lambda\,\mathrm{tr}_{S_\lambda}(\rho(\beta)) = \mathrm{tr}_M(\rho(\beta))$ | [categorical trace](#meqou-geometry-and-mass:prop:feynman-categorical-trace) |
| Amplitude phase $e^{iS[\phi]/\hbar}$ | Quadratic $R$-matrix eigenvalues $q$, $-q^{-1}$ of $c_{V,V}$ ($h_A = q - q^{-1}$) | [$R$-matrix braiding](#meqou-foundations:rem:r-matrix-braiding) |
| Propagator $K(x,y;t)$ | Categorical transfer matrix $\mathcal{T}(\mathfrak{H})$ | [transfer matrix](#def:categorical-transfer-matrix) |
| State space $\mathcal{H}$ | Algebraic direct limit $V_{\mathrm{phys}} = \varinjlim V^{\otimes n}$ (no metric completion) | [knot eigenbasis](#meqou-foundations:prop:knot-eigenbasis-complete) |
| Superselection sectors | Two-row Schur--Weyl summands $V_{(n-k,k)} \otimes S_{(n-k,k)}$ ($\lfloor n/2 \rfloor + 1$ blocks of size $d_\lambda \times d_\lambda$, independent of $L$) | [eigenbasis decomposition](#meqou-foundations:lem:feynman-eigenbasis-decomposition) |
| Stationary $1 \times 1$ eigenbasis $|E_n\rangle$ | Young seminormal basis $\{v_T\}_{T \in \mathrm{SYT}(\lambda)}$ on commutative Gelfand--Tsetlin subalgebra $\mathcal{A}_n = \langle J_1, \dots, J_n \rangle$ ($d_\lambda \times d_\lambda$ Hoefsmit mixing outside $\mathcal{A}_n$ for $n \ge 3$) | [history vs spectral collapse](#meqou-geometry-and-mass:thm:hecke-folded-walk-spectral-collapse) |
| Planck constant $\hbar$ | :refterm[Quantum Planck constant]{#meqou-foundations:quantum-planck-constant} $\hbar_q = 1 - q^{-1}$ | [$q$-energy](#meqou-geometry-and-mass:def:q-energy) |
| :refterm[Classical limit]{#meqou-foundations:classical-limit-functor} $\hbar \to 0$ | $q \to 1$ symmetric degeneration $H_n(R, q) \to k[S_n]$ | [classical limit](#conj:feynman-classical-limit) |
| Partition function $Z$ | $\dim_q(V^{\otimes n}) = [2]_q^{\,n} = \sum_{\ell(\lambda) \le 2} \dim_q(V_\lambda)\dim(S_\lambda)$ | [knot eigenbasis](#meqou-foundations:prop:knot-eigenbasis-complete) |
| UV slice regularisation | Absent at fixed $n$ ($\operatorname{rank}_R V = 2$ bounds slices to $\lfloor n/2 \rfloor + 1$ two-row blocks) | [history vs spectral collapse](#meqou-geometry-and-mass:thm:hecke-folded-walk-spectral-collapse) |

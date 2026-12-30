**Scope.** This proof assumes the [Stokes--DT--BPS bridge](#conj:stokes-dt-bps-bridge), for $4_1$ as for every knot: no instance of it is proved. The $4_1$ $q$-series data $W_{-1}(0)$ and the integer matrices $A, B, C$ of the factorisation are taken from \cite[§3.1, eqs.~(51), (59a), (60)]{garoufalidis-gu-marino2023peacock} and not rederived here; what is checked here is the integer matrix product that turns them into the Stokes constant $3$, and the composition through the bridge.

**Idea.** The bridge is a chain of two equalities of integer-valued invariants of a knot — Stokes constant equals Donaldson–Thomas invariant, and DT invariant equals BPS degeneracy. A chain of equalities transports a value from one end to the other. So once the Stokes end is pinned to $3$ by a computation that does not use the bridge, the BPS end is $3$ as well. The point of keeping the two inputs separate is that the bridge supplies only identifications, never the number: the number comes from the $4_1$ Stokes data.

**Step 1 — the Stokes constant of $4_1$ is $3$.** At $q \to 0$ the fundamental-solution matrix of the $4_1$ $q$-difference system is the integer matrix
$$
W_{-1}(0) = \begin{pmatrix} 0 & -2 \\ 1 & 1 \end{pmatrix}, \qquad \det W_{-1}(0) = 2,
$$
built from the constant terms $G^0_{-1}(0) = 0$, $G^1_{-1}(0) = -2$, $G^0_0(0) = G^1_0(0) = 1$ of the two $q$-series. The Stokes matrix is extracted by the sandwich $A\,W_{-1}\,B\,W_{-1}^{\mathsf T}\,C$ with $A = \begin{pmatrix} 0 & 1 \\ 1 & 1\end{pmatrix}$, $B = \begin{pmatrix} 0 & 1 \\ 1 & 0\end{pmatrix}$, $C = \begin{pmatrix} 0 & 1 \\ -1 & -2\end{pmatrix}$. Multiplying out in order,
$$
A W_{-1}(0) = \begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix},\quad
\cdot B = \begin{pmatrix} 1 & 1 \\ -1 & 1 \end{pmatrix},\quad
\cdot W_{-1}(0)^{\mathsf T} = \begin{pmatrix} -2 & 2 \\ -2 & 0 \end{pmatrix},\quad
\cdot C = \begin{pmatrix} -2 & -6 \\ 0 & -2 \end{pmatrix}.
$$
The result is $-2\,S^+(0)$ with $S^+(0) = \begin{pmatrix} 1 & 3 \\ 0 & 1 \end{pmatrix}$, the overall factor $-2$ being the normalisation of the extraction in eq.~(59a). The off-diagonal entry, the Stokes constant $\mathfrak{S}(4_1)$ attached to the geometric Borel singularity, is $3$. This is an exact integer computation of four $2\times 2$ products and can be checked by hand.

**Step 2 — transport through the bridge.** The bridge asserts, for every knot $K$, $\mathfrak{S}(K) = \Omega_{\mathrm{DT}}(K)$ (Conjecture 3(d) of \cite{garoufalidis-gu-marino2023peacock}) and $\Omega_{\mathrm{DT}}(K) = \dim \mathcal{H}_{\mathrm{BPS}}(T[K])$, the graded dimension of the BPS Hilbert space of the 3d theory $T[K]$ \cite{dimofte-gaiotto-gukov2013} (see \cite[§1.4]{garoufalidis-gu-marino2023peacock}). Taking $K = 4_1$ and reading the chain from right to left,
$$
\dim \mathcal{H}_{\mathrm{BPS}}(T[4_1]) = \Omega_{\mathrm{DT}}(4_1) = \mathfrak{S}(4_1) = 3 .
$$
Since $A_\omega(4_1)$ is by definition the figure-eight Stokes integer $\mathfrak{S}(4_1)$, this is the displayed identity.

**Why the result is not circular.** The bridge states no value for any knot; if it did, the conclusion would be an assumption in disguise. Here the only source of the integer $3$ is Step 1, which uses no part of the bridge. Conversely, Step 1 alone says nothing about BPS states: it is the bridge that gives the integer its meaning as a count of states. ∎

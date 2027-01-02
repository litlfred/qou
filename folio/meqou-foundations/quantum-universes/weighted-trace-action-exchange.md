Let $R$ be a commutative ring. For a finite-dimensional field $A \in R^n$, a symmetric $n \times n$ kinetic kernel $K$ with two-sided inverse $G$, a unit $b \in R$ with inverse $c$ ($b c = 1$), and a source $J \in R^n$, define the quadratic action $S_J(A) := b \langle A, K A \rangle - 2 \langle A, J \rangle$.

1. *(Stationary shift and cross-exchange.)* For every fluctuation $B \in R^n$, $S_J(c G J + B) = -c \langle J, G J \rangle + b \langle B, K B \rangle$. For a two-source sum $J = t j + t' j'$ and any symmetric $G$, the cross term $c \langle J, G J \rangle - c \langle t j, G(t j) \rangle - c \langle t' j', G(t' j') \rangle$ equals $2 c t t' \langle j, G j' \rangle$.
2. *(Weighted $(3, 2)$ split-bundle norms and orthogonality.)* On $R^5$ with weight $\mu$ on coordinates $\{0, 1\}$ (rank-$2$ block) and weight $\nu$ on coordinates $\{2, 3, 4\}$ (rank-$3$ block), let $w_{\nu,\mu}(u, v) := \mu(u_0 v_0 + u_1 v_1) + \nu(u_2 v_2 + u_3 v_3 + u_4 v_4)$ and set the cleared root and balanced Levi-grading vectors $T_2 = (1, -1, 0, 0, 0)$, $C_2 = (0, 0, 1, -1, 0)$, and $Y_6 = (3, 3, -2, -2, -2)$. Then
$$
  w_{\nu,\mu}(T_2, T_2) = 2\mu,
  \qquad
  w_{\nu,\mu}(C_2, C_2) = 2\nu,
  \qquad
  w_{\nu,\mu}(Y_6, Y_6) = 6(2\nu + 3\mu),
$$
and the three vectors $T_2$, $C_2$, $Y_6$ are pairwise $w_{\nu,\mu}$-orthogonal.
3. *(Equal block exponents force equal weights.)* Let $R$ be strictly linearly ordered with $\mu, \nu > 0$, and let $c, r, s \in R$ satisfy $c\,w_{\nu,\mu}(T_2, T_2) = 4$, $r c\,w_{\nu,\mu}(Y_6, Y_6) = 36$, and $s c\,w_{\nu,\mu}(C_2, C_2) = 4$ (so $r(2\nu + 3\mu) = 3\mu$ and $s\nu = \mu$). Then the following four conditions are equivalent:
   - the exclusion-channel pair exponents $9(r - 3)$ and $4r - 24s$ agree;
   - the symmetric-channel pair exponents $9(1 + r)$ and $12s + 4r$ agree;
   - $5r = 3$;
   - $\mu = \nu$ (at which $s = 1$ and $r = \tfrac35$).
4. *(Quantum-dimension averages differ for $d > 2$.)* In any strictly linearly ordered commutative ring, $d > 2$ implies $2(d^2 - 1) \neq 3 d$ (so $[3]_q / 3 \neq [2]_q / 2$ whenever $[2]_q > 2$).

The spectral-trace mechanism relating bilinear norms to trace weights goes back to Chamseddine and Connes \cite{chamseddine-connes-1997}.

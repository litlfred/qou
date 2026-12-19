The observable is $\mathcal{R} = (E(^1S) - E(^1D)) / (E(^1D) - E(^3P))$ for the ground configurations of carbon ($2p^2$) and oxygen ($2p^4$), with $E(^3P)$ the $(2J+1)$-weighted centroid of the $^3P_J$ levels. It is dimensionless, so every scale ($\alpha_{EM}$, $m_e$, the Rydberg energy) drops out. The routes below were preregistered before any comparison, and none was chosen or dropped by its miss.

**Routes.** One configuration gives $3/2$ for both atoms ([the p-shell term ratio](#prop:p-shell-term-ratio), part 1). Route Z is the first order of the $1/Z$ expansion \cite{layzer1959}. It diagonalises the electron–electron interaction on the even-parity $n = 2$ complex over a $1s^2$ core. For carbon the complex is $\{2s^2 2p^2, 2p^4\}$, which mixes in all three terms. For oxygen it is $\{2s^2 2p^4, 2p^6\}$, which mixes only in $^1S$. The orbitals are Fock's: the blocks $\mathrm{End}(V_j)$ of $L^2(S^3)$ under his stereographic reading \cite{fock1935}. Every matrix element is $Z$ times a rational, so $\mathcal{R}$ is an algebraic number independent of $Z$:

$$
\mathcal{R}_{\mathrm{C}} = \tfrac{3}{2} + \frac{5\sqrt{221876564389} - 10\sqrt{62733275266}}{2 \cdot 3^{11}}, \qquad
\mathcal{R}_{\mathrm{O}} = \frac{1696168 - 5\sqrt{89111336179}}{3^{11}}.
$$

Route Q keeps one configuration and replaces the $6j$ symbol $\{1\,1\,L;\,1\,1\,2\}$ by its $q$-analogue at $q_0$. It is reported, not promoted.

| Route | C ($2p^2$) | O ($2p^4$) | Rests on |
|---|---|---|---|
| One configuration | 1.5 | 1.5 | angular coefficients only |
| Z, first order in $1/Z$ | 1.078112 | 1.149282 | Fock orbitals, $1/r_{12}$, Pauli |
| Q, $q$-$6j$ at $q_0$ | 1.554399 | 1.554399 | $q$-deformed recoupling |
| Q, $q$-$6j$ at $s$, $s^2 = q_0$ | 1.513606 | 1.513606 | same |
| NIST \cite{sansonetti-martin2005} | 1.127156 | 1.135203 | measured |

Route Z moves both atoms from $3/2$ most of the way to the measured values. It misses carbon by $-0.049$ ($-4.4\%$) and oxygen by $+0.014$ ($+1.2\%$). Route Q moves the ratio the wrong way. In both atoms only $^1S$ moves under route Z. For carbon this is part 2 of the proposition. For oxygen, $^3P$ and $^1D$ have no partner in the complex.

**The electron–electron kernel.** Every Slater integral of one shell is a finite sum $2\pi^2 \sum_n c_n$. Here the $c_n$ are the coefficients, in the zonal harmonics $U_{n-1}(u_4)$, of a polynomial on the $S^3$ of scale $2p_0$. This is Fock's operator $\omega = 1/n$ applied against the pole (part 3). The sum stops because the pair density of two $n$-shell states is a polynomial times $e^{-2\kappa r}$. Exact agreement is checked for $F^0(1s,1s) = 5/8$, $F^2(2p,2p) = 45/512$, $F^0(2s,2p) = 83/512$ and $G^1(2s,2p) = 45/512$ (`computations/p-shell-term-ratio.witness.json`). So the electron–electron repulsion needs no kernel beyond Fock's, only the like-charge sign.

**Fine structure.** Spin–orbit coupling is a one-body operator, so it changes sign under the particle–hole duality $\Lambda^n V \cong \Lambda^{6-n} V$ of the $p$ shell, while the two-body terms keep their form \cite{condon-shortley1935}. So $^3P$ is normal in $p^2$ and inverted in $p^4$. Carbon is normal and oxygen inverted. The first-order Landé interval ratio is $2$; the measured ratios are $1.65$ (C) and $2.30$ (O). Their departure from $2$ is second order and is not derived here.

**What is open.** The second order of the $1/Z$ expansion, which separates carbon from oxygen further and is $Z$-dependent. Also open is a derivation inside the Hecke setting of Fock's reading itself.

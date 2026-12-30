Consider an [archimedean](#ex:c-quantum-universe) :refterm[quantum observable universe]{#quantum-observable-universe} with contact form $\varTheta$, state bundle $\mathcal{S}$, :refterm[instanton]{#categorical-instanton} connection $A$ and :refterm[aether deformation parameter]{#aether-parameter} $q$. Let $\mathrm{EL}$ denote the Euler–Lagrange operator of the $q$-weighted Yang–Mills–Levi functional $\mathfrak{S}_q$. Let $\nabla^A$ denote parallel transport along $A$. The upper-left object $J^1\mathcal{S}$ is the space of $1$-jets of sections of the state bundle $\mathcal{S}$ (encoding the state and its first-order derivatives). Assume:

1. the aether datum $q$ satisfies the coupling $q = 1 + \lvert\langle L_\varTheta, F_A^+\rangle\rvert$ for the Levi form $L_\varTheta$ that solves the field equation $\mathrm{Ric}_{g_\varTheta} = T^{(q)}$;
2. a section of $\mathcal{S}_{\mathrm{lin}}$ transported along $A$ satisfies $J\hbar_q\iota_{\xi_q}D_A\psi = \hat{H}_q\psi$, as in the [Schrödinger equation from the jet coaction](#rem:schrodinger-jet-coaction).

Then the following diagram commutes in this sense: the top-right path assigns to each jet the aether value $q$, and with it the solution space in the lower-right corner, and the left-bottom path sends the same jet to a section that lies in that solution space.

```tex
\[
\begin{tikzcd}[row sep=2.5em, column sep=2.5em]
  J^1\mathcal{S}
    \ar[r, "{\mathrm{EL}[\mathfrak{S}_q]}"]
    \ar[d, "\text{jet evaluation}"']
  & \bigl\{ L_\varTheta : \mathrm{Ric}_{g_\varTheta} = T^{(q)} \bigr\}
    \ar[d, "{q = 1 + \lvert\langle L_\varTheta, F_A^+\rangle\rvert}"]
  \\
  \Gamma(\mathcal{S}_{\mathrm{lin}})
    \ar[r, "\nabla^A"']
  & \bigl\{ \psi : J\hbar_q\iota_{\xi_q}D_A\psi = \hat{H}_q\psi \bigr\}
\end{tikzcd}
\]
```

The reading of each edge (top row, columns, and bottom row) is given in the [diagram interpretation](#rem:main-commutative-diagram-interpretation).

Let $A$, $q > 1$ and the matrix coefficients $D^j_{mn}$ be as in [the quantum Peter–Weyl theorem](#prop:quantum-peter-weyl). The generators of $U_q(\mathfrak{sl}_2)$ act on the columns of the fundamental matrix: $K$ is the automorphism of $A$ that multiplies the first column by $q^{-1}$ and the second by $q$, and $E$, $F$ are the operators with
$$
E\begin{pmatrix}\alpha&\beta\\ \gamma&\delta\end{pmatrix} = \begin{pmatrix}0&\alpha\\ 0&\gamma\end{pmatrix}, \qquad
F\begin{pmatrix}\alpha&\beta\\ \gamma&\delta\end{pmatrix} = \begin{pmatrix}\beta&0\\ \delta&0\end{pmatrix}, \qquad
X(xy) = X(x)\,K(y) + x\,X(y) \quad (X = E, F).
$$
Let $\Delta_q$ be the Casimir operator

$$
  \Delta_q = q\,K^{-1}FE + \frac{q^{-1}K + qK^{-1} - q - q^{-1}}{(q - q^{-1})^2}.
$$

Then, for every spin $j \in \tfrac12\mathbb{Z}_{\ge 0}$:

$$
  \Delta_q D^j_{mn} = [j]_q[j+1]_q\, D^j_{mn}, \qquad [x]_q = \frac{q^x - q^{-x}}{q - q^{-1}}.
$$

The eigenspace of $\Delta_q$ for $[j]_q[j+1]_q$ is spanned by the $D^j_{mn}$ and has dimension $(2j+1)^2$. The operator $\Delta_q$ commutes with left and right translations, and it is symmetric for the inner product $\int_A x^\dagger y$.

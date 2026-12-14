*Let $q$ be a real number with $q > 1$ (so $q$ is not a root of unity and every
$1 - q^{2k}$, $k \neq 0$, is non-zero), write $h = q - q^{-1}$, and for a standard Young
tableau $s$ and $1 \le i < n$ let $\rho = c(s, i{+}1) - c(s, i)$ be the axial distance
(content difference) between the cells containing $i{+}1$ and $i$, and $s_i s$ the tableau
obtained by swapping $i$ and $i{+}1$. Put*

$$
  a_\rho = \frac{q - q^{-1}}{1 - q^{-2\rho}} .
$$

*(i) For each partition $\lambda \vdash n$ the Hoefsmit seminormal form
\cite{hoefsmit1974,ram1997}*

$$
  \sigma_i\, v_s \;=\; a_\rho\, v_s \;+\; \big(q^{-1} + a_\rho\big)\, v_{s_i s},
  \qquad v_{s_i s} := 0 \text{ if } s_i s \text{ is not standard},
$$

*defines a representation $\rho_\lambda$ of $H_n(R, q)$ on the space with basis the
$d_\lambda = |\mathrm{SYT}(\lambda)|$ standard tableaux of shape $\lambda$, and the
$\rho_\lambda$, $\lambda \vdash n$, are the irreducible representations of $H_n(R,q)$.*

*(ii) On each pair $\{s, s_i s\}$ of standard tableaux, $\rho_\lambda(\sigma_i)$ is a
$2 \times 2$ block whose off-diagonal entries multiply to $a_\rho a_{-\rho} + 1$; rescaling
$v_{s_i s}$ turns it into the symmetric block*

$$
  \begin{pmatrix} a_\rho & b \\ b & a_{-\rho} \end{pmatrix},
  \qquad b^2 = a_\rho\, a_{-\rho} + 1,
$$

*which satisfies the Hecke relation $\sigma_i^2 = (q - q^{-1})\,\sigma_i + 1$.*

*(iii) For $n = 3$ the symmetric matrices*

$$
  \rho_{(2,1)}(\sigma_1) = \begin{pmatrix} q & 0 \\ 0 & -q^{-1} \end{pmatrix},
  \qquad
  \rho_{(2,1)}(\sigma_2) = \begin{pmatrix} a_{-2} & b \\ b & a_{2} \end{pmatrix},
  \qquad b^2 = a_{-2}\, a_2 + 1,
$$

*on the tableaux $\tiny\begin{smallmatrix}1&2\\3\end{smallmatrix}$,
$\tiny\begin{smallmatrix}1&3\\2\end{smallmatrix}$, together with the scalars
$\rho_{(3)}(\sigma_i) = q$ and $\rho_{(1,1,1)}(\sigma_i) = -q^{-1}$, satisfy both the Hecke
relation and the braid relation $\sigma_1 \sigma_2 \sigma_1 = \sigma_2 \sigma_1 \sigma_2$.*

These matrices are the explicit $R$-matrix evaluations that dictate topological crossings
in braid and knot diagrams.

An endomorphism of $V \otimes V$ has four ends, two below and two above. Joining two ends that belong to different strands of the same side, or closing one strand, leaves an endomorphism of $V$, which is a scalar by hypothesis. There are four such contractions, and together they determine $\Phi$ up to the identity, $E$ and two corner entries. The relations of quantum $\mathrm{SL}_2$ remove the corners.

Write $a, b, c, d$ for the entries of $T$, with rows $(a, b)$ and $(c, d)$. They satisfy $ab = q\,ba$, $ac = q\,ca$, $bd = q\,db$, $cd = q\,dc$, $bc = cb$, $ad = 1 + q\,bc$ and $da = 1 + q^{-1}bc$. So $T$ has the inverse
$$
  S = \begin{pmatrix} d & -q^{-1}b \\ -q\,c & a \end{pmatrix}.
$$
A linear map $f$ on $V$ commutes with the coaction exactly when its matrix satisfies $Tf = fT$. Let $\Phi$ be an endomorphism of $V \otimes V$ for $H$, and write $\Phi(ij, kl)$ for its entry in row $ij$ and column $kl$. The map $E$ is $v$ times the row $\epsilon = (0, 1, -q, 0)$. The relations say that $v$ is fixed by the coaction and that $\epsilon$ is invariant, so $s \cdot \mathrm{id} + tE$ is always an endomorphism. One proves the converse.

**Step 1: four contractions.** The following matrices commute with $T$:
$$
\begin{aligned}
  &\begin{pmatrix} -x_{10} & -q\,x_{11} \\ x_{00} & q\,x_{01} \end{pmatrix}, & x &= \epsilon\,\Phi, \quad x_{kl} = \Phi(01, kl) - q\,\Phi(10, kl);\\
  &\begin{pmatrix} y_{10} & -q\,y_{00} \\ y_{11} & -q\,y_{01} \end{pmatrix}, & y &= \Phi\,v, \quad y_{kl} = \Phi(kl, 01) - q\,\Phi(kl, 10);\\
  &\bigl(\Phi(i0, j0) + q^2\,\Phi(i1, j1)\bigr)_{ij}; & &\bigl(q^2\,\Phi(0i, 0j) + \Phi(1i, 1j)\bigr)_{ij}.
\end{aligned}
$$
For the first, $x$ is invariant because $\epsilon$ is: $x_{kl} = \sum_{m,n} x_{mn}T_{mk}T_{nl}$. Multiply on the right by $S_{lp}$ and sum over $l$. This moves one factor to the other side, $\sum_l x_{kl}S_{lp} = \sum_m x_{mp}T_{mk}$, and these four equations say that the matrix commutes with $T$. The second is the same with $S$ on the left. The third is the closure of the second strand. Multiply the equation for $\Phi$ by $S$ in the second strand and use
$$
  \sum_l g_l\,T_{ln}S_{kl} = \delta_{nk}\,g_n , \qquad g = (1, q^2),
$$
which follows from the relations. The weights $g$ repair the order of the two factors; they are the weights of the quantum trace. The fourth is the closure of the first strand. There $S$ stands on the left, the weights are $g = (q^2, 1)$, and the identity is $\sum_l g_l\,S_{lk}T_{nl} = \delta_{nk}\,g_n$.

By hypothesis each of the four matrices is a scalar: its off-diagonal entries vanish and its diagonal entries agree.

**Step 2: linear algebra.** Take first the entries that change the number of $e_1$ by one. The first two contractions give $\Phi(01, 00) = q\,\Phi(10, 00)$ and $\Phi(11, 01) = q\,\Phi(11, 10)$, and the two closures give
$$
  \Phi(10, 00) + q^3\,\Phi(11, 10) = 0, \qquad q^3\,\Phi(10, 00) + \Phi(11, 10) = 0 .
$$
So $(q^6 - 1)\,\Phi(10, 00) = 0$, and all four entries vanish. The four entries $\Phi(00, 01)$, $\Phi(00, 10)$, $\Phi(01, 11)$, $\Phi(10, 11)$ vanish in the same way.

Among the six entries that preserve the number of $e_1$, the first two contractions give
$$
\begin{aligned}
  \Phi(01, 10) - q^2\,\Phi(10, 01) &= q\,\bigl(\Phi(10, 10) - \Phi(01, 01)\bigr),\\
  \Phi(10, 01) - q^2\,\Phi(01, 10) &= q\,\bigl(\Phi(10, 10) - \Phi(01, 01)\bigr),
\end{aligned}
$$
so $(1 + q^2)\bigl(\Phi(01, 10) - \Phi(10, 01)\bigr) = 0$ and the two entries agree. The two closures give
$$
\begin{aligned}
  \Phi(00, 00) + q^2\,\Phi(01, 01) &= \Phi(10, 10) + q^2\,\Phi(11, 11),\\
  q^2\,\Phi(00, 00) + \Phi(10, 10) &= q^2\,\Phi(01, 01) + \Phi(11, 11).
\end{aligned}
$$
Their sum is $(1 + q^2)\bigl(\Phi(00, 00) - \Phi(11, 11)\bigr) = 0$. Put $s = \Phi(00, 00)$ and $t = -q^{-1}\Phi(01, 10)$. The remaining equations give $\Phi(01, 01) = s + t$ and $\Phi(10, 10) = s + q^2 t$, because $1 - q^2$ is a unit. So $\Psi = \Phi - s \cdot \mathrm{id} - tE$ has at most two nonzero entries, the corners $\rho = \Psi(11, 00)$ and $\sigma = \Psi(00, 11)$.

**Step 3: the corners vanish.** $\Psi$ is again an endomorphism for $H$. Its equation contains
$$
  \rho\,bd = 0, \qquad \rho\,ba = 0, \qquad \rho\,a^2 = \rho\,d^2 .
$$
One shows that $\rho\,b = \rho\,c = 0$. From $\rho\,b\,ad = 0$ and $\rho\,b\,da = 0$ one gets $\rho\,b = -q\,\rho\,b\,bc$ and $q\,\rho\,b = -\rho\,b\,bc$. Hence $(q^2 - 1)\,\rho\,b = 0$, and $\rho\,b = 0$. Next, $a^2c = q^2\,ca^2$ and $cd^2 = q^2\,d^2c$. Multiply $\rho\,a^2 = \rho\,d^2$ by $c$ on the right and on the left:
$$
  q^2\,\rho\,ca^2 = \rho\,d^2c = q^{-2}\rho\,cd^2 = q^{-2}\rho\,ca^2 .
$$
So $(q^4 - 1)\,\rho\,ca^2 = 0$, and $\rho\,ca^2 = 0$. Multiply by $d^2$ on the right. Since $\rho\,b = 0$, every product that contains $b$ is killed by $\rho$, so $ad$ may be replaced by $1$, and $0 = \rho\,ca^2d^2 = \rho\,c$.

The matrix with $\rho$ in the upper left corner and zeros elsewhere commutes with $T$, because $\rho\,b = \rho\,c = 0$. By hypothesis it is a scalar, so $\rho = 0$. The relations do not change when $b$ and $c$ are exchanged. The equation for $\Psi$ also contains $\sigma\,cd = 0$, $\sigma\,ca = 0$ and $\sigma\,a^2 = \sigma\,d^2$, and the same argument gives $\sigma = 0$.

So $\Phi = s \cdot \mathrm{id} + tE$. The pair is unique, since $s$ is the entry at $(00, 00)$ and $s + t$ is the entry at $(01, 01)$.

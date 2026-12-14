Colour the three strands of a braid word by the variables $t_1, t_2$. A positive crossing $\sigma_i$ acts on positions $i, i+1$ by

$$
\begin{pmatrix} 1 - t & t \\ 1 & 0 \end{pmatrix},
$$

where $t$ is the colour of the strand at position $i+1$. A negative crossing $\sigma_i^{-1}$ acts by

$$
\begin{pmatrix} 0 & 1 \\ t^{-1} & 1 - t^{-1} \end{pmatrix},
$$

where $t$ is the colour of the strand at position $i$. The product of these matrices along the word is the coloured Burau matrix $B(w)$. Write $M_{00}(w)$ for the principal minor of $I - B(w)$ obtained by deleting the first row and column.

**Proposition (conditional on hypothesis H5).** *For the words $e = \sigma_0\sigma_1\sigma_0$, $\mu = \sigma_0^4\sigma_1^{-1}$ and $\tau = \sigma_0^2\sigma_1^{-1}\sigma_0\sigma_1^{-1}$, colour each strand by its component of the closure, with strand $0$ coloured $t_1$. Then the colouring closes up, and*

$$
M_{00}(e) = 1 - t_1, \qquad
M_{00}(\mu) = t_2^{-1}(1 - t_1)(1 + t_1 t_2), \qquad
M_{00}(\tau) = -(t_1 t_2)^{-1}(1 - t_1)(t_1 - 1)(t_2 - 1).
$$

*Under H5 the Alexander polynomials of the three closures are*

$$
\Delta_e = 1, \qquad \Delta_\mu = 1 + t_1 t_2, \qquad \Delta_\tau = (t_1 - 1)(t_2 - 1).
$$

**H5.** *For each of the three closures, $M_{00} = u\,(1 - t_1)\,\Delta$, with $u$ the signed monomial shown above.* This is Morton's formula for the coloured Burau matrix of a closed braid, specialised to these links. Its Lean statement is pending. The Alexander polynomial is defined only up to a factor $\pm t_1^a t_2^b$, so fixing $u$ fixes the representative.

*Proof.* The three minors are products of $3 \times 3$ matrices with entries in $\mathbb{Z}[t_1^{\pm 1}, t_2^{\pm 1}]$. Given H5, cancel the nonzero factor $u\,(1 - t_1)$ when $t_1 \neq 1$. $\square$

These are the polynomials that enter the ladder values of the orientation-annulus index in [`prop:lepton-ladder-annulus-index`](lepton-ladder-annulus-index.md). With this result, that input is computed from the braid words rather than read from a table, and the remaining topological step is the single named hypothesis H5.

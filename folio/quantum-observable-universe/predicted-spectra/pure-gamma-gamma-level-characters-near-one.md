Let $q$ be a real number with $q \ge 1$, and let $H_4(q)$ have generators $\sigma_0, \sigma_1, \sigma_2$ with $\sigma_i^2 = (q - q^{-1})\sigma_i + \mathbf{1}$. Put
$$
  a_{1} = q,\quad a_{-1} = -q^{-1},\quad
  a_{2} = \frac{q^3}{q^2+1},\quad a_{-2} = -\frac{1}{q(q^2+1)},\quad
  a_{3} = \frac{q^5}{q^4+q^2+1},\quad a_{-3} = -\frac{1}{q(q^4+q^2+1)},
$$
which for $q \ne 1$ are $a_\rho = (q - q^{-1})/(1 - q^{-2\rho})$, and $b_\rho = 1 + a_\rho a_{-\rho}$ for $\rho = 2, 3$. Define matrices for the generators on the two-row shapes $\lambda \vdash 4$:
$$
  \rho_{(3,1)}:\;
  \sigma_0 \mapsto \begin{pmatrix} q & 0 & 0 \\ 0 & q & 0 \\ 0 & 0 & -q^{-1} \end{pmatrix},\;
  \sigma_1 \mapsto \begin{pmatrix} q & 0 & 0 \\ 0 & a_{-2} & b_2 \\ 0 & 1 & a_2 \end{pmatrix},\;
  \sigma_2 \mapsto \begin{pmatrix} a_{-3} & b_3 & 0 \\ 1 & a_3 & 0 \\ 0 & 0 & q \end{pmatrix},
$$
$$
  \rho_{(2,2)}:\;
  \sigma_0, \sigma_2 \mapsto \begin{pmatrix} q & 0 \\ 0 & -q^{-1} \end{pmatrix},\;
  \sigma_1 \mapsto \begin{pmatrix} a_{-2} & b_2 \\ 1 & a_2 \end{pmatrix},
  \qquad
  \rho_{(4)}:\; \sigma_i \mapsto q ,
$$
with $\rho_\lambda(\sigma_i^{-1}) = \rho_\lambda(\sigma_i) - (q - q^{-1})$. These are Hoefsmit's seminormal matrices \cite{hoefsmit1974,ram1997} (Proposition \ref{prop:hoefsmit-seminormal-form}) with each off-diagonal pair normalised to $(b_\rho, 1)$; here $\sigma_i$ acts by the transposition $(i+1\ i+2)$, so $\sigma_i$ is $\sigma_{i+1}$ there; at $q = 1$ the matrices are the limits of these rational expressions. The basis of $(3,1)$ is the standard tableaux $T_4, T_3, T_2$, where $T_k$ has $k$ in its second row, and the basis of $(2,2)$ is $T_{34}, T_{24}$, where $T_{jk}$ has second row $\{j, k\}$; $(4)$ has one tableau.

Let $V_0 = \sigma_0\sigma_1^{-1}$ be the vertex term of the photon (Proposition \ref{prop:gamma-gamma-generates-particles}), $B_0 = \sigma_0^{-1}\sigma_1$ its mirror image, and $V_1 = \sigma_1\sigma_2^{-1}$, $B_1 = \sigma_1^{-1}\sigma_2$ the shifts of $V_0$, $B_0$ to strands $2$--$4$. A *$\gamma\gamma$ word* is a word $w = v_1 \cdots v_m$ in these four vertices; for such a word, $\rho_\lambda(w)$ is the product of the matrices of its $2m$ letters in order, and its permutation is the image of $w$ under $\sigma_i^{\pm 1} \mapsto (i{+}1\;\; i{+}2) \in S_4$. Call $w$ *pure* if its permutation is the identity. For a two-row shape $\mu$ with $1 \le |\mu| \le 4$ the *level character* of $w$ is
$$
  \chi_\mu(w) \;=\; \sum_{\lambda \in \{(4),\,(3,1),\,(2,2)\}} \frac{y_\lambda}{y_\mu}
  \sum_{\substack{T \text{ a tableau of shape } \lambda \\ T|_{\le |\mu|} \text{ has shape } \mu}} \rho_\lambda(w)_{TT},
  \qquad
  y_\lambda = \frac{[\lambda_1 - \lambda_2 + 1]_q}{[2]_q^{\,|\lambda|}} ,
$$
where $T|_{\le k}$ is the subtableau of entries at most $k$, $[n]_q = q^{n-1} + q^{n-3} + \cdots + q^{1-n}$, and $y_\lambda$ is the convention-D weight of Theorem \ref{thm:jones-markov-trace}. There are eight such $\mu$: $(1)$, $(2)$, $(1,1)$, $(3)$, $(2,1)$, $(4)$, $(3,1)$, $(2,2)$.

**Statement.** Let $w$ be a pure word of length $m \ge 1$ in $V_0, B_0, V_1, B_1$. Then for every real $q$ with
$$
  1 \;\le\; q \;\le\; 1 + \frac{1}{12\,m}
$$
all eight level characters satisfy $\chi_\mu(w) \ge 0$.

The proof shows more: in this window every diagonal entry of $\rho_{(3,1)}(w)$ and of $\rho_{(2,2)}(w)$ is non-negative, and $\rho_{(4)}(w) = 1$ for every word, pure or not. The constant $1/12$ is the one this perturbation argument yields; the statement does not claim it is optimal, and a window of the form $1 + c/m$ shrinks as the word grows.

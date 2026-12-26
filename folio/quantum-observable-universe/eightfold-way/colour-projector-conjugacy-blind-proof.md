Cyclicity gives $\tau((ux)u^{-1}) = \tau(u^{-1}(ux)) = \tau((u^{-1}u)x) = \tau(x)$ (`trace_invariant_under_unit_conjugation`).

On the $(2,1)$ block, take $\sigma_0 = \begin{pmatrix} q & 1 \\ 0 & -q^{-1}\end{pmatrix}$, $\sigma_0^{-1} = \begin{pmatrix} q^{-1} & 1 \\ 0 & -q\end{pmatrix}$ and $\sigma_1 = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q\end{pmatrix}$. Item 1 is a finite check over $\mathbb Z$ (`decide`). Item 2 is the trace of an explicit product, equal to $q - q^{-1}$ modulo $q q^{-1} = 1$. Item 3 multiplies out $\sigma_1^2$ and $\sigma_1^3$ entry by entry modulo $q q^{-1} = 1$.

For the Gram statements, symmetry gives $\langle v, Gw\rangle = \langle Gv, w\rangle = 0$, so $Gw = b$ forces $\langle v, b\rangle = 0$. Linearity gives $G(w_0 + tv) = Gw_0 + tGv = b$, and the norm expands bilinearly. The sum of the norms of $w_0 \pm v$ is $2\langle w_0, w_0\rangle + 2\langle v, v\rangle > 2\langle w_0, w_0\rangle$.

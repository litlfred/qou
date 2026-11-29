By the [MI--SW abelianisation](#prop:mi-sw-abelianisation), the $n$-th prolonged
Seiberg--Witten differential $\lambda_{\mathrm{SW}}^{(n)}$ is the Cartan
component of the abelianised connection on the :refterm[exceptional divisor]{#exceptional-divisor}
$\mathcal{S}_c \cong \mathbb{P}^1(\mathbb{C})$. As a connection $1$-form on a
genus-zero curve it is meromorphic, with poles confined to the branch points
$z_c$ (the only points where the prolonged connection degenerates).

$\mathcal{S}_c$ is compact, so $\lambda_{\mathrm{SW}}^{(n)}$ has finitely many
poles $p_1,\dots,p_k$, all at branch points. For a cycle $\gamma$ bounding a
region whose poles are $E \subseteq \{p_1,\dots,p_k\}$, the residue theorem gives

$$
\oint_{\gamma}\lambda_{\mathrm{SW}}^{(n)}
\;=\;
2\pi i \sum_{p_j\,\in\,E}\mathrm{Res}_{p_j}\,\lambda_{\mathrm{SW}}^{(n)},
$$

the right-hand side being a finite sum of local residues. Identifying the
left-hand side with the prolonged period $a_D^{(n)}$ of
[Abelianisation of the MI integral on exceptional divisors](#prop:mi-sw-abelianisation) gives the residue-sum
shape: the period is computed by collecting residues, with no contour
integration — *once $E$ is known*.

**Scope.** The sum cannot range over all $k$ poles, nor can the period be
taken over a generating cycle of $\mathcal{S}_c$. $\mathbb{P}^1(\mathbb{C})$ has
$H_1 = 0$, so there is no generating cycle; and on a compact Riemann surface the
residues of a meromorphic $1$-form over *all* poles **sum to zero**, which would
give $a_D^{(n)} = 0$ at every level. Hence, whenever $a_D^{(n)} \neq 0$, the
enclosed set $E$ is a *proper* subset of $\{p_1,\dots,p_k\}$.
$\qquad\blacksquare$

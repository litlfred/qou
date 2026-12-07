**Proof.** The Riemann--Hurwitz formula compares the Euler characteristic of a branched cover with that of its target. If $\pi\colon X\to Y$ is a non-constant map of compact Riemann surfaces of degree $d$, and $e_p$ is the local degree of $\pi$ at $p\in X$, then away from the finitely many points with $e_p>1$ the map is a $d$-sheeted covering, so Euler characteristics multiply by $d$; each ramification point is counted $e_p-1$ times too few, and correcting for it gives
$$
  2g(X)-2=d\,\bigl(2g(Y)-2\bigr)+R_{\mathrm{tot}},\qquad R_{\mathrm{tot}}=\sum_{p\in X}(e_p-1)
$$
\cite{forster1981}, \cite{hartshorne-1977}.

Here $X=\Sigma_4$ has genus $4$, $Y=\mathbb{P}^1$ has genus $0$, and $d=4$ by hypothesis. The left side is $2\cdot4-2=6$ and the first term on the right is $4\cdot(-2)=-8$, so
$$
  R_{\mathrm{tot}}=6-4\cdot(-2)=14 .
$$

The formula fixes only the total $R_{\mathrm{tot}}$. How the $14$ units are distributed over branch points, and hence how many branch points there are, depends on the particular map: a general degree-$4$ map has $14$ simple branch points, while more special maps have fewer. The count of $6$ branch points, like the existence of the covering itself, is therefore a hypothesis of the lemma, and the Lean declaration likewise carries the genera, the degree and the branch count as fields and derives only $R_{\mathrm{tot}}=14$ by arithmetic. $\square$

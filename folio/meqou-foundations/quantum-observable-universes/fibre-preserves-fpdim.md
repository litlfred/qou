Keep the setting of [polynomial growth of the fibre](#conj:fibre-polynomial-growth): $V$ generates the Temperley–Lieb category at generic $q$, and $n = \operatorname{rank} \tau(V)$. Write
$$
  m_k = \dim \operatorname{Hom}_{\mathbf{C}}(\emptystrand, V^{\otimes 2k}).
$$
This is a count inside the braided monoidal category $\mathbf{C}$, with no reference to $\tau$. For the Temperley–Lieb category it is the number of non-crossing pairings of $2k$ points, the Catalan number $m_k = C_k$, at every generic $q$. The **Frobenius–Perron dimension** of $V$ is the growth rate $\operatorname{FPdim} V = \lim_k m_k^{1/2k}$ (cf. the Frobenius–Perron dimension of a fusion category \cite{egno2015}); here $\operatorname{FPdim} V = 2$.

Through the integral $\int_A$ of the coend, $m_k = \int_A \chi_V^{2k}$, the $2k$-th moment of the character of $V$. Its growth rate is the quantity in the Kesten criterion for coamenability of a compact quantum group \cite{kyed2008}. The statement below uses only the integral, not a norm.

**Principle (fibre functor preserves Frobenius–Perron dimension).** The fibre dimension is not exponentially larger than the hom counts: there are $C$ and $e$ with
$$
  n^{2k} \le C\,(k+1)^{e}\, m_k \qquad \text{for every } k,
$$
that is, $\operatorname{rank} \tau(V) = \operatorname{FPdim} V$.

The following are proved.

1. For any fibre functor, $m_k \le n^{2k}$, because $\tau$ sends $\operatorname{Hom}(\emptystrand, V^{\otimes 2k})$ into $\tau(V)^{\otimes 2k}$. So $\operatorname{FPdim} V \le \operatorname{rank} \tau(V)$ always, and the principle is the reverse bound.
2. With $m_k = C_k$, the inequality holds for some $C$, $e$ if and only if $n \le 2$. The bounds used are $4^k \le 2(k+1)^2 C_k$ and $C_k \le 4^k$; for $n \ge 3$, $n^{2k} \ge 2^k \cdot 4^k$ outgrows every polynomial multiple of $C_k$.
3. Since the ranks are non-negative, $n \ge 2$; so the principle gives $n = 2$.
4. On ranks $n \ge 2$, the principle, Kesten coamenability, [polynomial growth](#conj:fibre-polynomial-growth) (axiom N0 on the vacuum algebra), and two-strand tomographic completeness are mutually equivalent and each force $n = 2$. In particular, under axiom N0 and the Temperley–Lieb Catalan hom-counts $m_k = C_k$, both Kesten coamenability and preservation of Frobenius–Perron dimension hold unconditionally, together with the volume form from rigidity, the rank half of $\mathrm{SU}(2)$ emergence, the Clebsch–Gordan ranks $d_k = k + 1$, and $\dim \mathfrak{su}(n) = 3$.

In a fusion category, with finitely many simple objects, every fibre functor preserves Frobenius–Perron dimension, because the dimension function of a fibre functor is a positive character of the Grothendieck ring and $\operatorname{FPdim}$ is the only one \cite{egno2015}. The Temperley–Lieb category at generic $q$ has infinitely many simple objects, and without axiom N0 the uniqueness fails: the [fibre functors of every rank](#prop:fibre-functors-from-forms) $n \ge 2$ each give a positive character. Axiom N0 selects the Frobenius–Perron character $n = 2$. For Banica's free orthogonal quantum groups this is coamenability, which holds exactly at $n = 2$ \cite{kyed2008} \cite{banicavergnioux2009}.

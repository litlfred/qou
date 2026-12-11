*Every :refterm[Borromean baryon]{#borromean-baryon} $B = \mathcal{B}_3(K_{0_1}, K_{0_1}, K_{0_1}) \oplus \mathcal{L}_H$ has rest mass*

$$
  \mathfrak{m}(B)
  \;=\;
  \mathfrak{m}_{\mathcal{B}_3}(q)
  \;+\;
  m_e \cdot S(B)
$$

*where $m_e$ is the :refterm[electron]{#electron-knot} mass, $S(B)$ is the Skein contribution of the orientation partition evaluated at $q$, and $\mathfrak{m}_{\mathcal{B}_3}(q)$ is a common Borromean term that depends only on the Borromean complement $\mathcal{B}_3$ and $q$, and is shared by all Borromean baryons.*

The common-scale hypothesis asserts that $\mathfrak{m}_{\mathcal{B}_3}(q)$ ignores the internal orientation partition: the orientation dependence falls entirely on the Skein term $S(B)$. Two consequences hold for any values of the masses, the Skein contributions and $m_e$, and are checked in Lean with all of them as symbols. First, under the conjecture the difference of two baryon masses is $m_e$ times the difference of their Skein contributions, $\mathfrak{m}(B) - \mathfrak{m}(B') = m_e\,(S(B) - S(B'))$, because the common term enters both masses identically and cancels. In particular $\mathfrak{m}(n) - \mathfrak{m}(p)$ does not depend on the common term. Second, the conjecture is equivalent to saying that the remainder $\mathfrak{m}(B) - m_e\,S(B)$ is the same for every Borromean baryon; that common value is then $\mathfrak{m}_{\mathcal{B}_3}(q)$. So the open content is a single orientation-independence statement, not a closed form for the common term.

The canonical absolute normalisation of the common term is the muon-anchored Hecke energy; only the orientation-independent cancellation, not any particular closed form for $\mathfrak{m}_{\mathcal{B}_3}(q)$, is used here. How the cancellation fares against the measured nucleon masses is the [measured comparison for the Borromean baryon mass formula](#rem:borromean-baryon-mass-formula-measured-comparison).

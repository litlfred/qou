Four candidate routes are open for deriving $h^4 = -3/4$
categorically:

1. **Direct Borromean Markov trace** — already done
2. **Pachner-Pentagon state-sum** —
   [Pachner $2$–$3$ move = Pentagon identity at Borromean ideal-tetrahedron decomposition](../mass-habiro-plancherel/pachner-pentagon-borromean.md)
3. **K-theoretic / Bloch group regulator** (this conjecture)
4. **DIM-master Pentagon** — research-grade

Closing this conjecture would tie $h^4$ to the K-theoretic structure of
$K_3(\mathbb{C})$. It would also close the loop:

- $r_2$ at order $h^0$ = $8G$ (the bare hyperbolic volume
  $\mathrm{Vol}(\mathcal{B}_3)$),
- $r_2^{(2)}$ at order $h^4$ = $-6G$ (the Markov-trace coefficient),
- $r_2^{(k)}$ at higher orders — the full Markov-trace closed form.

**Structural invariants**


- **GB filtration level**: N/A — the Bloch group lives at the
  decategorified level (image of $K_3(\mathbb{C})$ in $\mathbb{R}$);
  no Coxeter length attaches naturally.
- **Jet order**: $h^4$ (the main claim is at the next-order
  regulator level beyond the $h^0$ volume).
- **Bar-symmetry status**: bar-symmetric.  The Beilinson regulator
  $r_2[z] = \mathrm{Im}\,\mathrm{Li}_2(z) + \ldots$ is bar-symmetric
  under $q \mapsto q^{-1}$ because $\mathrm{Li}_2^q$ is bar-symmetric
  (per [the bar involution](../../meqou-foundations/quantum-observable-universes/bar-involution.md), Table 2 — Rogers
  q-dilog is bar-symmetric, Faddeev's $\Phi_q$ alone is bar-anti-
  symmetric).

**A topological fact about the Borromean rings (literature).** The Borromean rings are a universal link: every closed orientable $3$-manifold arises as a cover of $\mathbf{S}^3$ branched along them, a result of Hilden, Lozano and Montesinos recorded in the section on covers and branched covers of \cite{kegel2024}, where it is used to bound the degrees of such covers by topological volume. Universality is a statement about branched covers of $\mathbf{S}^3$ along $\mathcal{B}_3$; it says nothing about the class $[\mathcal{B}_3]$ in $K_3(\mathbb{C})$ or about the regulator value above, and no step of this conjecture uses it.

**Open questions**

1. **Compute prototype**: at $q = q_0$, numerically evaluate both
   sides of the conjectural identity
   $r_2^{(2)}[\mathcal{B}_3] = -6G$.  The left side requires
   extending the Bloch-Wigner regulator to order $h^2$ via the
   $\Phi_q$ formal expansion; the right side is already in
   [the Borromean Markov-trace closed form](#meqou-geometry-and-mass:prop:borromean-markov-trace-closed-form).
2. With the existence of the extended Bloch class $\widehat{\beta}(M_{\mathcal{B}_3}) \in \widehat{\mathcal{B}}(\mathbb{C})$ established by Walter D. Neumann \cite[§1, §14]{neumann2004} for the complete finite-volume hyperbolic Borromean complement, and its leading regulator evaluation $r_2[\mathcal{B}_3] = 8G$ given by the regulator–volume identity \cite{goncharov1999} and Thurston's volume computation \cite[§§3.4, 7]{thurston1978}, closing the conjecture reduces solely to proving the next-order regulator identity $r_2^{(2)}[\mathcal{B}_3] = -6G$ and its identification with the $h^4$ Markov-trace coefficient $-3/4$.
3. **Cross-validation.** The Pachner–Pentagon state-sum
   and the K-theoretic regulator should both give $h^4 = -3/4$ —
   a triple cross-validation of the topological coefficient.

**Cross-references**

- The sibling pentagon-validation conjecture:
  [Pachner $2$–$3$ move = Pentagon identity at Borromean ideal-tetrahedron decomposition](../mass-habiro-plancherel/pachner-pentagon-borromean.md)
- The quantum Bloch group:
  [Quantum Bloch group and the pentagon identity](#meqou-geometry-and-mass:def:quantum-bloch-group)
- The motivic-period framing:
  [$\mathrm{Vol}(K)$ as a motivic period: the Bloch--Wigner regulator reading of $\tau_{\mathrm{arch}}$](#rem:vol-as-motivic-period)
- The volume = regulator identity:
  [$\mathrm{Vol}(K)$ factors strictly through the fibre functor $\tau$](#prop:vol-through-tau),
  [Borromean energy scale $\alpha = m_e \times 8G$](#def:binding-scale-catalan)
- The archimedean dilog limit:
  [$(1{-}q)\,\log\Phi_n(x; q) \to \mathrm{Li}_2(x)$](#meqou-geometry-and-mass:thm:q-pochhammer-dilogarithm-limit)
- The Kashaev–Murakami–Murakami volume conjecture (upstream):
  [Kashaev–Murakami–Murakami volume conjecture](kashaev-volume-conjecture.md)

The categorical mass descends to the Iwahori–Hecke algebra. Single-level categorical mass is defined as the absolute value of the Markov trace.

## Statement

*Let $\int \colon H_n(R, q) \to R$ be the Jones–Markov trace at $z = q^3/(q^2+1)$, let $\mathrm{rad} = \{x : \int xy = 0 \text{ for all } y\}$ be the radical of its pairing (a two-sided ideal, by cyclicity), and put $A := H_n(R, q)/\mathrm{rad}$, on which $\int$ descends to $\int_A$. The pairing $(x, y) \mapsto \int_A xy$ is non-degenerate on $A$, so $(A, \int_A)$ is a Frobenius algebra. For $n \geq 2$ and generic $q$, $\int_A$ is not an algebra homomorphism $A \to R$, so it is not the counit of any bialgebra structure on $A$. Let $(\mathbf{C}, A, \tau)$ form a quantum observable universe, and let $\varrho \colon \mathbf{1} \to A$ form a closed cycle representing the knot $\mathcal{K}$ with braid representative $\beta_\mathcal{K} \in B_n$. The single-level categorical mass is defined by*

$$
  \mathfrak{m}_{q,\mathcal{K}}\big|_{\text{single level}}
  \;:=\; \Bigl|\!\int_A\! \rho(\beta_\mathcal{K})\Bigr|,
$$

*where $\rho(\beta_\mathcal{K})$ denotes the image of the braid in $A$. For $n \geq 3$ the quotient is necessary: the Ocneanu weights vanish on every three-row shape at this $z$, so the pairing is degenerate on $H_n(R, q)$ itself. The framing-corrected value $(1 + q^2)^{n} \, q^{-n - 2 w(\beta_\mathcal{K})} \int_A \rho(\beta_\mathcal{K})$, with $w$ the writhe, depends only on the class of $\beta_\mathcal{K}$ modulo conjugation and positive or negative stabilisation, so the single-level mass is a function on braid classes.*

The quotient and its block decomposition are `QOU.SchurWeyl.TraceQuotGeneric.traceQuotEquiv`; the exclusion of a bialgebra counit is `QOU.SchurWeyl.MarkovQuotientCounit.no_algHom_eq_quotTrace`; the mass is the definition `QOU.SchurWeyl.MarkovQuotientCounit.singleLevelMass`.

## The modulus and bar parity

The absolute value $|f(q_0)|$ is not the bar-even part $\tfrac12\bigl(f(q)+f(q^{-1})\bigr)$ of the Markov trace, and no $\mathfrak{Q}_\beta$ functional on record has a definite bar parity under $q \mapsto q^{-1}$. The modulus is taken because a mass is non-negative; it carries no parity content. Whether binding and decay are two parts of one complex observable is the separate conjecture [Complex-volume unification](binding-qbeta-complex-volume.md). (Corrected 2026-12-04, following the excision of the $\mathfrak{Q}_\beta$ bar-parity claim on 2026-11-15.)

The parameter $q_0$ is not complex: at the observable level, $\mathrm{Im}(q_0) = 0$.

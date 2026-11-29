The categorical mass descends to the Iwahori–Hecke algebra. Single-level categorical mass evaluates to the absolute value of the Markov trace.

## Statement

*Let $\int \colon H_n(R, q) \to R$ be the Jones–Markov trace at $z = q^3/(q^2+1)$, let $\mathrm{rad} = \{x : \int xy = 0 \text{ for all } y\}$ be the radical of its pairing (a two-sided ideal, by cyclicity), and put $A := H_n(R, q)/\mathrm{rad}$, on which $\int$ descends to $\int_A$. Let $(\mathbf{C}, A, \tau)$ form a quantum observable universe with Frobenius–Hopf object $A$, and assume that $(A, \int_A)$ is a Frobenius algebra whose Frobenius form is the counit, $\int_A = \varepsilon$. Let $\varrho \colon \mathbf{1} \to A$ form a closed cycle representing the knot $\mathcal{K}$ with braid representative $\beta_\mathcal{K} \in B_n$. The single-level categorical mass satisfies*

$$
  \mathfrak{m}_{q,\mathcal{K}}\big|_{\text{single level}}
  \;=\; \Bigl|\!\int_A\! \rho(\beta_\mathcal{K})\Bigr|,
$$

*where $\rho(\beta_\mathcal{K})$ denotes the image of the braid in $A$. For $n \geq 3$ the quotient is necessary: the Ocneanu weights vanish on every three-row shape at this $z$, so the pairing is degenerate on $H_n(R, q)$ itself. The framing-corrected value $(1 + q^2)^{n} \, q^{-n - 2 w(\beta_\mathcal{K})} \int_A \rho(\beta_\mathcal{K})$, with $w$ the writhe, depends only on the class of $\beta_\mathcal{K}$ modulo conjugation and positive or negative stabilisation, so the single-level mass is a function on braid classes.*

## Modulus isolates the bar-even shadow

The absolute value operation isolates the bar-even ($\cosh$, real-$q$) component of the Markov trace. This provides the mass or binding channel. The discarded bar-odd ($\sinh$, root-of-unity-$q$) component provides the imaginary part of the complex fibre observable $\mathfrak{V}$, where $\mathfrak{V} = \mathfrak{E}_{\mathrm{bind}} + i\,\mathfrak{Q}_\beta$. This imaginary part equals the $\beta$-decay $Q$-value, $\mathfrak{Q}_\beta = \mathrm{Im}\,\mathfrak{V}$.

Mass and $\mathfrak{Q}_\beta$ construct the two parities of a single object ([Complex-volume unification](binding-qbeta-complex-volume.md)). One takes the modulus only when the mass magnitude alone is required. Any computation tying binding to decay must retain the bar-odd shadow. This requires the root-of-unity evaluation, rather than collapsing to the modulus.

The parameter $q_0$ is not complex. At the observable level, $\mathrm{Im}(q_0) = 0$. The imaginary part forms the fibre-level shadow, which constitutes a separate real observable.

The idea is the familiar splitting of a function into its even and odd parts, with the bar involution $\sigma$ in the role of $x \mapsto -x$. Averaging $E$ with its mirror image keeps what $\sigma$ fixes; taking half the difference keeps what $\sigma$ negates. Nothing about energies is used: the argument works for any element of a commutative ring in which $2$ is invertible, which covers a field of characteristic $\neq 2$.

**Step 1. The two parts add up to $E$.** Write $E_+ = \tfrac12(E + \sigma E)$ and $E_- = \tfrac12(E - \sigma E)$. Adding them, the $\sigma E$ terms cancel and $E_+ + E_- = \tfrac12 \cdot 2E = E$.

**Step 2. The retained part is bar-even.** A ring endomorphism fixes $1$, hence fixes $2$, hence fixes the inverse $\tfrac12$ (it sends $\tfrac12$ to an element whose product with $2$ is $1$, and inverses are unique). Since $\sigma$ is additive and $\sigma^2 = \mathrm{id}$,
$$
  \sigma E_+ = \tfrac12(\sigma E + \sigma^2 E) = \tfrac12(\sigma E + E) = E_+ .
$$

**Step 3. The emitted part is bar-odd.** The same computation with a minus sign gives
$$
  \sigma E_- = \tfrac12(\sigma E - E) = -E_- .
$$

**Step 4. Uniqueness, and when the emitted part vanishes.** If $E = A + B$ with $\sigma A = A$ and $\sigma B = -B$, then $\sigma E = A - B$, so $A = \tfrac12(E + \sigma E) = E_+$ and $B = E_- $: the splitting is canonical. Finally $E_- = 0$ exactly when $E - \sigma E = 0$ (multiply by $2$, which is invertible), that is, exactly when $\sigma E = E$. $\square$

In Lean the four steps are `even_add_odd`, `evenPart_barEven`, `oddPart_barOdd` and `oddPart_eq_zero_iff_barEven` in `QOU.MassTheory.FrakD`, proved over a commutative ring with `Invertible 2` and bundled as `bar_parity_decomposition`; the uniqueness in Step 4 is the short computation shown and has no separate Lean lemma. The reinterpretation of $E_{\text{unit}}$ in the statement's second section is a reading of the decomposition, not part of what is proved here: whether the physical unit is bar-odd is an input, and `frakD_is_pure_emitted` records only its consequence.

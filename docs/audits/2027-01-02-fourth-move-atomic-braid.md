# The fourth move: the composite atomic braid

Draft, 2027-01-02. Nothing is merged before the owner has seen it.

## What moves

The section "Composite Atomic Braid and Wedderburn Binding Foundations" of *Nuclear Interactions and Binding* is dissolved. I read its eight pages in full. None is a conjecture. No proof elsewhere uses any of them.

| Page | Where it goes | Why |
|---|---|---|
| `prop:gram-matrix-h3-symbolic` with its proof | Recycle Bin; `rem:frobenius-gram-matrix-spectra` in *The Mass Endomorphism* now cites its Lean and its computation | it repeats `prop:frobenius-gram-matrix` there: same matrix, same determinant, same radical |
| `prop:atomic-lp-stability` with its proof, and `rem:atomic-lp-stability-dressing` | speculations, as one short page that says the opposite | the test does not test stability (below) |
| `rem:color-pairing-binding` | speculations, shortened | a reading without a derivation; now says so |
| `rem:atomic-nf-witness` | Recycle Bin | `def:atomic-braid` already states the rule; its Lean proves nothing about atoms, and I found no computation for the claim "verified for $Z = 1$ to $20$" |
| section opening | Recycle Bin | |

The speculations get a section "Atoms and colour pairs" in *Open Questions on Nuclei*. The old texts are in the Recycle Bin, `retired-blocks/2027-01-02-composite-atomic-braid`.

Two pages differ from the accepted plan: the plan shortened the Gram matrix page, and merged the stability page into the linear program of confinement.

## What was wrong

1. **The stability test.** The old proposition called an atom unstable when an operator of trace 1 cancels its trace. By linear algebra every element has such an operator, unless the trace cannot tell it from a number. So bare hydrogen is "unstable", and so is nearly everything else. The algebra for two strands was right and stays as the example.

2. **The dressing remark** said:

   > The $\mathcal{B}_3$ dressing **stabilises** the atom. The Borromean braid $(\sigma_1\sigma_2)^3$ is the identity in the standard (degree-2) representation of $H_3(q)$.

   The braid $(\sigma_1\sigma_2)^3$ is the full twist. It does act as the identity there. The Borromean braid is $(\sigma_1\sigma_2^{-1})^3$, and it does not; I checked this with exact fractions at $q = 3/2$ and $q = 7/5$. The argument compared two ratios, $0.537$ and $q^{-10}$, and the first was a number put in by hand. It also lost a sign: the dressed eigenvalues $(q^5, -q^{-5})$ have the ratio $-q^{-10}$. With that sign, the dressed atom fails the test like the bare one, also when $X$ must be positive.

3. **The colour pairs.** The old text said that a ratio "fixes the weight" $\beta_2 = -2[3]_q$. The definition of that weight says that it is chosen. The page now agrees with the definition.

## What changes in the main volumes

- `def:atomic-braid`: "the bare $[e, \mathfrak{p}]$ braid is LP-unstable" goes. The next sentence, on the eigenvalues at the crossing of proton and electron, stays.
- `rem:frobenius-gram-matrix-spectra` keeps its text. It now has a Lean proof for the rank and the radical.
- The chapter opening, the opening of the next section and `rem:atomic-mass-gb-nf-interpretation` lose a link to the dissolved section.

## Literature

The linear algebra is standard. For the Gram determinant the sources are those already cited (Halverson and Ram, Wenzl). No claim is new here.

## Before it can merge

- The owner's yes to this cut.
- A fresh reading of the two pages in the speculations.
- The Lean file of the Gram matrix stays in its folder: the matrix ratchet reads a moved file as a new one. Only its comments changed. No Lean build was run.
- `h2_wedderburn_bare_unstable_and_dressed_stable` is true as stated, but its name and its comment claim too much: it uses the ratio $+q^{-10}$. The header of `atomic_lp_stability.lean` says the same. Both stay as they are in this cut and are left for a Lean correction.

# m_K/m_π strand route, round 2: pre-registration (bean qou-mk34)

Written 2026-12-05, before any computation in this directory. Owner card in the
outside project, "Which strand route next?", recommended: try K/π words other than
the clasp words via the γγ rule, or a mass functional that is not a trace, and check
that it gives `[3]_q[4]_q` without choosing a channel or a fusion rule.

## Literature first

Done before this file. The q-deformed mass relations of Gavrilik (`gavrilik2001`,
held as `library/arxiv-hep-ph-0103325v4/`, §6 eq. (20)) relate `m_π²`, `m_η₈²`
and `m_K²` linearly with `q`-integer coefficients. None of them is a kaon-to-pion
ratio, and none gives `[3]_q[4]_q`. The Jones value `V_L(1) = (−2)^{c−1}` (`c` =
number of components) is classical (Jones 1985); route 2 below uses its Hecke form.

## What is tested (fixed now, not after seeing numbers)

1. **γγ words.** Which K and π words the corpus γγ rule plus the named choice N26
   (`def:categorical-meson`) assign. The pass condition is that the two words
   differ; if they do not, no function of the word can give any ratio other than 1.
2. **Convention-D trace of any word pair.** Claim to check: at `q = 1` the
   convention-D trace `T_n = Σ_{λ ≤ 2 rows} [λ₁−λ₂+1]_q χ_λ` of any braid word equals
   `2^{c(w)}`, where `w` is the word's permutation and `c` its cycle count (the
   Schur–Weyl character of `(ℂ²)^{⊗n}`). Checked on every class of `S₃` and `S₄`.
   If it holds, `T_K/T_π` at `q = 1` is a power of 2, never 12, so no word pair
   gives `[3]_q[4]_q` (or its square, inverse or square root) through this trace.
   Markov normalisations by `[2]_q` or `z_D` powers stay powers of 2 at `q = 1`.
3. **Non-trace functionals of the word.** Any function of the image of the word in
   `H_n(q)` that specialises at `q = 1` (block determinants, eigenvalues, norms)
   factors through the permutation at `q = 1`; covered by item 1 when the words agree.

## Rules

No measured mass enters. No word, channel or functional is chosen by its miss.
A negative is reported with its scope: (b) only where a proved invariant forbids it.

## Addendum (2026-12-05, owner "go"), before computing: the module route

The corpus places π and K as weights of ONE module, the octet `8` of
`meson-octet-decomposition`. Fixed now:

4. **Module-level functionals** (`dim_q`, Casimir, ribbon twist): constant on the
   weights of one module, so ratio 1. Stated, not computed.
5. **Branching functionals** of `8 → sl₂ × u(1)`: π sits in `(I, Y) = (1, 0)`, K in
   `(1/2, ±1)`. Tested list: `dim`, `dim_q`, `I(I+1)`, `Y²`, `I(I+1) − Y²/4`. Pass
   condition: a kaon/pion classical ratio of 12 (or 1/12, √12) from one of them.
6. **First-order spurion** `m² = a + bY + c(I(I+1) − Y²/4)` (corpus
   `rem:meson-mass-splitting`): test whether it selects any ratio, or realises every
   ratio for some `(a, b, c)`.

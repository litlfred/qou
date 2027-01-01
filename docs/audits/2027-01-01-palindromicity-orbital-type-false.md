# `conj:palindromicity-orbital-type` is false: restate or retire (2027-01-01)

**Applied: option A** (owner, 2027-01-01: "A Restate, proved (Recommended)"). Bean qou-cj07.

**Correction, approved** (owner, 2027-01-01: "A Apply all five (Recommended)"). An independent review found two sentences of the option A text below to be false. At the largest term count the histogram does determine $Z$: its total gives $\lceil Z/2\rceil$ and its least length gives $\lfloor Z/2\rfloor$. Only its symmetry is the same for $s$ and $p$.

- Page. Before: "Where the term count is largest, the histogram cannot tell $s$ sub-shells from $p$ sub-shells." After: "Where the term count is largest, the histogram is symmetric for $s$ and $p$ sub-shells alike."
- Introduction. Before: "So the first $p$-electron does not break the symmetry, and the normal form does not see orbital type." After: "So the first $p$-electron does not break the symmetry."

The proof now also says where the descending runs start, why $u\,x$ is normal, how the factorisation goes by induction, and that $r = k(k+1)/2$ with $k = \lfloor Z/2\rfloor$.

## What is wrong

The conjecture says that the word-length histogram of the quotient atom is symmetric exactly while every occupied sub-shell is of $s$-type, so that the symmetry breaks at $Z = 5$. It does not break there. The table on the page shows only the first three entries for $Z = 5$ and $Z = 6$; the full lists are

| $Z$ | Lengths | Histogram | Symmetric |
|:----|:--------|:----------|:----------|
| 5 | 3 to 9 | $1, 3, 5, 6, 5, 3, 1$ | yes |
| 6 | 6 to 12 | $1, 3, 5, 6, 5, 3, 1$ | yes |

(The page also starts the $Z = 6$ list at length 7; it starts at 6.)

## What is proved

Lean, `QOU/Observations/PalindromicHistogram.lean`, no `sorry`, standard axioms only. The coefficients are in $\mathbb{Z}[q, q^{-1}]$, not at a number.

- `quotientAtom_histogram_five`, `quotientAtom_histogram_six`: the two lists above, in full.
- `quotientAtom_symmetric`: over every commutative ring, for every $Z \ge 1$, if the atom has the largest possible number of terms, $(\lceil Z/2\rceil + 1)!$, its histogram is symmetric.
- `quotientAtom_symmetric_of_conjecture`: so if the term-count conjecture holds, the histogram is symmetric for every $Z$.

The term count is computed to be the largest for $Z \le 12$. So the histogram is symmetric for $Z \le 12$, and the defect $2\ell$ of the page's second table is $0$ in all these cases.

## Before (the whole page)

Page: `folio/meqou-standard-model/molecular-construction/palindromicity-orbital-type.md`.

> *The word-length histogram of the quotient atom NF is palindromic (Poincaré-dual) if and only if all occupied sub-shells have angular momentum $\ell = 0$ ($s$-type). Palindromicity breaks at the first :refterm[electron]{#electron-knot} with $\ell \geq 1$ ($p$-type or higher).*
>
> **Computational evidence**
>
> From the [quotient atom model](#conj:shell-closure-nf-term-count), the palindromicity status at each $Z$:
>
> See [Table 1](#tbl:palindromicity-orbital-type-table1-data).
>
> **Transition at $Z = 5$**: the first $p$-electron breaks palindromicity. Through $Z = 4$ (pure $s$-shells), the histogram is symmetric.
>
> **Physical interpretation**
>
> Palindromicity of the NF histogram is Poincaré duality in the Bruhat lattice of $S_{Z+1}$. The word-length distribution $\{n_0, n_1, \ldots, n_L\}$ satisfies $n_k = n_{L-k}$. This duality holds when the NF occupies a self-dual sub-lattice. This happens precisely when the electron chain has no angular momentum (pure $s$-orbitals).
>
> The $p$-electron introduces a chiral crossing that breaks the left-right symmetry of the braid word. In the Hecke algebra, this corresponds to a representation that is not self-dual under the longest-element involution $w \mapsto w_0 w$.
>
> **Conjectured grading**
>
> The degree of palindromic defect is the minimum number of histogram entries that must be removed to restore palindromicity. This should equal $2\ell$, where $\ell$ is the angular momentum quantum number of the outermost occupied sub-shell:
>
> See [Table 2](#tbl:palindromicity-orbital-type-table2-data).
>
> If the grading holds, it gives an algebraic definition of orbital angular momentum: $\ell$ is half the palindromic defect of the Hecke algebra NF histogram.

## After, option A (recommended): restate as a proposition

`prop:palindromicity-orbital-type`, title "The word-length histogram of the quotient atom is symmetric". Both tables go to the Recycle Bin with the old text.

> *Let $P_Z$ be the [quotient atom](#conj:shell-closure-nf-term-count) with $Z \ge 1$ electrons, over $\mathbb{Z}[q, q^{-1}]$, and let $n_\ell$ be the number of words of length $\ell$ in its Gröbner–Shirshov normal form. If the normal form has $(\lceil Z/2\rceil + 1)!$ terms, then the sequence $(n_\ell)$ is symmetric: there is an $s$ with $n_i = n_{s-i}$ for $0 \le i \le s$ and $n_i = 0$ for $i > s$. The hypothesis holds for $Z = 5$ and $Z = 6$, where the non-zero values are $1, 3, 5, 6, 5, 3, 1$, starting at length $3$ and at length $6$.*
>
> So the symmetry does not break at the first $p$-electron. Where the term count is largest, the histogram cannot tell $s$ sub-shells from $p$ sub-shells.

Its proof block:

> The atom is a full element of a smaller algebra times one fixed word, and the lengths of all normal words are distributed symmetrically.
>
> *Factorisation.* The braid relations give $P_Z = E\,x$, where $E$ lies in the algebra on the first $m + 1$ strands, $m = \lceil Z/2\rceil$, and $x$ is a fixed product of descending runs, of length $r$. If $u$ is a normal word on those strands, then $u\,x$ is again normal. So the normal form of $P_Z$ is that of $E$ with $x$ appended to every word, and every length grows by $r$.
>
> *All words occur.* There are $(m+1)!$ normal words on $m + 1$ strands. If $P_Z$ has that many terms, so has $E$, and every normal word occurs in $E$.
>
> *Symmetry.* A normal word on $m + 1$ strands is a product of descending runs of lengths $j_1, \dots, j_m$ with $0 \le j_k \le k$, chosen freely. Replacing each $j_k$ by $k - j_k$ is a bijection that sends length $\ell$ to $m(m+1)/2 - \ell$. So the lengths are distributed symmetrically, and after the shift by $r$ they still are, with $s = m(m+1)/2 + 2r$.
>
> *Five and six electrons.* Here the [term count is $24 = 4!$](#conj:shell-closure-nf-term-count) and $m = 3$. The four-strand lengths are distributed as $1, 3, 5, 6, 5, 3, 1$, and $r = 3$ for $Z = 5$, $r = 6$ for $Z = 6$. $\square$

## After, option B: retire

The page and its two tables go to the Recycle Bin. The Lean stays as a record of why.

Option A is better because the corrected fact is proved, explains the computed lists, and answers the question the section asks.

## What else would have to follow, in both options

1. `quotient-atom-nf-palindromicity-intro`: its sentences on this conjecture. For option A: "[The symmetry result](#prop:palindromicity-orbital-type) shows that the word-length histogram of the normal form is symmetric whenever the term count is the largest possible, which holds at $Z = 5$ and $6$. So the first $p$-electron does not break the symmetry, and the normal form does not see orbital type."
2. `domain-weight-vsepr-angles`: one sentence uses the false defect. Before: "With the $s$-channel inert, the two lone pairs are inequivalent: the self-dual $3s^2$ (the $e^-$ palindrome, defect $0$, $\ell{=}0$) and the chiral $3p_z$ (non-palindromic, defect $2\ell{=}2$)." After: "With the $s$-channel inert, the two lone pairs, $3s^2$ with $\ell = 0$ and $3p_z$ with $\ell = 1$, are taken to be inequivalent."
3. The dependency entry of `q-integer-mass-formula`, and a note in `h2s-angle-s3-braid-holonomy`.
4. Two computations quote the rule "$\ell$ is half the defect" as a source: `hybridization_sp_gap_braid.py` and `h2s_lone_pair_asymmetry.py`. That support is gone. Neither takes a number from it: both test whether short hand-picked words are palindromes, and neither computes the atom's histogram. Without the rule, calling those words $s$-type or $p$-type is a choice.

## The line on $\lvert c_Z\rvert$ in `shell-closure-nf-term-count`

**Before:** "the sign-alternation $c_Z<0$ (even $Z$) / $c_Z>0$ (odd $Z$) with $|c_Z|$ strictly increasing for $q>1$, is established rigorously"

**After:** "the sign-alternation $c_Z<0$ (even $Z$) / $c_Z>0$ (odd $Z$) for $q>1$, with $|c_Z|$ strictly increasing along the odd $Z$ and along the even $Z$, is established rigorously"

Why: with $q = e^t$, $t > 0$, $\lvert c_Z\rvert$ is $\cosh(Zt)/\cosh t$ for odd $Z$ and $\sinh(Zt)/\cosh t$ for even $Z$. Each increases in $Z$. Across parities it can fall: $c_1 = 1$ and $\lvert c_2\rvert = q - q^{-1}$, which is below $1$ for $q < (1 + \sqrt5)/2$.

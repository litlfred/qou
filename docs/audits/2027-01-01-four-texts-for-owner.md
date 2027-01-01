# Texts for the owner: exact before and after (2027-01-01)

Four texts that were waiting, and a fifth that the review of the narrowed Seifert theorem turned up.

Nothing here is applied. No measured or computed number moves, except in text 1, where a wrong table is corrected. Background and evidence: [the audit note](2027-01-01-shells-normal-forms-braid-words-conjectures.md). PR #22465, bean qou-cj90. Any wording that is replaced goes to the Recycle Bin.

| # | Block | Question | Recommended |
|---|---|---|---|
| 1 | `conj:shell-closure-nf-term-count` | False as stated. Replace the statement? | Yes, it stays a conjecture |
| 2 | `conj:optimal-normal-form-valley-coefficients` | False as stated at one proton and two neutrons. Replace the statement? | Yes, it stays a conjecture |
| 3 | `conj:nuclear-word-classification` | Not well posed: the nucleus word is not a braid, so it has no closure. Recycle Bin, or a remark? | Recycle Bin |
| 4 | `conj:homological-shell-condensation` | Undefined selection rule. Keep it open (ruling of 2026-11-21), or a remark (rule of 2027-01-01)? | Remark |
| 5 | `thm:two-component-seifert-orbital-and-spin-stats` | The title and opening paragraph still promise more than the narrowed theorem. Narrow them too? | Yes |

## 1. `conj:shell-closure-nf-term-count`

Page: `folio/meqou-standard-model/molecular-construction/shell-closure-nf-term-count.md`. Why: the table has 30 terms at $Z = 6$; the count is 24 (proved in Lean).

**Before** (statement, in full):

> *In the quotient atom model $H_{Z+1}(q)$ (where the nuclear core is a single strand $\mathcal{N}$ and each :refterm[electron]{#electron-knot} is a strand $e_k$), the growth ratio $\gamma(Z) = n(Z)/n(Z-1)$ of the Gröbner–Shirshov reduced-word term count separates three regimes:*
>
> $$
>   \gamma(Z) \in
>   \begin{cases}
>     \{1\}         & \text{s-shell pairing (exact)} \\
>     [1.2,\, 1.4]  & \text{p-shell pairing (approximate)} \\
>     [3.0,\, 4.0]  & \text{sub-shell opening}
>   \end{cases}
> $$
>
> *No $Z$ falls in the gap $(1.4, 3.0)$. This gap is the algebraic shell gap of the Hecke chain.*

**After** (statement; new title "Term count of the quotient atom"):

> *Let $P_Z = \prod_{k=1}^{Z} (\sigma_0^{-1})^Z\,\sigma_1\sigma_2\cdots\sigma_{k-1}$ in $H_{Z+1}(q)$ over $\mathbb{Z}[q, q^{-1}]$, the quotient atom with $Z$ electrons added one at a time. For every $Z \ge 1$ its Gröbner–Shirshov normal form has exactly $(\lceil Z/2\rceil + 1)!$ terms.*
>
> The count is at most $(\lceil Z/2\rceil + 1)!$ over every commutative ring, and it equals $24$ for $Z = 5$ and $Z = 6$. Both are proved. Equality is computed for $Z \le 12$ and open beyond.
>
> If the statement holds, an even electron never adds a term, and the odd electron $Z$ multiplies the count by $(Z+3)/2$, which grows without bound. So the count pairs the electrons and does not see the difference between $s$ and $p$ sub-shells.

**Rest of the page.** "Setup" stays, except two sentences that go: "This alternation drives the pairing mechanism." and "The conjectural content is how its sign-alternation propagates [...] to the three $\gamma$-regimes above." "Computational evidence" stays, and its Table 2 becomes, for $Z = 1, \dots, 8$: counts $2, 2, 6, 6, 24, 24, 120, 120$ and ratios $1, 3, 1, 4, 1, 5, 1$ from $Z = 2$ on. "The algebraic shell gap", "Pairing mechanism", "Global scaling" and "Scope and limitations" go to the Recycle Bin. "Global scaling" is also false: the crossing is $(\sigma^{-1})^Z$, so there is no factor $Z^Z$.

## 2. `conj:optimal-normal-form-valley-coefficients`

Page: `folio/meqou-empirics/predicted-spectra/optimal-normal-form-valley-coefficients.md`. Why: at $(Z, N) = (1, 2)$ the generator $\sigma_0$ is missing (proved in Lean), and "$\hat V_i(q)$ at that generator" in part 2 is not defined.

**Before** (the whole page):

> For every :refterm[nucleus]{#meqou-standard-model:stable-nucleus} $\mathcal{N}(Z, N)$ in the valley of stability, $N \geq Z - 1$, with $A = Z + N \geq 2$:
>
> 1. the Gröbner--Shirshov normal form of the sequentially built nucleus ([shell closure normal form](#meqou-standard-model:prop:shell-closure-normal-form)) has a prefix-closed support that contains the empty word and every generator $\sigma_0, \ldots, \sigma_{A-2}$, so that [the optimal normal form theorem](#thm:optimal-normal-form-valley) applies and leaves exactly $A$ terms;
> 2. the surviving coefficient of $\sigma_i$ is the Markov-traced volume $c_i = \hat{V}_i(q)$ of the :refterm[transfer matrix]{#meqou-standard-model:transfer-matrix-operator} chain at that generator.
>
> **Status.** Part 1 is supported by a partial argument: multiplying a prefix-closed support by a crossing factor $c\,\sigma_k + d$ with $d \neq 0$ keeps it prefix-closed, because every new word $w\,\sigma_k$ has its prefix $w$ still present. The argument does not control the Hecke reductions and cancellations that follow each multiplication, and it does not use the valley condition, whose role is open. Part 2 has no proof.

**After** (the whole page; new title "The nuclear normal form has a prefix-closed support"):

> *Let $(Z, N)$ satisfy $N \ge Z - 1$ and $A = Z + N \ge 2$, and be neither $(1, 2)$ nor $(2, 3)$. Order the nucleons with the protons first and add them one at a time, nucleon $j$ contributing one crossing factor for each earlier nucleon $i = 0, \dots, j - 1$ in increasing order, on the generator $\sigma_i$: $\sigma_i$ for two protons, $\sigma_i - h$ for two neutrons and $\sigma_i - h/2$ for a mixed pair, with $h = q - q^{-1}$. For generic $q$ the Gröbner–Shirshov normal form of the product has a prefix-closed support that contains the empty word and every generator $\sigma_0, \dots, \sigma_{A-2}$. So [the optimal normal form theorem](#thm:optimal-normal-form-valley) applies and leaves exactly $A$ terms.*
>
> **Status.** That the empty word and every generator occur is proved for $Z = 0$, and for $Z = 1$ with $N$ odd. The whole statement is computed for $A \le 8$ and open beyond. The two exceptions are real. At $(1, 2)$ the product is $(1 + h^2/4)(\sigma_1 - h)$, with no $\sigma_0$ term; this is proved. At $(2, 3)$ the support is not prefix-closed; this is computed. No formula for the surviving coefficients is claimed.

## 3. `conj:nuclear-word-classification`

Page: `folio/meqou-standard-model/mass-theory/nuclear-word-classification.md`. Why: the mixed crossing $\tfrac12(\sigma + \sigma^{-1})$ is not a braid, and the block's own note says it rests on superseded premises.

**Before** (the whole page):

> *The closure of the nuclear braid $\mathcal{N}(Z,N)$ in $H_3(R, q)$
> determines a bulk modification factor $a(\mathcal{N})$ for the
> BW binding energy.  This factor is a single product over
> independent nucleon pairs:*
>
> $$
>   a(\mathcal{N})
>   \;=\;
>   \prod_{i=1}^{n_{\mathrm{pairs}}}
>     (1 - \varepsilon_i)
> $$
>
> *where $\varepsilon_i$ is the Frobenius norm deviation of the
> $i$-th nucleon pair from the identity braid:*
>
> - *Amphicheiral pair (pp or nn in $\mathcal{B}_3$):
>   $\varepsilon = h^2 = (q - q^{-1})^2$*
> - *Chiral pair (pn):
>   $\varepsilon = -h = -(q - q^{-1})$*
>
> *The sign convention: amphicheiral pairs ($K = \bar{K}$) deviate
> quadratically ($h^2 > 0$, reducing binding); chiral pairs deviate
> linearly ($-h < 0$, increasing binding).*
>
> | $A$ | Pairs | Deviations $\varepsilon_i$ | $a(\mathcal{N})$ |
> |-----|-------|---------------------------|-------------------|
> | $1$ | $0$ | — | free nucleon |
> | $2$ | $1$ pn (chiral) | $-h$ | $1 + h \approx 1.209$ |
> | $3$ | $1$ pp or nn (amphicheiral) | $h^2$ | $1 - h^2 \approx 0.956$ |
> | $4$ | $2$ (pp + nn, amphicheiral) | $h^2, h^2$ | $(1 - h^2)^2 \approx 0.914$ |
> | $\geq 5$ | many | not derived | not derived |
>
> *The large-$A$ limit is not derived. For fixed $h \neq 0$ and
> $n$ amphicheiral pairs the product is $(1 - h^2)^n$, which tends
> to $0$, not to $1$, as $n \to \infty$ (at $q_0$, $h^2 \approx 0.044$
> gives $(1 - h^2)^{n} < 1/2$ once $n \geq 16$). So the pair product
> does not by itself recover the standard BW formula for heavy nuclei.*

**After, option A (recommended):** the page and its proof go to the Recycle Bin, which needs the owner's consent. The three other blocks that cite it (`knot-factor-frobenius-pairing`, `transfer-matrix-mass-intro`, `confined-knot-binding`) lose the link; their exact sentences will be shown before anything lands.

**After, option B:** the page becomes `rem:nuclear-word-classification` with this text:

> **Reading.** Each nucleon pair was read as changing the bulk binding by a factor: $1 - h^2$ for a like pair and $1 + h$ for a mixed pair. The factors are not derived, and for many pairs the product tends to $0$.

## 4. `conj:homological-shell-condensation`

Page: `folio/meqou-standard-model/mass-archimedean-realisation/homological-shell-condensation.md`. Why: six readings are on record and none selects the saturated shells. The two rulings disagree, so the owner decides.

**Before** (statement; the "Setup" section above it is unchanged in both options):

> **Conjecture (homological shell condensation).**
> *For every $n \in \mathfrak{M} = \{2, 8, 20, 28, 50, 82, 126\}$, the
> Białynicki-Birula spectral sequence on $A_n$ collapses entirely above
> the $E_2$ line:*
>
> $$
>   E_\infty^{p, q}(n) \;=\; 0
>   \qquad\text{for all } p \in \mathbb{N}, \; q > 0,
>   \quad n \in \mathfrak{M}.
> $$
>
> *Equivalently, the :refterm[descent]{#meqou-foundations:descent}-graded trace
> $\mathrm{tr}_{M, \ell}$ on $J^\ell / J^{\ell+1}$
> is supported entirely on the diagonal at saturated $n$, and the
> brane-tower :refterm[descent]{#meqou-foundations:descent} residues vanish for $\ell \geq 2$.*

**After, option A (recommended):** `rem:homological-shell-condensation`, with this in place of the statement:

> **Reading.** The saturated shells are read as the levels $n \in \{2, 8, 20, 28, 50, 82, 126\}$ at which the spectral sequence has no cohomology above its diagonal. No choice of algebra, filtration and coefficients is known that makes this true at these levels and false at the others. For the Hecke algebra $H_n(q)$ with $q$ generic the vanishing holds for every $n$ ([length-limit vanishing](#meqou-geometry-and-mass:cor:hecke-length-limit-page-vanishing)).

**After, option B:** the page stays as it is, an open conjecture.

## 5. `thm:two-component-seifert-orbital-and-spin-stats`: title and opening paragraph

Page: `folio/meqou-standard-model/knots-particles-confinement/two-component-seifert-orbital-and-spin-stats.md`. Why: items 2 and 4 were narrowed under the owner's card of 2027-01-01. The independent review passes the new statement, and notes that the title and the opening paragraph were not part of that card and still claim more. The spin sign is not read off the braid word: the strand counts are the model's assignments.

**Title, before:** "Direct braid-word Seifert genus and first-Betti orbital readout, exact Chebyshev shell eigenvalues, and Reshetikhin–Turaev $2\pi$-ribbon spin–statistics on the Hopf-electron family"

**Title, after:** "Two-cycle permutation, Euler-relation arithmetic, Chebyshev shell eigenvalues and spin parity on the Hopf-electron family" (the proof block's title follows: "Proof of the two-cycle permutation, Euler-relation arithmetic, Chebyshev eigenvalues and spin parity")

**Opening paragraph, last sentence, before:**

> Both the $(2\ell + 1)$ subshell multiplicity with electric-dipole selection rules and the fermionic $2\pi$-rotation sign — which [the two-strand torus knot–link rule](#prop:fermion-boson-knot-link) left undecided outside $B_2$ — read directly off the algebraic braid word and its $U_q(\mathfrak{sl}_2)$ spinor representation without invoking single-component normal-bundle Fourier modes or square roots.

**After:**

> The theorem below gives the permutation of these words, the arithmetic behind the multiplicity $2\ell + 1$, the shell transfer matrix, and the parity rule for coupled spins. [The two-strand torus knot–link rule](#prop:fermion-boson-knot-link) leaves the sign of a particle undecided outside $B_2$; here it follows from the number of spin-$1/2$ strands, which the model assigns.

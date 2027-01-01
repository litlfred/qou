# Conjectures on shells, normal forms and braid words: verdicts and proposed texts

**Date:** 2027-01-01. **Beans:** qou-cj90, qou-vs2i, qou-5q6x, qou-mpjo. **Status of the texts:** §3, §4 and §5 are applied on this branch under the relabelling rule. §1, §2, §6 and §7 are proposals: those pages are unchanged, except that the duplicate `authorNotes` key of §7 is merged.

## Verdicts

| Block | Verdict | Evidence |
|---|---|---|
| `conj:shell-closure-nf-term-count` | False. Restated, still a conjecture | `HeckeTemperleyLieb/QuotientAtomTermCount.lean` |
| `conj:optimal-normal-form-valley-coefficients` | Part 1 false at (1,2). Part 2 has no defined coefficient. Restated | `QOU/Observations/NucleusTritonMissingGenerator.lean`, `HeckeTemperleyLieb/NucleusGeneratorSupport.lean` |
| `conj:categorical-neutrality-saturated-shells` | Not well posed: $\Phi_n$ is not defined | `QOU/Observations/BraidingFixesUnitFactor.lean` |
| `conj:shell-filling-cost-separation`, `conj:shell-filling-pairing-gap` | Open, blocked: the site cost is not defined. Each is now proved equivalent to its filling rule | `QOU/Observations/ShellFillingNecessity.lean` |
| `conj:shell-transition-knot` | Proved arithmetic plus a physical reading | `QOU/Core/ShellTransitionKnot.lean` (already on main) |
| `conj:hydrogen-shell-writhe` | Parts 1 and 2 done, part 3 has no construction | `ElectronLevelWord.lean`, `thm:two-component-seifert-orbital-and-spin-stats` |
| `conj:nuclear-word-classification` | Not well posed | below |
| `conj:homological-shell-condensation` | Not well posed (audit 2026-11-20) | below |
| `conj:bridge-a-factorizable-action` | Open; its page already separates the proved algebra from the two open leaves | no change proposed; its Lean was not re-run here |
| `conj:orbital-fourier-decomposition` | Done in PR #21395 | not touched here |
| `conj:quantum-computational-universality` | Done in PR #21448 | not touched here |

## Literature

- Normal words and the $(m+1)!$ basis: Kang, Lee, Lee and Oh (2002), already cited by `prop:shell-closure-normal-form`. Multiplication in the standard basis: Niemeyer, Pfeiffer and Praeger, [arXiv:1512.05319](https://arxiv.org/abs/1512.05319). A web search found no published term count for the products used here. That is one search, not a proof of novelty.
- The braiding of the unit with itself is the identity, and the braiding is natural: Joyal and Street; Mathlib `BraidedCategory`.
- The filling rule is the fractional knapsack exchange argument. The search found the forward direction in textbooks and no reference for the converse, which is three lines.
- Markov's theorem is quoted from Kassel and Turaev, *Braid Groups*, §2.5. It is not formalised.

## 1. `conj:shell-closure-nf-term-count`

**What is wrong.** With the electrons added one at a time, electron $k$ contributing $(\sigma_0^{-1})^Z\sigma_1\cdots\sigma_{k-1}$ (the order of the block's own helium computation), the counts for $Z = 1, \dots, 9$ are $2, 2, 6, 6, 24, 24, 120, 120, 720$. The page's table has $30$ at $Z = 6$ and $156$ at $Z = 8$. None of 22 orderings tried gives the page's list. At $Z = 6$ the ratio is $1$, outside the stated band $[1.2, 1.4]$; at $Z = 7$ it is $5$, outside $[3, 4]$.

| Claim | How it is known |
|---|---|
| $n(Z) \le (\lceil Z/2\rceil + 1)!$ for every $Z \ge 1$, every commutative ring | Lean, `termCount_atom_le` |
| $n(5) = n(6) = 24$ over $\mathbb{Z}[q, q^{-1}]$ | Lean, `termCount_five_six_laurent` |
| $n(Z) = (\lceil Z/2\rceil + 1)!$ for the other $Z \le 12$ | Computed in exact integers at $q = i$, where no coefficient of the reduced factor vanishes. With the Lean upper bound this settles each of these $Z$ over $\mathbb{Z}[q, q^{-1}]$, by computation and not in Lean |
| The same for every $Z$ | Open |

**Why $q = i$ works.** There $h = 2i$. Put $\sigma = i\tau$: then $\tau^2 = 2\tau - 1$, and $(\sigma_0 - h)^Z$ is a unit times $(Z + 1) - Z\tau_0$, so every coefficient is a unit times an integer.

**What blocks the general case.** Two routes were tried. (a) *Leading terms in $q$.* The leading coefficients are $\pm 1$ for $Z \le 5$ and include $\pm 2$ at $Z = 6$, and the leading degrees are not a function of the length, so there is no induction on leading terms. (b) *Positivity.* The electron crossings are positive and the nuclear crossing is a power of an inverse, so no sign change of the generators makes every coefficient positive; at $q = i$ the signs do not follow the length either. What is missing is a closed form for the coefficients of the reduced factor, or an invariant that keeps them from vanishing when a strand is added.

**Before** (statement): "*In the quotient atom model $H_{Z+1}(q)$ [...] the growth ratio $\gamma(Z) = n(Z)/n(Z-1)$ of the Gröbner–Shirshov normal form term count separates three regimes* [...] *No $Z$ falls in the gap $(1.4, 3.0)$. This gap is the algebraic shell gap of the Hecke chain.*"

**After** (statement, same label and kind; title "Term count of the quotient atom"):

> *Let $P_Z = \prod_{k=1}^{Z} (\sigma_0^{-1})^Z\,\sigma_1\sigma_2\cdots\sigma_{k-1}$ in $H_{Z+1}(q)$ over $\mathbb{Z}[q, q^{-1}]$, the quotient atom with $Z$ electrons added one at a time. For every $Z \ge 1$ its Gröbner–Shirshov normal form has exactly $(\lceil Z/2\rceil + 1)!$ terms.*
>
> The count is at most $(\lceil Z/2\rceil + 1)!$ over every commutative ring, and it equals $24$ for $Z = 5$ and $Z = 6$. Both are proved. Equality is computed for $Z \le 12$ and open beyond.
>
> If the statement holds, an even electron never adds a term, and the odd electron $Z$ multiplies the count by $(Z+3)/2$, which grows without bound. So the count pairs the electrons and does not see the difference between $s$ and $p$ sub-shells.

**Also on that page.** Table 2 becomes $2, 2, 6, 6, 24, 24, 120, 120$ with ratios $1, 3, 1, 4, 1, 5, 1$ and no p-pair row. "The algebraic shell gap", "Pairing mechanism" and "Global scaling" go to the Recycle Bin. The last one is also false: the crossing is $(\sigma^{-1})^Z$, not $Z\sigma^{-1}$, so there is no factor $Z^Z$. `conj:palindromicity-orbital-type` uses this model and its table also disagrees: in this order the histogram at $Z = 5$ is $1, 3, 5, 6, 5, 3, 1$, a palindrome. That block is not in this lot.

## 2. `conj:optimal-normal-form-valley-coefficients`

**What is wrong.** For one proton and two neutrons, proton first, the build is $(\sigma_0 - h/2)^2(\sigma_1 - h) = (1 + h^2/4)(\sigma_1 - h)$, because $(\sigma - h/2)^2$ is a scalar. There is no $\sigma_0$ term. At $(2,3)$ the support is computed not to be prefix-closed. All other cases with $N \ge Z - 1$ and $2 \le A \le 8$ pass. This is computed modulo a prime at one random $q$: a nonzero coefficient is certain, a zero one only very likely. The missing step for a proof is control of which coefficients cancel, because the mixed factor $\sigma - h/2$ does not satisfy the braid relation with the others. In part 2, $\hat V_i(q)$ "at that generator" is not defined.

**What is proved.** Over $\mathbb{Q}[q, q^{-1}]$ the normal form contains the empty word and every generator for $Z = 0$ and every $N \ge 1$, and for $Z = 1$ and every odd $N$ (`HeckeTemperleyLieb/NucleusGeneratorSupport.lean`, `neutrons_support` and `one_proton_support`). Put $\sigma = qS$ and $u = q^{-2}$, so that $S^2 = (1 - u)S + u$, and set $u = 0$. Then sending one generator to $1$ and the others to $0$ is a character, and it reads off the coefficient of that generator.

**Where this method stops.** For $Z = 1$ and $N$ even the coefficient of $\sigma_0$ vanishes at $u = 0$, and for $Z \ge 2$ the constant term does. Those cases need the next order in $u$. The prefix-closed part is not proved in any case.

**Before** (statement): "*For every nucleus $\mathcal{N}(Z, N)$ in the valley of stability, $N \geq Z - 1$, with $A = Z + N \geq 2$: 1.* [prefix-closed support with every generator] *2. the surviving coefficient of $\sigma_i$ is the Markov-traced volume $c_i = \hat{V}_i(q)$ of the transfer matrix chain at that generator.*"

**After** (same label and kind; title "The nuclear normal form has a prefix-closed support"):

> *Let $(Z, N)$ satisfy $N \ge Z - 1$ and $A = Z + N \ge 2$, and be neither $(1, 2)$ nor $(2, 3)$. Order the nucleons with the protons first and add them one at a time, nucleon $j$ contributing one crossing factor for each earlier nucleon $i = 0, \dots, j - 1$ in increasing order, on the generator $\sigma_i$: $\sigma_i$ for two protons, $\sigma_i - h$ for two neutrons and $\sigma_i - h/2$ for a mixed pair, with $h = q - q^{-1}$. For generic $q$ the Gröbner–Shirshov normal form of the product has a prefix-closed support that contains the empty word and every generator $\sigma_0, \dots, \sigma_{A-2}$. So [the optimal normal form theorem](#thm:optimal-normal-form-valley) applies and leaves exactly $A$ terms.*
>
> **Status.** That the empty word and every generator occur is proved for $Z = 0$, and for $Z = 1$ with $N$ odd. The whole statement is computed for $A \le 8$ and open beyond. The two exceptions are real. At $(1, 2)$ the product is $(1 + h^2/4)(\sigma_1 - h)$, with no $\sigma_0$ term; this is proved. At $(2, 3)$ the support is not prefix-closed; this is computed. No formula for the surviving coefficients is claimed.

## 3. `conj:categorical-neutrality-saturated-shells`

**What is wrong.** $\Phi_n$ is called the global section of the functor $X \mapsto (\int_A \otimes \mathrm{id}) \circ \Delta \circ (X \otimes -)$, which gives no element of $\mathrm{End}(A^{\otimes n})$. The two natural readings both fail to select levels. If $\Phi_n$ is the identity the claim is $\Delta_n^2 = 1$, false for generic $q$. If $\Phi_n = f^{\otimes n}$ with $f$ through the unit, every braid fixes it at every $n$ (proved).

**Rule:** owner ruling 2027-01-01, an undefined statement becomes a remark marked as a reading. **Label:** `conj:` to `rem:categorical-neutrality-saturated-shells`, with the references updated.

**Before** (statement): "*Let $\mathbf{C}$ be a rigid braided monoidal category* [...] *Then for every $n \in \mathfrak{M}$ with $n \geq 8$ the full-twist $\Delta_n^2$ acts as the identity on $\Phi_n$* [...]"

**After:**

> **Reading.** The mass at a saturated shell $n \in \{8, 20, 28, 50, 82, 126\}$ is read as neutral: a mass endomorphism $\Phi_n$ of $A^{\otimes n}$ should be fixed by the full twist $\Delta_n^2$. This is not a statement yet, because $\Phi_n$ is not defined as an element of $\mathrm{End}(A^{\otimes n})$.
>
> Two facts limit any definition. If $\Phi_n$ lies in the image of $H_n(q)$ with $q$ generic, it is fixed exactly when it is supported on the blocks of content sum zero ([block support](#prop:full-twist-block-support)); there is no such block at $n = 2$. If $\Phi_n = f^{\otimes n}$ and $f$ factors through the unit object, every braid fixes it at every $n$, so that choice does not single out the saturated shells.

## 4. `conj:shell-transition-knot`

**Rule:** owner ruling 2027-01-01, a proved fact plus a reading becomes a proposition with the reading in a remark. **Label:** `conj:` to `prop:shell-transition-knot`.

**Before** (statement): "*The stability pairs $\{2, 8, 20, 28, 50, 82, 126\}$ arise from the harmonic oscillator shell structure of nucleons* [...] *and that threshold is the number of strands of the Borromean baryon, which is three.*"

**After** (proposition):

> *For a natural number $t \ge 1$ let the closure at level $N$ be $C_N = (N+1)(N+2)(N+3)/3$ when $N < t$ and $C_{N-1} + 2(N+1)$ when $N \ge t$. The closures at $N = 0, \dots, 6$ are $2, 8, 20, 28, 50, 82, 126$ if and only if $t = 3$.*

**After** (the existing interpretation remark now opens with this; the oscillator and spin-orbit sections follow it):

> **Reading.** The closures are read as the nuclear shell closures of the harmonic oscillator with one spin-orbit-lowered sub-level, and the threshold $t = 3$ as the number of strands of the [Borromean baryon](#borromean-baryon). The second reading is an identification. Nothing here derives it.

Sections 2 and 3 of the page moved to the remark and section 4 became the proof block. `conj:hook-weight-derivation` is now conditional on the remark. The proposition is `shellClosure_eq_stabilityPairs_iff`, which holds for every natural number $t$.

## 5. `conj:hydrogen-shell-writhe`

**Label:** `conj:` to `prop:hydrogen-shell-writhe`. The proposition states the writhe count only, which is what the Lean proves. The Hopf closure follows it as a sentence citing Markov's theorem, and so do the orbital count and the energies.

**Before** (part 2): "***Orbital counting (open on the two-component closure).*** [...] *a corresponding two-component normal-bundle construction remains open.*"

**After** (part 2):

> **Orbital counting.** With $\ell$ internal full twists added to $e_n$, the Seifert surface of the closure has first Betti number $2\ell + 1$, and $\sum_{\ell=0}^{n-1}(2\ell+1) = n^2$ ([two-component Seifert surfaces](#meqou-standard-model:thm:two-component-seifert-orbital-and-spin-stats)).

**Before** (part 3): "***Energy scaling (open on the two-component closure).*** [...]"

**After** (below the proposition):

> **Not derived.** The energies $E_n = -E_{\mathrm{ion}}/n^2$ are not derived from the closure of $e_n$. The area argument of the trefoil model does not apply, since this closure has two components.

The heading "conditional on Quarks as Borromean-linked unknots" goes: nothing in parts 1 or 2 uses it.

## 6. `conj:nuclear-word-classification`

**What is wrong.** The mixed crossing $\tfrac12(\sigma + \sigma^{-1})$ is not a braid, so the nucleus has no closure whose type could be classified. The block's own note of 2026-11-21 says it rests on superseded premises, and its Lean only unfolds a case split.

**Proposal.** To the Recycle Bin, needing the owner's consent. The alternative is a remark: "**Reading.** Each nucleon pair was read as changing the bulk binding by a factor: $1 - h^2$ for a like pair and $1 + h$ for a mixed pair. The factors are not derived, and for many pairs the product tends to $0$." The blocks that cite it: `knot-factor-frobenius-pairing`, `transfer-matrix-mass-intro`, `confined-knot-binding`, `nuclear-word-classification-proof`.

## 7. `conj:homological-shell-condensation`

**What is wrong.** Six readings are on record and none selects the saturated shells. The owner ruled on 2026-11-21 to keep it open. The ruling of 2027-01-01 would make it a remark. The two disagree, so this needs a card.

**Fix in either case.** The `.ts` file has two `authorNotes` keys. JavaScript keeps the second, so the four status notes, the owner's among them, are lost to every tool that reads the block. Proposed: one key with all five notes.

**After**, if it becomes a remark: the Setup section unchanged, then

> **Reading.** The saturated shells are read as the levels $n \in \{2, 8, 20, 28, 50, 82, 126\}$ at which the spectral sequence has no cohomology above its diagonal. No choice of algebra, filtration and coefficients is known that makes this true at these levels and false at the others. For the Hecke algebra $H_n(q)$ with $q$ generic the vanishing holds for every $n$ ([length-limit vanishing](#meqou-geometry-and-mass:cor:hecke-length-limit-page-vanishing)).

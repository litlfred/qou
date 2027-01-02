# Plan: taking the old flavour rule out of the book

Companion to [the audit](2027-01-01-flavour-rule-audit.md). **Nothing here is applied.** The owner sees every text and number before it lands (card, 2027-01-01). Nothing is chosen by its error.

**The letters.** Like pairs cross by `σ`. A proton-neutron pair carries the average `½(σ + σ⁻¹)`, a named choice kept by the owner's rulings of 2026-12-07 and 2026-12-15. **For an up-down quark pair the letter is open** (question 1 below). The reason the page gives for it, "one positive and one negative orientation", went with the ruling of 2026-12-03, so the choice needs a new reason or has to be stated as bare.

**Only pages that stay get new text.** The owner's test for content (2027-01-01) is whether it is a core point of the narrative and has broad reuse. So the 126 pages of class (ii) have advice and no before/after text, in [the page list](2027-01-01-flavour-rule-pages.md): 4 keep and correct, 34 shorten, 88 Recycle Bin. The advice was sorted by family, not from a full reading of each page. The streamlining work decides.

## Order

1. One card for the owner: question 1, the new text of `def:typed-crossing-operator`, and the retirement of `prop:beta-decay-transfer-matrix` (below).
2. The streamlining session decides which pages stay.
3. Corrected text for those pages. ACCURACY.md rows that stay are recomputed in one run, after the answer to question 1, from the column named in the audit's table "Which column holds".
4. Lean: names and docstrings that say proton or neutron. No theorem changes. One definition does: `crossingTypeOf` in `typed-crossing-operator.lean` sends (down, down) to `sameDown`, documented as the inverse. It has to send like pairs to one type, or go. Nothing else in the repository's Lean uses it.

## For the card

### Question 1. How do an up and a down quark cross?

The rulings settle equal quarks (`σ`) and proton-neutron pairs (the average). They do not settle an up-down quark pair.

- **A (recommended). By `σ`, like two equal quarks.** This is what "up and down both carry positive crossings" and N71 say. Proton and neutron then have the same element `𝓑₃ σ₀² σ₁` and differ only in the flavour weights of their strands, in line with `prop:colour-factor-nucleon-blind`. Lost: every number that came from different quark letters. For example the single-wrap neutron Q value, 0.449 MeV, becomes 0, and the 1D chain value of ²H goes from 2.07 to 0.45 MeV.
- **B. By the average, as a further named choice.** Then the element depends on the order in which the quarks are listed: `[u,u,d]` and `[d,d,u]` give the same one, `[u,d,d]` another (trace 0.5444, 0.5444, 0.6263 without the last two letters). The single-wrap Q value becomes 0 here too, and the 1D chain value of ²H goes to 1.89 MeV. The order becomes a second choice, and a difference between the two words is not a property of the particles.

The numbers are listed so that the cost is visible. They are not a reason for A or B.

**Answer, 2027-01-02:** the owner leaves it open, with A as the working answer: *"prbably first, keep open"*. [The note on the average according to characters](2027-01-02-character-average-of-a-crossing.md) is the investigation they asked for. The pages with quark letters stay as they are.

### 1.1 `def:typed-crossing-operator`

Kept as algebra. The three cases are named by sign, not by flavour. The label and the Lean reference stay, so the 22 blocks that cite it keep working.

**Before**

> Let the three quark strands of the Borromean baryon form a 3-strand braid in $B_3$, and let $f_i, f_j \in \{\mathfrak u, \mathfrak d\}$ be the **flavors** of the quarks at positions $i$ and $j$. The **typed crossing operator** of the pair at generator $\sigma_k$ is the element $C(f_i, f_j; \sigma_k) \in H_3(R, q)$: $\sigma_k$ (both up), $\sigma_k - (q - q^{-1})\mathbf 1$ (both down), $\sigma_k - \tfrac12(q - q^{-1})\mathbf 1$ (mixed).

**After**

> Let $s \in \{+, -, 0\}$. The **typed crossing operator** of type $s$ at the generator $\sigma_k$ is the element $C(s; \sigma_k) \in H_3(R, q)$:
> $$C(+;\sigma_k) = \sigma_k, \qquad C(-;\sigma_k) = \sigma_k - (q - q^{-1})\mathbf 1 = \sigma_k^{-1}, \qquad C(0;\sigma_k) = \sigma_k - \tfrac12(q - q^{-1})\mathbf 1 .$$
> The type is a choice of letter. It is not the flavour of a quark: up and down quarks both carry positive crossings and differ in their [flavour weight](#def:nuclear-isospin).

In its `.ts`, `uses` loses `def:up-quark` and `def:down-quark` and gains `def:nuclear-isospin`. The text holds under A and under B.

### 1.2 `typed-crossing-operator-motivation`

**Before**

> - The **up–up** crossing is the bare generator $\sigma_k$. Positive-orientation unknots cross positively.
> - The **down–down** crossing is the inverse generator […]. Negative-orientation unknots cross negatively.
> - The **mixed** crossing is the arithmetic mean […]. One positive and one negative orientation average to a half-shift.
>
> These three cases reflect the crossing types generated by the quark flavor assignments. The typed crossing operator encodes the flavor dependence of the strong interaction within the Borromean link.

**After**

> - Type $+$ is a positive crossing.
> - Type $-$ is its inverse, the same crossing reversed. Reversing every crossing of a word gives its mirror word, which is not the [antiparticle](#def:antiparticle) at the same $q$.
> - Type $0$ is the mean $\tfrac12(\sigma_k + \sigma_k^{-1})$ of the two. It is [not the image of a braid](#prop:averaged-crossing-is-not-a-braid); by linearity, a trace with this letter is the mean of the traces with $\sigma_k$ and with $\sigma_k^{-1}$.

The last paragraph is removed. Its claim, that the letters encode flavour, is the old rule.

### 1.3 `prop:beta-decay-transfer-matrix`

**This page loses its content.** Its algebra is true: `T(1,0)`, `T(1,−h/2)` and `T(1,−h)` are equally spaced by `(h/2)·I`. Its claim is that the step is what beta decay does to a nucleus. That needs the letters of proton and neutron pairs to be equally spaced, which is the old rule. Under the ruled reading pp and nn have the same matrix, so nn → mixed and mixed → pp are opposite steps, `−h/2` and `+h/2`. There is no universal decay matrix.

**Proposal: retire it to the Recycle Bin**, with its proof, its comparison (the value 0.1045) and the first four parts of `beta-decay-interpretation`. Nothing is rescued. The identities on `T₊, T₋, T₀` stay in the book in `prop:hecke-transfer-matrix-identities`. The equal spacing is one line from the definition and can be added there as a remark if the owner wants it:

> The three matrices are equally spaced: $T_+ - T_0 = T_0 - T_- = \tfrac12(q - q^{-1})\,I$.

- The last part of `beta-decay-interpretation` (neutron stars, SN 1987A) does not use the letters. It needs its own block.
- The sentence "$T_{3,5}$ mediates beta decay" is already in `def:beta-decay-skein`.
- The Lean file stays. It is matrix algebra; its docstring is changed in step 4.
- Blocks that cite the proposition and need a new reference or a retirement: `spectral-decomposition-qvalue` and its proof, `ground-state-ordering` and its proof, `transfer-matrix-operator-properties`, `beta-decay-energy-scale`, `q-beta-cos-resummation` and its proof, `q-beta-transfer-eigenphase`, `groebner-nf-computation`, `ground-state-ordering-derivation`, `mass-algebraic-consolidated-intro`, `knot-centric-table`, `knot-periodic-table`, and the chapter file `mass-theory.ts`. The change lands only together with these references.

### 1.4 Numbers

| Number | Old | New | Reason |
|---|---|---|---|
| `Δ_β(q₀)` diagonal entry | 0.1045 | retired | it is `h/2`, a difference of letters; no decay has it |
| tritium `ln(P_He/P_H)`, and "σ₁ contributes 78 %" | −0.1021, 78 % | retired | computed from the old letters |

## Faults that are not the flavour rule (marked separately)

- **a.** `prop:neutron-qvalue-symbolic` prints 0.4491 MeV; the code that cites it computes another functional, 0.78365 MeV. Both use the old letters, and with the present ones both are 0. The page and the code path go together. The value closer to measurement is not a reason to keep the second functional.
- **b.** The six baselines use the readout named `first_column_RETIRED`. If the rows stay, they need the current readout and the present letters: 0.02197, 0.06365, 0.01868, 0.26933, 0.47731, 0.62656 MeV. With the old letters the current readout gives 0.04553, 0.30174, 0.16081, 0.08928, 0.29727, 0.44652.
- **f, g, h** of the audit are text corrections, needed only on pages that stay.

## Open questions (no change for now)

**c. The pair mass with an inverse letter.**
The pair mass (2026-11-27) is $\mathcal S_{ab} = \mathrm{tr}(\mu_a\sigma + \mu_b\sigma^{-1}) = (q^3\mu_a + q^{-1}\mu_b)/(q^2+1)$.
One partner gets `σ`, the other `σ⁻¹`, and the two differ by mass.
It is older than the ruling that up and down both carry positive crossings.
Algebraically it is a definition and stays true. It feeds the dressed quark masses and `κ = (q⁴+1)/(q(q²+1))`.
Does it stay as a definition (a pair meets once positively and once negatively in the Borromean braid), or does it fall under the ruling?
*Recommended: it stays.* The two signs there come from the Borromean braid, not from flavour.

**d. The averaged letter for like pairs in the 1D rows.**
The 1D chain rows marked "ruled" use the averaged letter, trace `z − h/2`, for proton-proton and for neutron-neutron pairs.
So they already treat protons and neutrons alike and do not break the ruling.
But the ruling gives like pairs the letter `σ`, trace `z`.
Changing it moves the constant step in `Q_α` from −2.535 to −1.834 MeV.
Keep the average, or use `σ`?
*Recommended: `σ`,* so that like pairs have one letter in all rows.

## Corrected text for pages proposed to stay

Not approved. The streamlining proposal (#22647) is not answered yet either.

**`canonical-braid-interface-composition`, table 1.** One row changes:

| | Before | After |
|---|---|---|
| (n, n) | `σ⁻¹`, content `(1, −h)` | `σ`, content `(1, 0)` |

Page text. The counts `n_pp`, `n_pn`, `n_nn` and their sum are unchanged.

> **Before:** The asymmetric counts $(n_{pp}, n_{nn})$ encode the $Z \leftrightarrow N$ asymmetry directly.
>
> **After:** The two like pairs carry the same generator $\sigma$, so a trace of the interface word sees the two like pairs as one kind, and exchanging $Z$ and $N$ changes nothing in the interfaces.

The paragraph "The interface asymmetry isolates the ${}^3$He anomaly […]" goes, because there is no asymmetry left.

**`quarks-borromean-picture`.** The Hopf-link parts belong to #22664.

> **Before:** Up/down flavour arises from the crossing orientation of each unknot within $\mathcal B_3$, not from distinct knot types.
>
> **After:** Up and down quarks are the same unknot with the same positive crossings. They differ in their [flavour weight](#def:nuclear-isospin), $+\tfrac12$ for up and $-\tfrac12$ for down.

In the two bullets, "with the $2+1$ crossing-orientation partition (two up, one down)" becomes "with two up quarks and one down quark", and "with the $1+2$ partition (one up, two down)" becomes "with one up quark and two down quarks".

**`pn-averaging-uniqueness`.** No change. It proves that `z − h/2` is the only constant average unchanged under `q ↦ q⁻¹`. That is a possible new reason for the average. The page itself says that requiring this invariance is an assumption.

**`hoefsmit-V21-cos-symmetrization`.** No change. It uses no flavour letter.

### Chapter "Knots, Particles and Confinement"

The pages below stay under the accepted chapter list (#22647; the acceptance reached this audit through the swarm manager). Only the changed passages are given. Shortening is done by the streamlining session.

**`def:nucleon-hecke-element`.** Depends on question 1.

> **Before:** $\mathfrak N(f_1, f_2, f_3) = \mathcal B_3 \cdot C(f_1, f_2; \sigma_0) \cdot C(f_1, f_3; \sigma_0) \cdot C(f_2, f_3; \sigma_1)$, where $C(f_i, f_j; \sigma_k)$ is the typed crossing operator for the quark pair at positions $i, j$.
>
> **After, if A:** $\mathfrak N = \mathcal B_3 \cdot \sigma_0 \cdot \sigma_0 \cdot \sigma_1$. Each of the three quark pairs $(1,2)$, $(1,3)$, $(2,3)$ adds one positive crossing. The element is the same for the proton and the neutron. They differ in the [flavour weights](#def:nuclear-isospin) of the three strands.
>
> **After, if B:** $\mathfrak N(f_1, f_2, f_3) = \mathcal B_3 \cdot C(s_{12}; \sigma_0) \cdot C(s_{13}; \sigma_0) \cdot C(s_{23}; \sigma_1)$, with $s_{ij} = +$ if $f_i = f_j$ and $s_{ij} = 0$ if $f_i \ne f_j$. The average for an up-down pair is a choice, and so is the order of the quarks: $[\mathfrak u, \mathfrak u, \mathfrak d]$ and $[\mathfrak d, \mathfrak d, \mathfrak u]$ give the same element, $[\mathfrak u, \mathfrak d, \mathfrak d]$ gives another. So this difference is not a property of the two particles.

**`ex:nucleon-hecke-element-examples`.** If A, the page has no content left: both examples are the one formula above. **Proposal: retire it to the Recycle Bin.** If B, the last factor of the neutron becomes $C(+; \sigma_1) = \sigma_1$, and the page says that the order $[\mathfrak u, \mathfrak d, \mathfrak d]$ is chosen.

**`def:atomic-braid`, table 1.** One row changes. The text of the definition stays.

| | Before | After |
|---|---|---|
| nn | `σ⁻¹`, `c = 1`, `d = −(q − q⁻¹)`, "strong inverse" | `σ`, `c = 1`, `d = 0`, "strong repulsion" |

Not decided here: the row pe has `σ⁻¹` for "EM attraction". No flavour is involved, so the flavour ruling does not reach it.

**`categorical-proton-properties`, step 2.**

> **Before:** Quark flavor specifies the crossing eigenvalue. The u-u crossing preserves the eigenvalue $+q$. The d-type crossings impose a full $-h$ shift. Mixed u-d crossings incur a half-shift $-\tfrac12 h$.
>
> **After, if A:** Every quark pair crosses by $\sigma_k$. Flavour enters through the weights of the strands.
>
> **After, if B:** Two quarks of equal flavour cross by $\sigma_k$. An up and a down quark carry the average $\sigma_k - \tfrac12 h$.

If A, the proton's own traces and characters on this page change too, because they use the average.

The sentence "The Skein corrections isolate the crossing asymmetry between the u and d components." goes. The pair formula after it stays, subject to question c.

**`categorical-neutron-properties`.**

- Step 2: "The two down quarks induce stronger $-h$ shifts than the single down quark of the proton." goes.
- Its traces 0.4083 and 0.415 and the neutron row of the table (0.911, −0.182, −1.122, 0.415) go. Under A proton and neutron share one trace, 0.6912. Under B the order $[\mathfrak u, \mathfrak d, \mathfrak d]$ has the trace 0.6263, and it may be printed only together with that order. The proton row stays under B and changes under A.
- "This splitting arises from the Skein resolution asymmetry between the u-u and d-d crossing pairs within the rigid $\mathcal B_3$ structure." goes, and with it "≈ 1.293 MeV" as a result of this page: with equal letters the splitting can come only from the two dressed masses, which are fixed by the nucleon masses.
- Coulomb charge: the sum $\tfrac23 - \tfrac13 - \tfrac13 = 0$ stays. Everything after it goes, and is replaced by:

> The quark charges are those of [the flavour weight](#def:nuclear-isospin), $Q = f + B/2$.

**`intro-atom-isotope-words`.** In the last paragraph, $\mathrm{nn} \mapsto \sigma^{-1}$ becomes $\mathrm{nn} \mapsto \sigma$. If the colour-tube definition leaves the chapter, the whole paragraph goes.

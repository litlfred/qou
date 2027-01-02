# Repair of two result pages, and a neutral name for the pair T(2,9), T(3,5)

2027-01-02. Draft texts for the owner. **No page is changed by this file.** Every BEFORE below was checked by script to occur exactly once on main `5bef3448762b`.

**Why.** The owner decided on 2027-01-02, as relayed by swarm manager #2, that T(3,5) is called the vertex of beta decay, an assumption, and not a carrier. #22956 applied this to 25 pages and has landed. Three things were left, and four more were found on the way (sections 5 to 8):

1. Two result pages still say "mediator" and "mediated". An independent reader compared both with Lean and gave both "warn", for older faults.
2. The name "force-carrier pair" for T(2,9), T(3,5) still calls T(3,5) a carrier.
3. Row 1 of the table of the 26 parameters calls the same pair the carriers of a U(1).

No number, formula or named choice changes in any part.

## 1. `tau-leptonic-universality`

**Faults.**

- The cited theorem `tau_leptonic_universality` proves `BR_e f(x_μ) = BR_μ f(x_e)` for any function in place of the logarithm. The quotient on the page is `tau_leptonic_universality_real`, which already exists in `QOU/Transcendental/MassTheory/TauLeptonicUniversalityReal.lean`.
- The quotient needs `f(m_μ²/m_τ²) ≠ 0` and a trace that is not zero. The page states neither.
- The proof page says a composed amplitude depends on the daughter "because H₃(q) is not commutative". That is not the reason: the trace of a product can depend on a factor in a commutative algebra too.
- The proof page says the lepton number "requires" separate link components. Its definition adds up charges and says nothing about components.
- The proof page divides by a total width. Lean has one shared factor and no width.


**`meqou-empirics/predicted-spectra/tau-leptonic-universality.md`**

1. 

BEFORE

```markdown
Here $x = (m_\ell / m_\tau)^2$:
```

AFTER

```markdown
Here $x = (m_\ell / m_\tau)^2$ with positive masses. Assume that $\mathrm{tr}_{\mathrm{Markov}}(T_{3,5}) \neq 0$ and $f(m_\mu^2/m_\tau^2) \neq 0$, so that the quotients below exist:
```

2. 

BEFORE

```markdown
the cross-family mediator on the Bring surface.
```

AFTER

```markdown
which is assumed to be the weak vertex.
```


**`meqou-empirics/predicted-spectra/tau-leptonic-universality-proof.md`**

1. 

BEFORE

```markdown
The model takes the vertex to create the daughter lepton as a separate link component, so the weak part of the amplitude is the trace of the vertex alone and carries no information about which lepton is produced.
```

AFTER

```markdown
The model takes the weak part of the amplitude to be the trace of the vertex alone, which carries no information about which lepton is produced.
```

2. 

BEFORE

```markdown
The $T_{3,5}$ vertex mediates the crossing change from the parent tau carrier $\mathfrak{K}_\tau$ to the daughter lepton $\mathfrak{K}_\ell$. The factorised model treats the daughter and the two neutrinos ($\nu = \mathbf{1}$) as new components of the link, created by the vertex. They are not multiplied onto the vertex on the same strands. This keeps the link components separate, as the categorical [lepton number](#meqou-standard-model:def:lepton-number-categorical) requires, and it gives
```

AFTER

```markdown
The knot $T_{3,5}$ is assumed to be the vertex at which the parent tau $\mathfrak{K}_\tau$ becomes the daughter lepton $\mathfrak{K}_\ell$. In the factorised model the words of the daughter and of the two neutrinos ($\nu = \mathbf{1}$) are not multiplied onto the vertex, and only the trace of the vertex is kept:
```

3. 

BEFORE

```markdown
does depend on the daughter, because $H_3(q)$ is not commutative.
```

AFTER

```markdown
can depend on the daughter, because the daughter word then stands inside the trace.
```

4. 

BEFORE

```markdown
Each leptonic branching fraction is the squared matrix element times the phase-space factor $f(x)$ at $x = (m_\ell/m_\tau)^2$, divided by the same total width. In the ratio the total width cancels, the matrix elements cancel by the previous step, and
```

AFTER

```markdown
Each leptonic branching fraction is the squared matrix element times the phase-space factor $f(x)$ at $x = (m_\ell/m_\tau)^2$, times one constant that is the same for both channels and not zero; it contains the total width. So both fractions are one common nonzero factor times $f$. By the assumption $f(m_\mu^2/m_\tau^2) \neq 0$ the fraction for $\mu$ is not zero, the common factor cancels in the quotient, and
```


**In the `.ts` files.** `lean.ref` of the proposition becomes `qou:QOU.Archimedean.tau_leptonic_universality_real`. The proof no longer uses `def:lepton-number-categorical`, so that entry of `uses` goes. A new author note says that the cited theorem is the case of the real logarithm, that the algebraic identity holds over any ordered commutative ring, and that the 2026-08-07 note names an old path.

**What agrees after this.** `TauLeptonicContext` has the shared nonzero factor, the two factorisations, positive masses and `BR_μ ≠ 0`. Since `BR_μ` is the shared nonzero factor times `f(x_μ)`, `BR_μ ≠ 0` and `f(x_μ) ≠ 0` say the same there. That the shared factor is the squared trace of T(3,5) times one common constant stays an assumption of the page.

**Remark, by hand, not for the page.** `f(x_μ) ≠ 0` holds whenever `0 < m_μ < m_τ`. Put `g = −f′/4 = 2 + 3x − 6x² + x³ + 6x ln x`. Then `g(1) = g′(1) = 0` and `g″ = 6(x−1)²/x ≥ 0`, so `g′ < 0` and `g > 0` on (0,1). So `f` falls strictly there to `f(1) = 0`. There is no Lean proof of this.

## 2. `beta-decay-transfer-matrix`

**Faults.**

- "det T_mix ≠ −1" is not in the cited theorem. Its value is `−1 − (q − q⁻¹)²/4`, which is −1 at q = ±1.
- The last sentence says that beta decay "scales all channels". Proved is that a scalar matrix is added.
- "governs every beta transition in every nucleus" is not proved.
- The chain formula on the proof page is right but not in Lean, and the proof page leaves out the determinants.


**`meqou-standard-model/mass-theory/beta-decay-transfer-matrix.md`**

1. 

BEFORE

```markdown
is mediated by the $T_{3,5}$ torus knot with $10$ crossings. The difference of the crossing transfer matrices before and after a neutron becomes a proton is a universal 2$\times$2 matrix-valued polynomial $\Delta_\beta(q)$ that governs every beta transition in every :refterm[nucleus]{#stable-nucleus}.
```

AFTER

```markdown
is modelled by inserting the $T_{3,5}$ torus knot with $10$ crossings. When a neutron of a pair becomes a proton, the crossing transfer matrix of the pair changes by a 2$\times$2 matrix $\Delta_\beta(q)$ of Laurent polynomials in $q$. It is the same matrix for the step from nn to mixed and for the step from mixed to pp.
```

2. 

BEFORE

```markdown
$\sigma^{\pm 1}$, not itself a group element, so $\det T_{\mathrm{mix}} \neq -1$.
```

AFTER

```markdown
$\sigma^{\pm 1}$, not itself a group element for $q \neq \pm 1$, and its determinant is
$\det T_{\mathrm{mix}} = -1 - \tfrac{1}{4}(q - q^{-1})^2$.
```

3. 

BEFORE

```markdown
The decay matrix is a scalar multiple of the identity — beta decay
uniformly scales all channels by $\frac{1}{2}(q - q^{-1})$.*
```

AFTER

```markdown
The decay matrix is a scalar multiple of the identity: each of the two
steps adds $\frac{1}{2}(q - q^{-1})\,\mathbb{I}$ to the transfer matrix of the pair.*
```


**`meqou-standard-model/mass-theory/beta-decay-transfer-matrix-proof.md`**

1. 

BEFORE

```markdown
The coefficient $\tfrac12$ is why
```

AFTER

```markdown
The determinant of $T(c, d)$ is $cdh + d^2 - c^2$. At $c = 1$ it is $-1$ for $d = 0$ and for $d = -h$, and $-1 - \tfrac{h^2}{4}$ for $d = -\tfrac{h}{2}$. The coefficient $\tfrac12$ is why
```


**In Lean.** Three small theorems are added to `QOU/MassTheory/beta_decay_transfer_matrix.lean`, and the first becomes one more part of `beta_decay_transfer_matrix`. No other module uses that theorem. I compiled the three against the module on main: no `sorry`, and only `propext`, `Classical.choice`, `Quot.sound`. The changed bundle itself is not compiled yet.

```lean
theorem four_det_T_mix (q : ℝ) : 4 * (T_mix q).det = -4 - (q - q⁻¹) ^ 2 := by
  simp only [T_mix, betaTransfer, transferMatrixOf, Matrix.det_fin_two_of]; ring

theorem chain_mix_pp (q : ℝ) (L R : Matrix (Fin 2) (Fin 2) ℝ) :
    (2 : ℝ) • (L * T_pp q * R - L * T_mix q * R) = (q - q⁻¹) • (L * R) := by
  rw [← Matrix.sub_mul, ← Matrix.mul_sub, ← Matrix.smul_mul, ← Matrix.mul_smul,
    delta_beta_scalar, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul]

theorem chain_nn_mix (q : ℝ) (L R : Matrix (Fin 2) (Fin 2) ℝ) :
    (2 : ℝ) • (L * T_mix q * R - L * T_nn q * R) = (q - q⁻¹) • (L * R) := by
  rw [← Matrix.sub_mul, ← Matrix.mul_sub, universal_delta_beta, Matrix.mul_sub, Matrix.sub_mul,
    chain_mix_pp]
```

The docstring there, "Beta decay is mediated by the `T_{3,5}` torus knot, whose insertion at the converting quark produces" Δ_β, becomes "Beta decay is modelled by inserting the torus knot `T_{3,5}`. No relation between that insertion and" Δ_β "is proved". The `.ts` caveat "says that T(3,5) mediates beta decay" is changed in the same way.

After parts 1 and 2 are on the pages, both need a fresh independent reading. I make no claim about its outcome.

## 3. "Force-carrier pair" becomes "genus-four pair"

**Reasons.**

- T(3,5) is not a carrier (owner, 2027-01-02).
- "Carrier" already has a formal definition in `strand-force`: the object G_Y split off from Y* ⊗ Y. Neither knot is shown to be one.
- No page below needs a carrier. Each uses only the two crossing numbers, the two Chern–Simons invariants, or the characters of the two braids.

The name means torus **knots**. With links counted there are four torus links of genus 4.

**What stays.** The label `prop:force-carrier-bring-uniqueness`, the file names and the Lean name stay, so no reference breaks. The same holds for `rem:force-carrier-spectral-interpretation` and `rem:force-carrier-channels-generic-q`. A reader sees the titles, not the labels.

**The defining page.**


**`meqou-standard-model/knots-particles-confinement/force-carrier-bring-uniqueness.md`**

1. 

BEFORE

```markdown
and these form the force-carrier sector of any QOU built on $\Sigma_4$.
```

AFTER

```markdown
and they are called the genus-four pair. The name does not say that either knot carries a force.
```


**`meqou-standard-model/knots-particles-confinement/force-carrier-bring-uniqueness-proof.md`**

1. 

BEFORE

```markdown
The rule asks a force-carrier knot to use the whole genus of Bring's surface, so its Seifert genus must be $4$.
```

AFTER

```markdown
The rule asks for torus knots that use the whole genus of Bring's surface, so the Seifert genus must be $4$.
```

2. 

BEFORE

```markdown
This equality serves as the definition of a saturating force carrier
```

AFTER

```markdown
This equality serves as the definition of a saturating knot
```

3. 

BEFORE

```markdown
so the force-carrier sector is exactly
```

AFTER

```markdown
so the genus-four pair is exactly
```

4. 

BEFORE

```markdown
so the two force carriers are told apart
```

AFTER

```markdown
so the two knots are told apart
```


**Uses on 22 other pages.** The last column says what the pair is used for.

| Page | Before | After | Used for |
|---|---|---|---|
| `master-atlas-particles` | `` genus-$4$ force-carrier pair `` | `` genus-four pair `` | crossing numbers, Chern–Simons invariants |
| `em-coupling-chern-simons` | `` of the force-carrier torus knots $T_{2,9}$ `` | `` of the genus-four pair of torus knots $T_{2,9}$ `` | Chern–Simons invariants |
| `em-coupling-chern-simons` | `` on the force-carrier configuration `` | `` on the genus-four pair `` | Chern–Simons invariants |
| `em-coupling-projection-discussion` | `` of the force-carrier torus knots $T_{2,9}$ `` | `` of the genus-four pair of torus knots $T_{2,9}$ `` | Chern–Simons invariants |
| `em-coupling-projection-interpretation` | `` The force-carrier braids $T_{2,9}$ and $T_{3,5}$ embed `` | `` The braids of the genus-four pair, $T_{2,9}$ and $T_{3,5}$, embed `` | crossing numbers |
| `em-coupling-projection-table2-data` | `` (force-carrier blow-up centres) `` | `` (blow-up centres at the genus-four pair) `` | Chern–Simons invariants |
| `cs-gram-determinant-ratio` | `` spanned by the force carriers $T_{2,9}$ `` | `` spanned by the genus-four pair $T_{2,9}$ `` | Chern–Simons pairing |
| `photon-ir-zero-mode-bring-mechanism` | `` The surface carries the force-carrier pair `` | `` The surface carries the genus-four pair `` | crossing numbers |
| `archimedean-hartree-crystal-alpha-em-categorical-intro` | `` categorical traces of the force-carrier knots `` | `` categorical traces of the genus-four pair `` | crossing numbers, as decorations |
| `em-completeness-gauge-coupling-e-hartree-categorical-intro` | `` with the force-carrier knots `` | `` with the genus-four pair `` | characters |
| `intro-em-completeness-gauge-coupling` | `` The [force-carrier remark](#rem:force-carrier-spectral-interpretation) explains first why the carrier sector adds no free parameters `` | `` The [remark on the genus-four pair](#rem:force-carrier-spectral-interpretation) explains first what is fixed once this pair is chosen `` | crossing numbers |
| `intro-stable-nucleus-torus-knots` | `` The genus-four uniqueness of the force-carrier knots is proved `` | `` That the genus-four pair is the only one is proved `` | classification only |
| `outro-predicted-spectra` | `` the genus-$4$ torus-knot force carriers `` | `` the genus-four pair of torus knots `` | a list |
| `alpha-em-categorical-trace-ratio-interpretation` | `` traces of the two force carriers `` | `` traces of the genus-four pair `` | crossing numbers, as decorations |
| `alpha-em-categorical-trace-ratio-interpretation` | `` For each force carrier $T_{m,p}$ `` | `` For each knot $T_{m,p}$ of the pair `` | crossing numbers, as decorations |
| `alpha-em-categorical-trace-ratio-interpretation` | `` [the force-carrier channels at generic $q$] `` | `` [the channels of the genus-four pair at generic $q$] `` | characters |
| `e-hartree-categorical-derivation` | `` The squared force-carrier complexity normaliser `` | `` The squared complexity normaliser of the genus-four pair `` | crossing numbers |
| `e-hartree-categorical-derivation` | `` The force-carrier sum is `` | `` The sum of the characters of $(3,1)$ and $(2,1,1)$ is `` | characters |
| `e-hartree-categorical-derivation` | `` It amplifies the force-carrier channel by `` | `` It amplifies this sum by `` | characters |
| `e-hartree-categorical-derivation` | `` the operator-selection weight of a single force-carrier knot. It is not a per-crossing factor. Translating between per-knot weight `` | `` the operator-selection weight of the genus-four pair. It is not a per-crossing factor. Translating between the weight of the pair `` | crossing numbers; `[9]` and `[10]` are both in it, so it is not the weight of a single knot |
| `th229-coupled-drift-ratios` | `` \| Bare force-carrier $\alpha `` | `` \| Bare $\alpha `` | the bare formula |
| `electroweak-higgs-torus-link-triplet-table1-data` | `` \| Force-carrier sector \| `` | `` \| Torus knots or links used \| `` | EM column: crossing numbers. EW column: the links, which stay the carriers |
| `electroweak-triplet-far-commuting-minimal-proof` | `` the force-carrier saturation $\{T(2,9) `` | `` the genus-four pair $\{T(2,9) `` | genus only |
| `chern-simons-as-knot-invariant` | `` on a force-carrier knot configuration `` | `` on a configuration of torus knots `` | Chern–Simons invariants; item 3 was changed in #22956 |
| `force-carrier-intertwining-correspondence` | `` On four strands a torus-knot force carrier does not select one Wedderburn channel `` | `` On four strands neither knot of the genus-four pair selects one Wedderburn channel `` | characters |
| `force-carrier-intertwining-correspondence` | `` every block is met by both carriers `` | `` every block is met by both knots `` | characters |
| `force-carrier-intertwining-correspondence` | `` singled out by the carrier's characters `` | `` singled out by the characters of the knot `` | characters |
| `torus-knot-delta-q-writhe` | `` force-carrier evaluations `` | `` evaluations `` | crossing numbers, of T(3,4) too |
| `torus-knot-delta-q-writhe` | `` presents every force carrier with $m < p$ `` | `` presents every torus knot it evaluates with $m < p$ `` | crossing numbers |
| `torus-knot-delta-q-writhe` | `` across both presentations of each carrier `` | `` across both presentations of each knot `` | crossing numbers |
| `q-dimension-layer-remark` | `` to map force-carrier knots into `` | `` to map torus knots into `` | characters |
| `q-dimension-layer-remark` | `` for the Bring torus-knot force carriers `` | `` for the genus-four pair `` | crossing numbers |
| `intro-spectral-sequence-chirality-confinement` | `` to each force-carrying torus knot `` | `` to each torus knot that they use `` | crossing numbers |
| `intro-spectral-sequence-chirality-confinement` | `` on four strands a force carrier does not select a single `` | `` on four strands neither knot of the genus-four pair selects a single `` | characters |

**Titles, in the `.ts` files.**

| File | Before | After |
|---|---|---|
| `alpha-em-categorical-trace-ratio-interpretation.ts` | `` $h^2$ over force-carrier categorical traces `` | `` $h^2$ over the categorical traces of the genus-four pair `` |
| `em-coupling-projection-table1-data.ts` | `` and force-carrier Chern–Simons invariants `` | `` and Chern–Simons invariants of the genus-four pair `` |
| `e-hartree-categorical-derivation-table6-data.ts` | `` with force-carrier torus knots `` | `` with the genus-four pair of torus knots `` |
| `e-hartree-categorical-derivation-table8-data.ts` | `` of the force-carrier pair `` | `` of the genus-four pair `` |
| `electroweak-higgs-torus-link-triplet-table1-data.ts` | `` between electromagnetic and electroweak–Higgs force-carrier sectors `` | `` between the electromagnetic and the electroweak–Higgs formulas `` |
| `force-carrier-intertwining-correspondence.ts` | `` The force carriers $T_{2,9}$ and $T_{3,5}$ on four strands meet `` | `` The genus-four pair $T_{2,9}$, $T_{3,5}$ on four strands meets `` |

`fine-structure-data` is not in the table: #22956 already changed it to "the two torus knots of genus 4".

Comments and author notes in `.ts` files and the tags keep the old words; they are not printed.

**Left as they are,** because "carrier" there is about something else:

| Page | What is called a carrier |
|---|---|
| `strand-force` | the formal definition |
| `electroweak-higgs-torus-link-triplet-table2-data`, `-table3-data`, `hoefsmit-ew-cell-content-context`, `weak-spectral-completeness-ranks` | the links of W, Z and Higgs |
| `unmapped-torus-knots` and `torus-knot-prime-powers` after #22956, `knot-particle-dictionary-table1-data` and `-table4-data`, `knot-particle-generation-table-data`, `knot-formula-table-table2-data`, `jet-planck-steps-table1-data` and `-table2-data` | T(3,4), read as colour binding |
| `color-confinement-observation` | T(2,9), the strong force |
| `meson-color-tube-uniqueness`, `binding-alpha-shift-extension` and its context, `magic-A-binding-formula` and its context | other knots, per meson or per nucleus |
| `skein-finiteness-bound-interpretation` | the earlier two-strand model |
| `borromean-quark`, `beyond-by-relation`, `pion-mass-hyperbolic-threshold`, `q-hecke-seminormal-character-closure` | general remarks |

## 4. `intro-sm-26-parameters`, row 1

The row is about the kinetic term of hypercharge. The choice N76 gives the pair a part in the electromagnetic coupling, not in this term, and no page derives a carrier of this U(1) from it. `force-knot-identification` says that electromagnetism is no knot.


**`meqou-foundations/introduction/intro-sm-26-parameters.md`**

1. 

BEFORE

```markdown
Cartan $\mathrm{U}(1)$ carrier pair $\{T(2,9), T(3,5)\}$ on genus-$4$ :refterm[Bring's surface]{#brings-surface} ($b_1(\Sigma_4) = 8$; [gauge truncation](#meqou-annexes:rem:sm-gauge-truncation))
```

AFTER

```markdown
no knot is assigned to this $\mathrm{U}(1)$ as its carrier; the genus-four pair $\{T(2,9), T(3,5)\}$ on :refterm[Bring's surface]{#brings-surface} ($b_1(\Sigma_4) = 8$; [gauge truncation](#meqou-annexes:rem:sm-gauge-truncation)) is used for the electromagnetic coupling, by the choice :refterm[N76]{#named-choice-n76}, not for this kinetic term
```


## 5. `force-carrier-spectral-interpretation`

The page says "Three independent results force the denominator" `[9][10]` and calls it "a topological invariant". The choice N76 says that the two integers are chosen, and that the choice is proved free. What each of the three does prove about 9 and 10:

| Result named on the page | What it proves | About 9 and 10 |
|---|---|---|
| 1. The existence axiom puts the brane into a genus-4 curve | The definition of a quantum observable universe names no surface and no genus. Its existence theorem builds one from quantum SU(2), again without a surface. The page on the Euler number −6 (`ex:chi-minus-six-derivation`, step 5) says that genus 4 rests on **two choices**, neither derived | **Nothing** |
| 2. The classification of torus knots of genus 4 | T(2,9) and T(3,5) are the only ones. Their crossing numbers are 9 and 10 | It gives the two numbers **once genus 4 for the knots and crossing numbers are chosen**. That the knots must have the genus of the surface is a hypothesis too (proof page of `force-carrier-bring-uniqueness`). It says nothing about a coupling |
| 3. The q-dimensions are a fixed datum | `[n]` is, up to sign, the q-dimension of the n-dimensional simple object, for **every** n | **It does not single out 9 or 10**, nor their product |

**What remains true: once genus 4 for the knots and crossing numbers are chosen, the classification gives exactly the two numbers 9 and 10, and this is proved.**

The other two say nothing about 9 and 10. Together they do not force the denominator, because nothing in them mentions the coupling. That is N76.

The sentence "The lower crossing number dominates gauge boson exchange" has no reason on the page or in its references, and the rest does not use it. It goes.



**`meqou-empirics/predicted-spectra/force-carrier-spectral-interpretation.md`**

1. 

BEFORE

```markdown
Three independent results force the denominator $[9]_q \cdot [10]_q$:

1. The existence axiom for the :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} embeds the :refterm[brane]{#meqou-annexes:brane} into a genus-$4$ modular curve.
2. The genus-$4$ Diophantine classification exhausts torus knots of that genus by the pair $\{T_{2,9}, T_{3,5}\}$.
3. The categorical $q$-dimension assignment to torus simples is a fixed datum of $\mathrm{Rep}_q(\mathrm{SU}_q(2))$.
```

AFTER

```markdown
The denominator $[9]_q \cdot [10]_q$ rests on choices and on one classification:

1. The genus $4$ is chosen. It is the least genus of a surface of a map on which $S_5$ acts freely on the darts, and asking for such a map of least genus is [two choices](#meqou-geometry-and-mass:ex:chi-minus-six-derivation).
2. The [classification of torus knots of genus $4$](#meqou-geometry-and-mass:prop:torus-knot-generators) is proved: they are $T_{2,9}$ and $T_{3,5}$. Their crossing numbers are $9$ and $10$.
3. That the knots must have the genus of the surface is a [hypothesis](#meqou-standard-model:prop:force-carrier-bring-uniqueness), not a result.
4. That these two crossing numbers set the electromagnetic coupling, through the product of their $q$-integers, is a choice (:refterm[N76]{#meqou-foundations:named-choice-n76}). Other pairs of integers meet the other premises as well and give other couplings.
```

2. 

BEFORE

```markdown
The denominator of the fine structure constant is therefore a topological invariant of the Bring fibration.
```

AFTER

```markdown
Once these choices are made, the denominator has no adjustable number apart from $q$. The choices themselves are not derived.
```

3. 

BEFORE

```markdown
The lower crossing number dominates gauge boson exchange. The assignment pairs $T_{2,9}$ to the strong force and $T_{3,5}$ to the weak vertex. This labelling does not affect the product $[9]_q \cdot [10]_q$. It identifies which torus knot is read in which sector.
```

AFTER

```markdown
The knot $T_{2,9}$ is read as the strong binding and $T_{3,5}$ as the weak vertex; both are readings. They do not affect the product $[9]_q \cdot [10]_q$.
```


**In the `.ts` file.** The title "Force-carrier sector has no degrees of freedom" becomes "What is fixed once the genus-four pair is chosen". The tag "topological-invariant" goes, because it contradicts the new text. `uses` gains `meqou-geometry-and-mass:prop:torus-knot-generators`, `meqou-geometry-and-mass:ex:chi-minus-six-derivation` and `meqou-standard-model:prop:em-coupling-projection`. The last paragraph of the page, on thermal radiation, is not touched.

## 6. `intro-sm-26-parameters`, row 15

The row marks "Chiral V − A doublet action & universality" as derived. For universality it cites `tau-leptonic-universality`, which says: "lepton universality is an assumption of the factorised model rather than an output of it". That page is also only about the two channels of the tau, and says nothing about quarks.

**The source is another one: the axioms S0 to S2 of `def:standard-model`.** Matter is three copies of one generation, and quarks and leptons in it are built from the same strand V. So there is one weak coupling for e, μ, τ and the quarks. The status for this is "SM axioms", as in row 3. It is not "derived", because three equal copies are an axiom. That the vertex T(3,5) is the same for each lepton is a separate statement, and that one is an assumption.

The word "derived" stays for the doublet action, which has its own source in the row; I did not check that source here.


**`meqou-foundations/introduction/intro-sm-26-parameters.md`**

1. 

BEFORE

```markdown
Chiral $V - A$ doublet action & universality :refterm[derived]{#meqou-annexes:estimate-status-derived} |
```

AFTER

```markdown
Chiral $V - A$ doublet action :refterm[derived]{#meqou-annexes:estimate-status-derived}; universality :refterm[SM axioms]{#meqou-annexes:estimate-status-sm-axioms} (S0 to S2: three copies of one generation, one strand $V$) |
```

2. 

BEFORE

```markdown
generation-universal $T(3,5)$ weak vertex ([tau leptonic universality](#meqou-empirics:prop:tau-leptonic-universality))
```

AFTER

```markdown
the same $T(3,5)$ weak vertex for each lepton, an assumption ([tau leptonic universality](#meqou-empirics:prop:tau-leptonic-universality))
```

3. 

BEFORE

```markdown
Exact $e\text{--}\mu\text{--}\tau$ charged-current universality ($g_{2,\ell} = g_{2,q}$)
```

AFTER

```markdown
No test: one coupling $g_2$ for $e$, $\mu$, $\tau$ and the quarks is put in by the axioms
```


## 7. `bound-state-frobenius-self-dual-channel`

The page writes the channels as `λ^(T(3,5)) = (3,1)` and `λ^(T(2,9)) = (2,1,1)`, as if each knot had one. **The exact table in `force-carrier-intertwining-correspondence` settles it:** at generic q every block is met by both knots, and that page says that the partition `(p, 1^(n−p))` is not singled out. What stays true is that the two partitions are transposes of each other. This text replaces the renaming for this page.


**`meqou-standard-model/mass-habiro-plancherel/bound-state-frobenius-self-dual-channel.md`**

1. 

BEFORE

```markdown
*The molecular $\mathrm{H}_2$ force-carrier Wedderburn channels $\lambda^{(T_{3,5})} = (3, 1)$ and $\lambda^{(T_{2,9})} = (2, 1, 1)$ are transpose partitions of each other:*
```

AFTER

```markdown
*The partitions $(3, 1)$ and $(2, 1, 1)$ of $4$, read here as the channels of molecular $\mathrm{H}_2$, do not belong to $T_{3,5}$ and $T_{2,9}$ one by one, because [both knots meet every block](#rem:force-carrier-channels-generic-q). They are transposes of each other:*
```


Three tables of `e-hartree-categorical-derivation` make such an assignment too: table 8 and table 9 the same one, table 6 another. The new words in table 6 are read from the exact character table. No number changes.


**`meqou-empirics/predicted-spectra/e-hartree-categorical-derivation-table6-data.md`**

1. 

BEFORE

```markdown
| $\lambda$ | Carries force-carrier content? |
```

AFTER

```markdown
| $\lambda$ | Characters of the genus-four pair |
```

2. 

BEFORE

```markdown
three-strand symmetry, possible $T_{3,5}$-like content
```

AFTER

```markdown
$\chi(T_{2,9}) = q^9 - q^{-9}$ and $\chi(T_{3,5}) = -1$
```

3. 

BEFORE

```markdown
no obvious force-carrier alignment
```

AFTER

```markdown
both knots meet these blocks as well
```


**`meqou-empirics/predicted-spectra/e-hartree-categorical-derivation-table8-data.md`**

1. 

BEFORE

```markdown
| Force carrier | Strands intertwined | Partition $\lambda$ |
```

AFTER

```markdown
| Knot | Strands intertwined | Partition $\lambda$, a label: both knots meet every block |
```


**`meqou-empirics/predicted-spectra/e-hartree-categorical-derivation-table9-data.md`**

1. 

BEFORE

```markdown
| $T_{3,5}$ intertwining |
```

AFTER

```markdown
| labelled by $T_{3,5}$; both knots meet this block |
```

2. 

BEFORE

```markdown
| $T_{2,9}$ intertwining |
```

AFTER

```markdown
| labelled by $T_{2,9}$; both knots meet this block |
```


## 8. `intro-particles-as-knots`

The page says that the lifting obstructions "force g ≥ 1". Step 4 of `chi-minus-six-chain` says that they exclude only g = 1. **The chain is right.** On the unit tangent bundle the obstruction to an n-th root is `2 − 2g` modulo n. For the torus it is 0 at every n. For the sphere it is 2, which is not zero for every n ≥ 3. So the sphere is not excluded, and the torus is, which is the opposite of what the page suggests. The page also gives the Descartes condition without saying that it is a choice. Its definition contains the words "genus four".


**`meqou-foundations/introduction/intro-particles-as-knots.md`**

1. 

BEFORE

```markdown
The lifting obstructions of the
foundational chapters force $g \geq 1$; the *:refterm[Descartes condition]{#meqou-geometry-and-mass:archimedean-condition}*
$\chi = -6$ fixes $g = 4$.
```

AFTER

```markdown
The axioms leave $g$ free: asking for a
nonzero lifting obstruction excludes only $g = 1$
([steps 4 and 5 of the chain](#meqou-geometry-and-mass:ex:chi-minus-six-derivation)).
The *:refterm[Descartes condition]{#meqou-geometry-and-mass:archimedean-condition}*
$\chi = -6$, which is a choice, fixes $g = 4$.
```


The similar sentence in `intro-key-results` ("proved modulo Archimedean condition") has a draft of its own in `docs/audits/2027-01-02-genus-from-the-braid-clock.md`, section 7, in #22783. The two drafts agree: the genus is free under the axioms, and choices fix it.

## 9. Later, a question for Lean

The theorem `muon_linkSum` in `QOU/Observations/RingMassLinkingThreeStrand.lean` still calls `(σ₁σ₂⁻¹)²` the muon. `def:lepton` has another word, and a second theorem of the same name, in `QOU/StandardModel/LeptonNumberBraidLevel.lean`, has the right one. No text is proposed here.

Lean names and comments still call the pair carriers in several files, for example `f36_carrier_pair_from_genus_four`, `CarrierSurfaceZeroMode` and `AlphaEmBlochCatalanConditionalDischarge`. They are left as they are.

## 10. Literature

Nothing here is a new result. The phase-space factor `f` is the textbook factor of a decay into three bodies, two of them massless, and the page already takes it as an input. No citation is added, because no source was opened for this note. The genus formula for torus knots is the one already cited on the classification page.


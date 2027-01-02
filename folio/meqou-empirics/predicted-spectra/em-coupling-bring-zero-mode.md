*This definition records a choice of the model, not a derived statement. It is the leading-order clause of [Form B](#def:em-coupling-form-b-additive).*

**Definition (leading order of Form B).** *Let $g = 4$ be the genus of :refterm[Bring's surface]{#meqou-foundations:brings-surface}, the smallest genus in which Seifert surfaces of $T_{2,9}$ and $T_{3,5}$ embed ([list](#meqou-geometry-and-mass:prop:torus-knot-generators)). At leading order the model's inverse coupling is the tree term plus the zero-mode density of Bring's surface:*

$$
  \frac{1}{\alpha_{EM}}
  \;=\;
  \underbrace{q\cdot[9]_q\cdot[10]_q}_{\text{tree level}}
  \;+\;
  \underbrace{\frac{2g}{4\pi(g-1)}}_{\text{Bring zero-mode}}
  \;+\;
  \mathcal{O}(\alpha)
  \;=\;
  q\cdot[9]_q\cdot[10]_q + \frac{2}{3\pi} + \mathcal{O}(\alpha).
$$

*The $\mathcal{O}(\alpha)$ terms are those of [Form B](#def:em-coupling-form-b-additive).*

**What is chosen.** Two choices make up this clause. (i) *The zero-mode reading*: the term added to $1/\alpha_{EM}$ is the density of harmonic $1$-forms, $b_1/\mathrm{Area}$ ([the reading](#rem:photon-ir-zero-mode-bring)). The surface offers six canonical zero-mode counts, including none at all, and they give six different couplings, so the tree formula does not fix the added term; every added constant gives exactly one coupling (Lean `zero_mode_reading_free`, `coupling_existsUnique` in `QOU.Electromagnetism.ZeroModeReadingFree`). (ii) *The tree coefficient* $[10]_q$ of $T_{3,5}$: it holds exactly for the character weights $(1, 0, -1)$ (`t35_weighted_trace_eq_binomial_iff`). The tree term also rests on :refterm[N76]{#meqou-foundations:named-choice-n76} and on the numerator of the [electromagnetic coupling projection](#meqou-standard-model:prop:em-coupling-projection).

**What is proved.** The constant is exact: $b_1 = 2g = 8$ and $\mathrm{Area} = -2\pi\chi = 4\pi(g-1) = 12\pi$, so $b_1/\mathrm{Area} = 2/(3\pi)$ ([the area-ratio proposition](#meqou-geometry-and-mass:prop:hyperbolic-surface-harmonic-area-ratio)). The area also follows from the $240$ triangles of the $(2,4,5)$ tiling, each of angle defect $\pi/20$ \cite{riera-rodriguez-1992}, \cite[Theorems 7.13.1 and 10.4.3]{beardon1983}, \cite[Theorem 3.5.5]{ratcliffe}. The same number is $\mathrm{Vol}(S^2)/(3\cdot\mathrm{Vol}(S^3)) = 4\pi/(3\cdot 2\pi^2)$.

**Comparison with measurement**

Evaluation at $q_0 = {{ qou.computations.alpha-em-form-ladder.data.ladder.proton.q0 | precision: 16 }}\ldots$ (proton pin) using 60 dps precision yields:

| Quantity | Value |
|----------|------:|
| $q\cdot[9]_q\cdot[10]_q$ | ${{ qou.computations.alpha-em-form-ladder.data.ladder.proton.tree | precision: 12 }}\ldots$ |
| $2/(3\pi) = 2g/(4\pi(g-1))$ | ${{ qou.computations.alpha-em-form-ladder.data.ladder.proton.zero_mode | precision: 9 }}\ldots$ |
| Sum | ${{ qou.computations.alpha-em-form-ladder.data.ladder.proton.additive | precision: 12 }}\ldots$ |
| CODATA-2022 \cite{codata2022} $1/\alpha$ | ${{ folio-assistant-sci.library.codata-2022.inverse-fine-structure-constant }}(21)$ |
| **Residual** (relative) | $-4.26 \times 10^{-6}$ |

The second additive term $\alpha/(4\pi) \approx {{ qou.computations.alpha-em-no-pi-correction-probe.data.correction_alpha_over_4pi | precision: 3 | scientific }}$ brings the relative residual to $-2.2 \times 10^{-8}$, still far above the CODATA standard deviation $\sigma_\alpha \approx 1.5 \times 10^{-10}$.


| Form | Type | Residual at $q_0$ | Structural status |
|------|------|-------------------|-------------------|
| Bare $q[9]_q[10]_q$ | multiplicative tree | $-1.55\times 10^{-3}$ | Rests on assumptions, among them :refterm[N76]{#meqou-foundations:named-choice-n76} |
| [Conjectured Chern-Simons correction form](#rem:em-coupling-chern-simons) | multiplicative + Gram-det $\kappa$ | $-4\times 10^{-7}$ | $\kappa$ unproved |
| **This definition (additive Bring zero-mode)** | $q[9]_q[10]_q + 2g/(4\pi(g-1))$ | $-4.2\times 10^{-6}$ | One Bring genus-4 quantity in each term; rests on choices (i) and (ii) above and on :refterm[N76]{#meqou-foundations:named-choice-n76} |

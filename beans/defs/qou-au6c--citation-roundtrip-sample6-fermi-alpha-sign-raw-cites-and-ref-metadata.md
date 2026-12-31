---
# qou-au6c
$schema: bean/1.0.0
title: 'Citation round-trip Sample 6 ([540:660]): fix hadron-half-life-fermi muon/alpha sign drift, Goldberger-Treiman/Witten-Veneziano raw citations, zhang1998 note, and 3 reference records'
status: completed
type: bug
priority: normal
tags:
  - citations
  - stabilization
created_at: 2026-12-30T04:04:00Z
updated_at: 2026-12-31T23:20:35Z
parent: qou-5vkl
---

Cold round-trip citation verification Sample 6 (`[540:660]` of `4,706` external `\cite` occurrences across QOU and Speculations in deterministic `sha256` order after PR `#21640`, audited under `qou-au9r` Item 1 on `origin/main` @ `0eccf6c1084185b80c731c792e131da7762df03b`; zero `folio/` prose edits while PR `#21664` is open) verified **`116 / 120` (`96.7%`)** occurrences as supported and uncovered **4** citation-scope / prose-currency / attribution defects (`2` new + `2` companion occurrences of `qou-au2c` Item 3 and `qou-au3c` Item 3) plus **3** `folio/references/*.json` metadata cleanups:

## 1. `[634]` `codata2022` (`folio/quantum-observable-universe/predicted-spectra/hadron-half-life-fermi.md:34`) — Self-Contradictory Retired Muon-Anchor Prose & Inverted Relative-Error Sign on $\alpha$ vs $\alpha^{-1}$ (`narrow / prose-and-sign-defect`)

- **Current text (`hadron-half-life-fermi.md:34`):**
  > *"The half-life formula depends on $q$ (the aether deformation parameter, fixed by the muon-electron mass ratio), $\mu_0$ (the energy unit; by [no free scale](#prop:no-free-scale) it is $m_e c^2$ times a pure number depending on $q$, not a further choice once $\mathrm{Cal}_e$ is fixed), the nuclear quantum numbers $(p, n)$, and the input matrix element $|\mathcal{M}_q|^2$. Every standard-physics constant decomposes into $q$-dependent factors times $\mu_0$: the electron mass is $m_e = q(q-1)\,\mu_0$, the weak scale is $v = N_v m_e/3$, and the fine structure constant is $\alpha = q^{-1}/([9]_q \cdot [10]_q)$ ([EM coupling projection](#prop:em-coupling-projection)), which is the **bare** form and sits $-0.155\%$ from CODATA `\cite{codata2022}`. ... with the candidate $\kappa$ at the proton-pinned $q_0$ it leaves $-468\;\mathrm{ppb}$."*
- **Defects:**
  1. **Self-contradictory retired muon calibration:** Sentence 1 states `$q$ (the aether deformation parameter, fixed by the muon-electron mass ratio)` (violating `CAL-1/2/3`, where $q_0$ is fixed by the proton–electron mass ratio $m_p / m_e$, and contradicting Sentence 3 of the same paragraph: `at the proton-pinned $q_0$`).
  2. **Inverted relative-error sign between $\alpha$ and $\alpha^{-1}$:** At $q_0 = 1.10997858275\dots$, the bare inverse coupling $\alpha_{\mathrm{bare}}^{-1} = q_0 [9]_{q_0}[10]_{q_0} = 136.82320885$ sits **$-0.1553\%$** below CODATA 2022 $\alpha^{-1} = 137.035999177$, whereas $\alpha_{\mathrm{bare}}$ itself sits **$+0.1555\%$ above** CODATA $\alpha$. Attaching `sits -0.155% from CODATA` directly to $\alpha = q^{-1}/([9]_q \cdot [10]_q)$ reverses the sign unless written for $\alpha^{-1} = q[9]_q[10]_q$.

## 2. `[602]` `ericson-weise1988` (`folio/quantum-observable-universe/eightfold-way/chiral-relations-leave-pion-decay-constant-free.md:16`) — Secondary Textbook Citation for Goldberger–Treiman & Un-Keyed Raw Inline Journal Strings (`narrow`)

- **Current text (`chiral-relations-leave-pion-decay-constant-free.md:16`):**
  > *"The relations are external physics and enter as hypotheses: the Goldberger–Treiman relation `\cite{ericson-weise1988}`, the Gell-Mann–Oakes–Renner relation `\cite{gellmannoakesrenner1968}`, the Witten–Veneziano relation (Witten, Nucl. Phys. B 156 (1979) 269; Veneziano, Nucl. Phys. B 159 (1979) 213), the leading terms of the chiral expansion for the widths and the scattering length `\cite{gasser-leutwyler-1985}`, the two Weinberg sum rules `\cite{weinberg1967-sum-rules}` ... and the KSRF relation `\cite{kawarabayashi-suzuki1966, riazuddin-fayyazuddin1966}`."*
- **Defects:**
  1. Cites the 1988 monograph `\cite{ericson-weise1988}` (*Pions and Nuclei*) for *"the Goldberger–Treiman relation"* without the primary paper (M. L. Goldberger and S. B. Treiman, *"Decay of the Pi Meson"*, Phys. Rev. **110** (1958), 1178–1184, DOI `10.1103/PhysRev.110.1178`), unlike GMOR, Weinberg sum rules, and KSRF in the same sentence.
  2. Bypasses `folio/references/` on *"the Witten–Veneziano relation"* via hardcoded raw journal strings `(Witten, Nucl. Phys. B 156 (1979) 269; Veneziano, Nucl. Phys. B 159 (1979) 213)` instead of registered bibliography keys (`E. Witten, Nucl. Phys. B 156 (1979) 269-283`, DOI `10.1016/0550-3213(79)90031-2`; `G. Veneziano, Nucl. Phys. B 159 (1979) 213-224`, DOI `10.1016/0550-3213(79)90332-8`).
- **Companion raw-parenthetical site surfaced at `[639]`:** `folio/quantum-observable-universe/observations/fcc-discrete-poisson-coulomb.md:3` writes `(Watson 1939; Inoue 1974; Mano 1974; Joyce 1998)` as raw parenthetical text even though `folio/references/watson1939-triple.json` and `folio/references/joyce1998.json` are already registered in `folio/references/`.

## 3. Companion Occurrences Cross-Referenced (`[641]` -> `qou-au2c` Item 3 + `zhang1998.json` `note`; `[548]` -> `qou-au3c` Item 3)

- **`[641]` `zhang1998` (`folio/quantum-observable-universe/quantum-observable-universes/qou-axioms-notes.md:7` + `folio/references/zhang1998.json` `note`):** Companion to `[143]` (`intro-named-choices.md:163`, tracked in **`qou-au2c` Item 3**). In addition to `qou-axioms-notes.md:7`, `folio/references/zhang1998.json`'s own `note` field states *"Classifies the Artin–Schelter regular algebras of global dimension 2: `k<x_1..x_n>/(sum E_ij x_i x_j)` with E invertible, `n >= 2`; Noetherian (equivalently of finite GK dimension) exactly when `n = 2`"*: Artin–Schelter regularity requires polynomial growth ($\mathrm{GKdim} < \infty$) by definition (Artin–Schelter 1987, p. 172, condition (iii)), so only $n = 2$ is Artin–Schelter regular while $n \ge 3$ are Zhang's *non-Noetherian regular rings of dimension 2*. Fix `folio/references/zhang1998.json` `note` together with `qou-au2c` Item 3.
- **`[548]` `freedman2003` (`folio/speculative-open-problems/p-vs-np-framing/pnp-cost-model-identification.md:4`):** Second key of `\cite{freedman2003, aharonov2009}` on the additive Jones BQP-completeness sentence already tracked in **`qou-au3c` Item 3**.
- **Bonus resolution note for `qou-au5c` Item 3 (from `[647]`):** `miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison.md:6` already cites `\cite{ericson-weise1988, dumbrajs1983}` on $a_t = +5.419 \pm 0.007\;\mathrm{fm}$, confirming `dumbrajs1983` and `ericson-weise1988` exist in `folio/references/` and can be cited directly on line 7 ($a_s = -23.740 \pm 0.020\;\mathrm{fm}$) and `accuracy-dashboard.md:37`.

## 4. `folio/references/*.json` Metadata Cleanups Surfaced in `[540:660]` (Queued in Ready PR [`litlfred/qou#21711`](https://github.com/litlfred/qou/pull/21711) @ `bd4543ac254b`)

1. `folio/references/nogga2003.json` (`[639]`): populated APS/Crossref `"container-title": "Physical Review C"`, `"volume": "67"`, `"issue": "3"`, `"page": "034004"`, and published plural title `"Three-nucleon bound states using realistic potential models"` (`DOI: 10.1103/PhysRevC.67.034004`) in `#21711`.
2. `folio/references/crampe-poulain-dandecy2020.json` (`[659]`): **Correction of earlier Wave-10 provisional note:** live Crossref lookup verified that `arXiv:2001.11372` (*"Fused braids and centralisers of tensor representations of $U_q(gl_N)$"*) was published in ***Algebras and Representation Theory* 26(3) (2023), 901–955 (`DOI: 10.1007/s10468-022-10116-7`)** — *not* *Lett. Math. Phys.* 111 (2021) 11 (`10.1007/s11005-020-01342-9`, which is Crampé & Poulain d'Andecy's distinct paper *"Baxter operators and fused Hecke algebras"*, `arXiv:2005.13433`) — and `git ls-tree -d HEAD library/arxiv-2001.11372v1` confirmed `library/arxiv-2001.11372v1` *is* tracked in git `HEAD` (`9e7a6a2cde30`, merely excluded by worktree sparse-checkout). Queued in `#21711` with `"library"` preserved intact.
3. `folio/references/sniady2006asymptotics.json` (`[579]`): **Correction of earlier Wave-10 provisional note (and of the unverified note previously inside `sniady2006asymptotics.json`):** live Crossref lookup verified that `arXiv:math/0411647v2` (*"Asymptotics of characters of symmetric groups, genus expansion and free probability"*) was published in ***Discrete Mathematics* 306(7) (2006), 624–665 (`DOI: 10.1016/j.disc.2006.02.004`)** — whereas *Probab. Theory Relat. Fields* 136(2) (2006), 263–297 (`DOI: 10.1007/s00440-005-0483-y`, `arXiv:math/0411428`) is Śniady's distinct Gaussian-fluctuations paper, and `DOI: 10.1007/s00440-005-0479-7` resolves on `doi.org` to Berestycki & Durrett (2006). Queued in `#21711` together with `zhang1998.json`'s `note` fix.

## Done when
- `hadron-half-life-fermi.md:34` aligns $q_0$ with the `CAL-1/2/3` proton calibration and states $-0.155\%$ for $\alpha^{-1} = q[9]_q[10]_q$ (or $+0.156\%$ for $\alpha$);
- `chiral-relations-leave-pion-decay-constant-free.md:16` and `fcc-discrete-poisson-coulomb.md:3` replace raw parenthetical citations with registered `\cite{...}` keys (including primary Goldberger–Treiman 1958 and Witten / Veneziano 1979 keys);
- Ready PR [`#21711`](https://github.com/litlfred/qou/pull/21711) (`zhang1998.json`, `nogga2003.json`, `crampe-poulain-dandecy2020.json`, `sniady2006asymptotics.json`) merges onto `main`.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Re-check, not claimed 2026-12-31T15:46:50Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Every item re-read on `origin/main` @ `8238b4b1a4` (paths under `folio/`; the paper now lives in the five `meqou-*` folders). External DOIs and page numbers were not re-verified.
- Item 1 (Fermi muon/alpha sign): fixed (`791d13e82c`).
- Item 2: PARTLY; `meqou-standard-model/eightfold-way/chiral-relations-leave-pion-decay-constant-free.md:16` still cites `ericson-weise1988` for Goldberger–Treiman and has raw '(Witten, Nucl. Phys. B 156 (1979) 269; Veneziano, …)' with no reference records; the FCC Poisson companion is fixed.
- Item 3 (`zhang1998` note): fixed. Item 4 (three reference records): fixed.

## Update 2026-12-31T22:41:12Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Claimed. Item 2 is in draft PR #22279 (@ `6d73cb15acc7`): `goldberger-treiman1958` beside `ericson-weise1988`; `witten1979-u1`, `veneziano1979` in place of the raw journal strings; all three records Crossref-verified. With that PR every item of this bean is addressed; close on merge.

## Closed 2026-12-31T23:20:35Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
PR #22279 merged as `3248469d41`: item 2 is on main (Goldberger–Treiman 1958, Witten 1979, Veneziano 1979 as verified records). Items 1, 3 and 4 were fixed earlier. Nothing left open.

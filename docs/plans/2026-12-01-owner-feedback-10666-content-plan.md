# Plan: owner content feedback #10666 (abstract, intro, tiers, titles)

Pre-registered before any edit. Lead relay, 2026-12-01. Owner, verbatim, from owner-rulings row 505.

Constraints:
* No value changes and no duplicated text.
* Conditionals link to their blocks.
* Every statement change is shown here first and goes ahead only on the lead's card.

Branch: `claude/paper-owner-feedback-10666-2026-12-01`.

## 1. Lagrangian in the abstract

Owner: "i want langrania formula in abstract".

* The abstract's pipeline sentence currently begins "from the categorical action $\mathfrak S_q = \mathrm{tr}(\Phi)$".
* That opening is replaced (not duplicated) by one sentence:

> The dynamics is carried by one endomorphism of $A$, the categorical Lagrangian
> $\mathcal L_q(\nabla,\psi) = \mathcal D_\nabla^2 + \psi^{\ast}\otimes\mathcal D_\nabla\psi \in \mathrm{End}_{\mathbf C}(A)$,
> built from the categorical Dirac operator $\mathcal D_\nabla = q^{-1}\nabla + (1-q^{-1})\,\iota_\xi\nabla \colon A \to A$
> and a state $\psi\colon \mathbf 1 \to A$; the action is its trace $\mathfrak S_q = \mathrm{tr}(\mathcal L_q)$.

* Every formula and domain is copied from def:categorical-lagrangian, def:categorical-dirac-operator and
  def:categorical-action.
* The pipeline sentence then starts "Every observable passes through a five-step trace pipeline: from
  $\mathfrak S_q$, to …".
* The abstract string must stay valid as LaTeX and as KaTeX. Only `\mathcal`, `\iota`, `\otimes` and `\ast` are
  added.

## 2. Where operators live

Owner: "dirac opeators and others are not said where they live".

Each operator gets its domain and codomain at first use in the abstract and the intro. Only domains stated in the
operator's defining block are used:

| operator | where it lives | first use |
|---|---|---|
| $A$ | a Frobenius–Hopf object of $\mathbf C$ | abstract |
| $\int_A$ | $A \to \mathbf 1$ | chapter-overview (already stated) |
| $\mathcal D_\nabla$ | $A \to A$, from def:categorical-dirac-operator | abstract (item 1); chapter-overview, where ": A → A" is added |
| $\psi$ | $\mathbf 1 \to A$ | abstract (item 1) |
| $\mathcal L_q$ | $\mathrm{End}_{\mathbf C}(A)$ | abstract (item 1) |
| $\mathrm{tr}$ | $\mathrm{End}_{\mathbf C}(A) \to \mathrm{End}_{\mathbf C}(\mathbf 1)$, from def:categorical-action | abstract |
| intro.md l.134, "Dirac operator is a connection twisted …" | "an endomorphism $A \to A$" | intro |
| $d_q$ (intro-substrate-parameter) | the domain stated in def:aether-parameter, checked before editing; if the corpus states none, it is flagged, not invented | intro |
| $\tau$ | the fibre functor's codomain, from def:quantum-observable-universe, checked before editing | abstract |

## 3. Where the photon lives

Owner: "intro need to say where photon lives".

* In intro-particles-as-knots, the displayed γ becomes "… $\in H_3(q)$", followed by "the Iwahori–Hecke algebra of
  three-strand braids".
* This is confirmed in the corpus: def:photon has $\gamma(\varphi) \in H_3(R,q)$, with $R$ a commutative ring.
* The photon is the four-term form $1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\sigma_0\sigma_1^{-1}$
  (AGENTS.md ruling). Unchanged.

## 4. Tables 4 and 5 moved after table 6, under "For physicists"

Owner: "table 4 5 is heavy to lead.. put in "for phsyciscs". put AFTER table 6".

* Assumption, to be confirmed on the card: the only intro tables are
  * tbl:intro-gg-hadron-highlights (table 4),
  * tbl:intro-eightfold-status (table 5),
  * tbl:intro-sm-26-parameters (table 6),
  
  in that order in sec:introduction-physics.
* Edit: reorder the Physics section so `intro-sm-26-parameters` precedes the other two. Then put
  `intro-gg-hadron-highlights` and `intro-eightfold-status` in a new section, "For physicists"
  (`sec:introduction-for-physicists`), right after Physics. No content changes.
* Forward links are fixed to satisfy the voice ratchet. intro-particles-as-knots links "[Table]" to the γγ table,
  which would then come later in the chapter. That link is reworded to a back-reference-free sentence; only the
  link text changes.

## 5. The jargon paragraph

Owner: "way tooo jargony for intro … just say pending and link to rmk/section with explanation".

* Target: chapter-overview, the paragraph beginning "Active computations fix the aether modulus $q_0$ …" (with
  +211.2 ppb and the 11.6 ppb shift).
* Replacement:

> The aether deformation parameter $q_0 \approx 1.10998$ is fixed by the proton-to-electron mass ratio. The muon relation
> above is pending; its status is explained in [the epistemic status of the calibrations](#rem:epistemic-status-of-calibrations).

* No value changes. The numbers stay where they already are: the SM-26 table and the remark.

## 6. One tier vocabulary, matching SKOS

Owner: "are these same as in intro -- are they in SKOS. align plesae".

* The SKOS concept scheme is `folio-assistant-sci/glossary/estimate-status.glossary.json`, derivation status:
  calibration (CAL), derived (DER), conditional (CON), selected (SEL), unclassified (UNC), plus open.
* The intro SM-26 table uses *Calibration pin*, *Proved*, *Conditional*, *Conjectural*, *Selected*, *Open*,
  *On hold*, and *Leading 0 structural*.
* Proposed mapping, for value statuses only. Theorem statuses (proved / conjecture) are a separate axis and stay
  where they describe statements:

| in text now | SKOS prefLabel |
|---|---|
| Calibration pin(s) | calibration |
| Conditional | conditional |
| Selected / Conditional (kaon ratio "scan-selected") | selected |
| Open; On hold / Open | open |
| Proved (as a value status, e.g. $\sin^2\theta_W(0) = 3/8$) | derived |
| Conjectural (as a value status, $M_Z$ running; $m_H$) | conditional |
| Leading 0 structural (neutrino) | derived (leading order) |

* "Conjectural" → conditional and "Proved" → derived change status words, so they come to the lead as a card.
* The other tier lists are inventoried before editing: the Authors' Note dashboard, observations/epistemic
  status, and ACCURACY. They are aligned to the same prefLabels in this PR or flagged.

## 7. Titles that state the mathematics

Owner: "titles like "Why this universe" are bad"; "another bad title Why Vol(4_1) appears in m_μ/m_e".

| label | now | proposed |
|---|---|---|
| sec:archimedean-preamble | Why this universe | Bring's surface from three symmetry constraints |
| rem:vol41-from-connector | Why Vol(4₁) appears in m_μ/m_e | The electron–muon connector is a figure-eight monodromy |

Both are taken from the blocks' own content. Labels are unchanged.

## Gates

* `gen-block-jsonld --check`, `run-validate` and the voice ratchet, on the touched blocks.
* The PDF abstract is checked through `abstractToLatex` (KaTeX and LaTeX both).

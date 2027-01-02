---
name: qou-model-rulings
description: "Standing owner rulings on what the QOU model's objects are: the photon form (fourth term σ₀σ₁⁻¹), aether and brane terminology, and the symmetric-crystal (KLR / Kashiwara) authoring shortcuts. Read before touching photons, terminology or the Hecke reduction engine."
roles: [collaborator]
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# QOU model rulings: photon, aether, symmetric crystals

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## 🟥 THE PHOTON IS `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹` (owner ruling 2026-11-20) — STRICT

**The fourth term is the chiral vertex `σ₀σ₁⁻¹`. The form with `σ₀σ₁` (`L₊`) as the
fourth term is OLD AND WRONG.** Verbatim, owner 2026-11-20: *"1 + φ₀σ₀ + φ₁σ₁ +
φ₀₁σ₀σ₁ is old and wrong. 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁^-1 is correct"*, and earlier the
same day: *"That was already decided. Why did it get changed back to the wrong form?"*

    γ(φ₀, φ₁, φ₀₁) = 1 + φ₀·σ₀ + φ₁·σ₁ + φ₀₁·σ₀σ₁⁻¹      ∈ H₃(R, q)

- **The photon is the class of this element under B₃ conjugation** (owner ruling
  2026-12-15, issue #14688): the formula above is its standard representative, and
  photon tuples are taken up to simultaneous conjugation, so products such as γγ are
  defined. The five neutral vertex words are one B₃ class, but writing another of them
  inside γ changes the photon (same traces, different determinant); keep `σ₀σ₁⁻¹`.
  Lean `QOU/StandardModel/PhotonClass.lean`.
- **The photon is defined without the Hecke algebra, and the formula above is its form on
  a chart** (owner, 2026-12-28): `def:photon` is a natural operator on three copies of a
  particle, `M₀₀·1 + M₁₀·σ₀ + M₀₁·σ₁⁻¹ + M₁₁·σ₀σ₁⁻¹` with weights generating the unit ideal,
  up to a unit and braid conjugation. `def:photon-chart` is γ(φ), the form to calculate with;
  the fourth term is unchanged. The written forms of all particles are in the section
  "Operators on a chart". Lean `QOU/StandardModel/PhotonNatural.lean`, `OperatorChart.lean`.
- **This is a ruling, not a working assumption.** It was first recorded on
  2026-11-18 as "a working assumption, not a ruling to edit def:photon"; that
  classification was the recording agent's, and it is why the wrong form kept
  coming back (bean `qou-99qc`, entry 2026-11-20T14:50:40Z).
- **`def:photon` (`brings-surface/photon.md`) and `QOU/Photon.lean` state the
  correct form as of PR #8583 (merged 2026-11-20).** Copies of the old `σ₀σ₁` form
  survive in older branches, beans, audits and probes: do not copy from them, and do
  not quote, compute, formalise or propose anything on the `σ₀σ₁` form. Do not call
  the correct form "switched", "γ′" or "the qou-99qc variant" — it is simply *the
  photon*.
- **Every agent repeats this to its subagents.** A subagent does not see this file
  if it was edited mid-session (see §Subagents); put the photon form in the
  subagent's prompt whenever photons are in scope.
- Worked consequence: the Borromean core factors as
  `V³ = (σ₀σ₁⁻¹)³ = γ(0,0,qh)·γ(0,0,−q⁻¹h)`, `h = q − q⁻¹`
  (`borromeanV3A_eq_switched_photon_product` and its `B` twin, sorry-free).

### 4e. Aether, not substrate; brane is a base (owner ruling 2026-11-27)

*Aether* is the preferred term. See `rem:glossary-aether` and
`rem:glossary-brane` (Ch 8).

| Old usage | New term | Meaning |
|---|---|---|
| substrate (the medium, Frobenius–Hopf algebra `A`) | **aether** | the categorical medium, no state of motion |
| substrate parameter `q ∈ End(𝟙)` | **aether parameter** | the fibre coordinate `q` |
| substrate-derived / -pure / -only | **aether-derived / -pure / -only** | built from `q` and `(C, A, τ)` alone, no empirical input |
| substrate layer, substrate→archimedean wall (§7c) | **algebraic layer**, **algebraic→archimedean wall** | statements over a generic ring `R` |
| adelic / motivic / Hahn substrate | **adelic / motivic / Hahn base ring** | a coefficient ring |
| brane, brane tower, brane point, brane fluid | unchanged | always a *base* object; never a synonym for aether |

New prose uses the new terms. Existing labels (`def:aether-parameter`, …)
and Lean identifiers (`SubstrateParameter`, …) are renamed in phased PRs;
Lean renames keep a `@[deprecated]` alias for the old name.

### 7b. Symmetric-crystal techniques (KLR / Kashiwara) — authoring guidance

When **expanding the QOU formalization** or **updating the GS / Hecke
reduction engine**, prefer these symmetric-analogue constructions over
custom combinatorial machinery. Each one is a structural shortcut that
buys a categorical guarantee for free.

1. **Type B folding for chirality / CPT.** To enforce matter–antimatter
   pairing structurally in the reduction engine, do not write custom
   $\mathbb{Z}/2\mathbb{Z}$ rules. Fold the $\mathfrak{sl}_n$ Cartan
   datum into a Type B datum; the resulting Kashiwara graph is a
   *symmetric crystal*, and its GS normal forms are bar-involution
   ($q \mapsto q^{-1}$) invariant by construction. The fold itself does
   not tell matter from antimatter: it fixes the word that the electron
   and the positron share and moves the proton word
   (`prop:fold-does-not-separate-antimatter`).

2. **Decategorifying to KL bases for the classical limit.** The
   transition from quantum braiding to macroscopic statistics
   (Pauli / Bose–Einstein) is the functor mapping the KLR canonical
   basis to the Kazhdan–Lusztig basis of $S_n$. Define the classical
   limit of fluid dynamics via this functor — do not abandon the
   categorical substrate to recover ordinary statistics.

3. **Demazure sub-crystals for resonances.** Unstable intermediaries
   (W/Z bosons, hadronic resonances, virtual particles) are Demazure
   sub-crystals — incomplete topological states. Their non-symmetric
   Macdonald-polynomial evaluation under the Observation Frame
   ($\tau$ / Markov trace) reproduces the broken symmetry of a
   short-lived state without ad-hoc decay machinery.

These directives are **authoring shortcuts**, not new content. Apply
them when implementing a feature whose first instinct would be a
hand-rolled combinatorial rule; the symmetric-crystal route gives the
correct algebraic answer with less code and an audit trail to the
KLR / Kashiwara literature (Brundan–Kleshchev, Kashiwara, Lecouvey).

**Audit precedent (2026-05-30):** the §7b shortcuts are **authoring
guidance, not proof-restructure triggers**. An external AI dialog
re-pitching KLR/crystal as (a) GS compute-speedup, (b) positivity-
by-construction, (c) Option E Δ_λ closure was assessed in
[`docs/audits/2026-05-30-klr-dialog-assessment.md`](../../docs/audits/2026-05-30-klr-dialog-assessment.md);
verdict was **0/6 candidate proofs would meaningfully shorten** with
a KLR layer (existing GS arguments are already one-line Diamond-Lemma
citations; positivity claims that appear are archimedean bounds on
real `q > 0`, not `dim Hom ≥ 0` claims). Mass-formula mis-framings
(re-introducing the purged `λ_scale`) and Bloch-Wigner / dilog-
transcendence arguments on the trefoil (non-hyperbolic → D(z) = 0)
are recurrent re-pitch failure modes — **read the audit doc first**
before re-deriving the analysis on a new KLR re-pitch.

## 🟥 QUANTUM DIMENSIONS; VERTEX OPERATORS AND 6j SYMBOLS DO NOT COMMUTE (owner, 2026-12-07) — STRICT

Owner, verbatim (17:16Z, thread "Critically audit and narrow the conjectures"):
*"Things need to have quantum dimensions. Quanta tetrahedra all of the vertex
operators need to be evaluated closely to make sure that they're not assumed to
be commutative"*; earlier (08:23Z): *"go back to vertex operators and tetrahedra
folding. cehck didnt miss a non-comm factor somewhere"*.

- **Counts and weights are quantum.** A multiplicity, degree, share or trace
  weight is a quantum dimension (`[n]_q`, `[j+1]_q`, a Markov or pivotal trace),
  not a classical count, unless a proof shows the classical number is what the
  construction gives. An ordinary trace on an isotypic block where a quantum
  trace belongs is a defect.
- **Never assume commutativity.** Vertex operators, q-6j symbols, tetrahedral
  folding and braid words are composed in the order the construction gives.
  Reordering a product (`nucleon₁·nucleon₂·bridge` against
  `nucleon₁·bridge·nucleon₂`) or dropping a pivot such as `K F K⁻¹ = q⁻² F` needs
  a Lean proof that the factors commute.
- **Review and audit.** A reviewer of a block, a Lean file or a producer that
  uses either checks both points; the 2026-12-07 audits
  (the scorecard conjecture audit, PR #13027, and
  `QOU/Nuclear/PivotVertexCommutation.lean`) are the worked examples.

# Proposal: rework of the exposition (formal groups early, pilot-wave section)

Status: proposal only. No chapter text is changed by this document. Basis:
`docs/audits/2026-12-03-formal-group-pilot-wave-discussion-review.md`. Every
mathematical statement below is either proved in Lean (named) or marked.

## Goal

A reader meets q, ℏ_q, the photon and the stochastic picture in three separate places,
and nothing tells them these are one structure. The rework puts **one** organising object
early, the multiplicative formal group Ĝ_m in which q lives. It then states the
pilot-wave reading once, with its scope, instead of letting it be inferred.

## Move 1: Ĝ_m in the introduction (about one page)

Where: `introduction/intro-substrate-parameter.md`, directly after ℏ_q = 1 − q⁻¹ is
defined.

Content:
1. q is a point of the multiplicative group. Near the classical point q = 1, the
   coordinate t = ℏ_q = 1 − q⁻¹ turns multiplication of parameters into the formal group
   law F(s, t) = s + t − st (Lean: `hbar_mul`). The logarithm of this law is log q.
2. The quantities the paper already uses are functions on this formal group: ℏ_q, the
   q-integers [n]_q, and the operator d_q = q⁻¹d + ℏ_q π_V∘d. The classical limit is the
   identity element t = 0.
3. One forward pointer to `models-of-qous/witt-vector-lift` and `skew-poisson-integration`.
   Witt vectors and Ĝ_m are linked by Cartier duality (standard, cited from memory, needs a
   library reference). This is where the paper's non-Archimedean models already use formal
   groups. A pointer suffices.

What it buys: "deformation parameter", "classical limit" and "ℏ_q" become one sentence.
The later Witt and p-adic chapters then read as the same object at a different prime.

What it does not do: it does not make H_n(q)^× a formal group whose tangent space is W.
That claim in the discussion is wrong. The tangent space of H_n(q)^× at 1 is all of H_n.
W is tangent to the photon slice 1 + W, which is not a subgroup (`commutator_not_mem_F1`).

## Move 2: the photon's Lie closure, beside `def:photon` (one remark)

Where: `brings-surface/photon.md`, as a remark after the definition.

Content: W is not closed under bracket. Its Lie closure is
W ⊕ span{[σ₀, σ₁], σ₀σ₁σ₀}, of dimension 5, and does not contain 1 (exact, probe; Lean
for the pieces `commutator_not_mem_F1` and `electron_eq`). A bracket can return to W:
[σ₀ + σ₁, V − hσ₁] = σ₁ − σ₀ (`bracket_lands_in_W`). So "photons generate the electron
word" is one bracket, and no BCH selection rule is available.

Open for Lean: the full statement "dim 𝔤_W = 5 and 1 ∉ 𝔤_W" in `HeckeH3Model`. This is a
finite linear-algebra check, about 40 lines.

## Move 3: a scoped "QOU and pilot-wave theories" section (one to two pages)

Where: `stochastic-mechanics/`, as the chapter's second block. It sits after the intro,
which already introduces Nelson and Madelung.

Content, in this order:
1. **The analogy.** The Aether (A, q) plays the guiding role, and observables are
   trace functionals of algebra elements. Nelson's osmotic/current split and
   `nelson_consistency` are the corpus results this rests on.
2. **The discrete chain rule.** On a mesh, the logarithmic edge mean makes
   ρ̄·d log ρ = dρ exact (`logMean_mul_log_sub`). This is a statement about the
   discretisation, and it is labelled as such.
3. **Scope, stated as such.** QOU gives no commutative configuration space and no
   probability measure, so it is not a hidden-variable theory in Bell's sense. The text
   claims no Bell violation, no collapse mechanism and nothing about Navier–Stokes
   regularity. Whether tr_D is a state (positive) at q₀ is an open question; the text links
   it and does not assert it.

## Move 4: what to leave out

From the discussion, these do not enter the paper. Reasons are in the review §1.
- The 10.09 "bullseye" (definitional).
- The "RGB 3! = 6" reading of the sextic.
- Resummation and Galois-average binding claims (would need pre-registered probes).
- Magic numbers from harmonic modes, collapse, the Millennium problems, and BBO/SPDC as
  derivations.

## Cost and order

| Move | Size | Risk | Depends on |
|---|---|---|---|
| 1 Ĝ_m in intro | ~1 page + 1 Lean lemma (done) | low: standard mathematics | nothing |
| 2 photon Lie closure remark | ~10 lines + ~40 Lean lines | low | nothing |
| 3 pilot-wave section | 1–2 pages | medium: wording must stay inside scope | review §3 |
| 4 exclusions | none | none | — |

Suggested order: 2, 1, 3. Move 2 is the smallest and fully backed. Move 1 needs a
library reference for Cartier duality. Move 3 benefits from the owner's reading of
scope item 3.

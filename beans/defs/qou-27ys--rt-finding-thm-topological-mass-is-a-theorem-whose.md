---
# qou-27ys
$schema: bean/1.0.0
title: 'RT finding: thm:topological-mass is a `theorem` whose Lean is a self-assuming projection and whose own proof says equality is open'
status: completed
type: bug
priority: high
created_at: 2026-11-20T08:40:00Z
updated_at: 2026-12-15T12:06:41Z
parent: qou-ncxf
---

Found by the qou-ncxf pass-1 blind round-trip audit (docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md, block B08).

- Statement: `folio/quantum-observable-universe/mass-endomorphism/topological-mass.md`, kind `theorem` (`topological-mass.ts`).
- Lean: `folio/quantum-observable-universe/lean/QOU/Torsion/mass_decomposition_categorical.lean`. The proof term is `ctx.impl_mass_decomposition_categorical ctx.decomposition_active`. The conclusion is a field of `MassDecompositionCategoricalContext` applied to another field of the same class. RT-1 leg A and RT-2 leg B both flagged it independently as projection-of-assumption.
- Narrative proof: `folio/quantum-observable-universe/mass-endomorphism/topological-mass-proof.md`, lines 30–46. It proves only the upper bound m ≤ ‖Hol‖ + Σ Φ_q(z_i), and states that equality in the transient bound "is open". Two further gaps: orthogonality gives additivity of SQUARED norms, not of norms; and Φ_q(z_i) is used as a norm without an absolute value.

So the block's kind (`theorem`), its Lean (a projection) and its proof (a one-sided bound, equality open) disagree. Options: demote the block to `conjecture` (equality) plus a proposition (the ≤ bound); or keep it and state a conditional banner per §3b-cond (which fails rule 5, non-degenerate). This is mass-chapter scope (W1), so it is an owner/W1 decision. Asked on PR #8526. Do NOT close while the equality is open.

## 2026-11-20 owner ruling and implementation (W11)
The owner answered "Y" to the [W11 ask] on #8526, choosing option 1: split. Branch `claude/topological-mass-split-2026-11-20`:
- `thm:topological-mass` is now `conj:topological-mass` (kind conjecture). The projection `lean.ref` is dropped.
- New `prop:topological-mass-upper-bound` with sibling `topological-mass-upper-bound.lean`, declaring `QOU.Torsion.mass_upper_bound_localised`. It is generic seminormed group, sorry-free, lean-direct exit 0, and uses only the axioms propext, Classical.choice and Quot.sound.
- Both proof blocks are retargeted to the new prop. Each claimed norm-additivity from orthogonality; they now conclude `≤`, with the squared-norm caveat.
- All `thm:topological-mass` references are relinked in 21 content files. `prop:mobius-energy` only needed the mass definition, so it now points at `def:mass-identity`.
- Stays in-progress until merged. The equality itself is an open conjecture; follow-up items are in qou-tm3c.

## 2026-11-20 — tm (child of coordinator #8526): conjecture REDUCED to ray alignment (PR #8581)

**Not a closure.** The conjecture stays open; do not complete this bean on the strength of this note.

- New sorry-free Lean `QOU/Torsion/TopologicalMassEquality.lean` (lean -DautoImplicit=false -s 65536 exit 0; axioms propext/Classical.choice/Quot.sound only). `mass_decomposition_eq_iff`: given the proved split t = d + Σ τ_i, the conjecture ‖t‖ = ‖d‖ + Σ‖τ_i‖ holds iff d and all τ_i lie pairwise on a common ray (strictly convex real normed space; for ℝ: share a sign; for ℂ: share a phase). Necessary and sufficient.
- Corollaries: equality when all pieces ≥ 0 (`mass_decomposition_eq_of_nonneg`); STRICT inequality as soon as two pieces are anti-aligned (`mass_decomposition_lt_of_anti_aligned`, `..._desc_anti_aligned`); `Multiplicative ℝ` form of `TransientLocalisationNormEquality` (`transient_norm_equality_mult_iff`).
- `norm_add_lt_of_inner_eq_zero`: two non-zero orthogonal vectors give STRICT triangle inequality. So the `.md` sentence "when the splitting remains orthogonal … the mass decomposes additively" is false if read about the norms of the algebra pieces (scope (b), invariant = Pythagoras + positivity); read about the scalar traces, orthogonality says nothing about their phases. Same applies to `lem:topological-mass-eigenspace-decomp` (kind `lemma`, `.md` states norm equality, Lean proves only the vector split) and to the "Pythagoras" framing in `QOU/TopologicalMass/cat_eigenspace_decomposition.lean` docstring.
- Corpus data (probe `computations/probes/topological_mass_ray_alignment_probe.py`, mp.dps 60, proton pin q0 = 1.10997858275138…): the only producer with separate pieces, `mass_endomorphism.py::mass_from_tower`, gives all signed pieces POSITIVE for electron/proton/neutron (Π V̂_full = 0.673…, 1.0229…, 0.7594…; Φ_q values > 0), so the equality holds there. Scope (a), and weak: that producer DEFINES mass as the sum of norms (assumes the conjecture), and the sign of the transient trace value is not fixed by the corpus (`lem:topological-mass-dilogarithm` gives only its norm = Φ_q(z_i)).
- Open gap, precise: show the categorical trace pieces tr_desc(ϱ), tr_trans(ϱ,p_i) share a phase (e.g. trace positive on each summand and the pieces positive elements). No corpus artifact currently computes them as signed scalars from τ̂ and a categorical trace.

## 2026-11-20 tm follow-up (owner approved D1/D2/D3)
Branch claude/topological-mass-ray-followup-2026-11-20: ray-alignment sentence and authorNotes on conj:topological-mass; lem:topological-mass-eigenspace-decomp restated as ≤ (equality tracked in qou-tmeq). Still open; not closed.

## 2026-11-20 W11 note: converged with PR #8581
W11 independently reached the same reduction, then dropped its duplicate equality lemmas in favour of `mass_decomposition_eq_iff` (#8581), which is stronger: pairwise and necessary-and-sufficient. One new piece is kept, on branch `claude/topological-mass-alignment-2026-11-20`: `QOU.Torsion.transient_trace_eq_zero_of_global_compat` (sorry-free, axiom propext only). If tr_{n+1} = tr_n ∘ 𝔡 holds on the WHOLE algebra, every transient trace is 0. The sibling `topological-mass.lean::descended_trace_is_base_level` assumes exactly that global form. The narrative proof of `lem:topological-mass-cat-descended`, and `CatDescendedInputs.trace_compat`, use the honest image-only form. So, under the global form, the equality holds trivially and there are no Φ_q contributions. The producer `mass_from_tower` reports positive transient pieces, which is consistent only with the image-only form.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-15 — reconciled against main 129211883 (milestone drain round 2)
The defect this bean records (a block of kind theorem whose Lean was a self-assuming projection and whose proof gave only ≤) is fixed on main: commit bf22f9746 split thm:topological-mass into conj:topological-mass (no projection ref) and prop:topological-mass-upper-bound (QOU.Torsion.mass_upper_bound_localised, sorry-free), and 0162bf0e9 records the equality as the common-ray condition. The open equality itself stays tracked by qou-tmeq and qou-tm3c, as the bean's own notes require; closing this bean does not close the conjecture.

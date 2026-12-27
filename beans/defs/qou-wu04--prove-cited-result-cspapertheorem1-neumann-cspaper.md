---
# qou-wu04
$schema: bean/1.0.0
title: Prove cited result cspaper#theorem:1 (neumann-cspaper) in Lean
status: completed
type: task
tags:
    - cited-result
    - statement-to-correct
    - stabilization
created_at: 2026-12-23T17:29:33Z
updated_at: 2026-12-27T12:24:06Z
parent: qou-5vkl
---

Cited result `cspaper#theorem:1` (neumann-cspaper) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/MathlibExt/NeumannChernSimonsRogers.lean`
Declarations: `MathlibExt.NeumannChernSimonsRogers.NeumannTheorem1`

Statement as extracted (may be garbled by PDF extraction): Given any solution c ∈C2n to (∗), there exists a constant α = α(c) such that if M ′ is the result of hyperbolic Dehn surgery on M, then V(M ′) = α −π h X j=1 λj −i n X ν=1   R(zν) −iπ  c′ν log(1 −zν) 

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: cspaper#theorem:1` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

## 2026-12-23

Not claimed. Finding from session https://claude.ai/code/session_01Qmmkt5rQBsdk5N7WYx8fWh: the statement cannot be proved for all inputs as it stands. `IdealTriangulatedCusped` and `DehnSurgery` take `vol`, `cs` and `lam` as free fields, tied to no geometry, so `∀ M X, NeumannTheorem1 M X` is false. Checked in Lean (standard axioms only): with no tetrahedra, no cusps and volume 1, the theorem forces 1 = 0. File: `/mnt/project-files/cited-results-biane-neumann/NeumannStatementCounterexample.lean`. That example is degenerate; it shows that the fields need definitions, and says nothing against Neumann's theorem.

Before a proof can start, the volume, the Chern-Simons invariant (Meyerhoff's extension to cusped manifolds) and the complex length of the added geodesic need definitions, or the theorem needs hypotheses that tie the fields to them.

### Statement to correct (2026-12-23, rule in round5/README.md)

Free quantities in the Lean: `vol` and `cs` of the manifold, `vol`, `cs`, `lam` and `filled` of each surgery, and the set of surgeries. The source defines all of them from the geometry. Fix the statement first; a second reader then checks it against the source. Nobody has taken this on yet.

## 2026-12-23 claim
Claimed by thread "Clear stalled milestone items, part 2": correct the statement first (define volume, Chern-Simons and the surgery values), second reader against the source, then the proof.

## 2026-12-24 PR 18590 (issue 18578)
Statement corrected: QOU.HyperbolicVolume.Neumann.NeumannTheorem1, with the volume = quotientVolume, the complex length from the cusp holonomies, and Chern-Simons as a relation on special singular frame fields (Meyerhoff, Yoshida). PROVED: Riemann's bilinear relation for triangulated surfaces and Neumann Lemma 3.2 over a commutative ring, Lemmas 2.1, 2.2, 3.1, Prop 2.3, and the real part (3.6) (Surgery.volume). MISSING, exactly ChernSimonsPart: Yoshida's analyticity theorem and Dupont's theorem on the Bloch group (rationality of alpha). A second reader other than the author is still wanted. Old statement in fsh-guts/retired-lean/transcendental.

2026-12-24: PR 18590 (issue 18578), head fedc75c292, is with the merge steward: 14 ratchets with no new crossing, KG check pass. The algebra is in QOU/Core/NeumannGluingEquations over a commutative ring. OPEN: `ChernSimonsPart` (Yoshida's analyticity theorem, Dupont's rationality theorem, Meyerhoff's special singular frame fields) and an independent second reading of the statement.

2026-12-24: PR 18590 MERGED (merge commit 200b083762). This bean stays open for `ChernSimonsPart` and an independent second reading of the statement.

## Second reading (2026-12-26, thread "Clear stalled milestone items, part 1")

Read against `library/cspaper` (sections 0 to 2) from origin/main: `Neumann/{Statement,FrameField,RealPart}.lean` and `QOU/Core/NeumannGluingEquations.lean`. Reading only: nothing was compiled by the reader. **Signed: the statement `NeumannTheorem1` agrees with Theorem 1 of the source.** The theorem itself is not proved; `ChernSimonsPart` stays open.

Compared: equation (*) with C1, C2 of Proposition 2.3 and the log-parameters; the formula for V modulo i pi^2 Z; alpha depends on c only, is imaginary for real c and in i pi^2 Q for rational c; the filling (p u + q v = 2 pi i, ps - qr = 1, lambda = r u + s v, or complete with lambda = 0); the deformation; the sign and size of the Chern-Simons term near the link.

Remarks, none of which changes the verdict:
1. `alphaZero` has the opposite sign from the printed alpha_0. The source seems to drop complex conjugates on the log terms in (3.4) to (3.6) when c is not real. The theorem only asserts that alpha exists, and for real c both values are 0.
2. `IsChernSimons` is a relation: the theorem speaks about every value given by a special frame field. That such a field exists, and that the value is unique modulo pi^2, is Meyerhoff's theorem and is not claimed.

Session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-26: claim released by thread 'Clear stalled milestone items, part 2'. The whole of ChernSimonsPart is handed to thread 'Clear stalled milestone items, part 1', which asked for it. No unmerged work exists on it.

## 2026-12-26 claim

Claimed by thread "Clear stalled milestone items, part 1": `ChernSimonsPart`, released today by "Clear stalled milestone items, part 2". Order: the integral of a special singular frame field does not depend on the fundamental domain; it does not depend on the frame field modulo pi^2 (Meyerhoff); then the deformation (Yoshida) and the rationality (Dupont). Session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-26: branch claude/chern-simons-part-2026-12-26, issue #20118. Proved: exists_integral_density (degree theorem, integer times 2 pi^2), exists_integral_sub_eq and FrameField.exists_sub_eq_of_link_empty (two frame fields without singular curves give the same complex volume modulo 2 pi^2 i), exists_compact_cusps. Corrected: IsComplexVolume had the torsion term under the integral sign (missing parenthesis). Next: singular curves. Idea, not yet proved: choose the regular value outside the limit set of u = s'^-1 s along both links, so that the counting step applies as it is, then take the limit of the boundary terms at the links. After that analyticity (Yoshida) and rationality (Dupont).

2026-12-26: branch claude/chern-simons-part-2026-12-26. IsChernSimons.exists_sub_eq proved: the Chern-Simons invariant is defined modulo pi^2 for special singular frame fields with arbitrary links (divergence theorem with poles, residues, general position of the curves, charts from FrameField.singular). Still open in ChernSimonsPart: existence of values along the deformation with analytic dependence (Yoshida) and rationality (Dupont).

2026-12-27: well-definedness of CS mod pi^2 done on branch claude/chern-simons-part-2026-12-26 (d188ab6a87, all checks pass, card open). Route for the rest: on each ideal tetrahedron compare the frame field with the linear frame at an ideal vertex (density 0); Stokes moves the integral to faces, where the 2-form between linear frames at two ideal points is mixedField_turnFrame with primitive curl_turnPotential (branch claude/chern-simons-tiling-2026-12-27); then edges give dilogarithms. Open: the sum over faces, edges, cusps and added geodesics; the comparison with Neumann's simplicialSum; rationality.

2026-12-27: #20358 merged (CS well defined mod pi^2). Branch claude/chern-simons-tiling-2026-12-27, no PR yet, all in Neumann/Tiling: mixedField_turnFrame, curl_turnPotential, potential_arc, mixedField_three, frameAt_mul, mixedField_unitary. Next: (1) descent for an IdealTiling: on each tetrahedron compare s with frameAt of an ideal vertex, use mixedField_three on the faces; (2) integrality of the real face terms; (3) edge sums, cusps, added geodesics; (4) comparison with simplicialSum; (5) rationality.

2026-12-27, session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE: the plan above is replaced for the Chern-Simons part. No degree of cycles and no deformation of incomplete structures is used. Branch claude/chern-simons-tiling-2026-12-27 (head 624aba6fa2, no PR yet), issue #20118. Proved there: the local formula for one labelled simplex, also with an ideal vertex (integral_density_simplex, integral_density_cusp); the changes of a face term (faceTerm_shift, _scale, _left, _proj, _gauge); generic equivariant labels (exists_equivariant_labels); the global step, that the sum over the flags of a triangulation of an invariant cocycle that is locally a coboundary is a sum over pairs of glued faces at the ideal points (sum_flags_straight, over MathlibExt/FlagCycle, FlagValue, FlagScale). Open: (A) the face terms of the frame as invariant functions of points; (B) the torsion term at the singular curves; (C) the bounds at the ideal points and the scale terms there; (D) comparison with Neumann's formula, the constant and its rationality.

2026-12-27: Neumann's Theorem 1 is proved in Lean with no cited hypothesis (neumannTheorem1, chernSimons_formula) on claude/chern-simons-tiling-2026-12-27, head 2a12e49597; axioms propext, Classical.choice, Quot.sound; all 16 ratchets, KG check and preflight pass. litlfred has a card before the pull request (issue #20118). Not proved: that every cusped manifold has a special singular frame field; the theorem holds for every value that one gives.

2026-12-27: PR #20544 merged. `neumannTheorem1` and `chernSimons_formula` prove Neumann's Theorem 1 with no cited hypothesis; axioms propext, Classical.choice, Quot.sound.

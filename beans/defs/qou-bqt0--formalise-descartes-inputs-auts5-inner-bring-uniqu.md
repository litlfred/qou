---
# qou-bqt0
$schema: bean/1.0.0
title: 'Formalise Descartes inputs: Aut(S5) inner, Bring uniqueness among genus-4 S5-curves'
status: completed
type: task
priority: low
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:10:52Z
updated_at: 2026-12-26T16:06:47Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (Formalise now). QOU/BringsSurface/DescartesRigidity.lean proves the equivariant rigidity and terminality argument of thm:descartes. Hypotheses still cited: (a) every automorphism of S5 is inner (Hoelder; provable in Lean via transpositions mapping to transpositions by centraliser order); (b) a genus-4 curve with faithful S5-action is Bring's curve with Aut = S5 (edge1978, weber2005); (c) Riemann-Hurwitz and cyclic point stabilisers. Block: brings-surface/descartes.

2026-12-15 (thread "Build Riemann-surface and Bring Lean layer", session_01Qmmkt6KbKDCAexMvPyNHc9): item (a) PROVED. MathlibExt/PermFiveAutInner.lean `PermFiveAut.mulAut_eq_conj` / `conj_surjective`: every automorphism of S5 is inner. Sorry-free, standard axioms. PR #14642 (issue #14641), head b3613007c. Items (b) Bring uniqueness and (c) Riemann-Hurwitz with cyclic stabilisers remain; keep open.


2026-12-22 (thread "Prove cited descent and Bring results in Lean", session_01Qmmkt5SFscHwDpFEuB2awc): claimed (round-5 lane R5-N2, second half).

2026-12-22 (same thread): Branch claude/project-thread-o8iu95 (c5ee325e2a), `QOU/BringsSurface/BringCanonicalUniqueness.lean`, sorry-free, standard axioms. Item (b), algebraic core proved: `canonical_model_unique` (S5-semi-invariant quadric and cubic on the standard representation cut out exactly Bring's equations, over any domain where 30 is a unit), `branch_triple_unique` and `monodromy_kernel_unique` ((2,4,5) data in S5 unique up to one conjugation). Item (c), cyclic stabilisers: already on main, `QOU.RiemannSurface.IdentityTheorem.isCyclic_stabilizer`. Item (c), Riemann-Hurwitz: qou-vfmg. STILL CITED, keep open: non-hyperellipticity, the canonical model in genus 4 (quadric and cubic), and the S5-representation on holomorphic differentials. These need compact Riemann surfaces with Riemann-Roch (Mathlib has none).

2026-12-24: both parts of thm:descartes proved in Lean with nothing cited, on branch claude/descartes-classification-2026-12-24 (head b0ae4e4657, issue #18719): QOU.BringsSurface.DescartesTheorem.descartes, RiemannRoch.Hyperelliptic.existsUnique_equivariant, RiemannRoch.bijective_of_genus_eq. Axioms standard. Paper text rewritten on the same branch. Checks: strangler ratchets 0 new with three proposed function-field exception entries, KG PASS, paper preflight pass. Waits for the owner's card (paper text, and the three exception entries). Item 2 still assumes that the Bring QOU exists and that maps lift.

2026-12-26: complete. Classification of genus-4 curves with a faithful S5-action proved in Lean and stated in the text (PR 18775, merged 2026-12-24).

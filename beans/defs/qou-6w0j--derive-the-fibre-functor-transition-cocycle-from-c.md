---
# qou-6w0j
$schema: bean/1.0.0
title: Derive the fibre-functor transition cocycle from composition and prove the G-gerbe statement (fibre-functor-atlas)
status: completed
type: task
tags:
    - result-completeness
created_at: 2026-12-08T00:26:57Z
updated_at: 2026-12-23T00:30:00Z
parent: qou-u3jb
---

Conjecture conj:fibre-functor-atlas-conjecture (split from prop:fibre-functor-atlas). Would be proved by Lean that defines the transition elements g_ij in G = Aut⊗(τ) from monoidal natural isomorphisms of fibre functors through a reference chart and derives the cocycle g_ik = g_jk·g_ij from associativity of composition (instead of assuming it as a field of FibreFunctorAtlasContext), identifies Aut⊗(τ') with G by conjugation, and shows the fibre functors form a G-gerbe when any two are isomorphic; Deligne's theorem stays cited.

2026-12-22 (thread "Prove cited descent and Bring results in Lean"): claimed.

2026-12-22: Lean done, not pushed to a branch yet (patch: /mnt/project-files/fibre-functor-gerbe-2026-12-22/gerbe.patch, file `MathlibExt/ConnectedGroupoidGerbe.lean`, no sorry). `fibreFunctors_gerbe_iff`: the fibre functors are an Aut(tau)-gerbe over a point iff any two are isomorphic. `exists_conjAut_eq`: Aut(tau') = G by conjugation up to an inner automorphism. `transition_cocycle_iff`: g_ik = g_jk g_ij holds exactly when the changes of chart compose, a_jk a_ij = a_ik.
Wording defect: the conjecture says the cocycle condition "is the associativity of composition". It is not: associativity only gives the equivalence above, and `exists_transition_not_cocycle` gives transitions violating it whenever G is nontrivial. Corrected statement: transitions of a compatible family of changes of chart form a cocycle (and, indexed by all pairs, a coboundary: `cocycle_eq_coboundary`). With that wording the block can become a proposition; the last sentence (points of G are the maximal torus for q^2 != 1) needs its own source. Needs the owner's yes. Not independently reviewed yet.

2026-12-22 (later): replacement wording drafted and independently reviewed, fixes applied: /mnt/project-files/fibre-functor-gerbe-2026-12-22/draft-wording.md. Precise defect: the old cocycle sentence is false for arbitrary changes of chart and true when they are compatible. The torus sentence becomes a link to prop:quantum-gauge-group-maximal-torus. fibre-functor-rigidity.md ("uniquely up to natural isomorphism") conflicts with "not automatic" and needs correcting too. The Lean is on local branch gerbe-local and in the patch; it was pushed to claude/project-thread-o8iu95 by mistake (f614f856a5) and reverted (7f28c43629), since the open PR card does not cover it. Waits for the owner's card.

2026-12-22: owner card "Restate it as proved". Draft PR #17524 (issue #17523): prop:fibre-functor-gerbe, reviewed. Close when it merges. Found on the way, not changed: fibre-functor-rigidity.md says observability "kills all infinitesimal automorphisms of tau"; two reviewers say this conflicts with G = R^x for O_q(SU(2)). Needs the owner.

2026-12-23: closed. PR #17524 merged (1298dbe6e7): prop:fibre-functor-gerbe is on main.

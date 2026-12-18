---
# qou-o6n0
$schema: bean/1.0.0
title: 'Formalise the n-strand colour-singlet line and singlets = U_q-invariants'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:50:00Z
updated_at: 2026-12-15T16:00:00Z
related: [qou-h0v1]
---

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/braids-and-knots/colour-singlet-flavour-generator-scope (rem). Lean QOU.Braiding.JimboGl3Singlet.colour_singlet_flavour_generator covers V⊗V, V^{⊗3} and the joint −q⁻¹-eigenspace only. The extension to (K^3)^{⊗n} for all n and the identification of the singlets with the U_q-invariants are argued, not formalised.

## Done when

Lean proves the n-strand statement and the invariant-subspace identification; the remark becomes a proved result or cites them.

## Fill-lean 2026-12-11 (qou PR #13694, branch claude/fill-lean-F1-2026-12-11)

Colour singlets of V^{x3} are exactly the U_q(gl3)-invariants over a comm ring (BraidKnotOctonion/JimboGl3Invariants.lean: invariants_eq_line); new prop:colour-singlet-invariants. Open: n >= 4 (relabelling to the jimboHeckeHom R-matrix and commutation with n-fold coproducts).

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## Fill-lean 2026-12-18 (qou PR #15528, branch claude/fill-lean-W3-2026-12-11)

n strands done: prop:jimbo-braiding-commutes-with-coproducts, Lean jimbo_braiding_commutes_with_coproducts (Module.End action jimboEnd, no new matrix use). Reviews R9 and R11 pass. Completed when #15528 merges.

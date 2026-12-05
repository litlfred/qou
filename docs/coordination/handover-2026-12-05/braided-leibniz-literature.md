---
thread: Find braided Leibniz calculus literature
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMMD7yFkAikNrKUbdow6uEdN
state: review_ready
updated: 2026-12-05T09:10Z
---
# Find braided Leibniz calculus literature

## Goal and state
This thread surveyed the literature tying braid relations to Leibniz calculus and to the Hopf–Frobenius aether. All of it is in PR 11646, merged 05:39Z Dec 5.
- Leibniz rule and associativity are each equivalent to a braid relation.
- A mixed braid relation holds exactly when the counit is multiplicative.
- κ₂ and κ₃ are braid defects.
- Weak counit no-go: a positive weighted trace is a weak counit only when every weight is 1.
- Sweedler H₄ satisfies S² = Ad(G).
- Radford/Collins–Duncan formula S(a) = Σ Λ₁λ(aΛ₂), for every Hopf algebra with an integral.
- Remark rem:braid-relations-as-structure-laws.
Follow-up: aether axiom 5 (S∘S = id) is dropped after a full impact analysis, in PR 11696, which is approved and waiting to merge.

## Open PRs and branches
- litlfred/qou#11696 Drop aether antipode axiom S∘S = id. Open, approved by Carl, with the merge manager. Its prerequisite 11646 is merged. Mergeable state was "unknown" at handover. If it now conflicts, merge main into it.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/drop-aether-antipode-involutive && git pull

## Next derivation step
Prove that S (hence S²) is an isomorphism from the remaining aether axioms. The inputs are (S⊗S)≫β≫ev = ev, the snake identities and coev. Then toTwistedPivotal and QuantumUniverse.toTwisted no longer need their AntipodeSqIso hypothesis.

## Waiting on Carl (cards and taps)
- "Merge the drop of aether axiom S∘S = id (PR 11696)?" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM35yyVrF69JqdNhxCnrUi9b): tapped "Merge the drop" at 01:51Z on Dec 5. The decision request is from msg cmsg_01CLiYvjTLE97k3bqmy2GDQMEFN156HGw4W1dhbNZ5KqYF.
- Not asked yet, and an option only: twisting the kept axiom λ∘S = λ into the modular law λ∘S = λ∘g. Only this change would admit H₄-type models. It is an axiom change, so it needs Carl's own tap.

## Beans
- None opened by this thread.

## Notes for the next session
- Impact audit: docs/audits/2026-12-05-drop-aether-antipode-involutive.md (in 11696).
- Notes: /mnt/project-files/braided-literature-gaps-2026-12-04/ (collins-duncan-aether-note.md, braid-leibniz-hopf-frobenius.md).
- Memory: braided-literature-gaps.md.
- Lean cone build: use a fresh OUT dir and /mnt/project-files/lean-cache-2026-12-04/lean-build-cone-patched.py with IMPORT_RE widened to MathlibExt, TwistedFrobeniusHopf and BraidKnotOctonion.
- The jsonld generator refuses on a mismatched platform pin. Hand-write remark jsonld from the generator's template.

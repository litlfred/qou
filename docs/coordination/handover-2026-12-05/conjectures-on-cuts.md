---
thread: Restate conjectures on cuts
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMQcYw32T4XMR4Y8AaqAFfim
state: review_ready
updated: 2026-12-05T09:10Z
---
# Restate conjectures on cuts

## Goal and state
Restate the transcendence conjectures (periods/GKZ, the volume conjecture, Schanuel, Rohrlich–Lang, RH) as statements about located cuts. Carl tapped "Adopt all families as drafted", so the cut forms are now the primary statements and the old forms stay as proved-equivalent views.

What is done:
- Cut vocabulary (IsIrrationalCut, PolyApart, AlgIndepCuts, LinIndepCuts, CutsConverge).
- Periods batch: Catalan and Cl₂(π/3).
- π transcendence batch.
- Cut arithmetic.
- Algebraic numbers by root isolation (Carl, 21:56Z).
- The 4₁ volume conjecture in cut form is a theorem. It is a transport of the real proof `tendsto_log_kashaev_vol`, not a new proof.
- The Rohrlich–Lang hypothesis on cuts.

RH keeps MertensSqrtBound as its primary statement and stays open.

## Open PRs and branches
- qou#11578 "Algebraic root cuts + 4₁ VC on cuts": in the merge queue (11571 merged)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/algebraic-root-cut-2026-12-04 && git pull
- qou#11585 "Rohrlich–Lang hypothesis on cuts": queued after 11578
  reset; cd ~/space_cats/qou && git fetch && git switch claude/rohrlich-lang-cuts-2026-12-04 && git pull
- qou#11591 "4₁ volume conjecture on cuts is a theorem": queued after 11578
  reset; cd ~/space_cats/qou && git fetch && git switch claude/cos-root-cut-2026-12-04 && git pull
- qou#11533 "Mertens ε-form ↔ MertensSqrtBound": open, on main
  reset; cd ~/space_cats/qou && git fetch && git switch claude/mertens-eps-form-2026-12-04 && git pull

## Next derivation step
1. After #11515 (RH thread) merges, write the final Rohrlich–Lang assembly: RohrlichLangConjecture ⇔ its cut form via GammaMonomialAlgebraicCut. Translation moves the arguments into (0,1].
2. Then Schanuel E1 on cuts, after complex exp #11584 lands.
3. Then a Vol(5₂) Bloch–Wigner cut.
Optional genuine strangler gain: prove the 4₁ probe inequalities directly over ℚ.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMJikbybpHFLLvqVS8iPGZWA (family drafts): tapped "Adopt all families as drafted" at 21:01Z.
- Nothing open.

## Beans
- qou-tnz2 Conjectures on cuts (milestone qou-tnz0): in progress

## Notes for the next session
- Memory: /channel_private/conjectures-on-cuts.md. Audit note: docs/audits/2026-12-04-conjectures-on-cuts.md.
- Core files must have no field_simp and no Field, or the base-ring strangler blocks the merge. Run scripts/strangler-ratchet-diff.py before pushing.
- The cone-build script's import regex must include QCalculus.

# Handover, 2027-01-01 23:20Z

Paused on the word of swarm manager #2. The remaining moves wait until the streamline session (#22647) has its chapter proposals, because some of those blocks may leave the book.

## Requests

| Request | What | State |
|---|---|---|
| #22615 | citations corrected, Volumes 0 and 1 | merged |
| #22632 | nine results of Volume 0 move, new section on the Hecke algebra | merged |
| #22602 | two results to Braids and Knots | merged |
| #22626 | 16 citations corrected, Volume 2 | merged |
| #22649 | observation chapter to Volume 0, contains #21687 | draft, head `2c818d8b91`, main merged; eleven fresh reviews entered; **only `joint-galois-braid-cells` is left**: its Lean module does not build on main, because `zpow_injective_of_not_root_of_unity` was removed and is still used |
| #22654 | two small lemmas | draft, head `726b346760`, all checks clean, both reviews entered; waits for the word on one corrected proof sentence |
| #22662 | five chemistry results move | draft, head `7541ac2876`; waits for the owner's look at the changed introduction sentences |
| #22560 | these documents | draft |

## On hold

- The other moves of plan A, and the 25 moves of [MORE-MOVES.md](MORE-MOVES.md) (approved by the owner, 21:32Z). In *Knots, Particles, and Confinement*, 176 of 321 blocks may leave or merge; only blocks marked Keep or Shorten in the streamline list are safe to move.
- The five pages on active pairs, with the decays (owner, card Q2), for the same reason.
- The list of comparisons with experiment (owner, card Q4: "list first").
- Plan B, step by step, each on a card.
- After #22604: drop `prop:vdw-pskew-isolation` from `thm:ew-triplet-charge-spin-from-involution`.

Moves, citations and target chapters: [`scripts/plan-moves.json`](scripts/plan-moves.json). `def:bundle-initial-conditions` stays with its chapter and does not move alone.

## New since the plan was made

Forward references on main at 23:20Z: 88 between chapters. Some are new and in no list yet:

- *Quantum Universes* to `def:gauge-action-groupoid` and `prop:component-vacuum-sheaf` (*Quantum Observable Universes*)
- *Dynamics of the Vacuum*: `thm:volume-form-of-a-sum` to `thm:volume-form-stationary`
- *Quantum Universes* to `prop:hecke-relations-from-braiding`, `def:categorical-lagrangian`
- *q-Geometry*: `prop:shapes-of-two-punctured-torus-bundles` to the muon and the tau

## Method

1. Branch from main. `dump.ts ROOT OUT.json` before and after; `cmp.py` counts references that point forward (definitions, statements, proofs, algorithms; glossary not counted).
2. `mv.py PLAN.json` moves a block with its proof, files and review record. Adapt the introductions that name or count the block.
3. If the volume changes: `fixrefs.py --write` repairs references, `addr.py` adds the address list. It does not read `folio/speculative-open-problems`; search there by hand.
4. Definition index: only the rows of moved blocks. Volume indices: never.
5. Review records: change only the address of the page. Never put a new hash into an old verdict. If the text of a page changes, even by a link, a reviewer must read it again.
6. `chk.sh BASE PREFIX` runs the five checks at the same time, about four minutes.
7. To look at the pages: `bash scripts/site-step.sh document DIR/src` (about 15 minutes, no full site build), then `shot.js`.

The scripts are copies of working files. Put your own folder in place of `${SCRATCH}`.

## Seen on the way, not ours

- No block in *Braids and Knots* shows a number on the published page.
- Two Annex pages link to `chirality-sign-is-hypercharge-sign.md`, which no longer exists: `linking-does-not-fix-charge.md` and, until main moved it, `strand-charges-are-holomorphic-differentials.md`.
- Proof of `thm:adiabatic-boundary-observational-uncertainty`, part (4): "Setting $X_2 = 0$" gives only $4E_+E_- = 16$; multiplying $E_+(X)E_-(X)$ out directly gives 4. Older text, found by the checker.
- `prop:decay-scale-channel-wise` cites the mass identity for $m_e = \kappa[4]q^{-3}$. The checker: that definition gives $[4]q^{-3}/[2]^2$; the cited value is the form before the division. The contradiction holds with either value. `def:decay-energy-scale` has the same phrase. Needs the owner's word.

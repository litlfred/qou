---
# qou-9w2m
$schema: bean/1.0.0
title: 'Citations at mass-endomorphism chapter blocks: six references.ts keys cited in no block'
status: completed
type: task
priority: normal
created_at: 2026-10-10T07:00:16Z
updated_at: 2026-10-10T07:26:06Z
parent: qou-d8c7
---

Carrier M14 of the mass-endomorphism epic: one batch for citation work on chapter blocks.

Verified on `main` 2026-10-10: the "Add reference for X" beans (`qou-byu8`, `qou-7fhj`,
`qou-wpyh`) added entries to `folio/schema/references.ts` only. None of the six keys
`neumann-cspaper`, `murakami-h2011`, `gelca-nagasato`, `terashima-yamazaki2013`,
`hikami2001`, `baseilhac-benedetti2007` appears in any `.md` or `.ts` under
`folio/quantum-observable-universe/mass-endomorphism/`.

Open items, each still its own bean:

- `qou-ghg3` — cite `[neumann-cspaper]` at `conj:binding-qbeta-complex-volume`.
- `qou-7ji4` — cite `[terashima-yamazaki2013]` beside `ponsot-teschner2001` in
  `rem:channel-rotation-askey-lit` item 2.
- `qou-3fe9` — cite `[murakami-h2011]` at `rem:complex-volume-character-variety-path`.
- `qou-7ldu` — remark on `[hikami2001]` at a complex-volume block.
- `qou-u62r` — remark on `[baseilhac-benedetti2007]` at the binding conjecture.
- `qou-ki4u` — the `[Proposition 5.3, yekutieli2015]` locator in
  `topological-mass-eigenspace-decomp-proof.md:38` does not exist (5.3.3 says something else).
- `qou-11p0` — `halverson-1998-markov-weights` at `prop:hecke-branching-trace-decomposition`
  is tangential; branching content is in Ram / Hoefsmit.
- `qou-hkaq` — `jing-liu-2021` is in the `.ts` cites but the `.md` has no Thm 2.9 / 3.1 locator.
- Untracked until now: `gelca-nagasato` (gn2.pdf) is cited at no block; only `qou-t579`
  (a witness cross-check) mentions it.

Citation edits to math-bearing `.md` need the render-QA battery before commit.

## 2026-10-10 — Applied in issue litlfred/qou#7552: ghg3, 7ji4, 3fe9, 7ldu, u62r, ki4u, hkaq completed; 11p0 half done (stays open for the orellana1998 call). `gelca-nagasato`: no mass-endomorphism block discusses skein modules or twist knots, so it stays uncited by decision. Bibliography defect found and fixed: `terashima-yamazaki2013` is Teschner-Vartanov.

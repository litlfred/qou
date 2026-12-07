# M_tower swarm handover, 2026-12-01 (~19:10Z)

Lead session: `session_01EucfRosd83tRSqn9uD9X2X`. This directory is the handover point. Each sibling writes its own status file, `F<nn>.md`, here. If you are picking this up: read this index first, then the sibling files, then `docs/coordination/owner-rulings.md`; every ruling from today is there, verbatim.

## Standing rules (owner)
- Derive, don't fit. If something is unproved, it is a conjecture. Formalise first. Owner questions go on cards (AskUserQuestion). Record every ruling verbatim in owner-rulings.md.
- Never self-merge. The lead's merge grant ("merge all ready and green. repin as needd. +12hrs") expires about 21:10Z on 2026-12-01, and it covers qou only.
- Private PDFs live in qou-private only and are cited by reference.
- Once a PR is merged, new commits go in a NEW PR. #10718, #10727 and #10753 all lost late commits this way.
- Disk: a full `git fetch origin` pulls the lake-cache branches and fills the disk (32 GB of temp packs, 2026-12-01). Fetch `main` and `claude/*` only. Use sparse worktrees for doc-only edits.

## Fronts and owners

| Front | Sibling (session) | State | Next |
|---|---|---|---|
| R-TL (Rep U_q sl₂ ≃ Karoubi TL) | F20 `session_01EucfRpBBJiWbADzfrHBT36` (coordinator) | ρ on main (#10763); injectivity for all n (#10753/#10768); commutant = TL span for n ≤ 3 (#10715); generators bridged to the corpus Kauffman TL ops (#10785); Catalan count (#10777) | surjectivity for general n (F20); functoriality on all diagrams |
| R-TL Jones–Wenzl / Karoubi | F16 `session_01EucfRnGJKhaT2dpdYA3AsQ` | JW idempotents in Lean (#10775) | bind JW to ρ; Karoubi step |
| TL associativity (G-assoc) | F18 `session_01EucfRoxSamsGzwAaaG5phd` | #10789 draft, L1 and L1b part 1 proved | AFTER owner items: (1) meson "Rewrite all" (7 blocks + 2 probes to the Hopf word, before/after table); (2) gluon (3,1) as DERIVED (rank 2 + R-TL), NOT a named choice |
| Gluon octet = Jucys–Murphy eigenvectors | F8 `session_01EucfRmpUoCbNt176pGuE5M` | H₄ model on main (#10728) | (3,1) block idempotent; GT Cartan; 8 ad-eigenvectors |
| Particle catalogue by level | F14 `session_01EucfRoJZHRR3emEiTpHpQN` | new (owner ruling 19:05Z) | blocks of TL_n for n = 1..6, shortest confined generating words, matched particles; neutrino (n = 1, unknot, N8 derivable?), Borromean (first Brunnian, n = 3), p vs n |
| n = 4 SM-shape conjecture | F15 `session_01EucfRoEpJNHY6SXPuAA3Cj` | new | corpus grep first; then a conjecture under conj:sm-gauge-truncation |
| Einstein −½ | F12 `session_01EucfRqbTahMRmJVKhaFcEe` | Palatini identity, N27, prop:palatini-trace-reversal (#10767, #10779) | Lean the frame variation; register "tr(q·R_∫) is Palatini" as a named choice (N29 unless main shows otherwise); record the blocked Bianchi route |
| Bianchi / T_q conservation | F14, F19 `session_01EucfRmX8GjCTPYrkN7YCVX` | blocked: T_q underdefined; no outer symmetry; no categorical Bianchi (#10781, #10783) | none (owner did not select the research route) |
| Symmetry energy / β-line | F7 `session_01EucfRn6ANqeegzX4wZKJNu` | not derivable in M(W) (#10773); ruled twist kept, flagged | record the negative; whole-nucleus test A ≤ 4 (u = +1, d = −1 named choice); scope other functionals |
| Conjecture propagation | F17 `session_01EucfRn65fbEFWxxyrbFzju` | 60 → 5 (all 5 are audit-bug false positives) | internal-claim conjectures; centre–cocentre item 6 |
| UI (navbar, TOC, fallback page) | F3c `session_01EucfRmdPJPaA1LWfsZ3Gyd` | in progress in cat-harness / folio-assistant-core | re-pin |
| Site publish | coordinator `session_01EucfRmMzrEARLFNgZfhwsQ` | #10752 unblocked it | publish from current main |
| Others | F9 `session_01EucfRoSktpBNjJEdXaNnYH`, F10 `session_01EucfRqdHx8qPSVGBwEEdwG`, light-hadron `session_01EucfRowGPyakJE5gJBJafF` | see their own files | |

## Named-choice register
N26 = meson component principle (#10764); N27 = Palatini action (#10779); next free is N28. The gluon is no longer a named choice.

## Open owner decisions
None pending at handover.

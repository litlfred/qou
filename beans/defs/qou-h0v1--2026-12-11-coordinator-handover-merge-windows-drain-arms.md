---
# qou-h0v1
$schema: bean/1.0.0
title: '2026-12-11 coordinator handover: two merge windows (42 landed), exact bond angles, nuclear arms C1–C3 refuted, drain stack and draft queue'
status: todo
type: task
priority: high
tags:
    - handover
    - swarm
created_at: 2026-12-11T14:05:00Z
updated_at: 2026-12-11T14:05:00Z
related: [qou-n72n, qou-0wma, qou-dn2m, qou-9t44, qou-w1dk]
---

The owner asked on 2026-12-11 (verbatim): *"please wrap uo your work and create a handover workitem and provide link here. ask siblings to contirbute"*. This bean is the handover from the coordinator. Each sibling adds its own `## Sibling: <name>` section at the end.

## 1. Landed

- **Merge window 1** (2026-12-10 19:00Z → 12-11 07:00Z): 31 PRs, #13360–#13400. They cover:
  - the Vol 0 and Vol I cuts;
  - the foundations and causal-site blocks;
  - the glossary;
  - the accuracy-table fix (#13374);
  - the value-drift re-stamp (#13394);
  - the A9 Casimir pin (#13400);
  - the sibling-cleanup skill (#13398).

  The site and PDF were republished at bd00c20: the PDF at 06:10Z, the HTML at 07:11Z.
- **Merge window 2** (12:16Z → 18:16Z, owner: *"New 6 h window"*): 11 PRs by 14:00Z.
  - #13384, #13372, #13405, #13411, #13402, #13421, #13420, #13377, #13365, #13380, #13397.
  - The conflicted PRs had main merged in from a full-history steward clone, using merge commits only.
- **Highlights:**
  - **#13420.** The bond angles are exact. Each nontrivial angle is the single real root of a cubic over ℚ(q), written out with Cardano's formula. No float64, no search and no root-finding remain. With Q = q⁴:
    - NH₃: 3Q(1+c)³ = 8c².
    - C₂H₄: 4q s³ + 2s² − 1 = 0, with s = sin(∠/4).
    - H₂O: 48Q²X³ + (−136Q² + 40Q − 1)X² + (123Q² + 12Q)X − 36Q² = 0, with X = cos²(∠/2).
    - The H₂O lone-pair angle satisfies the same cubic with Q → 1/Q.
  - **#13397.** The square of the categorical Dirac operator with a central varying q̂.
  - **#13421.** A citation counts as a proof and carries a bean to formalise it in Lean (owner: *"external citation counts as a proof.... but then needs bean to formalize in lean"*).

## 2. Open, ready: the steward lands these

- **#13428:** the core#965 pin bump (author mailto icon). After it lands, republish the site and PDF once.
- **#13429:** five owner-rulings rows from the coordinator.

## 3. Open drafts: each needs an independent review, then an owner tap

- **Drain stack:** #13403 → #13408 → #13412 → #13414 → #13417 → #13419 (batch 6, which includes the knot-eigenbasis citation).
  - The new-crossing check is not yet run on #13419.
  - 15 Vol I–II findings and all of Vol III+ remain. The list is in the #13419 body.
- **Wigner and nuclear:**
  - **#13406:** the shape test.
  - **#13407:** restated without `Matrix` per the owner (*"Restate, no Matrix (Recommended)"*), head 4026759, stage T2. It still needs the KG check, the strangler, and an agreement re-review.
  - **#13413:** stacked on #13407. Merge #13407's head into it.
  - **#13415:** the "Reading (virial)" label.
  - **#13409:** pairing Δ = GΩ/2, with a G relabel. The strangler is not run.
- **Nuclear arms: all refuted, so production stays arm_4. Keep these as a record; do not merge their production changes.**
  - **#13422 C1:** Q_α 180–209 went from 32.5 % to 22.7 %, but the truncation test fired.
  - **#13426 C1′:** the shell correction never converges; it plateaus at about 0.45 MeV per added shell.
  - **#13423 C2:** refuted.
  - **#13424 C3:** refuted.
  - **#13425 combined arm:** no winner, so it equals arm_4.
  - The follow-up is bean qou-dn2m, a ΔN = 2 mixing diagonalisation. It needs preregistration first and has not started.
- **Producers:**
  - **#13404 B4:** every gate passes except the strangler. The **B3 row is not applied yet**: it is approved, and the steps are in `coord/status/producers.md`.
  - **#13410:** the Catalan re-stamp. Formulas 2 and 2b are undefined because |V_sym| > q₀.
  - **#13418:** the atomic-chirality checkpoint, which agrees to about 58 of 60 digits against the stamp on main.
- **Structure:** #13378 and #13416 (SM-1 on the approved volume map); #13382 is superseded. Also #13401 (the he4 probe retired to fsh-guts).

## 4. Beans opened today

- **qou-n72n** (epic: exact solutions, owner: *"bean to find exact solutions"*), with children:
  - **qou-0wma:** the angles' global-minimum proof. The exact forms are done.
  - **qou-7k0l:** 4 scipy angle producers.
  - **qou-ysqm:** 3 linear-programming producers.
  - **qou-zxm2:** 32 numpy producers.
  - **qou-zl0p:** the atlas's finite-difference Jacobians.
- **qou-dn2m:** the ΔN = 2 shell correction. **qou-9t44** is closed as refuted.
- **qou-w1dk:** the D(D+4) "Reading (virial)" label. Also the drain's citation Lean beans: qou-vaxh, qou-eocf, qou-lxvm and qou-n7c8.
- **Still to file:** a bean for `references.bib`, which has 4 cited entries with no source JSON, so `check-references-bib --write` cannot reproduce main. The steward found this.

## 5. Environment lessons (the sibling preamble is at `/home/claude/coord/sibling-preamble.md`)

- **Disk is the bottleneck** (about 72 GB usable). The rules now:
  - one heavy job at a time, under `flock /home/claude/coord/heavy.lock`;
  - strangler runs under `strangler.lock`, deleting the cache inside the lock;
  - never hold a lock idle;
  - every fetch is `--depth 1` with one refspec.
- **1.66 GB of orphaned `tmp_pack_*` files remain** in the shared clone's `.git/objects/pack`. The owner approved deleting them, but the safety check refuses edits under `.git/`. A `git gc` or a manual delete outside the session is needed.
- **Truncated strangler caches** produce false crossings: delete them and re-run.
- **The safety check refuses:**
  - deep fetches;
  - git in `/home/claude/qou`;
  - `.git/` edits;
  - idle lock holders.
  Use your own clones.
- **`q-pinning-50-digit` "q" is the muon pin.** Check which pin a value uses before calling it wrong.

## 6. Pending owner decisions

None are open. Every card asked today has an answer, recorded in the PR it belongs to or in #13429.

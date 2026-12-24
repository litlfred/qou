---
# qou-nalu
$schema: bean/1.0.0
title: Whitehead Kashaev — state sum → invariant → VC squeeze proof → c_σ
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T19:45:01Z
updated_at: 2026-12-22T16:08:00Z
parent: qou-n4nr
---


## Arc map (2026-08-02) — status
COMPUTE (all done, MERGED to main via #4382/#4310/#4394):
  qou-kkog ✓ invariant pinned + VC→4G   qou-x76e ✓ van der Veen positive-sum
  qou-4zup ✓ c_σ≈0.595, p=3/2, factor 2  qou-xvy1 ✓ #4394 merged (d655e2d0)
LEAN (in #4532, sorry-free so far):
  qou-t2sc  — squeeze reduction (10 bricks) ✓ + conditional VC ✓
  qou-dw20  — saddle VALUE = 4·clausen(π/2)=4G ✓
  qou-1gkf  — convergence (brick 1 per-term ✓); remaining: catalanG bridge
              (qou-kvvu) + Riemann sandwich (the multi-session bulk)
NEXT-ARC beans:
  qou-e1dc  — land PR #4532 (Lean)
  qou-kvvu  — catalanG = clausen(π/2) bridge
  qou-e7yh  — downstream: van der Veen witness → b1-hyperbolic-rows Step-3
  qou-k00d  — (optional) exact c_σ closed form (torsion)
Owner plan (2026-08-02): 1 land merges → 2 convergence → 3 downstream → 4 c_σ.



Former title (before 2026-10-04, when this became a story under a programme epic): EPIC: Whitehead Kashaev — state sum → invariant → VC squeeze proof → c_σ

## Round 83 Progress (PR #8392)
- Branch: `feat/round83-lambdasum-taupos-pairenergy-c1eval-nobranch-43c1`
- Commit 1 (code + probe): `e226ba66ce53cea91430549ce1efc48cd1eeef24`
- Commit 2 (witness): `17c21a76b062fd76e16d4f84b23687e02fc0050c` (`scriptSha256 = 0635fcc96bfd3bd66e7452f9553ce1314e6829b0b1a6b7202ea86d48b4b232a6`)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

Arc map refreshed: compute done (#4382/#4310/#4394); Lean squeeze done (`qou-t2sc` and `qou-e1dc` closed today with evidence, `whitehead_vc_innerSum_half` unconditional on `main`); `qou-kvvu` done; `qou-k00d` is answered by `qou-vdvS` (see that bean). Open: `J_N(W)` outer sum (`VdVWhiteheadLemma4`, `qou-r75d`), `qou-1gkf` placeholder port, `qou-e7yh` downstream. The latest note above points at batch PR #8392, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** Formal mathematics (volume conjecture, Lean hyperbolic/AJ infrastructure, Mathlib gaps). Checked its premises against owner-rulings.md on main: it uses none of the retired ones (σ₀σ₁ photon, trefoil electron, convention C, z = 1 Q_β base, census selection, absolute mass, muon pin A, substrate-q₀ derivation, virtual photons, SM quark charges). Today's rulings (strand colour states, b = −qX on colour singlets with flavour trace values unchanged, convention D on the baryon sector, photon kept with fixed constant 1) do not reach knot-complement geometry. Its batch-PR notes (Nov 16–18 Round PRs) are all still open and unmerged as of 2026-11-22.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T16:07:33Z_ — Claimed by clt-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

COMPLETED: every step of the arc map is done. The limit for J_N(W) itself is proved: `QOU.Knot.FigureEightVolume.whiteheadLink_volume_conjecture` (`QOU/Transcendental/BraidKnotOctonion/WhiteheadVolumeConjectureUnconditional.lean`), with `instance vdVWhiteheadLemma4_holds` and no hypotheses. Its 301-module import cone was rebuilt from source at main b8421f26e5; `#print axioms`: propext, Classical.choice, Quot.sound. Children qou-t2sc, qou-1gkf, qou-kvvu, qou-e7yh, qou-e1dc and qou-vdvS are completed. The optional closed form of c_sigma keeps its own bean, qou-k00d. The van der Veen formula for J_N(W) is cited there; its derivation is tracked in qou-r75d.

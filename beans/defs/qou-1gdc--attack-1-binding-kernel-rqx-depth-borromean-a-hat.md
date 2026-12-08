---
# qou-1gdc
$schema: bean/1.0.0
title: 'ATTACK #1: binding kernel R(q,x) depth <- Borromean A-hat (q-holonomic finite depth); feeds qou-6poy GAP-3'
status: completed
type: task
priority: normal
created_at: 2026-07-19T00:19:26Z
updated_at: 2026-07-19T03:59:53Z
---


## RESULT (2026-07-19) — REDUNDANT (corpus ahead), but confirms the 2nd-order pattern

Corpus-grep BEFORE probing (per discipline): GAP-3 binding kernel R(q,x) is ALREADY
DERIVED — bean qou-6poy/z2bn: `R(q,x) = x² − τx + 1`, a **depth-2 (2nd-order) det-1
recurrence**, formalized sorry-free (`BindingRecurrenceSpectral.lean`,
`lambdaPlus_gt_one`; τ(q₀)=2.6424, λ₊=2.1846 sources the A-scaling binding). qou-6poy
says explicitly "do NOT open a parallel probe." So attack #1 (q-holonomic → binding
kernel depth) adds nothing to the DERIVATION — the kernel exists.

VALUE-ADD (honest): the binding kernel being **depth-2** matches the q-difference
order pattern (bean qou-9ghx): 2nd-order = the bar-EVEN / amphichiral sector (4₁,
q-Bessel c_k, binding τ real). Garoufalidis–Lê q-holonomicity + Takata CONFIRM the
depth-2 structure is the correct amphichiral form — they don't advance the frontier.

FRONTIER: τ = tr B (a fibre monodromy trace), owner-ungated (#3607), = the s5-so3
keystone W_λ index. Do NOT duplicate; the geometric τ derivation is z2bn/lever1-trB.
Status: closed as redundant-for-derivation; re-pointed to qou-oduj (Hitchin) below.

## ATTACK 2 RESULT (2026-07-19) — τ has a Lean-proved CLOSED FORM; Hitchin route = right type, unitarity wall
Correction: τ=tr B is NOT an "open number" — closed form is Lean-proved (BindingTauAnchorClosure.lean:
τ=3(3[2]²+2)/(4([2]+2)), τ(q0)=2.6424, proved >2 ⇒ hyperbolic). Only its GEOMETRIC derivation is open
(s5-so3 keystone archimedean continuation). Probe tau_binding_hitchin_wzw_wall_probe.py (3/3): the LPS
Hitchin/WZW monodromy is the right object type (SL₂ det-1 bar-even, Prop 5.1=[2]²−[2]=2.033 at q0≠2.6424,
scope-a) and confirms A₅=level-8 monodromy (keystone symmetry), but root-of-unity WZW is UNITARY ⇒
elliptic |tr|≤2 (scope-b, WRT unitarity) — cannot carry hyperbolic τ. Same archimedean-continuation wall.

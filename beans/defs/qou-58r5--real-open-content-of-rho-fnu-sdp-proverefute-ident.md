---
# qou-58r5
$schema: bean/1.0.0
title: 'Real open content of rho_F=nu_SDP: prove/refute identity SDP-saturating-mult = bar-fixed-block sc(n) = bond count A-1 (NOT which integer)'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-02T16:03:25Z
updated_at: 2026-12-15T05:30:00Z
parent: qou-10v9
targets:
    - 'conj:kashaev-density-equals-sdp-multiplicity'
---

See docs/audits/2026-08-02-ppq-attack-vectors-roast.md §Roast 2.
nu_SDP {1,2,2} is INDISTINGUISHABLE from the Lean-proved bond count A-1 on all light
data. Real open content = the IDENTITY: SDP-saturating-multiplicity in H_{3A}(q0)
= bar-fixed-block count sc(n) = bond count A-1. Sibling infra: WardFiltrationCounting.lean
(sc(n)=bar-fixed points, decide-proved), chiral_sign_cancels (closes magnitudes, leaves
sign/chirality open). A derivation needs a proof the saturating projection's multiplicity
= self-conjugate-block count. Deuteron corroboration (1 atom): the excluded (3,2,1) is the
lone self-conjugate block (2026-07-26-deuteron-conjugation-parity audit). Anti-laundering:
do not wire nu_SDP=sc(n) without the identity proof.

## RESOLVED (2026-08-02): NO derived origin for the rho_F cap at 2 — honest negative + re-scope
Audit: 2026-08-02-rho-f-cap-no-derived-origin.md. Agent-B adversarial survey (verified):
- rho_F(4He) = 1.889 (NOT integer 2; corpus rounds), sits STRICTLY BETWEEN isospin
  count 2T+1=1 (T=0) and monotone A-1=3. No clean integer count reproduces it.
- Candidates all fail to DERIVE the cap: isospin 2T+1 {1,2,2,1} fails low; monotone/sc
  {1,2,2,3} fails high (refuted); bar-parity=constant-2 (no deuteron=1); #closed-shells
  {0,1,1,2} off-by-one; exchange-magnitude #distinct|lambda| {1,2,2,2} MATCHES but
  doesn't cap (A=5->3), is a selected functional, and isn't nu_SDP. min(A-1,2)=fit.
- One derived fact nearby: SU(4) He4-locality C(4,A)=0 for A>4 (Lean SU4SupermultipletGate)
  bounds the DOMAIN (A<=4), not the VALUE.
=> BREAKS nu_SDP in Z_{>0} at A=4. RE-SCOPE conj:kashaev-density-equals-sdp-multiplicity
to census-knot/linear-chain atoms (rho_F=A-1 exact); doubly-magic prefactor is empirical
(~1.89), an effective binding coefficient, not an integer count. scope-(a). Nothing wired.

## 2026-08-21 (arc bk-crossing-coordination item 2) — CPT alt-block mechanism REFUTED under canonical convention

Complementary to the 2026-08-02 re-scope. The corpus's one *positive* candidate mechanism for
ρ_F(⁴He)=2 — the CPT alt-block-doubling in `frobenius-packing-density.md` ("closed shell populates
the alternating antiparticle channel ⇒ CPT doubling ⇒ 2m_e") — is **refuted under the canonical
colour-weighted convention-D**. The ⁴He H₁₂ decomposition (`chi-helium-4-h12-at-q0-50dps`,
convention `colour-weighted-averaged-crossing`) has EXACT two-row dominance: the 7 nonzero y_λ
blocks all have ≤2 rows; all 70 zero-weight blocks have >2 rows, and the alternating channel `[1¹²]`
has `y=0` exactly. So there is nothing to double — the CPT "derivation" is a convention-C-frame
over-claim, and the authoritative "not closed" status is confirmed. Any ρ_F derivation must live
inside the two-row stratum. Probe `computations/he4_rho_F_cpt_mechanism_refuted.py`; audit
`docs/audits/2026-08-21-he4-rho-F-cpt-mechanism-refuted.md`. Recommend re-scoping
`frobenius-packing-density.md`'s "derives … without tuning" claim (owner call — content edit with
sidecar).

## Round 54 Progress (PR #8198)
- [x] Added `no_two_row_self_conjugate_ge_five`, `deuteron_and_helium4_no_two_row_self_conjugate`, and `scPart_vs_bondCount_small` to `folio/quantum-observable-universe/lean/QOU/Resurgence/WardFiltrationCounting.lean` (`0 sorry`, `0` vacuity hits).
- [x] Verified two-row self-conjugate obstruction for `n = 5..12` in `computations/probes/boxcontent_ward_nv_interface_binding_probe.py` (`computations/probes/boxcontent-ward-nv-interface-binding.witness.json`).
- [ ] Await CI verification and Merge Manager merge of PR #8198 (`1f80984f96ba3e6334bf43a2df76dd82a90eba3e`).



## Claim reset 2026-11-22
In-progress only through an untouched batch PR / no live branch (applicability review, thread "Coordinate the L2 1-ppQ derivation plan"; plan doc /mnt/project-files/l2-1ppq-coordination/). Reset to todo under the stalled-claim policy; nothing in the work was judged. Re-claim if you pick it up.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
Small cases only: `QOU/StandardModel/WardFiltrationCounting.lean` has `no_two_row_self_conjugate_ge_five` and `scPart_vs_bondCount_small`. The general identity is neither proved nor refuted. Stays open.

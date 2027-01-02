---
# qou-5lib
$schema: bean/1.0.0
title: 'GAP: the 40 = |S_5|/3 Bring prefactor and the depth-90 tower are not derived — only their arithmetic consequence is'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-03T21:48:29Z
updated_at: 2027-01-02T14:49:52Z
parent: qou-frv1
targets:
    - 'conj:n-v-bring-action'
---

## What was closed, and what was not

`observations/n-v-leading-order-derivation.lean` carried

    axiom v_over_m_e_bridge :
      ∃ ε₁ : ℝ, |ε₁| ≤ 0.006 ∧
        v_ew_real / m_e_real = 40 * q_0_real^90 * (1 + ε₁)

with `q_0_real`, `m_e_real`, `v_ew_real` all concrete decimal literals. That
makes it a FINITE ARITHMETIC FACT about rationals, not an open claim, and it
is now a proved theorem (witness = the exact residual, bound by `norm_num`;
lean-direct exit 0 in 3.2 s). `n_v_leading_order` went from naming the axiom
in `#print axioms` to the standard three.

## The gap this bean is for

Proving the number does not derive the STRUCTURE. Fix the two integers and
everything else is arithmetic — which is exactly why the axiom carried no
conjectural content: it asserted the arithmetic and left the categorical
claim unstated. Open:

  (i)   `BraneTowerLevel` as a Gröbner–Shirshov filtration grade;
  (ii)  the q_0-rescaling-per-generation lemma (each Hecke generation
        rescales the mass scale by q_0, so v/m_e ∝ q_0^depth);
  (iii) the categorical derivation of the |S_5|/3 = 40 Bring fibre-functor
        prefactor;
  (iv)  the Coxeter tower depth from m_e to v being 90.

None exists in Lean. No carrier was invented for them, deliberately: a class
that merely re-pins 120 and 90 would be PROVABLE and so would assert nothing
— the defect this tranche has been draining elsewhere.

## Numbers, recomputed — the file's own check was wrong

Exact rational arithmetic (`fractions.Fraction`), cross-checked at mp.dps=50:

    v / m_e   = 481840.5197653147
    q_0^90    =  11977.4350125798      (docstring said ~12012, 0.29 % high)
    ratio     =     40.2290239320      (docstring said ~40.11)
    ε         =      0.0057255983      (docstring said ~0.003)

So |ε| ≤ 0.006 holds with a headroom factor of only **1.048**. The old
docstring understated ε by 1.9× and made the bound look about twice as slack
as it is. Anyone tightening the bound, or re-pinning q_0, should know it is
4.8 % from failing. Corrected in the file.

## Cross-refs

Sibling `conj:n-v-bring-action` carries `axiom s5_acts_on_ew_slice` and is
the last remaining `axiom` carrier in the conjecture corpus
(`scripts/conjecture-carrier-kind-audit.ts`). Whether it is the same
situation — a decidable statement assumed — has NOT been checked.

## Round 54 Progress (PR #8198)
- [x] Added `v_over_m_e_residual_two_sided_bounds` (`0.0057 < ε < 0.0058`), `bring_s5_prefactor_factorization`, and `tower_generation_rescaling` to `folio/quantum-observable-universe/observations/n-v-leading-order-derivation.lean` (`0 sorry`, `0` vacuity hits).
- [x] Verified exact rational and 80-dps two-sided residual enclosure in `computations/probes/boxcontent_ward_nv_interface_binding_probe.py` (`computations/probes/boxcontent-ward-nv-interface-binding.witness.json`).
- [ ] Await CI verification and Merge Manager merge of PR #8198 (`1f80984f96ba3e6334bf43a2df76dd82a90eba3e`).

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change; (i)–(iv) are open. The latest note above points at batch PR #8198, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: NEEDS-OWNER.** NEEDS-OWNER, two findings. (1) `observations/n-v-leading-order-derivation.lean:114` `v_over_m_e_bridge` proves, by norm_num on decimal literals, that measured v_ew/m_e (246220 / 0.51099895069) equals 40·q₀^90·(1+ε) with |ε| ≤ 0.006. That is a model-equals-measurement claim inside Lean, the class the owner moved out of Lean on 2026-11-21 (TjonSimplexForm, PR #8852); it is not a calibration input or a refutation, so the "leave them" ruling of the same day does not cover it. Decision card posted in thread "Work the volume conjecture beans". (2) The integers 40 and 90 were found by matching that measured ratio; until (i)–(iii) of this bean derive them they are a selection against the target (§NO FITTING). The bean's derivation question itself applies.

## 2026-11-22 — owner card "Keep it in Lean, labelled"

Done on PR #9141, commit 0b29d648f: v_over_m_e_bridge docstring now labels it a comparison point (measured v_ew, m_e; 40 and 90 not derived; not citable as a prediction). The bean's derivation question stays open.

## 2026-11-22 — merged
PR #9141 merged to main (3a1a9e87e).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-07 — checked against Bring's exact length spectrum; nothing derived (https://claude.ai/code/session_01Qmmkt8v14tHunwjYgFuv7Y)

The S5 orbit sizes of the shortest closed geodesics on Bring are 20, 30, 10, 60 (exact count, PR #12823), i.e. stabilisers of order 6, 4, 12, 2. No geodesic family of the first four lengths has a C3 stabiliser, so the length spectrum does not supply 40 = |S5|/3. Recorded to save the next search; no derivation of (iii) or (iv).

## 2027-01-01T17:50:00Z — drain verdict (thread "5₂ Kashaev: algebraic route and horn split", epic qou-frv1 drain; main 0745b2f493e)
**Not a volume-conjecture item.** This is the electroweak comparison point v/m_e = 40·q₀⁹⁰ (already labelled a comparison, not a prediction, PR #9141), and the derivation of 40 and 90 is open. It belongs under the mass/EW epics, not qou-frv1. Recommend re-parenting. The mathematics stays open; no relabel is needed, since it is already a labelled comparison.

## 2027-01-02 the leading-order page is a remark (litlfred/qou#22794 merged 11:19Z)

The owner tapped "Yes, all three" (09:58Z). `rem:n-v-leading-order-derivation` now says that 120 and 90 are both selected. Lean `depth_exists_unique`: every prefactor has one fitting depth, so the fit of the pair is no evidence for it. The measured bound 6/1000 is no longer in the Lean.
The derivation of 40 and 90, items (i) to (iv), is still open, so this bean stays open.

## 2027-01-02 no form c q^n is a law for v/m_e (litlfred/qou#22892 merged 14:49Z)

Lean `QOU/Observations/VevNoPowerLaw.lean` (`no_power_law`), note `docs/audits/2027-01-02-vev-not-a-power-law.md`. Given the lepton and proton relations, and v at least the proton mass near q = 1, no prefactor and depth give v/m_e for every q. So a tower whose every step multiplies the scale by q (items (i), (ii), (iv)) is excluded beside those relations.
Still open: a reason special to q0 that ties 40 and 90 to it. None is known.

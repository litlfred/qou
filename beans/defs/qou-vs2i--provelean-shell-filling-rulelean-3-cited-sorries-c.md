---
# qou-vs2i
$schema: bean/1.0.0
title: 'Shell filling: prove cost separation and the pairing gap from a defined site cost (two conjectures)'
status: todo
type: task
priority: normal
tags:
    - lean
    - cited-sorry
    - paper-qou
    - infra-blocked
    - repo-infra
    - cite-bertsimas1997
    - reorg-2026-10-04
created_at: 2026-08-01T23:31:06Z
updated_at: 2027-01-02T10:15:00Z
parent: qou-wp6m
targets:
    - 'conj:shell-filling-cost-separation'
    - 'conj:shell-filling-pairing-gap'
    - 'prop:shell-filling-exchange'
---

**State on main 636d864766 (2026-12-27).** The three `sorry` of the August list are gone. The file is now `QOU/Observations/shell_filling_rule.lean`.

- **Proved:** strong duality of the electron assignment problem (`shell_filling_lp_strong_duality`, for every such problem with an optimal solution as described by `ElectronAssignmentLP`), and the bound of 2n^2 electrons per shell from the capacity fields.
- **Assumed:** in `ShellFillingRuleContext`, full inner shells (`inner_shells_maximised`) and Hund's rule (`ground_singly_eq_max`, `singly_le_max`) are fields. The theorems `shell_filling_inner_shells` and `shell_filling_hund_rule` only restate them.
- **Proved as implications:** in `QOU/Observations/ShellFillingExchange.lean`, cost separation gives full inner shells (`inner_full`), and the pairing gap gives Hund's rule (`singles_before_pairs`).

**What is open.** The two hypotheses of those implications, stated in the paper as `conj:shell-filling-cost-separation` and `conj:shell-filling-pairing-gap`. In Lean, `CostSeparation` and `PairingGap` are predicates on an arbitrary cost function. No declaration defines the site cost Phi_1 of an atom, and the symmetry whose characters index the shells is not fixed either. So neither conjecture can be attacked until these two are defined.

**Done when** Phi_1 is defined from the braid and both inequalities are proved, or refuted, for it.

**Bookkeeping.** Both conjectures already name this bean in `tracking`.

## Earlier description and history (from August 2026 on; superseded by the text above)

**File:** `QOU/Molecular/shell_filling_rule.lean` (QOU)  ·  3 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/folio/quantum-observable-universe/lean/QOU/Molecular/shell_filling_rule.lean

### `shell_filling_inner_shells`  —  line 93  ·  tier **P** (repo-infra-dependent)
- **Proposition:** `theorem shell_filling_inner_shells [ctx : ShellFillingRuleContext] : ∀ n : ℕ, n < ctx.n_val → ctx.occupancy n = ctx.capacity n `
- **Cited:** `[manuscript]`
  - [manuscript] quantum-observable-universe/molecular-construction/shell-filling-rule.md
- **Tractability:** Inner shells fully occupied (occupancy = capacity below valence); combinatorial over context class.
- **Next step:** Blocked on in-repo scaffolding (not Mathlib). Complete/route the named repo infra, then discharge; do NOT weaken the statement.

### `shell_filling_hund_rule`  —  line 104  ·  tier **P** (repo-infra-dependent)
- **Proposition:** `theorem shell_filling_hund_rule [ctx : ShellFillingRuleContext] : ∀ c : ctx.ValenceConfig, ctx.singly c ≤ ctx.singly ctx.ground `
- **Cited:** `[manuscript]`
  - [manuscript] quantum-observable-universe/molecular-construction/shell-filling-rule.md
- **Tractability:** Hund's rule maximises singly-occupied orbitals; combinatorial optimisation over context.
- **Next step:** Blocked on in-repo scaffolding (not Mathlib). Complete/route the named repo infra, then discharge; do NOT weaken the statement.

### `shell_filling_lp_strong_duality`  —  line 115  ·  tier **B** (infra-blocked / open-conjecture)
- **Proposition:** `theorem shell_filling_lp_strong_duality [ctx : ShellFillingRuleContext] : ctx.primal_obj = (ctx.Z : ℝ) * ctx.y_0 `
- **Cited:** `[bertsimas1997]`, `[manuscript]`
  - [bertsimas1997] Bertsimas, Tsitsiklis (1997), *Introduction to Linear Optimization* — (no DOI/URL)
  - [manuscript] quantum-observable-universe/molecular-construction/shell-filling-rule.md
- **Tractability:** LP strong duality primal_obj = Z·y_0 for the shell-filling LP; needs LP strong-duality library Mathlib lacks.
- **Next step:** Infra-blocked: needs Mathlib theory that does not exist. Track upstream; do not launder via axiom/class.

## Progress (2026-11-16, PR #8216)
- [x] Non-vacuous Lean 4 theorem proved (`0` `sorry`, `0` vacuity advisories) in `folio/quantum-observable-universe/lean/QOU/Eightfold/HyperchargeWritheRotationJordanGlobalGroupOctonionAndShellFilling.lean`
- [x] 50-dps `mpmath` probe and witness stamped (`4e815f9543024d961ef648f5d19347ad79739059`, `scriptHash: 34801c11045c`)
- [ ] Awaiting Merge Manager merge of `litlfred/qou#8216`



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Lean-formalisation group: card "Scrap the five cited-only Lean beans and keep eight real gaps?" posted in the thread (rec. B).

## 2026-12-15 — re-measured for the Lean gap tranche (owner "fix all gap")
The three cited sorries are gone on main: shell_filling_rule.lean (now QOU/Observations/) is sorry-free and claim (iii) is derived from lp_strong_duality_uncond. Residual gap: claims (i) aufbau and (ii) Hund come from the hypothesis fields inner_shells_maximised / ground_singly_eq_max + singly_le_max, not from Φ₁ monotonicity. Fixing needs a Φ₁ model in Lean or restating (i)/(ii) as conjectures (three-kinds rule); owner card posted.

## 2026-12-15 — conjectures stated, reduction proved (PR #14931, issue #14930)
Owner taps "A. Shell filling as conjectures" and "work conjectures". prop:shell-filling-exchange (Lean QOU/Observations/ShellFillingExchange.lean, 0 sorry) proves aufbau from CostSeparation and Hund from PairingGap via one exchange lemma. Open, tracked here: conj:shell-filling-cost-separation and conj:shell-filling-pairing-gap (the Φ₁ site-cost inequalities). Scope caution recorded on the separation conjecture: with principal-level shells of capacity 2n², observed Z ≥ 19 ground states contradict it; the shell index must follow fill order. Next: derive either inequality from the braid's Φ₁ once site costs are defined.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a proof of the two site-cost inequalities (cost separation and pairing gap) from a braid-level definition of the cost Phi_1.



## 2026-12-27 04:55Z stale pointer
The file is now QOU/Observations/shell_filling_rule.lean on main. It was restructured in bean qsb2: inner shells and Hund's rule are now assumed class fields, as the statement says, and strong duality is derived. The cited-sorry list here is out of date. Reconcile or close it.

## 2027-01-01 04:06Z: shells, normal forms and braid words worker (https://claude.ai/code/session_01EucfRoSYFE3Skf39znbgGW)
Both conjectures stay open. Missing step: a definition of the Hecke site cost and of its shell symmetry. Provable without it, in progress: cost separation is necessary for the filling rule to hold at every optimum, and likewise the pairing gap for Hund's rule. The sufficient direction is already in ShellFillingExchange.lean.
- 2027-01-01 04:11Z (shells and words worker, branch claude/conj-shells-words-2027-01-01): Converses are in Lean (ShellFillingNecessity.lean): each hypothesis is equivalent to its filling rule asked at every electron count. The site cost is still undefined.
- 2027-01-01 13:45Z (shells and words worker): Lean in #22464.

## 2027-01-02 (thread "Settle the particle and molecule conjectures", PR 22796)
With equivalent orbitals both conjectures reduce to signs (Lean `equivalent_orbitals`): Hund iff the valence repulsion is positive, aufbau iff each inner repulsion is smaller than the distance to the valence level. Still missing: a definition of the site cost. Stays open.

## 2027-01-02 Hund's rule from a positive repulsion (PR 22893, merged 15:00Z)
Holds at every electron count when every two different orbitals repel equally; without that, three orbitals are a counterexample (prop:hund-from-positive-repulsion). Still missing: a definition of the site cost. Cost separation also needs the inner repulsion below the distance to the valence level. Stays open.

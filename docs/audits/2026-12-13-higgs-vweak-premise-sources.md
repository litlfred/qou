# Can the Higgs / v_weak premises be derived? (2026-12-13)

Owner ask 12:46Z: pursue Conditional → Derived. Owner note 12:48Z: tell identifications (term definitions)
apart from choices. Preregistration `87cfe96ea`: `computations/standard_model/higgs_premise_sources/PREREGISTRATION.md`.
Probe `probe.py` → `probe.out.json`. Lean `QOU/StandardModel/EwTreePrefactorSources.lean` (sorry-free, lean-direct exit 0).
Prior attempts read first: beans `qou-rpt1`, `qou-myxi` (2026-11-20).

## Answer first: nothing becomes Derived. One premise is a term definition; three are numerical choices.

| premise | kind | moves a number? | status after this pass |
|---|---|---|---|
| W, Z, H are T(2,4), T(2,6), T(2,8) (N12) | **identification (term definition)** for v_weak | no: the tree q([2]/2)[4][6][8] is symmetric, so the assignment drops out of v_weak | name it as a definition, not a Conditional premise, for every v_weak / τ_n / ft row |
| Higgs mass reads channel V₁ (`channel_mean`) | choice | yes (V₀ −1.67 %, doublet −1.13 %, V₁ −0.24 %) | **reduced**, not derived (P1) |
| classical point m_H = v/2, λ = 1/8 (`classical_half`) | choice | yes | no source in the literature (P3) |
| tree prefactor q·[2]/2 (leading q¹ and dressing [2]/2), i.e. the integer N_v | choice | yes (q⁰ −9.9 %, q² +11 %) | two exact sources found; both fail the EM consistency test (P2) |

## P1. Channel V₁
- Exact: σ⁸ acts by q⁸ on Sym²V = V₁ (q-dimension [3]) and by q⁻⁸ on Λ²V = V₀. For q > 1, V₁ is the dominant
  channel of every positive two-strand word σ^{2k}.
- So V₁ follows from one rule, R_dom: "a two-strand boson reads the top eigen-channel of its knot word". R_dom
  is not a corpus theorem, so this reduces the premise and does not derive it.
- Tension, recorded and not resolved: under the custodial dictionary Φ = V_L ⊗ V_R (Sikivie–Susskind–Voloshin–
  Zakharov 1980), the radial h is the singlet and the eaten Goldstones are the triplet. Under that dictionary V₁ is
  the Goldstone channel, and the singlet reading misses by −1.67 % (−19σ).

## P2. q·[2]/2 (the integer N_v of G7)
- Exact (Lean): the Iwahori generator T = qσ has eigenvalues q² and −1, and the mean of their absolute values is
  (q²+1)/2 = q[2]/2 (`iwahori_relation`, `iwahori_mean_eq_tree_prefactor`). Also z_D·[2] = q², so
  q[2]/2 = q³/(2 z_D) (`zD_mul_qTwo`, `tree_prefactor_eq_zD_form`). These are the first bar-breaking corpus objects
  that give the whole prefactor (`qou-rpt1` found none).
- Consistency test (preregistered): the same rule on the EM tree gives q[2]/2·[9][10] = 137.5687, which is
  +0.389 % from α⁻¹(0) = 137.035999177 (comparison only). The published EM tree q[9][10] = 136.8232 sits below
  α⁻¹, and the EM loop term is positive, so the rule-applied tree overshoots before the loop. **Fails.** Each source
  is a sector-specific choice: scope (a), with an invariant recorded (rule applied to EM overshoots).
- Twist θ_V (candidate c) is named and not computed: it depends on normalisation.

## P3. λ = 1/8
- CCM spectral action (held copy hep-th/0610241, §5): λ ∝ g²·b/a², not 1/8. Criticality λ(M_Pl) = 0
  (Shaposhnikov–Wetterich 2010, recalled): a boundary condition at the Planck scale, not a tree value.
  Neither gives 1/8. It stays a choice.

## What changes on the rows
Nothing numeric. v_weak (G7) and the m_H row stay Conditional. What moves is the labelling: the triplet
assignment should be shown as a term definition, and the remaining choices are channel V₁ (reducible to R_dom),
λ = 1/8, and the prefactor q·[2]/2. Proposed N-table text is in PR #14095; adding it needs the owner.

## Addendum (13:10Z): does the Higgs bidoublet vacuum (PR #14105) derive the V₁ part of N60?

`def:higgs-bidoublet-vacuum` (owner-approved) puts the vacuum point on X_H = A ⊗ A* as the coevaluation; its
residual r = id − t⁻¹ηε is the traceless part sl(V) of End A, of trace [2]² − 1 = [3]_q. So **"[3]_q is the trace of
the vacuum residual" now follows from a definition**, not from the dominant-channel rule R_dom.

What it does not do: N60 needs "the Higgs mass reads the N18 mean on the residual". That is still a rule (call it
R_res); it replaces R_dom with a better-grounded one but does not remove it. And it sharpens, not resolves, the
custodial point: in the 2×2-matrix reading the bidoublet itself adopts, the vacuum direction η is where the radial
h fluctuates (the singlet), and the residual sl(V) is the triplet of eaten Goldstones. So the residual is the
Goldstone channel, and the Higgs mass reading the Goldstone channel is exactly the choice N60 names.

Verdict: N60's V₁ part is **reduced** (from R_dom to R_res, with [3]_q now definitional), **not derived**. N60 stays.

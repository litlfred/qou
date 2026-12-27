# F18: the number of Higgs doublets N_H, without the circular triangle (2026-12-26)

Branch `claude/f18-higgs-doublet-count-2026-12-26`. Research only: no content block, named-choice row,
baseline or status changes. Lean
[`QOU/StandardModel/F18HiggsDoubletCount.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F18HiggsDoubletCount.lean)
(imported in `QOU.lean`); probe
[`computations/probes/f18_higgs_doublet_count/`](../../computations/probes/f18_higgs_doublet_count/)
(preregistration commit `a29d883816c`, before any run).

## Question

Row F18 (`introduction/intro-named-choices.md`, line 96) says N_H = 1 because
`T(B(N_g, N_H)) = -1320 (N_H - 1)` vanishes only at N_H = 1, and because N_H = 1 "reproduces the 27
SM rows". The row itself now ends "Open: the count is circular". Is there a route to N_H = 1 from the
model's own structure that does not go through either step, and if not, which premise is missing?

## Verdict

**No route derives N_H = 1 outright. Two routes reduce it, non-circularly, to one premise each, and
both premises are already part of N12 or N34.**

| Route | Verdict | Premise it needs |
|---|---|---|
| 1A. Carrier count, N12 as restated (count three) | **conditional** | the N12/N26 two-component rule: each electroweak carrier has two components, one per weight of V. Without it, `T(4,4)` (genus 3, four components) carries **two** doublets and passes count three, total genus 6 and the window. |
| 1B. Carrier budget counted with multiplicity | **conditional** | the genus budget counts every carrier copy (Euler additivity of a tiling), not the set of genera. Then distinct species, positive genera and the presence of W, Z, H force every multiplicity to be 1. This also derives N12's count three. |
| 2. Multiplicity of V (Schur, End V = H, Λ^*5) | Schur/End V: **fails**. Λ^*5 count: **conditional** | that the scalar *is* the V summand of the single generating object 5 (not a copy per generation, not an extra summand). |
| 3. Axiom 3(b) | **conditional** (same premise as 2) | that every doublet sits in the fundamental fibre. A doublet added as a separate generator passes 3(b). |
| 4. Anomalies, hypercharge | **fails**, not claimed | none: scalars do not enter any anomaly sum, and Y_H = 1/2 holds for each doublet separately. |

**Best non-circular statement of F18.** *Under N12's carrier reading (W, Z and the Higgs doublet
are each carried by a two-component torus link of genus at most 3, and the carrier genera add up
to −χ(Σ₄) = 6), there is exactly one Higgs doublet: a second one would need either a second carrier
(at least genus 1 more than the budget allows) or a four-component carrier (excluded by the
two-component rule).* So F18 is **not an independent choice**. It is a corollary of N12, conditional
on the same premises. Route 1B shows which reading of the budget it needs: the reading with
multiplicity.

## Literature (read first)

- **N_H is a free parameter of the gauge theory.** Branco, Ferreira, Lavoura, Rebelo, Sher, Silva,
  *Theory and phenomenology of two-Higgs-doublet models*, Phys. Rep. 516 (2012) 1. The usual
  arguments for one doublet are minimality and natural flavour conservation (Glashow–Weinberg, Phys.
  Rev. D 15 (1977) 1958; Paschos, ibid. 1966). Neither is a derivation.
- **ρ = 1 at tree level for any number of doublets** (Veltman 1977; Branco et al. §2), so the
  custodial ρ parameter does not fix N_H. This is the field-theory version of the remark under route 2.
- **Scalars do not contribute to gauge anomalies** (Adler 1969; Bell–Jackiw 1969). Witten's SU(2)
  anomaly (Phys. Lett. 117B (1982) 324) counts fermion doublets. In supersymmetry the higgsinos force
  an even number of doublets, but that is a statement about fermions, and QOU has no superpartners.
- **Unification does not select N_H = 1.** The SM one-loop couplings do not meet, and the B-test of
  Giveon–Hall–Sarid (1991) fails at N_H = 1. A real unification argument would therefore point *away*
  from N_H = 1. The F18 triangle is not a unification test: its weights are `−(1,1,1) × B(3,1)`
  (`ntable-fit-audit-2026-12-25/verify.md` claim 2; Lean `f18_old_triangle_tautology_exposure` on main).
- **Torus-link genus.** The fibre of `T(p,k)` is the Milnor fibre of `x^p − y^k`, with
  `χ = p + k − pk` and `gcd(p,k)` components, so `2g = pk − p − k + 2 − gcd(p,k)`. Sources: Milnor,
  *Singular points of complex hypersurfaces* (1968); Rolfsen, *Knots and Links* (1976).
- **Higgs doublet and custodial bidoublet.** Φ = (H̃, H) is *one* doublet written as a 2×2 (quaternionic)
  matrix (Sikivie–Susskind–Voloshin–Zakharov, Nucl. Phys. B173 (1980) 189). A second doublet is a second
  Φ₂, not a splitting of Φ.

## Corpus checked (corpus-grep-checklist)

- F18 row (line 96), F21 row (line 99), the retirement table (line 142), and the N12, N34 and N37 rows
  of `intro-named-choices.md`; the F18 entries in `intro-named-choices.ts` (status 2026-12-24).
- Owner rulings 2026-12-20 (N12 restated: count three and maximality chosen; distinct genera no longer
  assumed), 2026-12-24 (F18 flat slice retired, later reopened), 2026-12-26 (T(2,8) carries the
  doublet; h is its A₊ part).
- `docs/audits/2026-12-25-f18-noncircular-flat-eft-audit.md` and Lean
  `F18NonCircularFlatEftSelectionBridge` (on main). That audit already gives the Λ(W ⊕ V) slot count
  (`f18_noncircular_exterior_lambda5_unique_higgs_slot`) and calls it non-circular. **This audit
  disagrees in part** (see route 2): the count is correct, but it bounds N_H only under the premise that
  the scalar is the V summand of the single generating object. The audit does not state that premise.
  The "F21 lock" there forbids splitting the one bidoublet Φ, which says nothing about adding a Φ₂.
  The operator-budget argument `2P(N_H) = N_H²(N_H² + 3)` is minimality, not derivation.
- `EWEulerBudget.lean` (budget on the *set* of genera, an initial segment `{1..m}` with sum 6);
  `EWQuotientFibreTilingN12.lean` (tiling pieces, which count with multiplicity); PR 19909
  `EWHiggsTorusLinkTripletReduction.lean` (`triple_of_maximiser`, `slots_forced`; not on main, not
  imported, so the needed lemma is restated here) and its audit
  (`/mnt/project-files/odi6-triplet-2026-12-26/`); Higgs-carrier criterion audit
  (`/mnt/project-files/higgs-carrier-2026-12-26/`).
- The corpus itself has a heavy second doublet `H₂` (the (2,1)-hook doublet at the TeV threshold,
  `two-stage-weinberg-chiral-threshold-comparison.md`, `coupled-qou-beyond-sm-predictive-system.md`,
  `F18UVDimensionSixMicroscopicMatching`). **Tension:** under route 1, `H₂` cannot be an electroweak
  carrier inside the budget. It has to sit outside the sub-saturating two-component sector. Otherwise
  route 1 and the UV sector contradict each other. The owner should know about this. Nothing is changed here.

## Preregistration

[`PREREGISTRATION.md`](../../computations/probes/f18_higgs_doublet_count/PREREGISTRATION.md), committed
as `a29d883816c` before the probe or the Lean file existed. It records the expected verdict for every
route, the probe checks P1–P5, and what would refute them.

## Results

Probe: **11/11 checks as preregistered** (`f18_higgs_doublet_count_probe.out.txt`, witness
`f18-higgs-doublet-count.witness.json`). Lean: single-file `lean -DautoImplicit=false` (v4.24.0,
lean-direct), exit 0, no warnings, no `sorry`. `#print axioms` gives ⊆ {propext, Classical.choice,
Quot.sound}, and `count_free_maximiser_is_three_three` uses none. Every preregistered verdict hit.
There was no miss and no deviation.

### Route 1A — count three (restated N12)

- `window_bound`: `2g ≥ (p−1)(k−2)`, so genus ≤ 3 with `2 ≤ p ≤ k` forces `k ≤ 8`. Probe P1: the
  torus links of genus 1 to 3 are `T(2,3..8), T(3,3), T(3,4), T(4,4)`.
- `third_carrier_cases`: given W = T(2,4) and Z = T(2,6) with total genus 6, the third carrier is
  `T(2,7), T(2,8), T(3,4)` or `T(4,4)`.
- `doublet_third_carrier`: a carrier with `2N` components carries N doublets (one component per weight
  of V). The doublet carriers are `T(2,8)` (N = 1) and **`T(4,4)` (N = 2)**.
- `two_component_forces_one`: with the two-component rule the third carrier is T(2,8) and N = 1.
- `t44_two_doublets_admissible`: the rule is needed.

So count three does not by itself give N_H = 1. The work is done by N12's two-component rule (N26's
one strand per constituent, applied to the rank-two V). Note also that count three is chosen as
"{W, Z, H}", so on this route N_H = 1 is exactly as strong as N12. It is not circular in the
survey's sense, because no SM row and no β-slope is used.

### Route 1B — budget with multiplicity

- `multiplicities_all_one`: three species with pairwise distinct positive genera, each present, and
  `n_W g_W + n_Z g_Z + n_H g_H = 6` give `n_W = n_Z = n_H = 1`. **No count three, no maximality and no
  window.** `genera_initial_segment`: the genera are then ≤ 3, so they form {1, 2, 3}.
- `no_fourth_carrier`: three distinct positive genera already sum to ≥ 6, so any further carrier,
  whether a new species or a second copy of the doublet's carrier, breaks the budget.
- `set_budget_blind_to_copies`: read on the set of genera (as in `EWEulerBudget`), a second T(2,8)
  copy costs nothing. Probe P3: the multiplicity reading has the single solution (1, 1, 1); the set
  reading allows n_H = 2.
- `count_free_maximiser_is_three_three` (probe P4): if the count is dropped and maximality kept, the
  maximiser over partitions of 6 with parts ≤ 3 is {3, 3} (Lucas total 4414 > 2576). That is two
  genus-3 carriers and no W or Z. So maximality cannot stand in for the count. The budget with
  multiplicity, plus species-distinct genera, can.

Premise left: **the genus budget counts carriers with multiplicity**, i.e. the carriers' quotient
fibres tile Σ₄. The odi6 audit already lists the total 6 as underived, for the same reason. Distinct
species → distinct genera is the dictionary's injectivity (a knot type is a particle type, and on
two-component sub-saturating torus links the genus fixes the knot). The 2026-12-20 restatement dropped
distinct genera at the *carrier* level. This route needs it only at the *species* level, which is weaker.

### Route 2 — multiplicity of V

- Schur, the custodial bidoublet Φ = V_L ⊗ V_R ≅ End V ≅ ℍ, and its unique invariant line η fix the
  *type* (1,2)_{1/2} and the vacuum direction *inside* one doublet. For a second copy,
  `Hom_G(V, V ⊕ V) ≅ R²`. Multiplicity is free, so this route **fails** as a bound. The same holds for
  the F21 lock on main: it forbids splitting Φ, not adding Φ₂.
- `lambda5_doublet_plus` (probe P5): in Λ^*5 exactly two states have one weak strand and 6Y = +3, and
  both are colour singlets. That is one doublet. `lambda5_doublet_minus`: one doublet at 6Y = −3 (the
  lepton doublet in Λ⁴5). The doublet multiplicities by 6Y are +3: 1, +1: 3, −1: 3, −3: 1.
- This agrees with the count on main, but it bounds N_H only if **the scalar is the V summand of the
  single generating object 5**. Λ^*5 is the exterior algebra of one generation of fermions. Under
  N37 its 6Y = +3 doublet sits in the odd (charge-conjugate) part, at the place of the anti-lepton
  doublet. Reading that slot as a scalar, once and not once per generation, is a premise. If each
  generation carried its own copy, the same count would give N_g. N12 already states this premise in
  part ("a colour-singlet chiral Yukawa scalar transforms in V ⊂ 5"). That fixes the type. The
  multiplicity clause is what is missing.

### Route 3 — axiom 3(b)

`fibre_rank_forces_one`: `2N ≤ 2` and `N ≥ 1` give `N = 1`. This bites only if all N doublets are
summands of the fundamental fibre `V = τ(V_f)`. Then N_H = 2 would mean `rank V = 4`, and the vacuum
algebra `R⟨V⟩/(η)` would not be Noetherian (`prop:transcription-fibre-rank-two`). A second doublet added
as a *separate* generator with its own coform passes 3(b) on its own. Conditional on the same premise
as route 2.

### Route 4 — anomalies and hypercharge

`anomaly_ignores_scalars`: the cubic anomaly over the fermions of a field list does not change when
scalars are appended. `higgs_copies_anomaly_neutral`: any number of (1,2)_{1/2} scalars adds nothing.
`one_generation_anomaly_free`: the four one-generation sums (Y³, Y·SU(2)², Y·SU(3)², Y·grav) vanish in
6Y units. Y_H is fixed per doublet by Yukawa invariance. **Fails**, as preregistered, and is not claimed.

## Minimal premise

N_H = 1 follows from N12 plus **one** of:

- (1A) the two-component rule for every electroweak carrier (already in N12 via N26), with count three; or
- (1B) the genus budget read with multiplicity (tiling), with species-distinct positive genera. This
  needs neither count three nor maximality, and it derives count three.

The routes through 5 / 3(b) need a different premise: "the scalar is the V summand of the single
generating object". The corpus does not state it as such.

## Suggested card options (no change applied)

1. **Reword F18 as a corollary of N12 (route 1A).** "N_H = 1 follows from N12: with W, Z on two of the
   three carriers and the two-component rule, the third is T(2,8), which carries one doublet; without
   the rule T(4,4) would carry two (Lean `F18HiggsDoubletCount`)." Status *Conditional on N12*. Drop the
   triangle and the "27 rows" clause.
2. **As 1, and record route 1B in N12.** Note that read with multiplicity, the genus budget gives every
   multiplicity 1 and count three, so N12's "count three" could become "the budget counts carriers
   with multiplicity". That is an N12 math change and needs its own card.
3. **Cite route 2 (Λ^*5) with its premise stated.** Make F18 "Conditional on: the scalar is the V summand
   of the single generating object". This corrects the 2026-12-25 audit's "non-circular" wording.
4. **Keep F18 open** and replace "circular" with the minimal premise above.

Recommended: option 1. It is the smallest change, it uses only rulings already made, and it states
exactly what is still chosen. Separately, the H₂ tension under route 1 should be put to the owner.

## Checks

- lean-direct (v4.24.0) on `F18HiggsDoubletCount.lean`: exit 0, no warnings. No scratch oleans were written.
- `bash scripts/kg-update-check.sh --check`: PASS (6527 siblings up to date).
- `python3 scripts/strangler-ratchet-diff.py --base origin/main`: clean vs `af9fcdae14` (16 ratchets).

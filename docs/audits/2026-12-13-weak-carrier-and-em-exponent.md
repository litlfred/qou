# Weak carrier T(2,4) versus T(3,5), and the EM exponent a (beans qou-odi6, qou-ov94), 2026-12-13

Scope (a). Nothing wired, no row changed, no Derived claim. No measured value enters a computation or a Lean
statement. Preregistration committed before any probe ran:
[`computations/probes/sm_gap_odi6_ov94/PREREGISTRATION.md`](../../computations/probes/sm_gap_odi6_ov94/PREREGISTRATION.md).
Every preregistered prediction held (E1 to E6, W1 to W4).

## Literature first

- Jimbo 1986 (`jimbo1986`): the Hecke-normalised gl(n) R-matrix on the fundamental is diagonal `q` on
  `e_i ⊗ e_i` and `1` on `e_i ⊗ e_j`, plus the off-diagonal `h` term.
- Kirillov–Reshetikhin 1990 (`kirillov-reshetikhin1990`), Chari–Pressley 1994 (`chari1994guide`): the
  universal R-matrix carries the Cartan factor `q^{(λ, μ)}` for an invariant form; the scale of the form is a
  normalisation.
- Georgi–Quinn–Weinberg 1974 (`georgi-quinn-weinberg1974`): `sin²θ_W = tr T₃²/tr Q² = 3/8` over any complete
  SU(5) multiplet.
- Rolfsen (`rolfsen`): a braid closure has one component per cycle of the braid's permutation.

## qou-ov94: the exponent a in q^{a Q₁Q₂}

**Result.** Define the EM factor as the component, along the charge line, of the Cartan factor `q^{(λ,μ)}` in
the orthogonal decomposition for the trace form of the braided representation. Then
`a = 1 / tr_rep(Q²)` per crossing (twice that per full twist). This is a theorem once the representation is
named (`projection_identity`, ring-first, no division).

| trace domain | tr Q² | a per crossing | tr T₃²/tr Q² |
|---|---|---|---|
| V alone (gl(2), leptons) | 1 | **1** | — |
| fundamental 5 = V ⊕ W* | 4/3 | **3/4** | 3/8 |
| one chiral generation | 16/3 | **3/16** | 3/8 |

The charges on the 5 are the ones `HyperchargeInputs` forces up to sign; `a` is even in `Q`, so the sign does
not matter. The ratio 3/8 (the corpus tree value of `sin²θ_W`) is the same on the 5 and on a generation, so 3/8
does not fix the domain. `a` does depend on it.

**The three readings of probe t1 (PR 14062) collapse.** A2 = 8 (per `T₃T₃`) and A3 = 2 (per `hh`) are one
reading in two units (`h = 2T₃`), and both are the whole gl(2) diagonal factor, central part included; the
traceless sl(2) part is half of it. A1 = 1 is the exponent of `q` in `p₊[2] = q`, which carries no charges, so it is
not a value of `a` at all. So there is no three-way disagreement; there is one undetermined normalisation.

**Reduced to one premise.** *Which representation's trace form normalises the Cartan factor.* If the braided
fundamental is the rank-5 object `V ⊕ W*` of N34/N46, then `a = 3/4`, the same trace form that gives the tree
`3/8`. If only the doublet `V` is braided, `a = 1` on leptons. This premise is a free factor (the N-table row F8,
restated). The obstruction named in issue 14060 (identifying `Q` with a Cartan weight) is not the obstruction:
`Q` is a diagonal operator on the 5 by construction, hence in the Cartan of gl(5).

Files: probe [`em_exponent_trace_form.py`](../../computations/probes/sm_gap_odi6_ov94/em_exponent_trace_form.py)
([output](../../computations/probes/sm_gap_odi6_ov94/em_exponent_trace_form.out.txt)); Lean
[`QOU/StandardModel/EmExponentTraceForm.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/EmExponentTraceForm.lean)
(`projection_identity`, `a_on_five`, `ratio_three_eighths`, `a_on_V`, `a_on_generation`, `a_depends_on_domain`;
lean-direct exit 0 with `-DautoImplicit=false`, `#print axioms`: propext, Classical.choice, Quot.sound only).

**Not shown.** That the braided fundamental is the 5 rather than `V`; that the EM factor *is* the charge-line
component (it is the natural definition, and the corpus has no other). No α number moves: no row reads `a`.

## qou-odi6: the weak carrier

**Result.** The W word `σ₀⁴ ∈ B₂` closes to `T(2,4)` with two components; `(σ₀σ₁)⁵ ∈ B₃` closes to `T(3,5)` with
one (`wPerm_eq_one`, `t35Perm_cycleType`). Component count is invariant under closure and Markov moves, so no such
moves relate them. Under the N12 carrier rule (each electroweak particle is a two-component link, audit
2026-12-12-n12-carrier-reduces-to-two-components), `T(3,5)` cannot be an electroweak particle carrier, and
`W = T(2,4)` stands.

**Consumers of T(3,5).** `ACCURACY.md` names `T(3,5)` on zero lines. Its numbers enter the corpus in two places:
the `[10]_q` tree coefficient of `α_EM` (weights `(1, 0, −1)`, symmetric minus antisymmetric,
`T35TenLinchpinFromH3.lean`), and the weak-vertex trace `W(q) = q²(q¹²+q⁸−1)/(q²+1)²`, which no scored row reads
(the amplitude sentence was withdrawn 2026-09-04). So its only number-bearing role is electromagnetic.

**Two labels.** 45 blocks have a line naming `T(3,5)` beside "weak" or "beta" (force-knot table, Bring chapter,
dictionary, half-life blocks); one block, `electroweak-higgs-torus-link-triplet`, calls `{T(2,9), T(3,5)}` the
"EM/strong sector". The census is line-level and coarse; the list is in the probe output.

**Reduced to one premise.** *T(3,5) carries the weak label as a role (the genus-4 partner of T(2,9) in the
force-knot table), not as a carrier of any weak number; the weak boson is T(2,4).* That is already inside N12's
wording ("the reading of the weak carrier T(3,5) ... does not fit"); this audit gives it the proof and the
consumer census. The label clash with the triplet block is an author wording decision.

Files: probe [`weak_carrier_census.py`](../../computations/probes/sm_gap_odi6_ov94/weak_carrier_census.py)
([output](../../computations/probes/sm_gap_odi6_ov94/weak_carrier_census.out.txt)); Lean
[`QOU/StandardModel/WeakCarrierComponents.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/WeakCarrierComponents.lean)
(`wPerm_eq_one`, `t35Perm_cycleType`, `t35_connected`, `w_ne_t35_components`; lean-direct exit 0, standard axioms only).

**Not shown.** A selection principle for the triplet (C1 of the triplet block) and an instance of
`EWHiggsTorusLinkTriplet`; both stay open.

## Owner ruling (2026-12-13 12:45Z)

Card tap, verbatim option: *"The 5 = V ⊕ W* (a = 3/4)"*. The trace form of the fundamental `5 = V ⊕ W*`
normalises the Cartan factor, so `a = 3/4` per crossing. This is a named reading (N-table F8), not a
derivation; no row reads `a`, so nothing moves. Recorded in `docs/coordination/owner-rulings.md`.

## Consistency of the ruling with the other channels (2026-12-13, after the ruling)

The trace form of the `5 = V ⊕ W*` restricts to the trace form of `V` on the `V` block and to that of `W*`
on the colour block. So a Cartan generator supported on one block has the same norm on either domain:
weak isospin `T₃` (norm 1/2 on `V` and on the `5`, `t3_norm_domain_independent`) and the colour Cartan
generators (`colour_norm_domain_independent`). The weak reading at `z_2` and the colour exponents of
catalogue test T2 (computed on `W` of rank 3) therefore do not move under the ruling. Only the charge `Q`,
which spans both blocks, sees the domain (`charge_norm_domain_dependent`). So the ruling adds no tension
with the 2026-12-12 "each channel at its own fundamental" reading: the EM channel's own fundamental is the
`5`, the smallest representation on which `Q` acts with the corpus charges.

## Owner ruling (2026-12-13 13:54Z): T(3,5) label

Owner chose "Keep 'weak' as a role label" (card `cmsg_011bkBLBMGfXd4kzKFRJBWKuFRgnoc9X7uBW2UJeEFBFj9`). T(3,5) stays the saturating weak-vertex carrier as a role; it is not an electroweak gauge boson, since its closure has one component and N12 requires two. The only content change is the triplet block's hypothesis wording, "EM/strong sector" to "saturating force carriers". The ~45 blocks that call T(3,5) weak are unchanged.

# τ lepton: should the row adopt the open-strand premise? Decision memo (F3e, 2026-12-01)

Front F3e (epic `qou-mfx2`). Owner (2026-12-01, verbatim, relayed by the lead):
- *"explore two queions - pros/cons/options/reocmmendations/derivation paths/"*;
- *"q-version of 2/3 we can prove?"*;
- *"impact on mass formula -- ordinary trace on the open three-strand space, not the closed-link Markov trace. or is mass sum of two traces?"*;
- *"impacts to provisionally adopt huilber-space trace? how would you do, what outsladning? how derive fully?"*;
- *"this is like eigenvalues for a multidim mass functopr that collapses in archimedian?"*.

Governing rule (owner, #10604): *"formalize first.... only reduce fittings from here on out.. do not add"*.

**Formalised first.** Lean files, sorry-free, standard axioms only:
- `QOU/StandardModel/OpenStrandTraceUniqueness.lean` (#10601);
- `QOU/StandardModel/KoideQVersion.lean` (this memo).

## 1. Current state, and what the premise does

- **The row.** m_τ/m_e = `3477.442306` (+0.92σ CODATA, +0.44σ PDG). It is the classical Koide resolvent Q = 2/3 welded to (m_e, m_μ^QOU). Its status is Conditional.
- **The condition**, narrowed step by step:
  - `KoideTopologicalProtectionHypothesis`;
  - narrowed to `UntwistedYukawaProjectorBridge`: the root-mass vector u balances ‖3P_std u‖² w_s = ‖3P₁ u‖² w_m, with the untwisted projector traces as w;
  - narrowed again (#10601) to the premise **"the generation weight is tracial on all of End(V₁^⊗3)"**. Under it, `tracial_eq_smul_trace` makes the weight the ordinary trace, and `tracial_weight_balance` gives w_s = w_m.
- **What the premise does.** It fixes Q = 2/3 at every q, so the τ value is exactly classical Koide. Without it, the natural closed-link weight gives a different, falsified Q (§4).

## 2. One functional, three weights: the owner's "eigenvalues of a mass functor"

- **One family.** Every candidate is W ↦ tr(X·W) on End(V₁^⊗3), with X diagonal on the Schur–Weyl sectors λ ∈ {(3), (2,1)}. The sector eigenvalue is the per-sector weight. The Koide balance then gives, for any weights (`koide_from_weights`, `koide_Q`):

  Q = ‖u‖²/S² = (w_s + w_m)/(3 w_s).

- **The three weights:**

| Weight X | sector weights (w_s, w_m) | Koide Q(q) | Q at q = 1 | Q at q₀ |
|---|---|---|---|---|
| X = 1: untwisted, open strands | (4, 4)·D₃, the ranks | **2/3** (`koide_untwisted`) | 2/3 | 2/3 |
| X = K₈(q): pivotal / Markov, closed links | ((q²+1)(q⁴+1), 2q²(q²+1))·D₃ | **(q²+1)²/(3(q⁴+1)) = [2]_q²/(3[2]_{q²})** (`koide_pivotal`, `koide_pivotal_qint`) | 2/3 | 0.659538 |
| τ₀ / Molien: the ruled colour measure (F12i) | (1, 2Q(1+Q)), Q = q² | **(1 + 2Q + 2Q²)/3** (`koide_molien`) | **5/3** | 2.167 |

- **The q-version of 2/3** is Q(q) = [2]_q²/(3[2]_{q²}).
- **The split from 2/3 is exact** (`koide_pivotal_split`):

  Q(q) − 2/3 = −(q² − 1)²/(3(q⁴ + 1)).

  At q₀ this is the −1.07 % that `KoideFiniteQSectorDriftExclusion` excludes at −1402.6σ.
- **Collapse at the classical point.** `pivotalK_8_at_one`: K₈(1) = 1, so the untwisted and pivotal functionals coincide at q = 1 and both give 2/3. In the owner's words, this is the multidimensional mass functional collapsing at the archimedean point. It splits at q₀ by exactly the term above.
- **τ₀ / Molien does not collapse onto them.** At q = 1 it weights the sectors by (f^λ)², the regular representation of H₃, not by dim W_λ · f^λ. It also puts weight on the sign sector (1,1,1), which V₁^⊗3 does not contain, so it is not of the form tr(X·) on End(V₁^⊗3) at all.

## 3. "Is mass a sum of two traces?" (structural statement, not a proposal)

The corpus already uses two different weights:
- the mass trace, which is the convention-D Markov trace (X = K, closed links);
- the colour measure, which is Molien = τ₀ (F12i; ruled 2026-09-05; extended to the slot 2026-12-01).

A Koide-compatible generation weight would be a **third**, X = 1, which is in neither: it is not Markov at any z, and it is not τ₀. So the honest structural answer is that mass is not a sum of two traces. Koide asks for a third weight, and that weight coincides with the mass trace only at q = 1.

## 4. Derivation paths: which could make the untwisted trace forced? (tested; formalise-first)

| Path | Result | Formal |
|---|---|---|
| Molien / τ₀ (F12i), the ruled colour measure | **Refuted.** Q = (1 + 2Q + 2Q²)/3: 5/3 at q = 1, 2.17 at q₀. Wrong at every real q ≥ 1, and not representable on End(V₁^⊗3) (sign sector). | `koide_molien`, `koide_molien_at_one` |
| U_q(sl₂) covariance (the strands' quantum symmetry) | **Selects the opposite.** A weight tr(X·) whose K⁻¹X commutes with E and F is c·K. The untwisted trace is U_q-covariant only at q² = 1. | `uq_covariant_weight_is_pivotal`, `pivotal_eq_scalar_forces` (on V₁) |
| Classical S₃ / GL(V) generation symmetry | **Does not decide.** Invariance makes X sector-diagonal; it does not make the sector eigenvalues equal (both 1 and K₈ qualify). | — |
| Rank protection | **Explains, does not select.** The trace of an idempotent is its rank, constant in q, but only once the untwisted trace is chosen. | corpus `untwisted_projector_rank_forces_koide_all_q` |
| Closure type of the lepton words (e Hopf, μ 4₁, τ 5²₁: all closed links) | **Points to the twisted trace.** Closed-link observables carry the Markov trace (def:mass-identity). | — |
| Full traciality on End(V₁^⊗3) (the remaining premise) | **Would force it** (`tracial_eq_smul_trace`), but no corpus statement supplies it. Equivalently, the generation weight must be invariant under all of GL(8), i.e. blind to the quantum group. | #10601 |

- **Outstanding for a full derivation.** One would need a reason why the generation norm is not U_q-covariant, i.e. why the generation index is not a strand index carrying the quantum symmetry.
- **The only structural lead** is that the classical point is where the quantum symmetry trivialises. That is not a derivation at q₀; it is the original "q → 1 protection" in other words.
- **No existing ruling covers it.** The Molien ruling's scope does not include it: the Molien measure gives the wrong Q.

## 5. Options

| Option | Pros | Cons | Status of the τ row |
|---|---|---|---|
| **(a) Adopt the premise**, row read as Selected | Q = 2/3 becomes an exact consequence. Lean is ready (an instance from a premise class plus `tracial_weight_balance`). | **Blocked by the rule** "only reduce fittings … do not add" (#10604): it adds a choice. The premise was isolated after the twisted trace failed against measurement (the anti-fit concern), so honestly it reads Selected. It also contradicts the strands' U_q covariance (§4). | Selected (worse than Conditional on the derivation axis) |
| **(b) Keep Conditional** on the sharpened premise | Adds nothing. The reduction and all negatives are recorded. It is honest and complies with the new rule. | The τ row stays Conditional. | Conditional (unchanged) |
| **(c) List it in `rem:mtower-assumed-principles`** as a relaxable, underived principle (F9's remark) | It makes the premise visible as a stated assumption, as the 2026-12-01 "relaxable rulings" rule asks. | It is a paper prose edit (needs a card). It must not change the status. | Conditional |

**Impact if (a) were adopted anyway** (for completeness; nothing is changed):
- **Blocks** that state "conditional on Koide", in prose or tables:
  - `conj:lepton-mass-tower-canonical`;
  - `prose:sm-params-lepton-masses`;
  - `rem:m-tau-knot-prediction`;
  - `observations/terminal-resolution-cz`;
  - `predicted-spectra/topology-geometry-boundary`;
  - `introduction/intro-overview-key-results`;
  - `introduction/intro-sm-26-parameters`;
  - three tables (`mass-comparison-table-table1-data`, `building-block-knots-table7-data`, `master-atlas-particles`).
- **ACCURACY:** the τ row moves from Conditional to Selected.
- **Lean:** a premise class `GenerationWeightTracial` and an `UntwistedYukawaProjectorBridge` instance built from it.
- **`rem:mtower-assumed-principles`:** one new entry.

## 6. Recommendation

**(b) Keep the row Conditional, and record the formal results** (§2–§4) as the state of the question. Optionally also do (c), listing the premise as a relaxable, underived principle, by card.

Under the owner's "only reduce fittings, do not add" rule, (a) is not available. All three derivation paths through existing structure fail:
- the Molien ruling gives the wrong Q;
- the quantum symmetry selects the twisted trace;
- the classical symmetries do not decide.

The positive results are new and exact: the q-version of 2/3, Q(q) = [2]_q²/(3[2]_{q²}); its split −(q²−1)²/(3(q⁴+1)); and the collapse at q = 1. They are worth stating in the paper as the precise form of the Koide condition, by card.

## Owner decision

Owner card answer (2026-12-01): *"Keep Conditional, record (Recommended)"*. The τ row stays Conditional; this memo and `KoideQVersion.lean` are the record. Nothing is added.

## 7. Fibre-functor test (lead, from the owner's "push the states viewpoint … categorically")

Lean: `QOU/StandardModel/KoideFibreDimension.lean` (sorry-free).

- **Q depends only on the dimension d assigned to V₁.** A multiplicative dimension state gives the sectors of V₁^⊗3 = V_{3/2} ⊕ 2V_{1/2} the weights (d³ − 2d, 2d). Hence (`koide_from_dimension`)

  Q = d²/(3(d² − 2)),

  and Q = 2/3 ⇔ d² = 4 (`koide_two_thirds_iff`).
- **Three states, one formula:**
  - **The paper's fibre functor τ** (`ex:terminal-morphism-brings`: exact, faithful, monoidal, into Vect_k), with dim τ(V_{1/2}) = 2 (`prop:spin-labels`), gives **Q = 2/3** (`koide_fibre_two`). Its dimension state is the ordinary trace on End_Vect(τ(V₁^⊗3)) = M₈. That trace is tracial there, and it is the unique tracial state there (`tracial_eq_smul_trace`).
  - **The pivotal dimension d = [2]_q** reproduces the corpus K₈(q) weights (`pivotal_weights_from_dimension`), and with them the q-Koide.
  - **A Bichon / Etingof–Ostrik fibre functor with dim n** gives n²/(3(n² − 2)), which equals 2/3 only for n = 2.
- **What this settles.** dim τ(V) = 2 is exactly the condition for 2/3, and the paper's τ has it. One caveat: `lem:su2-emergence-dagger-unitarity` states "dim τ(V) = 2 is a hypothesis of this statement, not a conclusion."
- **What it does not settle: which side the generation weight lives on.**
  - The corpus has two canonical states. The category-side pivotal state is defined on End_C(V^⊗3) and is the one the mass formula uses. The fibre-side τ-dimension state is defined on End_Vect(τ(V^⊗3)).
  - The pivotal state does not extend to a trace on the fibre side (`pivotalK_tracial_forces`).
  - So Koide is not "uniquely forced among all traces". It is forced once the generation weight is taken on the fibre (post-τ, Vect) side.
  - **The existing structure that could license that** is the paper's layering, in which observables are post-τ (the "Observable / archimedean (post-τ functor)" layer). The question for the owner is whether that existing layering covers the generation norm. If it does, nothing is added and the row can leave Conditional, with dim τ(V) = 2 as its one cited hypothesis. If it does not, the row stays Conditional.

Owner card answer (2026-12-01, on §7): *"Wait for F12 (Recommended)"*. The row stays Conditional until F12m's classification of states shows whether dim τ(V) = 2 is forced.

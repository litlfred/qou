# The Einstein trace coefficient −½: two routes, and where each stands

2026-12-01, front F12 (epic qou-mfx2). Owner card answers relayed by the M_tower lead: *"Bianchi route
(Rec.),Keep N26 meanwhile (Rec.),Try Palatini = tr(q·R_∫)"* and then *"Record (Rec.),Lean the
variation,Register identification"*. This is a record. No value changes.

`prop:variational-equations` postulates the categorical Einstein equation
R_∫ − ½ tr(R_∫) id_A = T_q. Two routes to its coefficient −½ are on record.

## 1. Palatini route: derived, given two named choices

| step | status | where |
|---|---|---|
| ε–ε contraction: Σ ε_{abcd}ε^{fbmn}R^{cd}_{mn} = 2δ^f_a Scal − 4 Ric^f_a | proved (Lean) | `QOU/Gravity/PalatiniTraceReversal.lean`, #10767; `prop:palatini-trace-reversal` item 1 |
| frame variation of ¼ε e∧e∧R = −Σ h^a_f(Ric^f_a − ½δ^f_a Scal) vol | proved (Lean) | `QOU/Gravity/PalatiniFrameVariation.lean`, #10792; item 2 |
| gravity term taken to be the Palatini four-form | named choice N27 | `sec:introduction-named-choices` |
| the categorical gravity term tr(q·R_∫) is that four-form (rank-4 frame with ε; tr_A R_∫ read as Scal; q as normalisation) | named choice N28 | result `computations/probes/gravity/palatini_vs_categorical_result.md`, #10782 |

So given N27 and N28, the left-hand side of the equation is the frame variation of the gravity term,
with coefficient −½. The source T_q is not yet defined as a variation (§2), so the equation itself
remains a hypothesis. Note also that `prop:variational-equations` varies ∫_A, while the Palatini route
varies the frame.

## 2. Bianchi route: blocked on three premises the corpus does not supply

| premise | status | where |
|---|---|---|
| generic algebra: Bianchi + metric term + conservation ⇒ (½ + c)∇Scal = 0 ⇒ c = −½ | proved (Lean) | `QOU/Gravity/EinsteinBianchiHalf.lean`, #10781 |
| a definition of T_q (a formula, or a variation with a stated parametrisation of δ∫_A and a pairing) | **missing**: T_q is an abstract field | `docs/audits/2026-12-01-tq-conservation.md` §1 Q1, #10783 |
| a symmetry that moves the trace (outer derivation of End(A)); inner derivations fix c not at all | **missing**; the inner-derivation negative is proved | #10781 (E1); #10783 (obstruction lemma) |
| a categorical contracted Bianchi identity for R_∫ | **missing**: conditional only | #10781 (E2) |

## 3. What this changes

Nothing numeric. `prop:variational-equations` now cites both choices and says the source T_q is not
yet defined as a variation; its authorNotes record the Bianchi-route blockers.

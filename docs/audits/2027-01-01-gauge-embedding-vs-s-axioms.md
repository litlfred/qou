# Do axioms S0–S2 force the Higgs gauge embedding?

Date 2027-01-01. Research only: no content change, no register change, no PR.
Premise under test: the Higgs gauge embedding proposed by PR 19567 (branch
`claude/gauge-embedding-premise-2026-12-25`) as row "N71" of the register on that branch. On main, the label
N71 now means something else (isospin `F`, coherent with `W`).
Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/GaugeEmbeddingVsSAxioms.lean`
(Mathlib only; on its own, with nothing from `QOU.*` imported).

## Verdict: (b), reduced to (c)

**(b) The premise is still independent.** S0–S2 on main, together with the 12 counted rows, do not imply it.
S0 supplies the gauge action of the strands on every object of `⟨V, W, L⟩`. That includes both candidate
Higgs objects. On one of them the premise holds; on the other it fails (Lean, below). S1 and S2 speak only
of the generation object `𝒢` and the matter object `𝓜`. No field of `QOU.StandardModel.Axioms`
(`strands`, `one_q`, `charged`, `antimatter`, `matter_generations`, `three_generations`) mentions a Higgs
object, `X_H`, or the gauge action on it. None of the counted rows does either. N64 says that gauge actions
appear at quadratic order, and N73 gives the sign of `−μ² H†H` on the Higgs strand. Both models share
everything N73 uses (the doublet `H` and its norm).

**(c) What is left is smaller than the PR's row.** Once S0 is granted, the premise needs no separate
*gauge-action* datum. It reduces to choosing an *object*: which object of `⟨V, W, L⟩` the Higgs bidoublet
`X_H` is.

* `X_H = Res V_{y_H}`, the restriction of scalars of the charged strand `V_y = V ⊗ L^{⊗ y}`. After
  complexification this is `V_y ⊕ V_y^* = (H, H̃)`. Then the gauge action is the strand's own, and the
  embedding holds (`restriction_gaugeEmbedding`).
* `X_H = V_y ⊗ V_y^*`. Then S0's action on the tensor is the commutator action, the hypercharges `y` and
  `−y` cancel, and the embedding fails. The vacuum `η` is a gauge morphism and every gauge mass is zero
  (`isTensor_eq_natural`, `tensor_not_gaugeEmbedding`, `tensor_massless`).

S0 already supplies the one ingredient the PR's interface added by hand, the conjugation `H ↦ H̃`. The pairing
`Λ² V ≅ 𝟙` gives `V_y^* ≅ V_{−y}`, realised as `Φ ↦ Φ j`. It commutes with the weak letters and reverses
hypercharge (`tilde_strandL`, `tilde_strandY`).

### A finding about the current text

On main, `def:higgs-bidoublet-vacuum` *defines* `X_H := A^{(H)} ⊗ A^{(H)*}`. That block sets `C` to be the
custodial category (representations of `SU(2)_V`). There `V_y ⊗ V_y^*` and `Res V_y` restrict to the same
object `1 ⊕ 3`, with the same `η`, `ε` and pairing `t`. So the definition is consistent as written. But if the
same formula is read in the category of S0, where `SU(2)_L × U(1)_Y` acts, it picks the tensor object. That
object is the massless model, and it refutes the premise. The text therefore leaves open which lift of the
custodial `X_H` to the S0 category is meant. That is exactly what the premise, or a reduced row, would fix.
The independence in the PR is the same fact seen from the custodial side: the two lifts share every custodial
datum.

## What a row would say (if the owner wants one)

*Note (2027-01-02): the label "N76 (Higgs object)" proposed below was not used. The owner put the Higgs-object clause in N12 ("Add a clause to N12"), and N76 is now the electromagnetic-coupling choice.*

> **N76** (*Higgs object*). The Higgs bidoublet `X_H` of `def:higgs-bidoublet-vacuum`, read in the category
> of axiom S0, is the restriction of scalars of the Higgs strand `V_{y_H} = V ⊗ L^{⊗ y_H}` (complexified:
> `V_{y_H} ⊕ V_{y_H}^*`, the pair `(H, H̃)`), and not `V_{y_H} ⊗ V_{y_H}^*`; its vacuum `η` is the image of
> the doublet vacuum vector. The gauge action on `X_H` then follows from S0. Rests on: axiom S0, N12, N73.

The next free label on main is **N76**. N72, N74 and N75 are uncounted identifications, and N73 is counted.
The count depends on how the owner classes the row:

* as an active choice: **12 → 13**;
* as an identification, like N12, which it closely resembles (it reads a categorical object as the physical
  Higgs field): **12 stays**, and the identifications go from five to six (N26, N12, N72, N74, N75, N76).

This audit makes no register change. The owner decides on a card.

## Lean (`QOU.StandardModel.GaugeEmbeddingVsSAxioms`)

| Theorem | Content |
|---|---|
| `strandL_skew`, `strandY_skew` | S0's letters on `V_y` (realified) preserve the `Λ²V ≅ 𝟙` pairing |
| `tilde_strandL`, `tilde_strandY` | `Φ ↦ Φ j` commutes with the weak letters and sends hypercharge `b` to `−b` (`V_y^* ≅ V_{−y}`) |
| `tensor_strandL`, `tensor_strandY` | S0's action on `V_y ⊗ V_y^*`, through `Φ ↦ L_Φ`, is `naturalAction`; the hypercharge cancels for every `y` |
| `realified_is_strand` | on `Res V_y` the action is the strand's own, `realifiedAction` |
| `isTensor_eq_natural` | any action whose `X_H` is the tensor object equals `naturalAction` |
| `restriction_gaugeEmbedding` | `XHIsRestriction A → GaugeEmbedding A` (any `CommRing R`) |
| `tensor_not_gaugeEmbedding` | `XHIsTensor A → ¬ GaugeEmbedding A` (over `ℤ`) |
| `tensor_massless`, `restriction_not_massless` | the tensor object is massless; on the restriction, `i` moves `η` |
| `s0_data_gives_both_objects` | all of it over `ℤ`: one set of strand data, two objects, opposite verdicts |

Both actions are terms of the PR's interface `HiggsGaugeAction`, restated field for field (additivity,
homogeneity, the `su(2)` bracket, hypercharge commuting with the weak letters, skewness, custodial covariance),
and share `η`, `ε`, `ε ∘ η = 2` (`copoint_vacuum`) and `vacuum_custodial`.

**Compile status.** Main pins Lean v4.35.0, but only v4.24.0 is installed here. The file was compiled on
its own with `lean` v4.24.0 against the Mathlib v4.24 build in the older checkout
(`LEAN_PATH` = its `.lake/packages/*/.lake/build/lib/lean`). It compiled with no errors and no warnings.
`#print axioms s0_data_gives_both_objects` gives `propext, Classical.choice, Quot.sound` only.
It has no `sorry`, `Matrix`, `LinearMap`, fractions, new axioms or `classical` tactic. It was not built
with `lake` on v4.35 and is not in any import root.

**Scope.** The counter-models live at the classical shadow (`ℍ[R]`, the realified doublet). The statement
that they satisfy S0–S2 is made at the level of the structure: `Axioms` has no field that can see `X_H`, so
any model of `Axioms` (for example `axioms_hold` in `StandardModelOfDatum.lean`) extends by either object.
No joint Lean term pairs `StandardModelOfDatum`'s category with the quaternion shadow, because that needs
the v4.35 QOU build. That joint term is the open step, if a fully formal statement of independence from
`Axioms` is wanted.

## Literature

* **Chamseddine, Connes & Marcolli (2007)**, Adv. Theor. Math. Phys. 11, 991–1089 (`library/arxiv-hep-th-0610241v1/`,
  block `prop-sec-014-01`, §3.5). The discrete inner fluctuations are "an arbitrary quaternion valued function
  `H = ϕ₁ + ϕ₂ j`", with `H̃ = jH`. In the proof, the terms `a[D_F, a′]` pair the summand `ℂ` with the
  summand `ℍ` of `A_F = ℂ ⊕ ℍ ⊕ M₃(ℂ)`. So the Higgs is a ℂ–ℍ bimodule element: `SU(2)` acts through `ℍ`,
  and `U(1)` acts through `ℂ` on the other side. That is `Res V_y` (a Hom from the right-handed singlet to the
  left-handed doublet), not `End V`. In noncommutative geometry this choice of object is an *input*: it
  comes from the choice of finite algebra and its representation. This agrees with verdict (c).
* The custodial bidoublet, with `SU(2)_L × SU(2)_R` acting by `L Φ R†`: Sikivie–Susskind–Voloshin–Zakharov
  (1980), Logan (2014), Plantey–Solberg (2024), as cited in `def:higgs-bidoublet-vacuum`.
* `Hom(𝟙, A ⊗ A*) ≅ End A` and Schur's lemma: Etingof–Gelaki–Nikshych–Ostrik (2015).
* The PR branch's audit `docs/audits/2026-12-25-gauge-embedding-premise.md` (literature section) was read
  for the earlier scan. The library text of CCM §3.5 was reread here. arXiv was not reachable from this
  session.

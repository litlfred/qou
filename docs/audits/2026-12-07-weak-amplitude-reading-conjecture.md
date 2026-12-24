# The weak amplitude as the weight-trace functional on the selected V³ elements: the reading as a conjecture, and what is left of the exponent and the normalisation

**Date:** 2026-12-07 · **Bean:** `qou-8ont` (structural gap 8) · related `qou-b7w0`
**Base:** main `e468a209de2` (after PR #12992, reading R2).
**Scope:** a new Lean file and this note. No content block, `ACCURACY.md`, computation or
`QOU.lean` is changed. Measured values appear only in the comparison column of §6.

## 0. Preregistration (written before any computation in §5 was run)

The checks in §5 are exact (sympy rationals, or mpmath at 80 digits). Predictions:

* **P1 (reproduction).** The closed form `|ε| = (q − q⁻¹)·|P(q)|/(3q⁶)`, `P` the palindromic
  polynomial of `tr V³ = −P(q)/q⁶`, times the canonical unit `Λ = m_e(q⁴+1)/((q²−1)(2q−1))`
  (U-1 class unit with the tower factor `q²/(2q−1)`), equals `derived_masses` per-state
  `|ε|·Λ = 0.948344179… MeV` at the proton `q₀` to at least 45 significant digits (the production
  code works at 50). If it does not, the Lean closed form and the scored cell are different objects.
* **P2 (bar weight of a handed factor).** For `u_k = (1+o)^{−k}`, `o = (q−q⁻¹)/(q+q⁻¹)`:
  `u_k(q⁻¹)/u_k(q) = q^{2k}` exactly, for every integer `k`.
* **P3 (θ is blind to k).** `o(−q) = o(q)`, so `u_k(−q) = u_k(q)` for every `k`.
* **P4 (degree counting = bar).** The Laurent span of the per-state `ε` is symmetric
  (`q^{−7} … q^{7}`); multiplying by `u_k` (as `((q²+1)/2)^k·q^{−2k}`) makes it asymmetric by
  `2k`, so symmetric span forces `k = 0`. Degree counting gives nothing that bar does not.
* **P5 (the unit has no bar weight).** `Λ(q⁻¹)/Λ(q)` is not a monomial `±q^m`, because the tower
  factor `q²/(2q−1)` is not bar-homogeneous. So premise R (reversal acts as bar) can be applied
  to the dimensionless functional only, not to the product `|ε|·Λ`.

No candidate factor is scored. No new value is fitted. If any of P1–P5 fails, it is reported
as failed in §5 and nothing downstream is changed.

## 1. Where gap 8 stands after R2

Reading R2 (owner, 2026-12-07 17:10Z, PR #12992) settled the scale side: `|ε|·Λ = m_n − m_p` and
`Q_β = |ε|·Λ − m_e` (`NucleonSplitScale`, `conj:decay-energy-scale`). The scale `Λ` is the
open part of structural gap 2 and is not attacked here. What was left for this bean:

1. the reading in ACCURACY footnotes [8], [9], *"the weak amplitude is the weight-trace
   functional on the selected `V³` elements"*, had no conjecture and no Lean class;
2. the one-sided vertex exponent 2 had been selected after a null;
3. the per-state normalisation `([2]³/3)` was a ruling with no statement of what forces it.

## 2. The reading, stated as a conjecture

Lean: `QOU.Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace`
(`lean/QOU/Nuclear/WeakAmplitudeWeightTrace.lean`), stated on any `R`-algebra `A` (the sector algebra `End(W)` is the intended one),
with no coordinates and no module structure (matrix-to-End strangler, case 1, 2026-12-14). The
state `φ : A → R` carries its homogeneity law as a field. Its six fields are the reading:

| Field | Content | Source of the field |
|---|---|---|
| `cartan_proton`, `cartan_neutron` | `K^{⊗3}` acts as `q` on `W_p = (2,1)` and as `q⁻¹` on `W_n = (1,2)` | Cartan weights of the two sectors |
| `state_smul`, `state_tracial`, `state_unital` | the sector reading `φ` is a state on `End(W)`: linear, `φ(AB) = φ(BA)`, `φ(1) = 1` | per-state ruling, owner 2026-12-05 01:43Z |
| `amplitude_eq` | `ε = φ(K^{⊗3} M_n) − φ(K^{⊗3} M_p)` | N33 (owner 2026-12-04), convention D |

The selected elements `M_p = V³|_{W_p}`, `M_n = V³|_{W_n}` (C2, reading 3, ruled; transported to
all `k` in `2026-12-04-flavour-c1-labelled-trace.md` §6) are parameters of the class. Two facts
about the coordinate realisation `W = R³` are proved on main and enter the theorems below as
hypotheses, not as fields: the state is `tr/3` (`BetaReadingNormalisation.sector_state_eq`), and
`tr V³ = −P(q)q⁻⁶` on both weight spaces (`NucleonWeightSpaceTwoTerm.trace_borromeanV3A/B`).
Keeping that step out of the module keeps `Matrix` and `Module` out of it (matrix-use and
pre-transcription ratchets).

No normaliser, no unit and no vertex factor is a field. The class is inhabited
(`toyInstance`, on the one-dimensional sector `ℚ` at `q = 2`, with `ε = −1 ≠ 0`, `toy_amplitude`), and C3 (R2) is
inhabited beside it (`toySplitScale`), so neither is vacuous.

### Proposed conjecture block (proposal only, not applied)

> **Conjecture (weak amplitude as the weight-trace functional).** Let `V = σ₁σ₂⁻¹` and let
> `V³` act on the proton weight space `W_p` and on the neutron weight space `W_n` of the
> three-strand representation, with `K^{⊗3}` acting as `q` on `W_p` and `q⁻¹` on `W_n`. The
> weak amplitude `ε` of free-neutron decay is the difference of the sector readings
> `ε = φ(K^{⊗3}V³|_{W_n}) − φ(K^{⊗3}V³|_{W_p})`, where `φ` is a state (linear, tracial, unital)
> on the sector algebra `End(W)`. Then `ε = (q − q⁻¹)·P(q)/(3q⁶)` with
> `P(q) = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1`, and with C3 (R2)
> `Q_β = |ε|·Λ − m_e`.
>
> Lean: class `WeakAmplitudeIsWeightTrace` in `WeakAmplitudeWeightTrace.lean`; consequences
> `amplitude_closed`, `qbeta_of_reading`.

Suggested label `conj:weak-amplitude-weight-trace`, `uses` `def:decay-functional-weight-trace`,
`def:sector-labelled-mass`, `conj:decay-energy-scale`. ACCURACY footnotes [8], [9] would then point
at it instead of reporting a missing block. Both edits need the owner's consent (content blocks,
ACCURACY generator); neither is made here.

## 3. What is proved (Lean, 0 `sorry`, no new axiom)

All in namespace `QOU.Nuclear.WeakAmplitude`. Commutative ring unless stated; `q⁻¹` is
`Ring.inverse q`. `#print axioms`: every theorem uses only `propext`, `Classical.choice`,
`Quot.sound` (`theta_blind`: `propext`, `Quot.sound`; `eq_of_common_inverse`: `propext`).

| Statement | Lean name |
|---|---|
| Under the reading, `ε = q⁻¹φ(M_n) − qφ(M_p)` | `amplitude_eq_weighted` |
| With the state `tr/3` (forced on `End(R³)` by `sector_state_eq`), `ε = third·(q⁻¹ tr M_n − q tr M_p)`: the normaliser is not chosen | `amplitude_eq_trace_third` |
| Closed form `ε = third·(q − q⁻¹)·P(q)·q⁻⁶`, given the selected traces | `amplitude_closed` |
| `3ε = [2]³·(Markov share)`: the reading is the per-state rescaling of the whole-space share and nothing else | `three_amplitude_eq_markov` |
| At `q = 1`, `ε = 0` | `amplitude_classical_zero` |
| The closed form is bar-odd: exchanging `q` and `q⁻¹` negates it | `closedForm_bar_odd` |
| With `NucleonSplitScale` (C3, R2) and `Q_β = Δ_np − m_e`: `Q_β = |closed form|·Λ − m_e` (linear order for `|·|`) | `qbeta_of_reading` |
| `1 + o = q²(1 − o)` for `o(q + q⁻¹) = q − q⁻¹`: the handed weight has bar weight `q²` | `handed_bar_weight` |
| `(1+o)^k = q^{2k}(1−o)^k` | `handed_pow_bar_weight` |
| θ (`q ↦ −q`) leaves `o`, hence `(1+o)^k`, unchanged for every `k` | `theta_blind` |
| Ordered ring, `q > 1`: `(1+o)^k = (1−o)^k` forces `k = 0` (no division used) | `handed_invariant_forces_zero` |
| Premise R (a static factor on a nonzero bar-odd functional keeps it bar-odd) and `G = (1+o)^{−k}` force `k = 0` | `premiseR_forces_exponent_zero` |
| Non-vacuity: instance on the one-dimensional sector `ℚ`, `q = 2`; `ε = −1 ≠ 0`; C3 (R2) inhabited | `toyInstance`, `toy_amplitude`, `toy_amplitude_ne_zero`, `toySplitScale` |

Imports reused: `BetaReadingNormalisation.sector_state_eq` (tracial unital states on `End(W)`
divide by `dim W`), `NeutronStaticReading.static_factor_bar_invariant`,
`SplitScale.qbeta_eq_of_split`, `NucleonWeightSpaceTwoTerm.trace_borromeanV3A/B`.

## 4. What is assumed

* The five fields of `WeakAmplitudeIsWeightTrace`: C2 (reading 3) and the per-state ruling are
  owner rulings; N33 is a named choice (owner 2026-12-04). None is derived here.
* C3 under R2 (`NucleonSplitScale`): the scale `Λ` (U-1 class unit with the tower factor) is
  posited; that is structural gap 2, untouched.
* For the exponent: premise R, that reversal (β⁻ ↔ β⁺, the label swap `n ↔ p`) acts on the
  dimensionless functional as bar. For `ε` itself this is a theorem on the γγ base
  (`FlavourWeightSplit.epsP_bar_eq_epsN`, and `closedForm_bar_odd` here). Applying it to an
  extra factor `G` is the premise.

## 5. Results of the preregistered checks

Run after §0 was written, inline (sympy exact, mpmath 80 digits), code reproduced in §9.

| Check | Prediction | Result |
|---|---|---|
| P1 | closed form × canonical `Λ` = scored `|ε|Λ`, ≥ 45 digits | **held**: `0.94834417939140359752982784973008308267812198200…` MeV from both, relative difference `1.1·10⁻⁸¹` (`Λ` from the formula agrees with `qbeta_e0.canonical` to `2·10⁻⁸¹`) |
| P2 | `u_k(q⁻¹)/u_k(q) = q^{2k}` | **held**, k = 1…4: `q², q⁴, q⁶, q⁸` (also Lean `handed_pow_bar_weight`) |
| P3 | `o(−q) = o(q)` | **held** (difference simplifies to 0; Lean `theta_blind`) |
| P4 | span of `ε` symmetric `(−7, 7)`; `u_k ε` asymmetric by `2k` | **held**: k = 0 `(−7, 7)`, 1 `(−9, 7)`, 2 `(−11, 7)`, 3 `(−13, 7)` |
| P5 | `Λ(q⁻¹)/Λ(q)` not a monomial | **held**: `(2q − 1)/(q(q − 2))` |

At `q₀ = 1.1099785827513808…`: `ε = −0.20865512690375183684`, `Λ = 4.5450317634843190615 MeV`,
`o = 0.10396371005241014568`.

**Unit note (added after the checks ran).** PR #13117, open in a sibling thread, changes the
scored unit to the owner-chosen covariant unit `m_e·[2]²/m_rw·tower`, which gives Q_β 0.765090 MeV
(−2.20 %) and m_n − m_p 1.276089 MeV (−1.33 %). The figures in §5–§6 use the unit on main at
`2f5b3ee839b` and will move when #13117 merges. The structural results are unaffected: the
closed form of `ε`, the forced normalisation and `premiseR_forces_exponent_zero` do not depend
on the unit, and an extra factor `(1+o)^k` multiplies `|ε|Λ` by the same amount whatever the unit.

## 6. The remaining choices

### 6a. Normalisation: removed (given the per-state ruling)

`amplitude_eq_trace_third` shows that once the sector reading is a state, the normaliser is
`1/dim W = 1/3`; there is no further freedom. The alternatives are not states:

| Alternative | Why excluded | Lean |
|---|---|---|
| Markov share `÷[2]³` | not unital (`φ(1) = 3/8` at `q = 1`) | `BetaReadingNormalisation.markovRestriction_not_unital_classical` |
| pivotal sector dimension `3q^{±1}` | gives the zero split | `SectorStateNormalisation` (note), `FlavourWeightSplit.normalised_split_V3_eq_zero` |
| extra `([2]/2)³` (pivot audit, DROPPED item 1) | `φ(1) = ([2]/2)³ ≠ 1`, so not unital | follows from `amplitude_eq_trace_third` |

So the pivot audit's "per-state normaliser counts classically" item is not a dropped factor
under the per-state ruling: a unital tracial reading cannot carry it. It would need a different
premise (a non-unital reading), which is the Markov-type reading the owner did not take.

### 6b. One-sided vertex exponent: removed from the scored chain

Three facts, all proved:

1. θ-parity does not see `k` (`theta_blind`), so the `E0ParityNoGo`-style argument cannot fix it.
2. Degree counting is bar in disguise: `ε` has symmetric span `q^{−7}…q^{7}`; `(1+o)^{−k}` shifts
   one end by `2k` (P4). Symmetric span holds only for `k = 0`.
3. Under premise R, `k = 0` is forced (`premiseR_forces_exponent_zero`), for every `q > 1`.

So nothing proved forces `k = 2`; the proved constraint (premise R) forces `k = 0`, which is what
reading R2 already says in words: a vertex factor governs the rate, not `Δ_np` or `Q`. The exponent
2 is the leg count of `V ⊗ V*` under premises P1–P3 of the 2026-12-06 audit; that reading
survives as a candidate **rate** factor (`τ_n`), where premise R does not apply. P5 shows premise
R cannot be applied to the product `|ε|·Λ`: the tower factor in `Λ` has no bar weight.

Comparison only (not a selection; R2 numbers, `Δ_np = |ε|Λ·(1+o)^{−k}`, `Q_β = Δ_np − m_e`):

| `k` | `Δ_np` (MeV) | vs CODATA 1.293333 | `Q_β` (MeV) | vs CODATA 0.782333 |
|---|---|---|---|---|
| 0 (forced by premise R; scored) | 0.948344179 | −26.67 % | 0.437345229 | −44.10 % |
| 1 | 0.859035647 | −33.58 % | 0.348036696 | −55.51 % |
| 2 (old one-sided column) | 0.778137577 | −39.83 % | 0.267138626 | −65.85 % |
| 3 | 0.704857931 | −45.50 % | 0.193858981 | −75.22 % |

Under R2 every `k > 0` moves both rows further from the data; the old `(1+o)^{−2}` column was
`−0.54 %` only because it multiplied the R1 `Q`. That number is now an artefact of a superseded
reading.

### 6c. The one owner choice left in this bean

**What to do with the labelled `(1+o)^{−2}` comparison rows on `Q_β`, `m_n`, `Δ_np`
(ACCURACY §1c, `derived_masses`/atlas comparison columns).** They multiply `Q` by a factor that
R2 places on the rate and that premise R excludes as a static factor (`k = 0` forced).

| Option | What happens | Cost | Risk |
|---|---|---|---|
| **A (recommended): retire the rows to fsh-guts** with a pointer to `premiseR_forces_exponent_zero`; keep `OneSidedVertexNormalisation` as a candidate rate factor | the scorecard shows only R2 rows; footnotes [8], [9] point at the new conjecture | one generator edit, one fsh-guts move | loses a −0.54 % row that looks good but is R1-based |
| B: relabel the rows "R1-based, excluded on `Q` by premise R under R2", keep them | nothing moves | label edit only | the misleading near-hit stays visible |
| C: leave as is | nothing | none | the rows contradict both R2 and a proved constraint |

If the owner says nothing, nothing changes (C by default). Recommendation A, because the rows
now contradict the ruled reading and a proved result; the leg-count idea is kept where it can
still apply, on `τ_n`.

Not an owner choice in this bean: the scale `Λ` (gap 2) and whether premise R is itself derived
(it is a theorem for `ε`; for an added factor it is the premise).

**Owner ruling (2026-12-07 21:39Z): option A.** The scorecard cells had already been binned the same day
(`fsh-guts/retired-blocks/accuracy/2026-12-07/2026-12-07-vertex-on-q-accuracy-rows.md`); the D3
dependency row now records the retirement and points at `premiseR_forces_exponent_zero`.

## 7. Literature

* Tracial states on a full matrix algebra are unique (the normalised trace): standard, e.g.
  Kadison–Ringrose, *Fundamentals of the Theory of Operator Algebras* II (1986), §8.1; used via
  `CentreAveragingRing.tracial_state_eq`. Not checked as held in `library/`.
* Quantum (pivotal) trace `tr(K ·)` and the weight spaces of `U_q(sl₂)^{⊗3}`: Kassel, *Quantum
  Groups* (GTM 155), §VI.1, §XIV; Turaev, *Quantum Invariants of Knots and 3-Manifolds*, ch. I.
  Not held. Held quantum-trace items cited by the 2026-12-06 audit: arxiv-1204.5807,
  arxiv-1409.1198 (text not reread here).
* Hecke-algebra representations of `B₃` and the Markov (Ocneanu) trace: Jones, *Ann. Math.* 126
  (1987) 335–388. Not checked as held.
* Q-value from masses, rate from the vertex: Fermi (1934); Krane, *Introductory Nuclear Physics*
  (1988) ch. 9. Handedness of the charged current: Feynman–Gell-Mann (1958), Sudarshan–Marshak
  (1958). None fixes an exponent on a mass difference; in the Standard Model the V−A structure
  enters the rate (`ft`), never `Q`.

No held document states the reading of this note; it is a QOU reading.

## 8. Corpus grep

* `"weight-trace functional"`: `ACCURACY.md` ([8], [9]), `2026-12-01-hadron-fitted-anchor-inventory.md`,
  `2026-12-07-weak-amplitude-e0-narrowing.md`, and this note and its Lean file. No block states the
  reading as a conjecture; the definition block `def:decay-functional-weight-trace` states the
  functional, not that the scored amplitude is it on `V³`.
* `WeakAmplitude*` (Lean, `.md`, `.ts`): only the new file. No clash.
* `NucleonElementsAreGammaGammaBase` (C2): `DecayConjectures.lean`; audits 2026-11-27, 2026-12-04
  (flavour-C1 §6 transports the selection to all `k`; red-team D, E), 2026-12-07 pivot audit. The
  new class carries the same selection as fields, it does not duplicate a theorem.
* `frobeniusSelected_ten_unique` (`GammaGammaSdpQBetaBase.lean`), `frobeniusSelected_all_pos_unique`
  (`QBetaSixStrandHaarCatalanSynthesis.lean`): the selection results the C2 fields rest on.
* Normalisation: `BetaReadingNormalisationForced.lean` already proves the state forces `÷3`; this
  note only wires it into the reading.
* Exponent: `OneSidedVertexNormalisation.lean` (`TwoVertexOneSided`, no instance),
  `NeutronStaticReading.lean` (premise R, `(1+o)^{−2}` not bar-invariant). The new result
  generalises the latter from `k = 2` to every `k`.

## 9. Check code (§5)

```python
import sys, sympy as sp
sys.path[:0] = ['computations', 'computations/qbeta']
import mpmath as mp; mp.mp.dps = 80
import derived_masses as dm, qbeta_e0
q0 = dm._q_0(); me = dm.M_E_MEV
P = lambda x: x**12-3*x**10+3*x**8-5*x**6+3*x**4-3*x**2+1
eps = (q0-1/q0)*P(q0)/(3*q0**6)
Lam = me*(q0**4+1)/((q0**2-1)*(2*q0-1))
code = abs(dm.eps_flavour_v3_per_state(q0))*qbeta_e0.canonical(q=q0, m_e=me)
# P1: abs(eps)*Lam vs code; P2-P5 in sympy on o = (q-1/q)/(q+1/q),
# span of (q-1/q)P(q)/(3q^6) * ((q^2+1)/2)^k q^(-2k), and Lam(1/q)/Lam(q).
```

## 10. Not done

* No content block, ACCURACY or generator change (needs consent; §2 and §6c are proposals).
* Premise R is not derived for an added factor; it is the premise (§4).
* The scale `Λ` (gap 2) is untouched.

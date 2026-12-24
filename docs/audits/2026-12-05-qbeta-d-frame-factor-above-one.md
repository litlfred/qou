# Q_β under convention D: where can a factor above 1 enter? (Dec 5 2026)

**Bean:** `qou-cds1` (S1, the Q_β c_k ladder under D). Follow-up to PR #11616 (exact D-frame ladder).
**Lead** (relayed from the accuracy thread, Carl: "pursue all leads and keep trying to derive"): the
C-frame cos factor cannot exceed 1, but the ruled base needs a factor above 1. Find the object
(base, assembly or element) that supplies it.

**Lean:** `QOU/Nuclear/DFrameFactorAboveOne.lean` (any commutative ring, sorry-free, axioms
`[propext, Classical.choice, Quot.sound]`, lean-direct exit 0).
**Probe:** `computations/probes/qbeta_d_frame_factor_above_one_probe.py` → `qbeta-d-frame-factor-above-one.witness.json`
(7/7, exact rationals; q₀ enters only as the located cut, comparison only).

Nothing is wired, no reading is adopted, no ACCURACY.md number changes. The measured `Q_β(n)` is a
comparison column and is used in no test and no choice.

## Literature and corpus first

* The C-frame bound `LadderFactorBound.ladder_lt_of_rungs` assumes every rung lies in (0, 1]. The D
  ladder has positive rungs (`c₂ = 3/2`, `c₃ = 1/2`), so it is outside that premise (red-team E row 16).
* `2026-12-05-qbeta-gap-classical-localization.md` (M4): the gap ×2.236 splits as ×2.041 classical
  (`q = 1`) and ×1.095 flow, and the tower and U-1 act only on the flow.
* `2026-12-04-flavour-c1-labelled-trace.md` §10–§12 (front G) and M6 (#11677): the readings on record
  that change the classical value are the per-state normalisation (`/dim W = 3`) and the weak-current
  loop. The loop is argued to belong on the rate side (g_A), not on Q_β.
* Bar invariance `q ↦ q⁻¹` and quantum integers `[n]` are standard (Kassel, *Quantum Groups*, VI–VII).

## 1. No ladder can supply it

`ladder_at_zero`: every product ladder `∏(1 + c_k x^k)`, rungs of any sign, is `1` at `x = ℏ_q = 0`.
So no ladder, C-frame or D-frame, moves the classical value `Q_β/m_e = 3/4`. On the scored row the
ladder is exactly the flow, `R(x₀)/R(0) = 0.91293` at q₀.

## 2. The scored row splits into a bar-odd flow and a function of [2]

`scored_bar_split`: with `t = [2] = q + q⁻¹` and `s = q² + q⁻²`,

    Q_β/m_e = (q/(2q − 1)) · S(t),    S(t) = −s(s³ − 3s² + 1)/t³.

* `q/(2q − 1)` is the only factor that changes under `q ↦ q⁻¹`. It is the U-1 rung `1/q` times the
  tower `q²/(2q − 1)`. It is `1` at `q = 1` and below `1` for every `q > 1`
  (`bar_odd_gap`: `(2q − 1) − q = q − 1`).
* `S` depends on `[2]` alone. Its zeros are the Φ₁₈ points of PR #11616.

So the only part of the row that could exceed its classical value is `S(t)/S(2)`. On the scored row
it does not (flow 0.913 in total).

## 3. Every reading on record is a bar-invariant multiplier

Written as a multiplier `M` on the scored row (all exact, checked against the q-forms at rational q):

| reading | M | M(q = 1) | row at q = 1 | c₁..c₄ | radius q* | flow at q₀ | Q_β at q₀ (comparison) |
|---|---|---|---|---|---|---|---|
| A Markov `/[2]³` (scored, C1) | 1 | 1 | 3/4 | −1, 3/2, 1/2, −15 | 1.5733 | 0.9129 | 0.34988 MeV |
| B per-state `/dim W` (M6) | `[2]³/3` | 8/3 | 2 | −1, 3, 2, −21/2 | 1.5733 | 0.9279 | 0.94834 MeV |
| C weak-current loop (front G) | `1 − (s+1)/(s³−3s²+1)` | 2 | 3/2 | −1, 13/6, 7/6, −31/6 | 1.7221 | 0.9205 | 0.70554 MeV |
| D other loop order (control) | `−(s+1)/(s³−3s²+1)` | 1 | 3/4 | −1, 17/6, 11/6, 14/3 | none in (0,1) | 0.9280 | 0.35567 MeV |

Measured `Q_β(n)` = 0.78233 MeV (AME, comparison only).

`loop_extra_eq` proves the loop's extra term is `q⁶(s + 1)`, so reading C is a function of `s` alone.
Reading B is `t³/3` by definition. What follows:

* **Rung 1 is universal.** A bar-invariant multiplier has no first-order term in `ln q`, so every
  reading keeps `c₁ = −1`. The leading flow is always the U-1 rung `1/q`.
* **The flow is below 1 in every reading** (0.913 to 0.928 at q₀). The ladder side cannot carry the
  missing factor in any reading on record.
* **The current loop moves the radius.** It cancels the sign flip of `ε_flavour(V³)` at q* = 1.5733.
  The new nearest zero is at q* = 1.7221, and each rung gains 0.236 instead of 0.272.
* All rungs of all four readings lie in `ℤ[1/6]`.

## 4. Answer to the lead

The object that supplies a factor above 1 must change `R(0)`. That means it sits in the bar-invariant,
classical part of the row. It cannot be the ladder, the tower, U-1's refinement or any bar-odd factor.
Combined with M4 §4a–§4d, the places left are:

1. **the assembly**, i.e. the normalisation of the trace: Markov `[2]³` (scored, 3/4) or per-state
   `dim W = 3` (reading B, 2). M6 owns this.
2. **the element**: C1 as it stands, or a current insertion (reading C, 3/2). Front G argues C belongs
   on the rate side.
3. **the unit residue `g(1)`**: a U-1 change, which needs Carl's tap.

The base count `P(1) = −3` is a theorem and does not move. No reading was chosen by its miss, and none
is proposed for adoption here. Each of the three is a core-definition question for Carl's own tap,
through the thread that owns it.

## Reproduce

    python3 computations/probes/qbeta_d_frame_factor_above_one_probe.py      # ~1 min, exact
    lean -s 65536 --root=. QOU/Nuclear/DFrameFactorAboveOne.lean             # in folio/quantum-observable-universe/lean

## 5. The two derivations, side by side (Dec 5, Carl: "Derive the first two, then decide")

Both siblings derived their place. Neither result was chosen or ranked by its fit; the measured value
is shown only so the comparison is complete.

| place | owner, PR | result | premise | classical Q_β/m_e | Lean |
|---|---|---|---|---|---|
| element (current insertion) | front G, #11747 | **derived: the Q-value functional does NOT carry it**; the loop J = N² commutes with the braid and only re-weights blocks by ([2]², 1); on the identity it gives q(3+[3])d, not the sector mass 3qd; it is rate-side (g_A) | adopted N33 + def:mass-identity | stays 3/4 | `QValueNoCurrentInsertion` (`inserted_ne_sector_mass`, `qvalue_functional_is_C1`) |
| assembly (normalisation) | M6, #11717 | **conditionally derived: per-state ÷ dim W = 3**; Markov ÷[2]³ restricted to a sector is tracial but not unital (1_W ↦ 3/8 at q = 1), so it is not a sector state; [2]³ is forced only by stabilisation, which a fixed n = 3 comparison does not invoke | a nucleon mass is a state (linear, tracial, unital) on End(W) — not proved | 3/4 → 2 | `BetaReadingNormalisationForced` (`sector_state_eq`, `markovRestriction_not_unital_classical`) |

Comparison only: under the per-state reading Q_β(q₀) = 0.948 MeV (+21 %), against 0.350 MeV (−55 %)
scored and 0.782 MeV measured. Also proved by M6: per-state readings of V³ lie in [1 − h⁴[3]/2, 1]
(`NucleonSectorCountRigidity`), so the sector cannot change the strong count.

Per-state (÷ dim W) was already chosen for the sector masses on card `cmsg_01CLiYvjTLE97k3bqmy2GDQM47DNt1oPsC1JVWaDYVYv6e` (answered 01:43Z, "Per-state expectation (÷ dim W)"), implemented in PRs #11699 and #11700. M6's result is the derivation behind that choice, and this audit stacks on it. Nothing further is wired here.

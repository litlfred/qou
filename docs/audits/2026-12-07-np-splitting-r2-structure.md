# The R2 neutron–proton cell: where its error lives (2026-12-07)

Thread "Fix the neutron–proton mass splitting". Scope (a), diagnostic: nothing wired, no scored row moves, no content block changes.
Base: main `058e9ff70`, read with draft PR #12992 (owner ruling R2, 17:10Z: the N33 functional is `m_n − m_p`).
Preregistration (pushed before the probe existed): `computations/probes/np_splitting_r2_structure/PREREGISTRATION.md`, commit `3586dbf7a`.
Probe and output: `computations/probes/np_splitting_r2_structure/{probe.py,result.json}` (sympy exact; mpmath at `set_compute_dps()`, proton pin q₀ = 1.10997858275138).
Lean: `QOU/Nuclear/NPSplitR2Structure.lean` (over a commutative ring, denominators cleared; lean-direct exit 0, no sorry, axioms ⊆ {propext, Classical.choice, Quot.sound}, no class, no measured value).
CODATA `m_n − m_p = 1.29333205 MeV` is the comparison target only. Scored R2 cell: `0.948344 MeV` (−26.7 %), so `F_need = 1.363779`.

## Literature and corpus first

* External. The pivotal (quantum) trace `Tr(K·)` and `K F K⁻¹ = q⁻²F`: Kassel, *Quantum Groups* (GTM 155) §VI.1, §XIV; Turaev, *Quantum Invariants of Knots and 3-Manifolds*, ch. I.
  The Haar state of `SU_q(2)` weights an irreducible block by `Tr(Q·)/dim_q` (Woronowicz 1987; Bichon–De Rijdt–Vaes, math/0502018).
  The measured split is the sum of a strong (`m_d − m_u`) part and an electromagnetic part of opposite sign, about +2.52 MeV and −1.00 MeV (Borsanyi et al., *Science* 347 (2015) 1452). That paper is cited, not held in `library/`, and its numbers enter nothing here.
* Corpus read before the probe: `2026-12-07-weak-amplitude-e0-narrowing.md` (R1 against R2), `2026-12-07-weak-vertex-pivot-audit.md` (#12833: the dropped `q⁻²` and the classical `/3`),
  `2026-12-07-neutron-static-reading.md` (a static factor on a bar-odd functional must be bar-invariant; the unit is the only static home of a handed factor),
  `2026-12-05-qbeta-gap-classical-localization.md` (classical value of the cell), `2026-12-05-qbeta-missing-structure-q-analogues.md` (no q-analogue of `dim W` closes the R1 gap),
  and `2026-12-06-neutron-mass-offset-decomposition.md`.
  None of them looks at the cell under R2, where the target is `m_n − m_p` rather than `Q_β`.

## Results (all as preregistered, except the one sign noted under T0)

| id | result |
|---|---|
| T0 | **Holds.** The plain trace of `V³` on either nucleon weight space is `t = −P/q⁶`, bar-invariant, `t(1) = 3`. The preregistration wrote `P/q⁶`; the sign is `−`, which makes `t` positive near `q = 1`. Then exactly `(m_n − m_p)/m_e = (t/3)·(q² + q⁻²)·q⁻¹·q²/(2q − 1)`. The residual against `derived_masses` at q₀ is 2.3e−41. Lean `cell_eq`, `P_palindromic`, `P_one`. |
| T1 | **Holds.** Value at `q = 1`: `2` (Lean `cell_one`). |
| T2 | **Holds.** `q^k + q^{−k} − 2 = (q − 1)²(Σ_{i<k} qⁱ)² q^{−k}` (Lean `sym_second_order`). Any factor built from bar-invariant pieces that is 1 at `q = 1` differs from 1 only at second order in `q − 1`. |
| T3 | **0 hits of 96** within 1 %. Largest `|ln F|` is 0.215 (needs the extreme exponents ±3), against `ln F_need = 0.310`. |
| T4 | **Holds.** Pivotal trace over pivotal dimension, per sector, gives the zero split (Lean `quantumPerState_split_zero`). |
| T5 | **Holds.** `χ^{(3)}(V³) = 1` and `χ^{(2,1)}(V³) = −(q⁴ − q² + 1)(q⁸ − 2q⁶ − 2q² + 1)/q⁶`. Dropping the `I = 3/2` state changes the cell by −0.097 %. |
| T6 | **Holds.** `c = q⁻²([2]/2)³ = 0.824993` takes the R2 cell to 0.782377 MeV, −39.5 %. |
| T7 | **Holds.** Needed handed exponent under R2: `k = +1.974`. The current value is `−1`. |
| T8 | **Holds.** Under R1 the needed exponent is `k = −2.844`. |

## What this says

1. **Under R2, the n–p cell is a K-jump times the unit, and V³ has almost no part in it.** The cell is `2m_e` at `q = 1`.
   At q₀ it is `2m_e × 0.9279`, made of `t/3 = 0.99806`, `[2]_{q²}/2 = 1.02185`, `q⁻¹ = 0.90092` and the tower `1.00991`.
   Measurement wants `2.531 m_e`.
2. **No quantum-dimension correction can close it.** The gap is first order in `q − 1`: `ln F_need/(q₀ − 1) = 2.82`.
   Every bar-invariant correction, `[n]/n` and the Haar-state weights included, starts at second order (T2), and the corpus family reaches at most 0.215 of the needed 0.310 in `ln` (T3).
   Removing the Δ state changes 0.1 % (T5). Word order cannot matter: `V³` commutes with `K^{⊗3}`, the two weight spaces have the same plain trace, and the photon-order commutator is already zero (`FlavourWeightSplit.trace_commutator_eq_zero`).
3. **A fully quantum normalisation gives zero.** With pivotal numerator and pivotal denominator, the static split is identically zero (T4). The cell exists only because the ruled per-state functional mixes a pivotal numerator with the classical count `dim W = 3`. This is the "mixed" entry L11 of the pivot audit. So "replace the classical count by the quantum dimension" is not a repair: done fully, it removes the splitting.
4. **The #12833 pivot factor does not belong on R2's cell.** `q⁻²` comes from one-way `F` inside a transition. Under R2 the cell is a static difference of two sector masses with no `F` in it. Applied anyway, it makes the miss worse (T6).
5. **The error sits in the handed part of the unit, which is structural gap 2.** The only pieces of the cell that are not bar-invariant are `q⁻¹` (from the U-1 class unit, `(q⁴+1)/(q²(q²−1))·(q − q⁻¹) = [2]_{q²}·q⁻¹`) and the tower (itself `1 + O((q−1)²)`).
   To first order the data wants a handed factor `q^{+1.97}` where the unit has `q^{−1}`. That is a sign flip and more.
   The weak-amplitude audit already folds E₀ into gap 2 under R2. This result says that gap 2 is where the n–p error is, and what shape the fix must have: a handed (bar-non-invariant) factor of first order.
   The 2026-12-04 parity audit (`E0ParityNoGo`) found that the unit's extra `q` has no Hecke reason, which points the same way.

## Not claimed, and not done

* No fix is wired. A power of `q` picked to hit the data is a fit. For the record, `q³` would give +0.28 %. It is listed in the preregistration's disclosure as a diagnostic, not a candidate.
* For comparison only: the bar image of the handed factor (`q⁻¹ → q`) gives 1.1684 MeV (−9.7 %).
  Under R1, `c` gives `Q_β = 0.782377 MeV` (+0.006 %), as #12833 reported. The owner ruled R2 at 17:10Z, and this audit works under R2.
* The electromagnetic part of the split (negative in the literature) is not in the cell. Adding it would move R2 further from the target. The Coulomb term has its own thread.

## Next step that would be a derivation

Derive the handedness of the mass unit from the Hecke data, for the nucleon sector mass and the electron in one chart (gap 2, the bridge between the mass identity and the tower).
Then the cell's first-order coefficient is a theorem, not a choice. Until then, no factor on ε should move.

## Part 2: the handedness of the unit (owner card 18:03Z, *"Draft PR, then derive the unit"*)

Preregistration: `computations/probes/np_splitting_r2_structure/PREREGISTRATION-unit-handedness.md` (commit `95c3538d9`, pushed before the run).
Probe: `unit_handedness.py`, output `unit_handedness.json`. Lean: `unitF_eq_repIndep`, `cellRepIndep_eq` in the same file (lean-direct exit 0, no sorry).

| unit (× m_e) | cell | handedness `k` | value at q = 1 | q₀, with tower | vs target |
|---|---|---|---|---|---|
| U0 `1/(q(q−1))` (E₀ order zero) | `(q+1)t/(3q²)` | none (not homogeneous) | 2 | 0.882086 MeV | −31.8 % |
| U1 `1/f` (current Λ_f) | `(t/3)(q⁴+1)/q³` | −1 | 2 | 0.948344 MeV | −26.7 % |
| U2 `1/(a h)` (representative-independent, T11) | `(t/3)q²` | +2 | 1 | 0.634587 MeV | −50.9 % |
| U3 `1/m_rw` (rewrite channel's class mass) | `t q³/(3(q²+1))` | +2 | 1/2 | 0.315574 MeV | −75.6 % |

All three predictions held: U1 has `k = −1`, U2 and U3 have `k = +2`, U0 has no single `k`; the classical values are 2, 2, 1, 1/2; no unit is within 1 %.

**What it says.** The corpus already has two derived units, and they split the needed properties between them.
`1/f` has the right classical value (2) and the wrong handedness (−1). `1/(a h)` has the needed handedness (+2, against the needed +1.97) and the wrong classical value (1).
Exactly (Lean `unitF_eq_repIndep`):

`1/f = 1/(a h) · (q² + q⁻²) · q⁻³`, and `(q² + q⁻²)·q⁻³ = m_e^{class}/[2]`, `m_e^{class} = [4]/q³`.

So the current unit is the representative-independent one multiplied by the electron's class mass. That class mass has a bar-invariant part `[4]/[2] = q² + q⁻²` (the quantum dimension ratio; it supplies the classical 2) and a handed part `q⁻³`, the chiral part of the electron's class mass (the positive Hopf link; correction 2026-12-07: not framing, which the class form already removes — see `2026-12-07-np-framing-free-unit.md` F1). **The R2 handedness error is that chiral factor.**

**Post-hoc observation (Reading, unscored).** This was seen after the numbers above were known. Keep the quantum-dimension part of the electron's class mass and drop its chiral factor `q⁻³`, so the unit is `1/(a h) · [4]/[2]`. Then the cell is `(t/3)(q⁴+1)·tower = 1.29691 MeV`, +0.28 % from the target. That is the `q³` diagnostic of part 1, now with a structural name. It is not a fix:
(i) `def:mass-identity` reads masses with the framing `q^{−n−2w}`, so dropping the framing for the electron only would contradict the mass identity unless the nucleon sector masses drop theirs too (V³ has writhe 0, so they have none to drop);
(ii) +0.28 % is far outside the precision goal;
(iii) it was found after the fact.

**Open question for the owner, stated without a recommendation on the reading:** is the mass unit read from the electron's *framed* class mass (`[4]/q³`, the current U-1/T12 reading) or from its framing-independent quantum dimension (`[4]`)? Answering this is a ruling on the unit (gap 2), not on ε. In the framing-independent reading the remaining +0.28 % stays open.

*Answered 2026-12-07 (owner card 19:31Z, "Test framing-free [4] for consistency"):* the `q⁻³` is chirality, not framing, and an achiral reading of every mass removes the n–p splitting. See `2026-12-07-np-framing-free-unit.md`.

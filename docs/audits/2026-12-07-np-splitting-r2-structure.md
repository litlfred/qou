# The R2 neutron–proton cell: where its error lives (2026-12-07)

Thread "Fix the neutron–proton mass splitting". Scope (a), diagnostic: nothing wired, no scored row moves, no content block changes.
Base: main `058e9ff70`, read with draft PR #12992 (owner ruling R2, 17:10Z: the N33 functional is `m_n − m_p`).
Preregistration (pushed before the probe existed): `computations/probes/np_splitting_r2_structure/PREREGISTRATION.md`, commit `3586dbf7a`.
Probe and output: `computations/probes/np_splitting_r2_structure/{probe.py,result.json}` (sympy exact; mpmath at 40 digits, proton pin q₀ = 1.10997858275138).
Lean: `QOU/Nuclear/NPSplitR2Structure.lean` (lean-direct exit 0, no sorry, axioms ⊆ {propext, Classical.choice, Quot.sound}, no class, no measured value).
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
| T0 | **Holds.** The plain trace of `V³` on either nucleon weight space is `t = −P/q⁶`, bar-invariant, `t(1) = 3`. The preregistration wrote `P/q⁶`; the sign is `−`, which makes `t` positive near `q = 1`. Then exactly `(m_n − m_p)/m_e = (t/3)·(q² + q⁻²)·q⁻¹·q²/(2q − 1)`. The residual against `derived_masses` at q₀ is 2.3e−41. Lean `cell_eq`, `t_bar`, `t_one`. |
| T1 | **Holds.** Value at `q = 1`: `2` (Lean `cellReg_one`). |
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

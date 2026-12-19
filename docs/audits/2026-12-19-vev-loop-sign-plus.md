# Electroweak vev loop sign switched to σ = +1 (2026-12-19)

## Ruling

Owner card tap 12:16:16Z, option *"Switch to σ=+1"*. Owner message 12:16:59Z, verbatim:
*"Switch for consistency but note issues and potential fallback if conflict resolved.  See
where increased error came from.... All terms exact and fully derived?"*

The vev fixed point is now

    1/α_v = T_EW + σ·α_v·H·(1 − h²α_v),   σ = ewLoopSign = +1,

with `T_EW = q[2]/2·[4][6][8] + 1/π`, `H = [2]/(8π)`, `h = q − q⁻¹`. The electromagnetic
relation already uses `s = +1` (`schwinger_branch` default), so the two sectors now share the
sign.

## Literature first

The sign of a one-loop self-energy is fixed in perturbative QFT by the sign of the one-loop
β coefficient `b₀` of the gauge group whose coupling runs in the loop (screening `b₀ > 0` for an
abelian group, anti-screening `b₀ < 0` for SU(2)_L; Gross–Wilczek, Politzer 1973). The corpus
already encodes that rule (`signRule`, `signRule_su2`, `signRule_abelian` in
`ElectroweakVevGaps.lean`) and already proves that the SU(2)_L coupling cannot be the
self-consistent loop coupling `α_v = m_p/v` (`su2_coupling_not_selfConsistent`). So the SU(2)_L
reading that gave σ = −1 was already in tension inside the corpus. No published source fixes the
sign of this particular (non-gauge) loop coupling.

## Where the error moved

| | σ = −1 (former) | σ = +1 (now) |
|---|---|---|
| tree `q[2]/2·[4][6][8]` | 262.100163821 | same |
| zero mode `1/π` | 0.318309886 | same |
| loop term `σ·α_v H(1 − h²α_v)` | −0.000305 | +0.000305 |
| `N_v` | 262.418168859 | 262.418778554 |
| v vs `G_F` (PDG) | −29.22 ppb (−0.11σ) | **+2294 ppb (+8.92σ)** |
| `G_F` | +58.44 ppb | −4588 ppb |
| τ_n bare / f_C | unchanged to 0.01 s | 959.72 s / 929.83 s |

The loop term is ±1.16 ppm of `N_v`. The new residual (+2.29 ppm) is therefore twice the size of
the term whose sign changed: the tree plus zero mode already sit +1.16 ppm high, and the loop
adds a second 1.16 ppm on the same side. The former −0.03 ppm came from the loop cancelling the
tree-plus-zero-mode excess almost exactly. Since that sign was chosen against the target (only it
gives a sub-σ miss), the small residual was a selection, not a derivation.

## Are all terms exact and derived?

All terms are exact closed forms at `q₀` (no float input; producers run at 50/80 dps). None is
fully derived. Four named premises remain:

1. `OneAbelianUnitTwist q`: the tree prefactor's `q` (half twist on the symmetric channel).
2. `CarrierStateNotSewn`: the `[2]/2` scale of the trace on the carrier product.
3. `AbelianZeroModeCoupling`: the counting rule giving `1/π` (the EM sector uses a different rule).
4. `P_rate`: the identification of the loop coupling with `α_v = m_p/v`.

The loop sign is now a ruled convention (`ewLoopSign`), not a derived quantity.

## Lean changes

- `ewLoopSign : K := 1` and `ewLoopSign_cases` in `ElectroweakBringSchwingerBridge.lean`;
  the generic and real fixed-point predicates and cubics carry it.
- **Second root.** With σ = +1 the cubic `−cHα³ + Hα² + Tα − 1` has a second positive root of
  size about `1/(h²H)` (285.61 at the proton pin; an earlier draft said `1/h`, which was wrong), far outside the physical range. Uniqueness is now stated on the window
  `[0, 2/T]` under `12cH + 4HT < T³` (`ewShape_factor_pos`, `ewShapeCubic_existsUnique_root`,
  `ew_vev_unique_in_window`, `ew_fixed_point_unique_in_window`), which holds for both signs.
  The former global `ew_fixed_point_unique` was a σ = −1 statement and is replaced.
- **Sign premise.** `EwVevReducedHypotheses.sector_group`, `MinimalElectroweakVevBridgeClass`
  and `BringZeroModeScaleIdentification` now name the abelian loop content
  `oneLoopB0 0 6 (1/2)`, with `signRule_ew_abelian : signRule … = 1`. The SU(2)_L content is
  the fallback.
- Consistency witnesses at `q = 2` re-proved (`exists_pos_ew_cubic_root_plus`).
- Sweep (shadow tree, `lean-library-sweep.py`): every module that names the fixed point, its
  cubic, the reduced hypotheses or the sign rule is green (24 library modules).
- The content block `predicted-spectra/weak-kms-passivity-and-neutron-lifetime.lean` is RED with
  the same 7 errors on `origin/main` (invalid projections at lines 59, 61, 105, 107); not caused
  by this change and not fixed here.

## Compute

- `electroweak_bring_schwinger_bridge_probe.py`: `EW_LOOP_SIGN = 1`; the assertion that v is
  within 1σ of `G_F` is removed (recorded, not asserted, so the producer does not select against
  the target); a cubic-residual assertion is added.
- `weak_kms_passivity_couplings_and_tau_n_probe.py`, `master_atlas_jacobian_80dps.py`: signed.
  The weak-KMS probe still uses `ℏ_q²` for the loop contraction, contrary to the 2026-12-18
  ruling (`c = h²`); the difference is 0.15 ppb and it is left for a separate fix.
- `ACCURACY.md` regenerated; the v row now reads +2.29 ppm.
- Not changed: the exploratory probes that compare both signs (`ew_vev_gaps_probe`,
  `f8h_vweak_bar_probe`, the `sm8w_*` probes) and the stale copy of the bridge probe under
  `folio/quantum-observable-universe/computations/probes/`. They are records of their own runs.

## Fallbacks if the conflict is resolved

The owner asked to keep a way back. σ = −1 returns if either of these is established:

1. **Custodial R-doublet.** The vev loop runs over the custodial SU(2)_R doublet rather than an
   abelian line (premise `VevLoopOverCustodialRDoublet`, notes in
   `/mnt/project-files/vev-custodial-escape/`).
2. **Twisted pivotal.** The loop is evaluated with the parity-twisted pivotal structure
   (`VevLoopParityTwisted`), which flips the sign of the bar-odd loop contribution.

To revert: set `ewLoopSign := -1`, change `ewLoopSign_cases` to `Or.inr`, set the probes'
`EW_LOOP_SIGN = -1`, and point `sector_group` back to `oneLoopB0 2 6 (1/2)` with
`signRule_su2`. The window-uniqueness lemmas hold for both signs and need no change.

# B_pp witness re-baseline under the ruled alternating ordering (scope statement)

**Date:** 2026-12-15. **Work item:** `qou-gcmn`. **Issue:** #14922.
**Owner tap:** "Re-baseline under the ruling", on the card "Re-baseline the B_pp witness on the ruled alternating ordering?", thread "Pinpoint outstanding decay, binding and mass errors", 16:56Z.
**Committed before the producer is changed or the witness regenerated.**

## Why

The committed `bpp-higher-a-sparse` witness (2026-09-04) predates owner ruling `qou-hu1f` (2026-09-05). That ruling made `atom_braid_word_3A` emit each nucleon as the paper's Borromean baryon (σ₀σ₁⁻¹)³, with alternating letters (`intra_order="borromean"`). Before the ruling it emitted the grouped word σ₀³σ₁⁻³, which is a different braid.

Forcing `intra_order="grouped"` reproduces every committed digit at A = 2, 3, 4. The live default gives 0.642115, 0.325845, 0.168531 and 0.088748 MeV per bond at A = 2..5.

## What the re-baseline does

1. The probe computes the series with the live, ruled ordering.
2. Its method check becomes the drift explanation: the same evaluator with `intra_order="grouped"` must reproduce the old committed 2.12836094575708 at A = 2. If it does not, the run is void.
3. The witness description and the kappa-correction text describe the ruled series as measured. Every hard-coded grouped-era number leaves the prose.

## What it does not claim

The A = 2..5 values were seen while the drift was being traced, so **no trend hypothesis is tested here**. No functional form is fitted to B_pp(A), and the kappa series for A = 3..39 is not corrected. The ratios are reported as measured.

The comparison with the chain bond (2.0507 MeV) is dropped from the claims. That number comes from another witness that has not been checked against the ruling.

No Lean is touched, and no measured value enters a proof.

# Does a twist or framing supply the missing ²H and ³H binding? No: the factor 2 is not a twist, and the A ≤ 3 binding is carried by the scale E⁺ (issue 12117)

**Date:** 2026-12-05 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/light_nuclei_twist/PREREGISTRATION.md) (committed before any number) · **Probe:** `light_nuclei_twist_probe.py`, witness `light-nuclei-twist.witness.json` (exact in ℚ(q), convention D, proton pin for numerals, 0 fitted parameters). Scope (a). Nothing wired. No Lean. AME values appear only in comparison columns.

## Literature (what was and was not consulted)
In the Hecke algebra H_A(q) the full twist Δ² = c^A is central and acts on each irreducible block λ by a scalar (Jones 1987; Kassel, *Quantum Groups*, ch. XII: the Reshetikhin–Turaev twist θ_λ). So a full twist reweights blocks by phases of the form q^(±…); it adds no new block. Corpus surfaces read: audits `2026-12-05-a3-connected-channel`, `…a3-pauli-column-cap`, `…qbeta-offset-vs-deuteron-k…`, `…deuteron-backward-g`; PRs 10967 (chiral holonomy, zero), 11272 (ribbon twist on J), 11828, 12097, 12115. Not a six-path corpus-grep: no claim here that the result is novel.

## Setup (from main, not computed here)
Production (PR 12115): ²H strong part 2.278280 MeV before the contact budget and **1.139140 after, exactly ½** (bond share s = ½); ³H 9.132416 → 5.956382 (ratio 1.5332). The PR 11772 connected-channel rule `B = E⁺(A)·C_A(c^(A+1))` already contains one full twist (c^A = Δ², plus one Coxeter connector).

## Result (14 candidates, 28 checks, counted in advance)
Multiplier M_A(k) = C_A(c^k)/C_A(c); restore targets are the production ratios 2.0000 (²H) and 1.5332 (³H).

| word | ²H M | ²H B (MeV) vs AME | ³H M | ³H B (MeV) vs AME |
|---|---|---|---|---|
| c (no twist) | 1.000 | 2.1306, −4.22 % | 1.000 | 4.5996, −45.8 % |
| c² | 0.209 | 0.445, −80.0 % | 1.385 | 6.370, −24.9 % |
| c³ | **1.0437** | **2.2238, −0.04 %** (this is Δ²σ, the PR 11772 word) | 0.489 (this is Δ² alone) | 2.250, −73.5 % |
| c⁴ | 0.427 | 0.910, −59.1 % | **1.6148** (Δ²c, PR 11772 word) | 7.427, −12.4 % |
| c⁵ | 1.133 | 2.414, +8.5 % | 2.152 | 9.899, +16.7 % |
| c⁶, c⁷ | not run for ²H | | 1.442, 2.796 | 6.635 (−21.8 %), 12.86 (+51.6 %) |
| framing q^(A(A−1)) | 1.232 (−38.4 % from 2) | | 1.870 (+22.0 % from 1.5332) | |

- **P1 (restore the factor): fails.** No candidate is within 5 % of 2.0000 for ²H; the nearest twist multiplier is 1.133 and the pure framing weight is 1.232. For ³H, c⁴ is +5.3 % and c⁶ −5.9 % from 1.5332, both outside the window and neither works for ²H. **Zero of 14 pass for both nuclei.**
- **P2 (data): nothing new.** The one word that gives ²H to 0.04 % (c³) is the already-reported PR 11772 word; the same word gives ³H −12.4 %, outside 5 %. Neighbouring twist numbers give −80 % to +8.5 % at A=2: the 0.04 % is one sample on an oscillating ladder, not a stable plateau.
- **P3 (where the binding comes from): the scale.** Untwisted, the connected channel already gives ²H 2.1306 MeV (−4.2 %), so E⁺(2) = m_e[3]_q[4]_q/3 carries 95.8 % of the PR 11772 value and the twist adds 4.4 % (0.093 MeV). At A=3 the twist matters more (E⁺ alone is 62 % of the word's value). The missing factor 2 in production is the explicit s = ½ contact share, not a missing twist.

## Why a single edge cannot be fixed by framing
At A=2, C(σᵏ) = (qᵏ − (−q⁻¹)ᵏ)/(q + q⁻¹) (eigenvalues q and −q⁻¹), so it alternates in sign of the correction and grows only like qᵏ/2.012. A factor 1.95 needs qᵏ ≈ 3.9, k ≈ 13 crossings, about six full twists, with no motivation. One full twist multiplies by a block scalar of size q^±2 = 1.23^±1 at most. This is a scope-(b) reading for the *single-multiplier* form only: the central character of Δ² is a scalar per block, so it cannot supply a flat factor 2 on a one-block (single-edge) system.

## Verdict and options
1. Q1, Q2: **no.** Δ² (and Δ²c, framing q^(A(A−1))) is not a usable extra contact weight; it does not restore ½. Scope (a) for the candidate list, (b) for a flat factor on a single block.
2. Q3: the binding at A ≤ 3 in the connected channel comes from the scale E⁺, with the twist a 4 % (A=2) to 38 % (A=3) correction that is already in the PR 11772 word. That word was falsified as a law at A = 5, 6, so it is not a basis for wiring.
3. The production deficit at ²H and ³H is the s = ½ contact share of PR 12115. Evidence from the data side is that for ²H the unbudgeted B_3d = 2.2783 is +2.4 % over AME and for ³H +7.7 %. Whether s = ½ should not apply to a two-body edge is a decision for the owner and the bond-share thread (`class BondShareIsContactCount`); I did not test it here. Default: nothing changes.
Recommendation (judgement): do not pursue twist as the source; ask the bond-share thread why an isolated edge, which has no cell to share with, carries s = ½. Trial count 28 checks over 14 candidates; fitted parameters 0.

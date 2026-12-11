# Step B — the α_EM additive form (2026-11-29)

**Issue:** #10464 · **Beans:** `qou-myts` (accuracy epic), `qou-aemx`

Labels: **[Lean]** proved sorry-free · **[num]** 80-dps computation (probe `computations/probes/alpha_em_dyson_chain_probe.py`, mpmath 80 dps, `qou_substrate.constants.q_at`; outputs quoted below) · **[assumed]** a named hypothesis · **[S]** speculation.

## The formula

Form B: 1/α = T + 2/(3π) + α·H·(1 − h²α), with T = q[9]_q[10]_q, H = [2]_q/(8π), h = q − q⁻¹.
Cubic: −h²H α³ + H α² + (T + 2/(3π)) α − 1 = 0.

At the proton pin q₀ = 1.10997858275138080759… [num]:

| piece | value |
|---|---|
| T = q[9][10] | 136.823208853582584308 |
| 2/(3π) | 0.212206590789193781 |
| H | 0.080011044096110672 |
| h² | 0.043706208532521989 |
| 1/α, Form B | 137.035999126950912420 |
| α₀·Π (tree coupling × insertion) | 0.001555220602931769 |

## 1. h alignment

Already on main before this step: `em-coupling-fixed-point.md` and `.lean` carry h = q − q⁻¹ (`hSkein`), and the docstring records the earlier ħ_q reading. No number moves. This step adds no change there.

## 2. The additive form as one functional

**Physics expectation.** In QED the Ward identity (Z₁ = Z₂) means only the photon self-energy renormalises the charge. The dressed coupling is the Dyson chain α = α₀/(1 − Π(0)). In inverse form this is 1/α = 1/α₀ − Π̂: it is *additive in 1/α*. So additivity is not an extra assumption on top of a sum of pieces. It is the shape of one functional, the dressed photon propagator at zero momentum, once the pieces are all insertions in that one chain.

**What is proved** [Lean, `QOU/Transcendental/StandardModel/AlphaEmDysonChain.lean`]:
- `dyson_iff_inv_add`: α = α₀/(1+α₀Π) ⟺ 1/α = 1/α₀ + Π (any field, α, α₀ ≠ 0).
- `hasSum_dysonCoupling`: Σ α₀(−α₀Π)ⁿ = α₀/(1+α₀Π) when |α₀Π| < 1. At q₀, α₀Π = 0.00156, so the chain converges fast. [num: it matches α to 1e−84]
- `hasSum_formB_ladder`: the ruled ladder summed to all orders, Σ c_L α^{L+1} = [2]μ₁α/(1+h²α).
- `ladder_truncation_remainder`: the tail Form B drops is exactly [2]μ₁h⁴α³/(1+h²α).
- `PhotonDysonChain q μ₁ P α` (class, no instance) and `photonDysonChain_iff_additive`: the class holds ⟺ the `additive_assembly` field of `FormBMinimalKernelClass` holds. Also `formBMinimalKernel_of_photonDysonChain`, the converse, and non-vacuity.

**Honest status.** This is a *restatement*, not a weakening. The premise is now located in two named fields:
- (P1) `dressed_is_dyson`: the tree coupling 1/T is the bare coupling and the dressed α is its Dyson chain. [assumed]
- (P2) `insertion_sectors`: the one insertion is the zero mode b₁/Area plus the Form B ladder truncated after two terms. [assumed]

The sign is the QED one: Π > 0 *screens*, α < α₀. The IR coupling sits below the tree value, as vacuum polarisation predicts.

**Truncation.** Summing the full ladder instead of truncating moves 1/α by +5.937e−11 (0.43 ppt) [num]. The Lean remainder formula gives 5.937e−11 [num]. This is far below the −0.365 ppb gap, so it does not explain the gap.

**[S] A coincidence, not used anywhere.** 2/(3π) is exactly the one-loop QED running coefficient per unit-charge Dirac fermion: dα⁻¹/d ln μ = −2/(3π). So the zero-mode term equals one e-fold of one-loop screening by one charged Dirac fermion. If that reading is right, the zero mode is an insertion in the same Dyson chain as the loop ladder (P2), not a separate additive postulate. Nothing in the corpus states this. The two-loop QED coefficient α/(2π²) does not match Form B's α/(4π)-type term, so the coincidence stops at one loop.

## 3. Δ_B3 = ζ(3) − Li₃(q⁻²)

**What is proved** [Lean, `QOU/Transcendental/MassTheory/DeltaB3DilogIntegral.lean`]:
`deltaB3_eq_integral_LiTwo`: Δ_B3(q) = ∫_{q⁻²}^1 Li₂(t) dt/t for q ≥ 1, with Li₂ the corpus `LiTwo`. Earlier proofs on main: Δ_B3 ≥ 0, summable, Δ_B3(1) = 0.

**What is computed** [num]: Δ_B3(q₀) = 0.275736886236308583. The series, the integral and the proper-time form ∫_0^{2 ln q} Li₂(e^{−s}) ds agree to 80 digits. The window length 2 ln q₀ = 0.2087.

**What is assumed** [assumed, `FormCPinned`, bean qou-aemx]:
- that the two-loop coefficient of 1/α is H·Δ_B3/(8π);
- the arm choice among the C1–C6 candidates.

Nothing in the corpus derives the window [q⁻², 1] or the dt/t measure from the photon two-loop graph. The corpus has a connected two-loop ζ(3) (`FlatSunsetConnectedPeriod`, the D'Hoker–Green–Vanhove/Zagier sunset C₁₁₁ − E₃ = ζ(3), carried as a hypothesis field). That supplies the q = 1 endpoint value ζ(3) but not the q-deformation Li₃(q⁻²).

[S] The proper-time form suggests a route: the corpus's Schwinger measure is scale-invariant (ς ds/s), and Δ_B3 is the dt/t integral of the one-loop weight-2 period over a proper-time window of length 2 ln q. Deriving that window from the aether would be the missing step.

## What stays unexplained (gap budget at q₀)

- Form B −0.365 ppb: not from h (h is settled), and not from the ladder truncation (0.43 ppt). It sits in (P1)/(P2) and in Δ₂ (the dropped two-loop term).
- Form C −0.024 ppb: depends on the unproved H·Δ_B3/(8π) identification and the arm choice.
- Comparisons with CODATA 2022 are in the probe's REMARK lines only.

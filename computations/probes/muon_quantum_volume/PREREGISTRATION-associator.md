# Pre-registration: the associator in the charge insertion (2026-12-08)

Owner, 2026-12-08 00:37Z and 00:38Z, verbatim: *"Check vertex operators and associator"*,
*"Keep trying"*. Nothing is wired; no measured value enters a proof. No number for these
candidates has been computed before this file.

## Setting

The corpus computes on the proton weight space W_p ⊂ (C²)^{⊗3} with the Jimbo braiding (q on Sym,
−q⁻¹ on Alt). That category is strict: its associator is the identity. By Drinfeld–Kohno it is
braided-equivalent to (U(sl₂), Φ_KZ) with braiding σ = q^{1/2}·P·e^{ħt/2}, t = P − ½ on C² ⊗ C²,
ħ = 2·log q, and the KZ associator Φ_KZ(t₁₂/κ, t₂₃/κ), 1/κ = log q/(πi), the regularised
transport of G′ = (1/κ)(t₁₂/z + t₂₃/(z − 1))·G from 0 to 1. In the bracketing (12)3:
σ₁ = q^{1/2}P₁₂e^{ħt₁₂/2}, σ₂ = q^{1/2}·Φ⁻¹P₂₃e^{ħt₂₃/2}Φ.

The pair operator Q₁₂ lives naturally in the bracketing (12)3; Q₂₃ lives in 1(23) and reaches
(12)3 only through the associator, as Φ⁻¹Q₂₃Φ. Since Q ⊗ Q is not sl₂-invariant, Φ does not
commute with it, so the associator can change the charge insertion although it cannot change a
braid trace. This is the vertex-operator check the owner asked for.

## Validation (must hold, else the run is void)

- **V0.** tr(V³_KZ) = tr(V³_Jimbo) = (−q¹² + 3q¹⁰ − 3q⁸ + 5q⁶ − 3q⁴ + 3q² − 1)/q⁶, and σ₁, σ₂
  satisfy the braid relation, to 30 digits at q_μ.

## Candidates (fixed now)

Normalisation as the corpus: t = q·tr(X·V³_KZ)/(9·[2]_q³), w = |t| at q_μ, target 4.4776 × 10⁻⁴.

- **K1 (primary): adjacent with associator,** X = Q₁₂ + Φ⁻¹Q₂₃Φ.
- **K2: adjacent without associator in the KZ picture,** X = Q₁₂ + Q₂₃ (shows the size of the
  associator's effect, K1 − K2).
- **K3: all-pairs with associator,** X = Q₁₂ + Φ⁻¹Q₂₃Φ + Q₁₃^{br}, Q₁₃^{br} the average of
  σ₁^{±1}(Φ⁻¹Q₂₃Φ)σ₁^{∓1}.

## Predictions

- **A1.** V0 holds.
- **A2.** The associator's effect |K1 − K2| is of relative size (log q)²·ζ(2)/π² ≈ 10⁻³ of K2
  or smaller, because Φ_KZ = 1 + O(1/κ²).
- **A3 (null).** No candidate is within 1 % of the target.

## Bar

Hit: |w − 4.4776 × 10⁻⁴| ≤ 4.5 × 10⁻⁶.

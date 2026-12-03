# Which channel of the lepton photon response is the charge: result

2026-12-03. Pre-registration `PREREGISTRATION.md` (commit `705b9c391`, pushed before the
probe). Producer `lepton_charge_channel_probe.py`, output `result.txt`, witness
`lepton-charge-channel.witness.json`. Exact in `ℚ(q)`; no measured value used.

## Construction

Conserved means commuting with the whole Hecke action, so the charge-like part of a photon
channel `X` is its projection onto the centre of `H₃(q)`, `E_Z(X) = Σ_λ (χ_λ(X)/d_λ) e_λ`.
This is also how a Cartan insertion appears on the Hecke side (Schur–Weyl: a block scalar).
`F1_X = tr(e E_Z(X))`, `F2_X = tr(e (X − E_Z X))`, convention-D trace, electron `e = σ₀σ₁σ₀`.

## Results

| channel | `F1` | `F2` | `a = F2/F1` | `a(q=1)` |
|---|---|---|---|---|
| `σ₀` and `σ₁` (equal, P1) | `q⁴(q⁴+1)/(q²+1)²` | `−q²/(q²+1)²` | `−1/(q²(q⁴+1))` | `−1/2` |
| vertex `V = σ₀σ₁⁻¹` | `q³(q⁴+1)/(q²+1)²` | **0** | **0** | 0 |

Mechanism, exact: in the `[2,1]` block the electron is an involution with trace 0
(`e² = 1`, eigenvalues ±1), so it contributes nothing central there, and the non-central
part is `y_[2,1] χ_[2,1](eX)`. `χ_[2,1](eσ_i) = −1` for every `q`; `χ_[2,1](eV) = 0` for every
`q`. So `F2_σ = −y_[2,1]` and `F2_V = 0` identically.

Against the predictions:

1. `tr(eσ₀) = tr(eσ₁)`, `tr(eV) = tr(e σ₁σ₀⁻¹)`: held.
2. `F2` only in `[2,1]`: held.
3. `F2 ≠ 0` for all three channels: **failed for `V`**. The vertex couples to the electron
   purely through the centre, at every `q`.
4. Some `a(1) ≠ 0`: held (single letters, `−1/2`). So for the single letters the centre split
   does not give "no Pauli term at the classical point".
5. Not addressable as stated: only two blocks carry `y ≠ 0`, and any two values are affine
   in each other. Recorded, no conclusion.

Post-registration (labelled, not predicted): of `σ₀, σ₁, V, σ₀+σ₁`, only `σ₀+σ₁` commutes
with the electron word.

## Reading (my judgement, not a derivation)

The criterion "conserved = central" separates the channels without looking at `g`: the
chiral vertex is entirely charge-like on the electron, the single letters are not. That
makes the vertex the natural lepton **charge** channel (Dirac-like, with no Pauli part at any
`q`), and leaves the single-letter non-central piece `−y_[2,1]` unassigned. It does not
vanish at `q = 1`, so it is not an anomaly-like quantity; what it is (a spin coupling, or
something outside the lepton) is open. One word at `n = 3` only; scope (a).

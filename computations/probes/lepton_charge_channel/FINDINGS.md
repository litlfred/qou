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

## Follow-up B: muon, tau and n = 4 (pre-registered, `PREREGISTRATION_B_more_words.md`, commit `7478d1914`)

Producer `lepton_charge_channel_words_probe.py`, output `result_B.txt`, witness
`lepton-charge-channel-words.witness.json`; 17/17 checks (Hecke and braid relations of every
seminormal block at n = 3, 4; trace normalised; Markov property `tr₄ = tr₃` on the words).
Words from the knot–particle dictionary: muon `σ₀⁴σ₁⁻¹`, tau `σ₀⁶σ₁⁻¹`.

Vertex channel, `F2_V` and `a_V(q = 1)`:

| word | n = 3, photon on (σ₀,σ₁) | n = 4, photon on (σ₀,σ₁) | n = 4, photon on (σ₁,σ₂) |
|---|---|---|---|
| electron | **0** (all q) | ≠ 0, `a(1) = 3/5` | ≠ 0, `a(1) = −3/5` |
| muon | ∝ `(q⁶ − 1)`, `a(1) = 0` | ≠ 0, `a(1) = 3/5` | ≠ 0, `a(1) = 3/5` |
| tau | ∝ `(q⁶ − 1)`, `a(1) = 0` | ≠ 0, `a(1) = 3/5` | ≠ 0, `a(1) = 3/5` |

All three predictions held: the electron result is special to the electron word (P1), the
n = 4 centre makes the electron's vertex F2 nonzero (P2), and the single letters are
non-central in every case (P3).

Not predicted (labelled post-hoc): at n = 3 the vertex F2 of the muon and the tau carries the
factor `q⁶ − 1 = (q² − 1)(q⁴ + q² + 1)`, so `a_V` vanishes at `q = 1` for all three leptons,
the shape of an anomaly (zero classically, nonzero at `q ≠ 1`). This does not survive n = 4,
where `a_V(1) = ±3/5`.

**Conclusion (scope a).** "Central in `H_n(q)`" does not give a tower-stable charge channel:
the centre of `H₄` is not the centre of `H₃`, and the split moves with n even though the
traces themselves do not (Markov). So this criterion does not decide which channel is the
charge, and no assignment is made. A criterion that could decide it must be defined on the
whole tower (owner ruling 2026-09-03, full tower), not at one level.

## Follow-up C: a tower-stable criterion C2 (2026-12-13, `PREREGISTRATION_C_tower_criterion.md`)

Producer `lepton_charge_channel_tower_probe.py`, output `result_C.txt`, witness
`lepton-charge-channel-tower.witness.json`, 4/4 checks. Charge part = centre projection in
`H_3` (the algebra of the electron word) of the Markov conditional expectation `E: H_n -> H_3`.
Results, exact in `Q(q)`, n = 3, 4, 5:

- Vertex on `(σ₀,σ₁)`: `F2 = 0`, `F1 = q³(q⁴+1)/(q²+1)²` at every n. The Dirac `g = 2` is
  tower-stable under C2 (the n = 4 value `a(1) = 3/5` of Follow-up B is an artefact of using the
  centre of `H_4`).
- Vertex on `(σ₁,σ₂)` (touches a strand outside the electron): `F2 = -q/(q²+1)³` at n = 4 and 5
  (equal), `a(1) = -1/2`, the same value as the single letters.

Scope (a): C2 is chosen so that stability holds for photons inside `H_3`; it is not derived from
any principle and the `(σ₁,σ₂)` value is a property of the criterion. No `a = α/2π`-type
anomaly arises: `a(1) ≠ 0` for the outside vertex is a spin-like Pauli piece at the classical point.

## Follow-up D: two-vertex candidates (2026-12-13, `PREREGISTRATION_D_two_vertex.md`)

Producer `lepton_charge_channel_two_vertex_probe.py`, output `result_D.txt`, witness
`lepton-charge-channel-two-vertex.witness.json`. Candidates fixed before the run, split C2.
`V²` and `V³` (n=3): `F2 = 0`, `a = 0`. `V·V12` (n=4): `a(1) = −1/2`, `a(q₀) ≈ −0.322`.
`V12·V` (n=4): `a(1) = 1`, `a(q₀) ≈ 0.659`. No candidate has `a(1) = 0` with `a ≠ 0`; the nonzero ones are
O(1), not anomaly-sized, and no coupling constant exists in `H_n(q)` to make them small.
Scope (a): four words, n ≤ 4. P1, P2 held.

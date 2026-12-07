# Results: braid words to curves on Bring through Dehn twists (bean `qou-pzsi`)

Run 2026-12-07 (`python3 twists.py`, output in `twists_out.txt`). Exact arithmetic in
ℤ[φ] (`q5.py`); no measured value enters. Preregistration: `PREREG.md`.

## P1. Systole pairs spanning a one-holed torus: confirmed

Among the 96 systole elements of Γ with a² + b² + φ(c² + d²) ≤ 3000 (tr = 2 + 5φ, up to
sign), the pairs (A, B) with tr[A, B] < −2 fall into **one** type:

| tr[A, B] | \|tr AB\| | \|tr AB⁻¹\| |
|---|---|---|
| −648 − 1050φ | 12 + 20φ | 17 + 25φ |

So T_AB = ℍ/⟨A, B⟩ is a one-holed torus whose boundary geodesic has trace 648 + 1050φ,
and whose three shortest curves α, β, αβ map to geodesics on Bring with traces
2 + 5φ, 2 + 5φ, 12 + 20φ (all in the length spectrum of `bring_length_spectrum`).
P4 (dependence on the pair) is therefore vacuous in this window: only one type occurs.

## P2. Braid relation on lengths: confirmed. The stated reason for the full twist was wrong

- σ₀σ₁σ₀ and σ₁σ₀σ₁ give the same word images (α ↦ β⁻¹, β ↦ βαβ⁻¹), hence the same
  traces for every reference curve.
- The full twist Δ² = (σ₀σ₁)³ gives α ↦ βα⁻¹β⁻¹, β ↦ βαβ⁻¹α⁻¹β⁻¹, αβ ↦ α⁻¹β⁻¹: traces
  2 + 5φ, 2 + 5φ, 12 + 20φ, the same as the identity. **Lengths are preserved**, as predicted.
- Correction to the preregistered reason: under B₃ ≅ Mod(S₁¹) (σ₀ ↦ T_a, σ₁ ↦ T_b;
  Farb–Margalit §3.6) the full twist goes to (T_aT_b)³, which acts as −I on homology and is a
  square root of the boundary twist (T_aT_b)⁶ = T_∂, not T_∂ itself. It reverses every curve,
  so it preserves every length. The prediction stands; its justification is replaced.

## P3. The map separates braids that writhe cannot: confirmed

Same writhe 2, not conjugate in B₃:

| braid | α | β | αβ |
|---|---|---|---|
| σ₀σ₁ | 17 + 25φ | 2 + 5φ | 157 + 255φ |
| σ₀³σ₁⁻¹ | 12 + 20φ | 237722 + 384645φ | 10540202 + 17054405φ |

## Further exact values (not predicted)

| braid | α | β | αβ |
|---|---|---|---|
| e = σ₀σ₁σ₀ | 2 + 5φ | 2 + 5φ | 17 + 25φ |
| μ = σ₀⁴σ₁⁻¹ | 12 + 20φ | 10540202 + 17054405φ | 467332802 + 756160355φ |
| σ₀⁶σ₁⁻¹ | 12 + 20φ | 20720660522 + 33526732995φ | 918715253362 + 1486512505925φ |
| σ₀² | 2 + 5φ | 122 + 195φ | 1207 + 1955φ |
| σ₀σ₁⁻¹ | 12 + 20φ | 122 + 195φ | 5362 + 8675φ |

Each trace t gives a closed geodesic on Bring of length 2 arccosh(t/2) (Archimedean step,
reported only, never used in a proof).

## What this does and does not show

- It gives a genuine map from braid words to closed geodesics on Bring, through Dehn twists
  on an immersed one-holed torus spanned by two systoles. Unlike the two excluded routes it is
  not cyclic and not an isometry: it separates braids that writhe cannot.
- Not shown: that T_AB embeds in Bring (only an immersion is needed for lengths), and that
  the map is canonical. It depends on the chosen pair, which is unique up to the window here.
- The values depend only on the three Fricke traces (2 + 5φ, 2 + 5φ, 12 + 20φ): every trace
  above is an integer polynomial in them (Fricke–Vogt), so the whole table is formal in those
  three numbers.

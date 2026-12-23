# σ–π mixing by spin–orbit coupling, and its braid counterpart

Question of the owner, 2026-12-23, on an article about relativity and chemical bonds: prove the mixing,
and look for a braid version.

Source: D. Kahraman et al., *Relativistic collapse of the classical triple bond in the CBi⁻ molecular
ion*, Science (2026), doi:10.1126/science.aei1285. Read through an automatic extract of the authors'
PDF, not line by line. They report one pure π-like `|ω| = 3/2` pair and two `|ω| = 1/2` pairs with
substantial σ/π mixing, `ω = m_l + m_s`. They give no percentages and no model Hamiltonian. The operator
below is therefore a model of ours, and no measured value enters.

## Proved (Lean, no `sorry`), over any commutative ring unless said otherwise

`QOU/Molecular/SigmaPiMixing.lean`: `H = a L_z² + c (2 L·S)`.

1. `H` commutes with `J_z`, for every orbital and every spin representation, in any ring.
2. For `l = 1`, spin 1/2: `H` commutes with `L_z` exactly when `c = 0`.
3. `v₊ ⊗ ↑` and `v₋ ⊗ ↓` (`|J_z| = 3/2`) are pure π, eigenvalue `a + c`. Every operator that conserves
   `J_z` keeps `v₊ ⊗ ↑` pure, if 6 is not a zero divisor.
4. `J_z = 1/2` and `J_z = -1/2` carry the same operator on (π, σ), with entries `a - c, 2c; c, 0`.
5. A pure σ or pure π eigenvector survives there exactly when `2c` is a zero divisor or zero. Over a
   field of characteristic not 2: exactly when `c = 0`. The axial term `a` plays no part.
6. The hybrids are `x·π + c·σ` with `x² = (a - c)x + 2c²`. Their π shares add up to 1. A hybrid with
   `x ≠ 0` (over a domain) is half and half exactly when `a = c`.

`QOU/Molecular/SigmaPiMixingBraid.lean`, with `h = q - q⁻¹`:

7. The braid `σ₁σ₀²σ₁` (a third strand going once round a symmetrised pair) acts on `V(2) ⊗ V(1)` as
   `q⁻² + q h Ω`. `Ω` commutes with `U_q(sl₂)` and is `2 L·S + 2` at `q = 1`.
8. This braid leaves a pure state at weight 1/2 exactly when `h [2]` is a zero divisor or zero. So it
   mixes for generic `q`, and not at `q = ±1` or `q² = -1`.
9. On the `(2,1)` block of `H₃`, with label "spin 0 or 1 of the first pair", `a e₀ + c e₁` keeps a sharp
   label exactly when `c [3]` is a zero divisor or zero. The photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` has
   no eigenvector with a sharp label if `(φ₁ + qφ₀₁)(φ₁ - q⁻¹φ₀₁)[3]` is not a zero divisor.

| | conserved | label that is lost | pure exactly when this is a zero divisor or 0 |
|---|---|---|---|
| spin–orbit, `l = 1` | `J_z` | σ or π | `2 c` |
| the same with `Ω` | total weight | σ or π | `[2] c` |
| the wrapping braid | total weight | σ or π | `[2] h` |
| block of `H₃` | total spin | spin of the first pair | `[3] c` |

## What fails

- **The axial term is not a braid.** `a L_z²` commutes with `Ω` only if `a = 0`, and every braid commutes
  with `U_q(sl₂)`. So the braid gives the pure spin–orbit case, where the π and σ shares of the spin-3/2
  line are fixed at `q⁻² : q[2]` out of `[3]` (1 : 2 at `q = 1`). It has no dial between σ/π and full mixing.
- **A flux does not repair this.** `diag(x, y)` on a strand solves the reflection equation exactly when
  `y h (x - y) = 0`. The general 2×2 solution was already in `computations/probes/bridge_b/h5_result.md`.
- **The ± pairs split.** With both terms the operators at weights `±1/2` have equal traces, but their
  determinants differ by `a c h [2]`.
- **No physical link.** Nothing here says that a bond is a braid, or that the photon of the model causes
  the mixing in CBi⁻. The common part is linear algebra: two operators with no common eigenvector.

## Literature

A `q`-spin–orbit term from the universal `R`-matrix: M. Micu, Fl. Stancu, nucl-th/0006081 (no axial term).
Item 7 is the standard action of a Jucys–Murphy element on a two-row tableau; we claim no novelty.

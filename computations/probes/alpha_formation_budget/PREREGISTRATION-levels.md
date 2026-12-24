# Preregistration: α formation with the level energies the repository already has

Bean `qou-o6v0`. Committed before the code. **Not blind:** the needed values and the equal-level results
were known. No value below was computed before this file.

## Rule (nothing is adjusted to a half-life)

* **Levels.** The spherical spectrum of the production arm: `(1, C_K(q₀), D(q₀))` in units of `ħω`, with
  `C_K = ρ(q₀)·(q₀ − 1)/2` and `D = (q₀ − 1)/(4 q₀²)`, and `ħω` from the equal-⟨r²⟩ ball.
* **Gap.** `Δ = (3/2)·w_tet(q₀)/√A`, constant over the orbits. Its size is a reading, not a derivation.
* **Occupations.** `v_j²` from the BCS number equation over all 30 subshells.
* **Pair amplitude of a species in oscillator shell `s`:**
  `F_s = Σ_j √Ω_j u_j v_j · √(singlet share · squared bracket)` over the orbits of the shell.
* **Formation:** `S = Σ over s_p, s_n ∈ {5, 6} of share(2s_p, 2s_n) · F²_p/P_p · F²_n/P_n`. Different
  counts of quanta are orthogonal, so their probabilities add. `P` and `share` are exact (Lean).

## Emitters

²¹⁰Po, ²¹²Po, ²¹⁴Po, ²²²Rn, ²²⁶Ra, ²³⁸U, occupations of the parent. Needed `S` (flat interior, nuclear
`Q`): 0.0091, 0.118, 0.172, 0.235, 0.217, 0.280.

## Predictions

* E1: ²¹⁰Po falls by more than 0.3 dex below its equal-level value 0.070.
* E2: ²¹²Po and ²¹⁴Po stay within 0.5 dex of the needed value.
* E3: `S(²¹²Po)/S(²¹⁰Po)` lies between 3 and 30 (needed: 13).
* E4: all six lie within 1 dex.

Reported without a pass or fail: the same with the gap halved and doubled, because its size is a reading.
Deformation is left out for ²²²Rn, ²²⁶Ra and ²³⁸U.

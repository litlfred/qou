# Q_β: Longo's sector free energy as the release rule (preregistration)

Date 2026-12-04. Issue #11183 (follow-up to the shared-trace exclusion, PR #11185).
Owner, 2026-12-04: "go. derive and probe all". Readings only; nothing wired; no
ACCURACY.md number changes. Beans `qou-99qc`, `qou-8t9i`, issue #10846 stay open.

## 1. Literature (read before computing)

Longo, *An analogue of the Kac–Wakimoto formula and black hole conditional entropy*,
CMP 186 (1997), gr-qc/9605073, introduction (read in full):

* (0.4) `F(ω|φ_ρ) = −½·β⁻¹·S_c(ρ)`, with `S_c` the Connes–Størmer conditional entropy;
  `½·S_c(ρ) = log d(ρ)` (Pimsner–Popa, `H(M|N) = log[M:N]`, and `d = Ind^{1/2}`).
* (0.5) `F(φ_σ|φ_ρ) = β⁻¹·log(d(σ)/d(ρ))`. The dimension enters as `log d`, not `log d²`.
* `β = 2π/a`: the temperature is geometric. It is an input, not a consequence of the algebra.
* `d` is additive over direct sums (Prop. 1.2). Multiplicativity over products,
  `d(ρσ) = d(ρ)d(σ)`, is the standard DHR fact (Doplicher–Haag–Roberts; Longo 1989); in the
  paper it is cited, not reread here.

Not read: §3 (Th. 3.4, Cor. 3.6) beyond the introduction's statement of (0.4)–(0.5). The
fetch of the PDF stopped in §2.2.

The corpus already uses the log law `F = −Λ·log Z` (owner, 2026-11-25), with `Z` a
weight-space trace of a word. Longo fixes **what `Z` is (a statistical dimension)** and
**what Λ is (the KMS temperature)**. That is the rule tested here.

## 2. Readings, all fixed before computing

Release `Q_β = T·ln(D_final/D_initial)`. Nucleon core: `n` and `p` are both isospin ½,
`d = [2]`, so they cancel; the release is the lepton side `T·ln(D_L/D_Ω)`.

Dimensions (`d(V_j) = [2j+1]_q`, the quantum dimension, which is the statistical dimension of a
U_q(sl₂) sector at real `q`):

| id | reading | `D_L/D_Ω` |
|---|---|---|
| D1 | particle sectors: `e⁻`, `ν̄ₑ` weak doublets, `0₁` and the γγ pair singlets | `[2]²` |
| D2 | strand sectors, lowest spin in each weight space: `L` (6 strands, 2 up, weight −1) spin 1; `Ω` (6 strands, 3 up, weight 0) spin 0 | `[3]` |
| D3 | strand count only (each strand `d = [2]`, 9 strands in and out) | `1` (release 0) |
| D1², D2² | the index `d²` in place of `d` (control: Longo says `log d`) | `[2]⁴`, `[3]²` |

Temperatures `T`: the corpus has three energies on record for this role:
`m_e` (CAL-1); the ruled unit `m_e/(−ln τ_e)`; order-zero `E₀ = m_e/(q(q−1))`.

That is 5 × 3 = 15 cells (D3 is 0 in all three).

**y₃ side.** Longo's thermal state on `V^{⊗3}` weights each spin-`j` sector by its statistical
dimension. Prediction Y1: those weights are the convention-D Markov weights,
`y₃ = [4]/[2]³ = (q⁴+1)/(q²+1)² = y_D`, so Longo reproduces the ruled trace and the ε route
stays at −43.16 %. Longo gives no new y₃.

## 3. Predictions and disclosure

* **P0.** No cell lies within 1 %. The chance of a hit by luck is estimated in the findings from
  the spread of the cells (log-uniform).
* **Y1** (derived): Longo's state = convention D on `H₃`; ε route unchanged.
* **Disclosure.** While choosing the readings I worked D1 and D2 with `T = m_e` in my head and saw
  about −9 % and −27 %. Those two cells are not blind; the other cells, the needed `T` and Y1
  are computed only after this file is pushed.

If no cell holds, Longo still answers a structural question: the release must be a log of
**dimensions** and the scale must be a **supplied temperature**, so C9-Λ is a calibration
question, not a derivation gap.

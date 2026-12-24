# C9-Λ round 9: three derivations of the charged electron anchor (preregistration)

Date 2026-12-03. Owner card 23:58Z: *"A. Run the three derivations"*. Round 8: under R2
(release `Λ·ln(t_L/t_Ω)`) the electron `σ₁σ₂σ₁` read in its charge sector, divided by
the sector dimension 3, gives Λ = 1.273·m_e, Q_β +30.96 %. Target `Z_X = 0.357431`.
Readings only; nothing wired. Issue #10846.

## 1. Literature first

- **Stability under idle strands.** The Markov trace is stable: `tr(x ⊗ 1) = tr(x)` after
  normalisation (Jones 1987 §5; Wenzl 1988 eq. (3.1)). A charge-resolved trace is not.
  On `V^{⊗(3+m)}` a weight space of a split word decomposes as a sum over how the ups
  divide between blocks (Vandermonde). So the per-sector normalisation of round 8
  depends on m, and the tower (owner ruling 2026-09-03, *"full tower"*) fixes it by a limit.
- **Charge in the tower.** The electron has charge ±1, so its sector at `n = 3+m`
  strands is `2u − n = ±1`. The limit is taken along that sequence.
- **Quantum dimensions.** Kassel VII and Turaev I: the quantum dimension of `V^{⊗n}` is
  `[2]^n`, and the q-binomial `[n choose u]` is the graded count of its weight-u basis.
- **Ruled lepton words.** The cost-minimal six-strand γγ lepton words are `V₀²V₁`,
  `V₀V₁V₀` and `V₁V₀²` (`lepton_minimal_words_equal_trace`: one W_L trace). Round 6
  used `V₀²V₁` only.

## 2. Derivations and predictions (fixed before computing)

- **D1 tower limit.** `Z(m) = t_{u}(e ⊗ 1^m)/C(3+m, u)` with `2u − (3+m) = 1`, m → ∞.
  Since round 8 found `t_a(e) = c` for every a, Vandermonde gives
  `Z(m) = c·Σ_{a=0..3} C(m, u−a)/C(m+3, u)`. Prediction (arithmetic done while
  drafting, before running): `Z → c/2 = 0.684`, Λ/m_e ≈ 2.63, Q_β ≈ +170 %. So the tower
  moves the anchor **away** from the target.
- **D2 quantum-dimension normalisation.** `Z = c/[3 choose 1]_q` (symmetric); also its
  tower version with q-binomials. Prediction ≈ +29 % at n = 3.
- **D3 other lepton words.** Sector traces `t_L` (2 ups) and `t_Ω` (3 ups) of `V₀V₁V₀` and
  `V₁V₀²`. Prediction: they equal `V₀²V₁`'s (the W_L identity extends sector by sector).
  If not, R2's release depends on the word, which is a defect in R2.

P0: no derivation lands within 10 %.

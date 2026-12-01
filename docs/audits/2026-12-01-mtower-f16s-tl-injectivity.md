# M_tower F16s: R-TL injectivity, TL_n → End(V^{⊗n}), proved in Lean for n ≤ 4

2026-12-01. Owner, verbatim (relayed by the lead): *"prove R-TL as a theorem"*. Coordinator: F20.
My piece is injectivity. Pre-registered in
`computations/probes/mtower/f16s_tl_injectivity_preregistration.md`, committed before any
computation. Probe only; no paper content changed; no fitting.

## Files (`computations/probes/mtower/`)

- `f16s_tl_injectivity.lean`. lean-direct exit 0, about 4 min. All four theorems use only
  `propext`, `Classical.choice`, `Quot.sound`; no sorry.
- `f16s_tl_minor_gen.py` and `f16s_tl_lean_gen.py`: exact sympy, then generated Lean. The
  generator reproduces the committed TL₃ block exactly.

## Setup

- V = ℝ². The cup-cap on V⊗V is the corpus one, e = [[0,0,0,0],[0,q,−1,0],[0,−1,q⁻¹,0],[0,0,0,0]],
  from the F6b engine; e² = [2]e.
- Uᵢ = 1 ⊗ … ⊗ e ⊗ … ⊗ 1.
- The owner's sign e′ = −e rescales the generators by −1. That does not affect injectivity.

## Results

| item | verdict |
|---|---|
| H1: n = 2 (1, U₁) and n = 3 (5 Catalan words) are independent on V^{⊗n} for every real q > 0 | **PROVEN** (`tl2_words_independent`, `tl3_words_independent`) |
| H2: n = 4 (14 Catalan words) are independent for every q > 0 | **PROVEN** (`tl4_words_independent`) |
| H3: general n | **OPEN-with-route**; the nonvanishing input [k]_q > 0 for q > 1 is proved (`qint_pos`) |

### Method for n ≤ 4

- Exact sympy picks a square set of matrix entries on which the Catalan words form an invertible
  matrix. Its determinant is a pure monomial: **q, q⁴, q¹⁷** for n = 2, 3, 4. It is nonzero for
  every q ≠ 0, so the result holds well beyond q > 1, at every q > 0.
- In Lean, each word's entries are evaluated from the generator matrices by `simp`. Each
  coefficient cⱼ is then the explicit inverse-matrix combination of the entry equations
  (`linear_combination`, then `field_simp; ring`).
- The words used are the standard Jones normal-form words:
  - n = 3: 1, U₁, U₂, U₁U₂, U₂U₁.
  - n = 4: 1, U₁, U₂, U₃, U₁U₂, U₁U₃, U₂U₁, U₂U₃, U₃U₂, U₁U₂U₃, U₁U₃U₂, U₂U₁U₃, U₃U₂U₁, U₂U₁U₃U₂.
- They span TL_n, and dim TL_n = Catalan(n) (Jones; Kauffman's diagram basis). So independence
  of their images is injectivity of TL_n → End(V^{⊗n}). That spanning/dimension fact is the one
  standard input, cited; it is not formalised here.

### General n (route, cheaper option recorded)

- **Route.** The Markov trace τ on TL_n is the quantum trace on V^{⊗n}, so it factors through
  the representation. Hence ker ρ ⊆ rad(τ). The Gram form of τ is nondegenerate when
  [k]_q ≠ 0 for k ≤ n+1: the Jones–Wenzl recursion needs exactly these, and Di Francesco's
  meander determinant is a product of them.
- **What is proved now.** `qint_pos` gives [k]_q > 0 for q > 1. What remains is the Gram
  determinant, or the Jones–Wenzl construction for all n.
- **Evidence.** The monomial determinants q, q⁴, q¹⁷ suggest a closed form for this particular
  minor (a triangular structure), which could give an all-n proof by induction. Not attempted.

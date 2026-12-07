# M_tower F16s: R-TL injectivity step (3), TL_n → End(V^{⊗n}); n = 4 proved in Lean

2026-12-01. Owner, verbatim (relayed by the lead): *"prove R-TL as a theorem"*. Coordinator: F20.
This is step (3), injectivity. Pre-registered in
`computations/probes/mtower/f16s_tl_injectivity_preregistration.md`, committed before any
computation. Probe only; no paper content changed; no fitting.

## Conventions

These are F20's shared conventions, the same as `F12nTL.TL3_faithful` (#10708):
- any field 𝕜, with q ≠ 0;
- cap E = !![0,1;−q⁻¹,0] and cup X = !![0,−q;1,0];
- U = cup·cap, i.e. U((a,b),(c,d)) = X_ab·E_cd, with loop δ = −(q + q⁻¹);
- operators flattened to Fin 16, index i = Σ_k x_k 2^(3−k).

## Files (`computations/probes/mtower/`)

- `f16s_tl_injectivity.lean`. lean-direct exit 0, about 5 min. All four theorems use only
  `propext`, `Classical.choice`, `Quot.sound`; no sorry.
- `f16s_tl4_gen.py`: exact sympy. It builds U₁, U₂, U₃ from cup·cap, the 14 words, the entry
  minor (det −q¹⁷) and its inverse, and emits the Lean.

## Results

| item | verdict |
|---|---|
| n = 3 | already **PROVEN**: `F12nTL.TL3_faithful` (#10708, minor q⁴) |
| n = 4: the 14 Jones normal-form words are independent on V^{⊗4}, for every q ≠ 0, over any field | **PROVEN** (`TL4_faithful`, `TL4_linearIndependent`) |
| literal U₁ equals the cup·cap formula | **PROVEN** (`U1_formula`). U₂ and U₃ come from the same generator code. |
| general n | **OPEN-with-route**. Its nonvanishing input [k]_q > 0 for q > 1 is proved (`qint_pos`). |

### Method (n = 4)

- Exact sympy picks 14 entries on which the 14 words form an invertible matrix, with
  determinant **−q¹⁷**.
- Lean evaluates each word's entries from the generator matrices by `simp`. Each coefficient is
  then the explicit inverse-matrix combination of the entry equations (`linear_combination`, then
  `field_simp; ring`).
- At n = 4 no genericity hypothesis beyond q ≠ 0 is needed. The roots-of-unity obstruction first
  appears at larger n.
- The words are 1, U₁, U₂, U₃, U₁U₂, U₁U₃, U₂U₁, U₂U₃, U₃U₂, U₁U₂U₃, U₁U₃U₂, U₂U₁U₃, U₃U₂U₁,
  U₂U₁U₃U₂. They span TL₄, and dim TL₄ = Catalan(4) = 14.
- So `TL4_linearIndependent` applied to F20's family {ρ d} gives injectivity once F18's
  `TLDiagram 4 4` is matched to these words. That match is the remaining glue.

### General n (route)

- **Cheaper of F20's two options: (b), Markov-trace nondegeneracy.** The Markov trace is the
  quantum trace on V^{⊗n}, so it factors through ρ, and ker ρ ⊆ rad(τ).
- **When the radical is 0.** rad(τ) = 0 when [k]_q ≠ 0 for k ≤ n+1: Jones–Wenzl, or Goodman–Wenzl
  math/0206301 (no proper tensor ideal at generic δ). F20's genericity hypothesis
  ∀ k ≤ N, q^{2k} ≠ 1 is exactly [k]_q ≠ 0.
- **Proved now:** `qint_pos`.
- **Remaining:** the Jones–Wenzl recursion for all n in Lean.
- **Observation:** the minors for n = 2, 3, 4 have determinants q, q⁴, ±q¹⁷ — pure monomials.
  That suggests a triangular entry ordering, and so a possible all-n induction that avoids the
  Gram determinant entirely.

# Block units from Jucys–Murphy intertwiners (2026-12-18)

Thread: "Close colour k≥2 in the mass tower". Lean:
`folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/CableIntertwinerUnits.lean`.
Stacked on PR #15551 (`CableBlockCut`), whose cut takes the block units as a hypothesis.
Carl tapped "Yes, Lean first" on building them recursively, without matrices.

## What is proved (ring-first, stage 2, standard axioms)

1. **Intertwiner.** In any R-algebra, if `s² = h s + 1`, `L' = s L s` and `L L' = L' L`, then
   `Φ = s(L − L') + h L'` satisfies `Φ L = L' Φ`, `Φ L' = L Φ` and
   `Φ² = h² L L' − (L − L')²`. On a joint eigenvector `p` (`L p = α p`, `L' p = β p`),
   `Φ p` has eigenvalues `(β, α)` and `Φ² p = (h² α β − (α − β)²) p`.
   With `s = σ_k`, `L = L_k`, `L' = L_{k+1} = σ_k L_k σ_k` and `h = q − q⁻¹`, this is the
   Hecke intertwiner. For contents `c, c'` (`α = q^{2c}`, `β = q^{2c'}`) the scalar is
   `−(α − q² β)(α − q⁻² β)`, a unit exactly when `c − c' ≠ ±1`, i.e. on admissible swaps.
2. **Arrows.** Pairs `a ∈ p' B p`, `b ∈ p B p'` with `ba = p`, `ab = p'` compose and invert.
   An intertwiner with unit square on `p` and `p'` gives one (`intertwinerArrow`).
3. **Star units.** Arrows `p₀ → p_k` into an orthogonal family give units `u_ik = a_i b_k`
   with `u_ik u_lm = δ_kl u_im` and `u_kk = p_k`. With `Σ p_k` central and `p₀` primitive,
   they meet every hypothesis of `block_cable_cut` (`block_cable_cut_of_arrows`).

## What is still input

The Jucys–Murphy spectral facts for the block of shape λ: idempotents `π_T` (T ∈ SYT λ)
with `L_k π_T = q^{2 c_T(k)} π_T`, orthogonal, `Σ_T π_T` central, `π_{T₀}` primitive, and
`Φ_k π_T = π_{s_k T} Φ_k π_T` on admissible swaps. On main these are proved over a field
(`ExplicitCentralIdempotentGeneral`, via the seminormal Wedderburn isomorphism), not yet
over a ring without matrices. The swap graph on SYT λ is connected
(`syt_swapStep_connected`), so arrows reach every `T`.

## Literature

- A. Okounkov, A. Vershik, A new approach to the representation theory of the symmetric
  groups, Selecta Math. (N.S.) 2 (1996) 581–605 (Gelfand–Tsetlin basis, spectrum by contents).
- A. Ram, Affine Hecke algebras and generalized standard Young tableaux, J. Algebra 260
  (2003) 367–415 (intertwiners τ_i, their squares).
- A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group, AMS
  University Lecture Series 15 (1999), ch. 3.
- V. F. R. Jones, Hecke algebra representations of braid groups and link polynomials,
  Ann. of Math. 126 (1987) 335–388.

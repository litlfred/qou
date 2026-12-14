# Preregistration: the sinh channel of the crossing energy from a trace (2026-12-13)

Owner card (19:54Z), option *"Derive sinh part from a trace"* on "How should the crossing energy be
rebuilt so it depends only on the braid?". Context: `CrossingEnergyWordDependence.lean` proves that
`𝔈_cross = (p − m) cosh λ + (p + m) sinh λ` changes by `h = q − q⁻¹` under each cancelling pair, so
its `(p + m)` channel is a property of the written word.

## Literature
- HOMFLY polynomial `P(a, z)` is the normalised Ocneanu trace on the Hecke algebra
  `T² = zT + 1`, with `z` playing the role of `h = q − q⁻¹` (Jones 1987, `jones1987`).
- Morton–Franks–Williams: for any braid word on `n` strands with `c` crossings,
  `max deg_z P ≤ c − n + 1` (Morton 1986, `morton1986`; Franks–Williams 1987, `franks1987`).
  The bound is attained for homogeneous braids, where each generator occurs with one sign only
  (Cromwell 1989; Franks–Williams 1987).

## Candidate
`d(β) := max deg_z P(β̂) + n − 1`, the `h`-degree of the Ocneanu trace shifted by the strand
count. It is a class function of `β ∈ B_n` (a conjugacy invariant at fixed `n`). Candidate
replacement: `𝔈_trace = (p − m) cosh λ + d(β) sinh λ`.

## Predictions (fixed before the first run)
1. `d = p + m` on every homogeneous word tested: `σ₀^{2g}` (`g = 1, 2, 3`), `σ₀σ₁σ₀`,
   `V³ = (σ₀σ₁⁻¹)³`, `σ₀σ₁`.
2. `d` is unchanged when a cancelling pair is inserted or the word is conjugated by a letter,
   while `p + m` grows by 2.
3. On a non-homogeneous word (`σ₀σ₁⁻¹σ₀σ₁⁻¹…` excluded since homogeneous; test `σ₀²σ₁σ₀⁻¹σ₁` and
   `σ₀σ₁σ₀⁻¹σ₁⁻¹`), `d ≤ p + m`, with strict inequality in at least one case.
4. Every word the corpus currently uses for a particle in N26/N5 (meson, leptons `σ₀^{2g}`,
   electron `σ₀σ₁σ₀`, Borromean `V³`) is homogeneous, so the replacement moves none of their
   crossing energies.

Failure of 1 or 2 rejects the candidate. Exact arithmetic (sympy over `ℤ[a^{±1}, z^{±1}]`), no
measured input.

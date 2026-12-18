# Pre-registration: c₂ on γγ bonds for every A, Z, N (bean qou-qqm4, addendum C)

Written 2026-12-15 before `all_a_shadow_probe.py` was run. Disclosed: a scratch check
of the A = 3 cycle-count statement (step 2 below) was run in a temporary file while
looking for the argument; its output is what suggested prediction C2. This file fixes the
claim, the proof outline and the checks before the committed probe runs.

## Claim

Let a nucleus have `A` nucleons on `3A` strands, nucleon `k` on strands `3k, 3k+1, 3k+2`.
Let `Y` be any split word (each nucleon's word on its own three strands, any species, so
any `Z`, `N`), and let the bonds be any finite set of ruled γγ bonds
`B_b = g_b · V(s_b)³ · g_b⁻¹` (`V(s) = σ_s σ_{s+1}⁻¹`, `g_b` any braid word), each joining
two different nucleons: the support of the 3-cycle `g_b(s_b s_{b}+1 s_b+2)`, read at `q = 1`,
is not inside one nucleon. Then

    c₂ = [ε²] ( tr(Y) − tr(Y · ∏_b B_b) ) = 0,     q = 1 + ε,

for every `A`, `Z`, `N` and every such bond set. In (Z, N) the closed form is `c₂ ≡ 0`.

## Proof outline (what the probe checks, step by step)

1. **Only the q = 1 shadow enters.** `V³ − 1 = O(ε²)` (`vertex_cube`), so
   `∏_b B_b − 1 = Σ_b g_b(V³ − 1)g_b⁻¹ + O(ε⁴)` and, since `g_b g_b⁻¹ = 1`,
   `[ε²](g_b V³ g_b⁻¹) = ḡ_b W ḡ_b⁻¹` with `W = [ε²]V³ = 4(s_s s_{s+1} − s_{s+1} s_s)`
   (the h² term of `trace_diff_bond`, h = 2ε + O(ε²)) and `ḡ_b` the permutation of `g_b`.
   Hence `c₂ = 4 Σ_b ( tr₁(Ȳ·c_b⁻¹) − tr₁(Ȳ·c_b) )` up to the orientation convention, with
   `c_b = ḡ_b (s, s+1, s+2) ḡ_b⁻¹` a 3-cycle, `Ȳ ∈ S₃^A` the q = 1 image of `Y`, and
   `tr₁(π) = z^{n − #cycles(π)}`, `z = 1/2` (convention D at q = 1; Jones 1987, cited as in
   `GammaGammaSplitWordShadow`).
2. **Each bond term is zero.** For `Ȳ ∈ S₃^A` and a 3-cycle `c` whose support meets at
   least two nucleons, `#cycles(Ȳ c) = #cycles(Ȳ c⁻¹)`.
3. **Reduction to A ≤ 3.** Blocks of `Ȳ` that `c` does not touch are unions of cycles of both
   `Ȳc` and `Ȳc⁻¹` and contribute the same count to each; the touched blocks are at most
   three. So step 2 for every `A` follows from step 2 at `A = 2` (support pattern 1 + 2) and
   `A = 3` (patterns 1 + 2 and 1 + 1 + 1), each a finite check.

## Predictions (fixed now)

- **C1.** Step 2 holds exhaustively at `A = 2` (36 × all 3-cycles meeting both nucleons).
- **C2.** Step 2 holds exhaustively at `A = 3` (216 × all 3-cycles meeting ≥ 2 nucleons),
  for both support patterns.
- **C3.** Step 2 FAILS for some 3-cycle inside one nucleon (so the hypothesis is needed).
- **C4.** Cross-check of step 1 against the exact H₆ runs: the shadow formula reproduces
  `c₂ = 0` on the nine split words and `+3, −3, 3/2` on `σ₂σ₃, σ₃σ₂, σ₁σ₂σ₃`
  (`run3.out.txt`), as `GammaGammaSplitWordShadow` already does in Lean.
- **C5.** Step 3 checked directly at `A = 4` on a random sample of 2,000 (Ȳ, c) pairs
  (seeded), as a test of the reduction, not as evidence for the claim.

Exact integer arithmetic only (cycle counts and `Fraction`). No q₀, no measured value.

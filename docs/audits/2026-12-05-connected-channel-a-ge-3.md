# Connected channel of the Markov trace beyond the deuteron (A = 3, 4)

**Date:** 2026-12-05 · **Requested by:** Carl (thread "Close the deuteron deficit and descent split", "Continue") ·
**Bean:** `qou-3q7t` (re-scoped 2026-12-05) · **Probe:** `computations/probes/connected_channel_a_ge_3/` (+ witness) ·
**Tier:** zero-fit diagnostic. Nothing wired. No measured value enters the probe; AME appears only in the comparison column below.

## 1. Literature

* Hecke algebra basis `T_w`, parabolic subalgebras and the Ocneanu trace: Geck–Pfeiffer (2000) §4, §8; Jones (1987).
* Closure of a positive permutation braid is connected iff its reduced word uses every generator
  (the permutation is then not in a proper Young subgroup; standard).
* Deuteron connected channel: PR #11448 (`connected_part_cube`), PR #11669 (`connected_part_interface`).

## 2. The reading

For `x ∈ H_A(q)` expand `x = Σ_w c_w T_w` with `T_s² = h T_s + 1`. The **connected part** keeps the `w` whose
reduced words use every generator; every other `T_w` lies in a proper parabolic `H_k ⊗ H_{A−k}` and is a split
channel. Define `R_A(x) = tr(conn x)/tr(σ₁⋯σ_{A−1})` with `tr` the convention-D Ocneanu trace. At `A = 2`,
`x = σ³`: `conn x = ∇₃(h)σ`, so `R₂ = 1 + h²` (checked to 1e−25), which is the wired row
`B_D = E⁺ ∇₃(h)`.

Which `A`-strand word generalises `σ³` is not fixed by the corpus. Three natural ones, all equal to `σ³` at `A = 2`:
the half twist cubed `Δ_A³`, the Coxeter word cubed `(σ₁⋯σ_{A−1})³`, and full twist times Coxeter `Δ_A² σ₁⋯σ_{A−1}`.

## 3. Numbers (proton pin, convention D)

| word | `R₃/R₂` | `R₄/R₂` |
|---|---|---|
| `Δ_A³` | 2.4629 | 5.8023 |
| `(σ₁⋯σ_{A−1})³` | 0.4687 | 2.3411 |
| `Δ_A² · σ₁⋯σ_{A−1}` | 1.5472 | 3.2558 |
| *comparison only:* `B_AME(A)/B_AME(D)` (T; ⁴He) | 3.813 | 12.72 |

With the deuteron scale `E⁺` held fixed, the largest candidate (`Δ_A³`) gives `B_T ≈ 5.48 MeV` (−35 %) and
`B(⁴He) ≈ 12.9 MeV` (−54 %). The other two are lower.

## 4. Verdict

Negative, scope (a). A single-word connected-channel reading at the deuteron scale under-binds A = 3 and A = 4
for every candidate word tried. The ranking of the three words is reported, not used to choose one (no choice by
the miss). What would move it: (i) a derived A-dependent scale in place of `E⁺` (the deuteron's `[3][4]/3`
is a `j = 1` rotational factor and has no derived A ≥ 3 analogue), or (ii) a derived rule for the channel word.
Neither is attempted here. The A ≥ 3 gap stays open on `qou-3q7t`.

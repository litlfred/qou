/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/

/-!
# The s-shell spin-isospin multiplets lie on one Casimir shell (Kostant Dirac kernel for `su(4) ⊃ su(2)×su(2)×u(1)`)

Companion of `docs/audits/2026-12-05-dirac-induced-characters.md`. Core Lean only, no Mathlib, no `sorry`.

The Kostant spinor of `su(4)/s(u(2)×u(2))` has six `h`-types, indexed by Young diagrams `λ` in a `2×2`
box (Cauchy / Howe duality): `(S,T)` from `λ = (λ₁,λ₂)` is `2S = λ₁ − λ₂`, `2T = (λ')₁ − (λ')₂`, and the
nucleon number is `k = λ₁ + λ₂`. Everything is scaled by 4 so it stays in `ℕ`/`ℤ`:
`4·(S(S+1) + T(T+1) + (k−2)²/2) = (2S)² + 2(2S) + (2T)² + 2(2T) + 2(k−2)²`.

`Casimir shell`: this quantity equals `8` on every type (so `S(S+1)+T(T+1)+(k−2)²/2 = 2`), which is the
statement `D² = 0` on the Dirac kernel. A finite computation; no measured value enters.
-/

namespace QOU.Nuclear.SShellDirac

/-- `(2S, 2T, k)` of the six Pauli-allowed s-shell multiplets. -/
def types : List (Nat × Nat × Nat) :=
  [(0, 0, 0), (1, 1, 1), (2, 0, 2), (0, 2, 2), (1, 1, 3), (0, 0, 4)]

/-- Four times `S(S+1) + T(T+1) + (k−2)²/2`, in terms of `s = 2S`, `t = 2T`. -/
def shell4 (s t k : Nat) : Int :=
  (s : Int) * s + 2 * s + (t : Int) * t + 2 * t + 2 * (((k : Int) - 2) * ((k : Int) - 2))

theorem all_on_one_shell : ∀ x ∈ types, shell4 x.1 x.2.1 x.2.2 = 8 := by decide

/-- Multiplicity `(2S+1)(2T+1)` of the six types sums to `2^4`: the whole spinor. -/
theorem dims_sum : (types.map fun x => (x.1 + 1) * (x.2.1 + 1)).sum = 16 := by decide

/-- Each nucleon number `k ≤ 4` occurs: the dimensions by `k` are `1,4,6,4,1` (binomial row 4). -/
theorem dims_by_k :
    (List.range 5).map (fun k =>
      ((types.filter fun x => x.2.2 = k).map fun x => (x.1 + 1) * (x.2.1 + 1)).sum)
      = [1, 4, 6, 4, 1] := by decide

end QOU.Nuclear.SShellDirac

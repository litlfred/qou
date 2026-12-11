/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/

/-!
# The broken roots of `sl₅` relative to `S(U(2)×U(3))`

Companion of `CharacterCompletenessTable` (core Lean, `decide`, no Mathlib). Candidate-symmetry test:
`SU(5)` acts on `V ⊕ W*` and preserves the trivialisation of `Λ⁵`; the structure group of the model is the
stabiliser `S(U(2)×U(3))` of the `2 + 3` split. Lines `0,1` are `V`, lines `2,3,4` are `W*`.
Scaled by 6: `6 Y(line) = 3` on `V`, `−2` on `W*` (`2 yV + 3 yW = 0`), `6 T₃ = ±3` on `V₁, V₂`, `0` on `W*`.

The root `e_i − e_k` has `6Y = 6Y(i) − 6Y(k)` and `6T₃ = 6T₃(i) − 6T₃(k)`, `6Q = 6Y + 6T₃`.

* `root_count`: 20 roots; `gauge_roots_count`: 8 inside the subgroup (6 colour + 2 weak);
  `broken_count`: 12 leave it.
* `broken_hypercharge`: every broken root has `6Y = ±5`, i.e. `Y = ±5/6`.
* `broken_charges`: the broken roots' `6Q` values are `±8` (three each) and `±2` (three each), i.e.
  `Q = ±4/3, ±1/3`.
* `gauge_neutral`: every unbroken root has `Y = 0`.

Scope: this is a statement about the Lie algebra `sl₅` acting on the module; it does **not** say SU(5) is a
symmetry of the model (V and W are separate objects there). No measured values.
-/

namespace QOU.StandardModel.Sl5BrokenRoots

def y6 (i : Nat) : Int := if i < 2 then 3 else -2
def t6 (i : Nat) : Int := if i = 0 then 3 else if i = 1 then -3 else 0
def roots : List (Nat × Nat) :=
  (List.range 5).flatMap fun i => ((List.range 5).filter (· ≠ i)).map fun k => (i, k)
def broken (r : Nat × Nat) : Bool := decide (r.1 < 2) != decide (r.2 < 2)
def rootY (r : Nat × Nat) : Int := y6 r.1 - y6 r.2
def rootQ (r : Nat × Nat) : Int := rootY r + (t6 r.1 - t6 r.2)

theorem root_count : roots.length = 20 := by decide
theorem broken_count : (roots.filter broken).length = 12 := by decide
theorem gauge_roots_count : (roots.filter fun r => !broken r).length = 8 := by decide
theorem gauge_neutral : ∀ r ∈ roots.filter (fun r => !broken r), rootY r = 0 := by decide
theorem broken_hypercharge : ∀ r ∈ roots.filter broken, rootY r = 5 ∨ rootY r = -5 := by decide
def qRange : List Int := (List.range 41).map fun (n : Nat) => (n : Int) - 20

theorem broken_charges :
    ∀ q ∈ qRange, ((roots.filter broken).filter fun r => rootQ r = q).length =
      (if q = 8 ∨ q = -8 ∨ q = 2 ∨ q = -2 then 3 else 0) := by decide

theorem sl5_dimension : roots.length + 4 = 24 := by decide

/-! ## Charge quantisation from the central `ℤ/6` (Tong, arXiv:1705.01853; no window, all integers)

An irrep with `SU(2)` parity `s`, colour triality `t` and `6Y = w` descends to `(SU(3)×SU(2)×U(1))/ℤ₆`
iff `2t + 3s + w ≡ 0 (mod 6)`. Its electric charges are `6Q = w + e` with `e = 0` (`s = 0`) or `e = ±3`
(`s = 1`, the two `T₃` values). Then `6Q ≡ −2t (mod 6)`: charge is quantised in units of `1/3` and its
class mod 1 is fixed by the triality, for **every** allowed irrep, without any window. -/

theorem charge_quantisation (s t : Nat) (hs : s < 2) (w e : Int)
    (hz : (2 * (t : Int) + 3 * (s : Int) + w) % 6 = 0)
    (he : (s = 0 ∧ e = 0) ∨ (s = 1 ∧ (e = 3 ∨ e = -3))) :
    (w + e + 2 * (t : Int)) % 6 = 0 := by
  rcases he with ⟨h1, h2⟩ | ⟨h1, h2 | h2⟩ <;> subst h1 <;> subst h2 <;> omega

/-- Corollary: `3Q` is an integer, `6Q` is even. -/
theorem three_Q_integral (s t : Nat) (hs : s < 2) (w e : Int)
    (hz : (2 * (t : Int) + 3 * (s : Int) + w) % 6 = 0)
    (he : (s = 0 ∧ e = 0) ∨ (s = 1 ∧ (e = 3 ∨ e = -3))) :
    (w + e) % 2 = 0 := by
  have := charge_quantisation s t hs w e hz he
  omega

end QOU.StandardModel.Sl5BrokenRoots

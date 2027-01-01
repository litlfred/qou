import QOU.BraidsAndKnots.BraidClosureGeometry
import QOU.BraidsAndKnots.BraidClosureSurface

/-!
# `prop:braid-closure-geometry` — the four items in one statement

The library module `QOU.BraidsAndKnots.BraidClosureGeometry` proves each item of
the proposition as a separate declaration.  This file adds the two pieces the
statement asserts that were not stated there, and bundles everything:

* `strandPerm_setSigns`: the signs `ε_j` do not affect `π_W`;
* `odd_word_genus`: for every odd-length word in `B₃`, the Seifert count gives
  `2g = L − 3`, the general form of the genus `(L − 3)/2` (previously only the
  `L = 11` instance `nucleon_words_genus_four`).

The closed braid is the polygonal link `link W` in `ℝ³`. `link_components` identifies its components with the cycles
of `π_W`, and `surface W` is an embedded oriented triangulated surface with boundary `link W`, whose Euler characteristic
`n − L` is computed in `surface_euler` (module `QOU.BraidsAndKnots.BraidClosureSurface`).
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.BraidClosure

open Equiv Equiv.Perm

/-- Replace every sign of a word by a chosen one. -/
def setSigns {n : ℕ} (f : Letter n → Bool) (W : List (Letter n)) : List (Letter n) :=
  W.map fun a => { a with pos := f a }

/-- **The signs do not affect the strand permutation.** -/
theorem strandPerm_setSigns {n : ℕ} (f : Letter n → Bool) (W : List (Letter n)) :
    strandPerm (setSigns f W) = strandPerm W := by
  induction W with
  | nil => rfl
  | cons a w ih =>
    simp only [setSigns, List.map_cons] at ih ⊢
    simp only [strandPerm, ih, Letter.swap]

/-- **The genus `(L − 3)/2` for every odd word in `B₃`.**  An odd word closes to
`C = 2` components (`odd_word_two_components`), so the Seifert count
`χ = 3 − L = 2 − 2g − C` gives `2g = L − 3`. -/
theorem odd_word_genus (W : List (Letter 3)) (hW : Odd W.length) (g : ℤ)
    (hχ : (3 - W.length : ℤ) = 2 - 2 * g - numComponents W) :
    2 * g = W.length - 3 := by
  have hC := odd_word_two_components W hW
  rw [hC] at hχ
  push_cast at hχ
  linarith

/-- **`prop:braid-closure-geometry`, items 1–4.**
(1) the component lengths sum to `n`, their lcm is `ord π_W`, and the strands
recur after `m` traversals iff `lcm ℓ_c ∣ m`; the signs do not affect `π_W`.
(2) the rotor pair keeps distance `a₀ = 2h`, and a spectator at offset
`|d| ≥ 3h` stays at distance `≥ a₀`.
(3) the closed braid has `C` components and bounds a surface with `χ = n − L`; the surface is connected when every
generator occurs, and then it has genus `g` exactly when `2g = L − n − C + 2`.
(4) in `B₃` the period is 1, 2 or 3, every odd word closes to two components,
and its Seifert genus satisfies `2g = L − 3`. -/
theorem braid_closure_geometry :
    (∀ (n : ℕ) (W : List (Letter n)),
      (componentLengths W).sum = n ∧
      (componentLengths W).lcm = orderOf (strandPerm W) ∧
      (∀ m : ℕ, strandPerm W ^ m = 1 ↔ (componentLengths W).lcm ∣ m) ∧
      ∀ f : Letter n → Bool, strandPerm (setSigns f W) = strandPerm W) ∧
    (∀ (R : Type) [CommRing R] (mx my h c s : R), c ^ 2 + s ^ 2 = 1 →
      ((mx + h * c) - (mx - h * c)) ^ 2 + ((my + h * s) - (my - h * s)) ^ 2 = (2 * h) ^ 2) ∧
    (∀ (K : Type) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (d c s h ε : K),
      0 ≤ h → c ^ 2 + s ^ 2 = 1 → 3 * h ≤ |d| → (ε = 1 ∨ ε = -1) →
      (2 * h) ^ 2 ≤ (d - ε * h * c) ^ 2 + (ε * h * s) ^ 2) ∧
    (∀ (n : ℕ) (W : List (Letter n)), (link W).k = numComponents W ∧ (surface W).euler = n - W.length ∧
      (0 < n → (∀ i : ℕ, i + 1 < n → ∃ a ∈ W, a.i.val = i) → (surface W).Connected ∧
        ∀ g : ℕ, (surface W).HasGenus g ↔ (2 * g : ℤ) = W.length - n - numComponents W + 2)) ∧
    (∀ W : List (Letter 3),
      ((componentLengths W).lcm = 1 ∨ (componentLengths W).lcm = 2 ∨
        (componentLengths W).lcm = 3) ∧
      (Odd W.length → numComponents W = 2 ∧
        ∀ g : ℤ, (3 - W.length : ℤ) = 2 - 2 * g - numComponents W → 2 * g = W.length - 3)) :=
  ⟨fun _ W => ⟨sum_componentLengths W, lcm_componentLengths W, period_iff W,
      fun f => strandPerm_setSigns f W⟩,
   fun _ _ mx my h c s hcs => rotor_pair_dist mx my h c s hcs,
   fun _ _ _ _ d c s h ε hh hcs hd hε => spectator_clear d c s h hh hcs hd ε hε,
   fun _ W => ⟨link_components W, surface_euler W, fun hn hW => ⟨surface_connected hn W hW, fun g =>
      (surface_hasGenus_iff W g).trans (and_iff_right (surface_connected hn W hW))⟩⟩,
   fun W => ⟨three_strand_period W, fun hW =>
      ⟨odd_word_two_components W hW, fun g hχ => odd_word_genus W hW g hχ⟩⟩⟩

end QOU.BraidsAndKnots.BraidClosure

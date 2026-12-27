import Mathlib.Tactic

/-!
# Four spin-isospin states on every close packing

A close packing is a stack of triangular layers. In layer coordinates a site is `(x, y, k)`, where
`k` counts layers and `x`, `y` are both congruent mod 3 to the displacement `h k` of the layer.
Two sites touch when nine times their squared distance, `x² + xy + y² + 6 k²` in differences,
is 9. Give a site the parities of `x` and `y` as its state. Then touching sites always have
different states, whatever the order of the layers, so every tetrahedron of touching sites
carries all four states. The rule of four different states therefore does not tell the cubic
stacking from the hexagonal one (named choice N48). No measured value enters.
-/

namespace QOU.Nuclear.StackingFourStates

/-- Nine times the squared distance, in units of the spacing, between two sites of a
close-packed stack that differ by `(x, y)` in a layer and by `k` layers. -/
def dist9 (u v : ℤ × ℤ × ℤ) : ℤ :=
  (u.1 - v.1) ^ 2 + (u.1 - v.1) * (u.2.1 - v.2.1) + (u.2.1 - v.2.1) ^ 2 + 6 * (u.2.2 - v.2.2) ^ 2

/-- The sites of the stack whose layer `k` is displaced by `h k`. -/
def Site (h : ℤ → ℤ) (u : ℤ × ℤ × ℤ) : Prop := u.1 % 3 = h u.2.2 % 3 ∧ u.2.1 % 3 = h u.2.2 % 3

/-- The state of a site: the parities of its two layer coordinates. -/
def state (u : ℤ × ℤ × ℤ) : ZMod 2 × ZMod 2 := (u.1, u.2.1)

theorem touching_states_ne {u v : ℤ × ℤ × ℤ} (d : dist9 u v = 9) : state u ≠ state v := by
  intro e
  simp only [state, Prod.mk.injEq, ZMod.intCast_eq_intCast_iff, Int.ModEq] at e
  obtain ⟨a, ha⟩ : ∃ a, u.1 - v.1 = 2 * a := ⟨(u.1 - v.1) / 2, by omega⟩
  obtain ⟨b, hb⟩ : ∃ b, u.2.1 - v.2.1 = 2 * b := ⟨(u.2.1 - v.2.1) / 2, by omega⟩
  have d' : 4 * (a ^ 2 + a * b + b ^ 2) + 6 * (u.2.2 - v.2.2) ^ 2 = 9 := by
    rw [← d, dist9, ha, hb]; ring
  omega

/-- Four mutually touching sites carry each of the four states exactly once. -/
theorem tetrahedron_all_states (f : Fin 4 → ℤ × ℤ × ℤ)
    (d : ∀ i j, i ≠ j → dist9 (f i) (f j) = 9) : Function.Bijective (state ∘ f) :=
  (Fintype.bijective_iff_injective_and_card _).2
    ⟨fun i j e => by_contra fun n => touching_states_ne (d i j n) e, by decide⟩

/-- Hexagonal packing, `ABAB…`: the triangle `(0,0,0), (3,0,0), (0,3,0)` has a touching site on
each side, so two tetrahedra share a face; the two outer sites have the same state, and their
squared distance is `24/9`, more than the `18/9` between equal states of the cubic packing. -/
theorem hexagonal_shared_face :
    let h : ℤ → ℤ := fun k => k % 2
    let t : Fin 3 → ℤ × ℤ × ℤ := ![(0, 0, 0), (3, 0, 0), (0, 3, 0)]
    (∀ i, Site h (t i)) ∧ Site h (1, 1, 1) ∧ Site h (1, 1, -1) ∧
      (∀ i j, i ≠ j → dist9 (t i) (t j) = 9) ∧
      (∀ i, dist9 (t i) (1, 1, 1) = 9 ∧ dist9 (t i) (1, 1, -1) = 9) ∧
      state (1, 1, 1) = state (1, 1, -1) ∧ dist9 (1, 1, 1) (1, 1, -1) = 24 := by
  unfold Site dist9 state; decide

/-- Cubic packing, `ABCABC…`: two sites with the same state at squared distance `18/9`. -/
theorem cubic_equal_states :
    Site id (0, 0, 0) ∧ Site id (-2, 4, 1) ∧ state (0, 0, 0) = state (-2, 4, 1) ∧
      dist9 (0, 0, 0) (-2, 4, 1) = 18 := by
  unfold Site dist9 state; decide

/-- **Four states on every close packing**: touching sites differ in state, a tetrahedron carries
all four, and the examples of the hexagonal and the cubic packing. -/
theorem four_states :
    (∀ u v, dist9 u v = 9 → state u ≠ state v) ∧
    (∀ f : Fin 4 → ℤ × ℤ × ℤ, (∀ i j, i ≠ j → dist9 (f i) (f j) = 9) →
      Function.Bijective (state ∘ f)) ∧
    (let h : ℤ → ℤ := fun k => k % 2
     let t : Fin 3 → ℤ × ℤ × ℤ := ![(0, 0, 0), (3, 0, 0), (0, 3, 0)]
     (∀ i, Site h (t i)) ∧ Site h (1, 1, 1) ∧ Site h (1, 1, -1) ∧
       (∀ i j, i ≠ j → dist9 (t i) (t j) = 9) ∧
       (∀ i, dist9 (t i) (1, 1, 1) = 9 ∧ dist9 (t i) (1, 1, -1) = 9) ∧
       state (1, 1, 1) = state (1, 1, -1) ∧ dist9 (1, 1, 1) (1, 1, -1) = 24) ∧
    (Site id (0, 0, 0) ∧ Site id (-2, 4, 1) ∧ state (0, 0, 0) = state (-2, 4, 1) ∧
      dist9 (0, 0, 0) (-2, 4, 1) = 18) :=
  ⟨fun _ _ => touching_states_ne, tetrahedron_all_states, hexagonal_shared_face,
    cubic_equal_states⟩

end QOU.Nuclear.StackingFourStates

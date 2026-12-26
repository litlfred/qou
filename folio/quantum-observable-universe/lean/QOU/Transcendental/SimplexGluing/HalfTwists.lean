import QOU.Transcendental.SimplexGluing.HalfTwist

/-!
# SimplexGluing: the half twists of the two letters

* `HalfTwists Ψ`: for the letter `true`, `Ψ true` is the half twist of the corners `(0, 1)` and `(1, 1)`, and for the
  letter `false`, `Ψ false` is its mirror image in the diagonal, the half twist of `(1, 0)` and `(1, 1)`.
* `exists_half_twists`: half twists exist.

Archimedean step: T3 `exists_half_twists`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- The mirror image of the pillowcase in the diagonal. -/
def pillowSwap : Pillowcase ℝ → Pillowcase ℝ := Quot.map Prod.swap fun _ _ ⟨m, n, h⟩ => ⟨n, m, h.imp And.symm And.symm⟩

/-- The mirror image for the letter `false`. -/
def pillowFlip (b : Bool) (z : Pillowcase ℝ) : Pillowcase ℝ := if b then z else pillowSwap z

/-- **The half twists of the two letters.** -/
structure HalfTwists (Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ) : Prop where
  continuous : ∀ b, Continuous fun p : ℝ × Pillowcase ℝ => Ψ b p.1 p.2
  continuous_symm : ∀ b, Continuous fun p : ℝ × Pillowcase ℝ => (Ψ b p.1).symm p.2
  /-- The twist starts at the time `0`, … -/
  start : ∀ b, ∀ t ≤ 0, Ψ b t = Equiv.refl _
  /-- … and it is a shear from the time `1` on. -/
  shear : ∀ b t, 1 ≤ t → ∀ x : ℝ × ℝ, Ψ b t (Pillowcase.mk x) =
    Pillowcase.mk (if b then (x.1 + x.2, x.2) else (x.1, x.1 + x.2))
  /-- Two corners stay. -/
  fixed : ∀ b t, ∀ x ∈ ({0, 1} : Set ℝ),
    Ψ b t (pillowFlip b (Pillowcase.mk (x, 0))) = pillowFlip b (Pillowcase.mk (x, 0))
  /-- The other two corners make a half turn round each other in the disc `capChart`. -/
  turn : ∀ b t, 0 ≤ t → t ≤ 1 → ∀ x ∈ ({0, 1} : Set ℝ),
    capLevel (pillowFlip b (Ψ b t (pillowFlip b (Pillowcase.mk (x, 1))))) ≤ 0 ∧
      capChart (pillowFlip b (Ψ b t (pillowFlip b (Pillowcase.mk (x, 1))))) = rotate t (1 / 2 - x, 0)

/-- **Half twists exist.** -/
theorem exists_half_twists : ∃ Ψ, HalfTwists Ψ := by
  obtain ⟨Φ, cΦ, cΦ', h0, h1, hfix, hturn⟩ := exists_half_twist
  have cm := pillow_topology.1
  have ss : ∀ z, pillowSwap (pillowSwap z) = z := by rintro ⟨x⟩; rfl
  have cs : Continuous pillowSwap := continuous_quot_lift _ (cm.comp continuous_swap)
  let σ : Pillowcase ℝ ≃ Pillowcase ℝ := ⟨pillowSwap, pillowSwap, ss, ss⟩
  let Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ := fun b t => if b then Φ t else σ.trans ((Φ t).trans σ)
  have cp : Continuous fun p : ℝ × Pillowcase ℝ => (p.1, pillowSwap p.2) :=
    continuous_fst.prodMk (cs.comp continuous_snd)
  refine ⟨Ψ, ?_⟩
  refine ⟨fun b => ?_, fun b => ?_, fun b t ht => ?_, fun b t ht x => ?_, fun b t x hx => ?_, fun b t t0 t1 x hx => ?_⟩
  · cases b
    · exact cs.comp (cΦ.comp cp)
    · exact cΦ
  · cases b
    · exact cs.comp (cΦ'.comp cp)
    · exact cΦ'
  · cases b
    · refine Equiv.ext fun z => ?_
      change pillowSwap (Φ t (pillowSwap z)) = z
      rw [h0 t ht]; exact ss z
    · exact h0 t ht
  · cases b
    · change pillowSwap (Φ t (Pillowcase.mk (x.2, x.1))) = _
      rw [h1 t ht]
      exact congrArg Pillowcase.mk (Prod.ext rfl (add_comm _ _))
    · exact h1 t ht x
  · have : Φ t (Pillowcase.mk (x, 0)) = Pillowcase.mk (x, 0) := by
      rcases hx with rfl | rfl
      · exact (hfix t).1
      · exact (hfix t).2
    cases b
    · change pillowSwap (Φ t (pillowSwap (pillowSwap (Pillowcase.mk (x, 0))))) = pillowSwap (Pillowcase.mk (x, 0))
      rw [ss, this]
    · exact this
  · have : capLevel (Φ t (Pillowcase.mk (x, 1))) ≤ 0 ∧
        capChart (Φ t (Pillowcase.mk (x, 1))) = rotate t (1 / 2 - x, 0) := by
      rcases hx with rfl | rfl
      · rw [sub_zero]; exact (hturn t t0 t1).1
      · rw [show (1 / 2 - 1 : ℝ) = -1 / 2 by norm_num]; exact (hturn t t0 t1).2
    cases b
    · change capLevel (pillowSwap (pillowSwap (Φ t (pillowSwap (pillowSwap (Pillowcase.mk (x, 1))))))) ≤ 0 ∧
        capChart (pillowSwap (pillowSwap (Φ t (pillowSwap (pillowSwap (Pillowcase.mk (x, 1))))))) = _
      rw [ss, ss]; exact this
    · exact this

end QOU.Core.SimplexGluing

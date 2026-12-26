/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Smearing.OrbitTuples
import QOU.Transcendental.MathlibExt.SingularAffine

/-!
# Straight simplices of a quotient

Let `Γ` act on `Y`. A system of straight simplices (`Straight`) assigns to every tuple of points of
`Y` a singular simplex with these vertices, so that the faces of a straight simplex are straight and
the elements of `Γ` map straight simplices to straight simplices. Geodesic simplices in hyperbolic
space are an example.

If `p : Y → M` is constant on the orbits of `Γ` and `x₀` is a point of `Y`, the image in `M` of the
straight simplex on `γ₀ x₀, …, γₙ x₀` depends only on the orbit of the tuple `γ` under `Γ`
(`Straight.family`). So the smeared chains of `MathlibExt.Smearing.Smear` are chains of `M`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing

open MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SingularAffine

/-- Straight simplices, natural under faces and under `Γ`. -/
structure Straight (Γ Y : Type) [Group Γ] [TopologicalSpace Y] [MulAction Γ Y] where
  /-- The straight simplex with given vertices. -/
  S : ∀ n : ℕ, (Fin (n + 1) → Y) → C(Δ n, Y)
  face : ∀ (n : ℕ) (i : Fin (n + 2)) (v : Fin (n + 2) → Y) (t : Δ n),
    S (n + 1) v (lin (fv n i) t) = S n (v ∘ i.succAbove) t
  smul : ∀ (n : ℕ) (h : Γ) (v : Fin (n + 1) → Y) (t : Δ n), S n (h • v) t = h • S n v t
  vertex : ∀ (n : ℕ) (v : Fin (n + 1) → Y) (i : Fin (n + 1)), S n v (vert n i) = v i

variable {Γ Y M : Type} [Group Γ] [TopologicalSpace Y] [MulAction Γ Y] [TopologicalSpace M]

/-- **The straight simplices of the quotient, indexed by orbits of tuples in `Γ`.** -/
def Straight.family (s : Straight Γ Y) (p : C(Y, M)) (hp : ∀ (h : Γ) y, p (h • y) = p y) (x₀ : Y) :
    Family Γ (singular M) where
  T n := Orb.lift (fun γ => p.comp (s.S n fun i => γ i • x₀)) fun h γ => ContinuousMap.ext fun t => by
    have e : (fun i => (h • γ) i • x₀) = h • fun i => γ i • x₀ :=
      funext fun i => MulAction.mul_smul h (γ i) x₀
    show p (s.S n (fun i => (h • γ) i • x₀) t) = p (s.S n (fun i => γ i • x₀) t)
    rw [e, s.smul, hp]
  act_fv n i x := by
    obtain ⟨γ, rfl⟩ := orb_surjective x
    rw [face_orb]
    exact ContinuousMap.ext fun t => congrArg p (s.face n i _ t)

@[simp] theorem Straight.family_orb (s : Straight Γ Y) (p : C(Y, M))
    (hp : ∀ (h : Γ) y, p (h • y) = p y) (x₀ : Y) {n : ℕ} (γ : Fin (n + 1) → Γ) :
    (s.family p hp x₀).T n (orb γ) = p.comp (s.S n fun i => γ i • x₀) := rfl

end MathlibExt.Smearing

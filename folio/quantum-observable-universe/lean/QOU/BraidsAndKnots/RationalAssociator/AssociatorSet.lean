import QOU.BraidsAndKnots.RationalAssociator.HexagonAction
import MathlibExt.SolutionTorsor

/-!
# The associator set as a functor of rings (layer L4, statement level)

Layer L4 of the group-scheme plan (`docs/audits/2026-12-05-group-scheme-infrastructure-inventory-and-plan.md`).
It packages the corpus's existing `Pentagon` and `Hexagon` predicates as a *set-valued* condition on
a ring with a distinguished subspace, and records how it varies with the ring. It proves nothing
about existence or about the `GRT₁`-torsor structure.

* `AssocSet S E`: the polynomials `φ ∈ ℚ⟨X, Y⟩` such that the pentagon holds at every `DK4` family
  in `S` and the hexagon (with exponential `E`) at every `DK3` family in `S`.
* `AssocSet.mono`: shrinking `S` enlarges the set.
* `AssocSet.of_map`: along an *injective* algebra map `f` with `f(S) ⊆ S'`, being an associator over
  `S'` implies being one over `S`. (Injectivity is needed: the conditions are equations, and an
  equation holding after `f` holds before it only when `f` is injective.)
* `pentagon_one`: `φ = 1` satisfies the pentagon, so the pentagon half is non-vacuous.
* `AssocTorsorOver`: the torsor claim "the associators with a given hexagon form a
  `GRT₁`-torsor" is stated as `MathlibExt.SolutionTorsor.IsSolutionTorsor` for a given acting group.
  This is a **hypothesis class, not an instance**; the corpus does not prove it, and
  `grt₁` freeness is recorded open elsewhere.

Sorry-free. No empirical input.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open MathlibExt.SolutionTorsor

section

variable {R : Type*} [Ring R] [Algebra ℚ R]

/-- Polynomials that are associators over the subspace `S`, for the hexagon exponential `E`. -/
def AssocSet (S : Submodule ℚ R) (E : FreeAlgebra ℚ (Fin 2)) : Set (FreeAlgebra ℚ (Fin 2)) :=
  {φ | (∀ t12 t13 t14 t23 t24 t34 : R, t12 ∈ S → t13 ∈ S → t14 ∈ S → t23 ∈ S → t24 ∈ S →
        t34 ∈ S → DK4 t12 t13 t14 t23 t24 t34 → Pentagon φ t12 t13 t23 t24 t34) ∧
      (∀ t12 t13 t23 : R, t12 ∈ S → t13 ∈ S → t23 ∈ S → DK3 t12 t13 t23 →
        Hexagon φ E t12 t13 t23)}

theorem AssocSet.mono {S S' : Submodule ℚ R} (h : S ≤ S') (E : FreeAlgebra ℚ (Fin 2)) :
    AssocSet S' E ⊆ AssocSet S E := fun _ hφ =>
  ⟨fun a b c d e f ha hb hc hd he hf hk => hφ.1 a b c d e f (h ha) (h hb) (h hc) (h hd) (h he)
      (h hf) hk,
   fun a b c ha hb hc hk => hφ.2 a b c (h ha) (h hb) (h hc) hk⟩

theorem pentagon_one (t12 t13 t23 t24 t34 : R) : Pentagon (1 : FreeAlgebra ℚ (Fin 2))
    t12 t13 t23 t24 t34 := by
  simp [Pentagon]

end

section Map

variable {R R' : Type*} [Ring R] [Algebra ℚ R] [Ring R'] [Algebra ℚ R']

theorem DK3.map (f : R →ₐ[ℚ] R') {a b c : R} (h : DK3 a b c) : DK3 (f a) (f b) (f c) where
  n12_3 := by simpa using h.n12_3.map f
  n13_2 := by simpa using h.n13_2.map f
  n23_1 := by simpa using h.n23_1.map f

theorem DK4.map (f : R →ₐ[ℚ] R') {a b c d e g : R} (h : DK4 a b c d e g) :
    DK4 (f a) (f b) (f c) (f d) (f e) (f g) where
  f12_34 := h.f12_34.map f
  f13_24 := h.f13_24.map f
  f14_23 := h.f14_23.map f
  n12_3 := by simpa using h.n12_3.map f
  n13_2 := by simpa using h.n13_2.map f
  n23_1 := by simpa using h.n23_1.map f
  n12_4 := by simpa using h.n12_4.map f
  n14_2 := by simpa using h.n14_2.map f
  n24_1 := by simpa using h.n24_1.map f
  n13_4 := by simpa using h.n13_4.map f
  n14_3 := by simpa using h.n14_3.map f
  n34_1 := by simpa using h.n34_1.map f
  n23_4 := by simpa using h.n23_4.map f
  n24_3 := by simpa using h.n24_3.map f
  n34_2 := by simpa using h.n34_2.map f

/-- **Injective base change.** Along an injective algebra map `f` with `f(S) ⊆ S'`, an associator
over `S'` is an associator over `S`. -/
theorem AssocSet.of_map (f : R →ₐ[ℚ] R') (hf : Function.Injective f) {S : Submodule ℚ R}
    {S' : Submodule ℚ R'} (hS : ∀ x ∈ S, f x ∈ S') (E : FreeAlgebra ℚ (Fin 2))
    {φ : FreeAlgebra ℚ (Fin 2)} (hφ : φ ∈ AssocSet S' E) : φ ∈ AssocSet S E := by
  refine ⟨fun a b c d e g ha hb hc hd he hg hk => ?_, fun a b c ha hb hc hk => ?_⟩
  · have := hφ.1 (f a) (f b) (f c) (f d) (f e) (f g) (hS _ ha) (hS _ hb) (hS _ hc) (hS _ hd)
      (hS _ he) (hS _ hg) (DK4.map f hk)
    apply hf
    simpa [Pentagon, map_eval] using this
  · have := hφ.2 (f a) (f b) (f c) (hS _ ha) (hS _ hb) (hS _ hc) (DK3.map f hk)
    apply hf
    simpa [Hexagon, map_eval] using this

end Map

/-- **The associator torsor claim, as a hypothesis class.** A group `G` (for example `GRT₁(R)`)
acting on the associators over `S` with the hexagon `E` makes them a torsor. Not an instance. -/
abbrev AssocTorsorOver {R : Type*} [Ring R] [Algebra ℚ R] (S : Submodule ℚ R)
    (E : FreeAlgebra ℚ (Fin 2)) (G : Type*) [Group G] [MulAction G (AssocSet S E)] : Prop :=
  IsSolutionTorsor G (AssocSet S E)

end QOU.BraidsAndKnots.RationalAssociator

import QOU.Transcendental.MathlibExt.HermitianGrowth.ExistsPrimitiveGrowthOfCochain

/-!
# The growth of the invariant primitive on the cone of Hermitian squares

Let `A` be a real Banach algebra with an isometric involution, and let `U` be the open set of the
elements `g g*`, with `g` a unit.  For a real number `r` let `U_r` be the set of the `g g*` with
`‖g⁻¹‖ ≤ r`.  For the endomorphisms of a finite-dimensional inner product space, `U_r` consists of
the self-adjoint maps `T` with `‖v‖² ≤ r² ⟪Tv, v⟫` for all `v`, so it is convex.  An invariant form
on `U` has bounded derivatives of each order on `U_r`.

Let `Γ` act on `U` through a homomorphism to the units of `A`, and let `S` be a set of units of norm
at most `1`.  Suppose that the sets `U_r` are convex, and that the derivatives of the cutoff
function for `Γ` grow at most like powers of `‖g⁻¹‖`, for `g ∈ S`.  If the class of an invariant
form `η` of degree `q + 1` in the cohomology of `Γ` is zero, then `η = dξ`, with `ξ` a
`Γ`-invariant form with first derivatives of size at most a constant times `‖g⁻¹‖³⁽q⁺¹⁾` at `g g*`,
for `g ∈ S`.

* `HermitianSquares.exists_bound_of_invariant`: invariant forms are bounded on `U_r`.
* `HermitianSquares.convex_bounded_end`, `HermitianSquares.convex_bounded_pi`: convexity.
* `HermitianSquares.exists_primitive_growth`: the invariant primitive.

Archimedean step: T3 `HermitianSquares.exists_primitive_growth`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [NormedStarGroup A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable [NormOneClass A] [CompleteSpace F] {Γ : Type} [Group Γ] {f : Γ →* Aˣ}

/-- **The growth of the invariant primitive on the cone.**  If an invariant form `η` is the
derivative of a `Γ`-invariant form, then it is the derivative of a `Γ`-invariant form whose
derivatives grow at most like powers of a weight `H(g)` near `g g*`, for `g ∈ S`.  If the elements
of `S` have norm at most `1`, then `H(g) = ‖g⁻¹‖` and `p = 0` are possible. -/
theorem exists_primitive_growth (hA : ∀ r, 0 ≤ r → Convex ℝ (bounded A r))
    (hcone : Convex ℝ (squares A)) (c : Cutoff ((action A).comap f)) (S : Set Aˣ)
    {H : Aˣ → ℝ} (hH : ∀ g ∈ S, 1 ≤ H g) (hS : ∀ g ∈ S, ‖((g⁻¹ : Aˣ) : A)‖ ≤ H g) (T : Finset Γ)
    (hT : ∀ g ∈ S, ∀ᶠ y in 𝓝 ((action A).act g 1), ∀ γ ∉ T,
      c.χ ((action A).act (f γ⁻¹) y) = 0)
    (hχ : ∀ γ ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ g ∈ S,
      ‖iteratedFDeriv ℝ j (fun y => c.χ ((action A).act (f γ⁻¹) ((action A).act g y))) 1‖ ≤
        C * H g ^ j)
    (q : ℕ) {p : ℕ} (hp : ∀ g ∈ S, ∀ j, ‖(g : A)‖ ^ (2 * (q + 1 + j)) ≤ H g ^ (p + j))
        {η : smoothForms F (cone A) (q + 1)}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) (q + 1)).invariants)
    {ζ : smoothForms F (cone A) q}
    (hζ : ζ ∈ (((action A).comap f).formsρ ((1 : Aˣ →* (F →L[ℝ] F)).comp f) q).invariants)
    (hηζ : η = SmoothForms.d ζ) :
    ∃ ξ ∈ (((action A).comap f).formsρ ((1 : Aˣ →* (F →L[ℝ] F)).comp f) q).invariants,
      η = SmoothForms.d ξ ∧ ∀ j, ∃ C, 0 ≤ C ∧ ∀ g ∈ S,
        ‖iteratedFDeriv ℝ j (pull (sandwich (g : A) (star (g : A)))
          (ContinuousLinearMap.contDiff _).contDiffOn ((action A).mapsTo g) ξ).1 1‖ ≤
            C * H g ^ (p + (3 * q + 2) + j) := by
  let y (γ : Γ) : cone A := ⟨(action A).act (f γ) 1, (action A).mapsTo _ one_mem_squares⟩
  refine exists_primitive_growth_of_cochain hA hcone c S hH hS T hT hχ q hp hη
    (fun γ => simplexIntegral hcone q (fun i => y (γ i)) ζ) (fun g γ => ?_) fun γ => ?_
  · have h₁ : pull (sandwich (f g : A) (star (f g : A))) (ContinuousLinearMap.contDiff _).contDiffOn
        ((action A).mapsTo (f g)) ζ = ζ := by
      refine ext fun a ha => ?_
      have h := ((action A).comap f).formsρ_apply ((1 : Aˣ →* (F →L[ℝ] F)).comp f) g⁻¹ ζ ha
      rw [hζ g⁻¹] at h
      refine (pull_apply _ _ _ ha).trans (Eq.trans ?_ h.symm)
      simp only [inv_inv]
      rfl
    have h := simplexIntegral_pull hcone hcone (sandwich (f g : A) (star (f g : A)))
      ((action A).mapsTo (f g)) q (fun i => y (γ i)) ζ
    rw [h₁] at h
    refine Eq.trans (congrArg (fun p => simplexIntegral hcone q p ζ) (funext fun i => ?_)) h.symm
    exact Subtype.ext ((congrArg (fun h => (action A).act h 1) (map_mul f g (γ i))).trans
      ((action A).mul_act _ _ 1 one_mem_squares))
  · rw [hηζ]
    exact simplexIntegral_d hcone q (fun i => y (γ i)) ζ

end MathlibExt.HermitianSquares

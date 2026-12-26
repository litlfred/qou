import QOU.Transcendental.MathlibExt.DiscreteLinearGroup.ExtVec

/-!
# Bounded sets in an arithmetic group are finite

Let a group `Γ` act on a set `M`, and let `f` be a homomorphism from `Γ` to the units of a product
of operator algebras `End(Vᵢ)`.  Suppose that `M` maps equivariantly to `∏ Vᵢ` with finitely many
points in each ball, and that the action of `Γ` is faithful on some finite subset of `M`.  Then
only finitely many `γ` have `‖f γ‖ ≤ R`.  This applies to the automorphisms of a lattice.

* `DiscreteLinearGroup.finite_norm_le`: the statement above.
* `DiscreteLinearGroup.baseChange`: `GL_n(R)` acts on `∏ 𝕜ᵢⁿ` for ring homomorphisms `R → 𝕜ᵢ`.
* `DiscreteLinearGroup.finite_norm_baseChange_le`: bounded subsets of `GL_n(R)` are finite if
  bounded subsets of `R` are finite.

Archimedean step: T3 `DiscreteLinearGroup.finite_norm_baseChange_le`
-/

namespace MathlibExt.DiscreteLinearGroup

section GeneralLinear

variable {R ι κ : Type*} [CommRing R] [Fintype κ] [DecidableEq κ] {𝕜 : ι → Type*}
  [∀ i, RCLike (𝕜 i)] (φ : ∀ i, R →+* 𝕜 i)

/-- The extension of endomorphisms of `Rⁿ` to `𝕜ᵢⁿ`, as a homomorphism. -/
noncomputable def extendHom (i : ι) : ((κ → R) →ₗ[R] κ → R) →*
    (EuclideanSpace (𝕜 i) κ →L[𝕜 i] EuclideanSpace (𝕜 i) κ) where
  toFun := extend φ i
  map_one' := ext_vec φ fun v => extend_vec φ i 1 v
  map_mul' g h := ext_vec φ fun v => (extend_vec φ i (g * h) v).trans
    ((extend_vec φ i g (h v)).symm.trans (congrArg (extend φ i g) (extend_vec φ i h v).symm))

/-- `GL_n(R)` acts on `𝕜ᵢⁿ` for each `i`. -/
noncomputable def baseChange : ((κ → R) →ₗ[R] κ → R)ˣ →*
    (∀ i, EuclideanSpace (𝕜 i) κ →L[𝕜 i] EuclideanSpace (𝕜 i) κ)ˣ :=
  Units.map (Pi.monoidHom (extendHom φ))

/-- If bounded subsets of `R` are finite then so are bounded subsets of `GL_n(R)`. -/
theorem finite_norm_baseChange_le [Fintype ι] (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)
    (B : ℝ) : {γ : ((κ → R) →ₗ[R] κ → R)ˣ | ‖(baseChange φ γ :
      ∀ i, EuclideanSpace (𝕜 i) κ →L[𝕜 i] EuclideanSpace (𝕜 i) κ)‖ ≤ B}.Finite := by
  have hj (γ : ((κ → R) →ₗ[R] κ → R)ˣ) (v : κ → R) (i : ι) : vec φ i (γ • v) =
      (baseChange φ γ : ∀ i, EuclideanSpace (𝕜 i) κ →L[𝕜 i] EuclideanSpace (𝕜 i) κ) i
        (vec φ i v) := (extend_vec φ i (γ : (κ → R) →ₗ[R] κ → R) v).symm
  have hs : (Set.range fun k : κ => (Pi.single k 1 : κ → R)).Finite := Set.finite_range _
  have hfin (B : ℝ) : {v : κ → R | ‖fun i => vec φ i v‖ ≤ B}.Finite :=
    (Set.Finite.pi' fun _ : κ => hφ B).subset fun v hv k i =>
      ((PiLp.norm_apply_le (vec φ i v) k).trans (norm_le_pi_norm (fun i => vec φ i v) i)).trans hv
  have h₁ (γ : ((κ → R) →ₗ[R] κ → R)ˣ)
      (h : ∀ m ∈ Set.range fun k : κ => (Pi.single k 1 : κ → R), γ • m = m) : γ = 1 := by
    refine Units.ext ((Pi.basisFun R κ).ext fun k => ?_)
    rw [Pi.basisFun_apply]
    exact h _ ⟨k, rfl⟩
  exact finite_norm_le (V := fun i => EuclideanSpace (𝕜 i) κ) (baseChange φ)
    (fun v i => vec φ i v) hj hfin hs h₁ B

end GeneralLinear

end MathlibExt.DiscreteLinearGroup

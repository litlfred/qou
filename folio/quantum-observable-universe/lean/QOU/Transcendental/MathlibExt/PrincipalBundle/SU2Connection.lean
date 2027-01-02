import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.IsCkFormSplit
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.ExistsUniqueSplit
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixAd
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixDivRight
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixInjective
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.RangeLieMatrix

/-!
# `SU(2)`-connections on a trivialised bundle, and their weight split

`lem:mi-sw-abelianisation-cartan`.

* `lieMatrix ξ`: the derivatives of the matrix entries of `u ∈ SU(2)` at `1` along `ξ`, an element of
  `𝔰𝔩₂(ℂ)`. The map is injective, and its image is `𝔰𝔲(2)`: the matrices `a H + b E₊ − b̄ E₋` with
  `a` purely imaginary (`lieMatrix_injective`, `mem_range_lieMatrix_iff`);
* `lieMatrix_Ad`, `lieMatrix_divRight`: in matrices `Ad_g ξ = g ξ g⁻¹`, and `ζ · g⁻¹` is the product;
* `connection_split`: a connection on a trivialised `SU(2)`-bundle is one `𝔰𝔲(2)`-valued `1`-form,
  another trivialisation changes it by a gauge transformation, and its values split uniquely as
  `A⁰ H + A⁺ E₊ + A⁻ E₋`, with `A⁰` purely imaginary and `A⁻ = −(A⁺)̄`.

The steps are in `PrincipalBundle/SU2Connection/`, one analytic statement to a file.

Archimedean step: T3 SU2Sphere.connection_split
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)
local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The derivative at `x` of the entry `(i, j)` of a map `g : M → SU(2)`, along `v`. -/
noncomputable def dEntryAlong {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
    [TopologicalSpace HM] (IM : ModelWithCorners ℝ EM HM) [TopologicalSpace M] [ChartedSpace HM M]
    (g : M → SU₂) (x : M) (v : TangentSpace IM x) (i j : Fin 2) : ℂ :=
  mfderiv IM 𝓘(ℝ, ℂ) (fun y => (g y).1 i j) x v

/-- **`lem:mi-sw-abelianisation-cartan`.** Let `π : P → M` be a principal `SU(2)`-bundle of class
`C^n`, `n ≥ 1`, over a smooth manifold homeomorphic to `ℙ¹(ℂ)`.

1. `π` has a `C^n` section. For a `C^n` section `s`, `ω ↦ s^* ω` is a bijection from the connections
   on `P` to the `1`-forms on `M` with values in the Lie algebra of `SU(2)`; `ω` is of class `C^m`,
   `m + 1 ≤ n`, if and only if `s^* ω` is; and `(g • s)^* ω = Ad_g (s^* ω) + dg · g⁻¹`.
   In matrices `Ad_g ξ = g ξ g⁻¹`, and `dg · g⁻¹` is the product of the matrices.
2. The Lie algebra of `SU(2)` is `𝔰𝔲(2)`, and an `𝔰𝔲(2)`-valued form on a tangent space is
   `A⁰ H + A⁺ E₊ + A⁻ E₋` for unique complex-valued forms, with `A⁰` purely imaginary and
   `A⁻ = −(A⁺)̄`. If the form is of class `C^m`, so are `A⁰`, `A⁺` and `A⁻`. -/
theorem connection_split {EM HM M EP HP P : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
    [FiniteDimensional ℝ EM] [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM}
    [TopologicalSpace M] [ChartedSpace HM M] [IsManifold IM ((⊤ : ℕ∞) : WithTop ℕ∞) M]
    [NormedAddCommGroup EP] [NormedSpace ℝ EP] [TopologicalSpace HP]
    {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P] [IsManifold IP 1 P]
    [MulAction SU₂ P]
    {n : ℕ∞} (hn : 1 ≤ n) {π : P → M}
    (hπ : IsSmoothPrincipalBundle (G := SU₂) IM IP (𝓡 3) n π) (e : M ≃ₜ OnePoint ℂ) :
    ((∃ s : M → P, ContMDiff IM IP n s ∧ ∀ x, π (s x) = x) ∧
      ∀ s : M → P, ContMDiff IM IP n s → (∀ x, π (s x) = x) →
        (∀ A : ∀ x : M, TangentSpace IM x →L[ℝ] 𝔤,
          ∃! w : ∀ p : P, TangentSpace IP p →L[ℝ] 𝔤,
            IsConnectionForm IP (𝓡 3) w ∧ ∀ x, pull IM w s x = A x) ∧
        ∀ w : ∀ p : P, TangentSpace IP p →L[ℝ] 𝔤, IsConnectionForm IP (𝓡 3) w →
          (∀ m : ℕ∞, m + 1 ≤ n → (IsCkForm IP m (E := EuclideanSpace ℝ (Fin 3)) w ↔
            IsCkForm IM m (E := EuclideanSpace ℝ (Fin 3)) (pull IM (I := 𝓡 3) w s))) ∧
          ∀ g : M → SU₂, MDifferentiable IM (𝓡 3) g → ∀ (x : M) (v : TangentSpace IM x),
            pull IM w (fun y => g y • s y) x v =
              Ad (𝓡 3) (g x) (pull IM w s x v) +
                divRight (𝓡 3) (g x) (mfderiv IM (𝓡 3) g x v)) ∧
    (∀ (g : SU₂) (ξ : 𝔤) (i j : Fin 2), (lieMatrix (Ad (𝓡 3) g ξ)).1 i j =
      ∑ q, (∑ p, g.1 i p * (lieMatrix ξ).1 p q) * (g⁻¹).1 q j) ∧
    (∀ g : M → SU₂, MDifferentiable IM (𝓡 3) g → ∀ (x : M) (v : TangentSpace IM x) (i j : Fin 2),
      (lieMatrix (divRight (𝓡 3) (g x) (mfderiv IM (𝓡 3) g x v))).1 i j =
        ∑ q, dEntryAlong IM g x v i q * ((g x)⁻¹).1 q j) ∧
    Function.Injective lieMatrix ∧
    (∀ x : LieAlgebra.SpecialLinear.sl (Fin 2) ℂ, x ∈ range lieMatrix ↔
      ∃ a b : ℂ, a.re = 0 ∧ x = UqSl2Mod.slMk a b (-star b)) ∧
    (∀ (x : M) (A : TangentSpace IM x →L[ℝ] 𝔤),
      ∃! B : (EM →L[ℝ] ℂ) × (EM →L[ℝ] ℂ) × (EM →L[ℝ] ℂ),
        (∀ v : EM, lieMatrix (A v) = UqSl2Mod.slMk (B.1 v) (B.2.1 v) (B.2.2 v)) ∧
          ∀ v : EM, (B.1 v).re = 0 ∧ B.2.2 v = -star (B.2.1 v)) ∧
    ∀ (m : ℕ∞) (A : ∀ x : M, TangentSpace IM x →L[ℝ] 𝔤),
      IsCkForm IM m (E := EuclideanSpace ℝ (Fin 3)) A →
      ∀ B0 B1 B2 : ∀ x : M, TangentSpace IM x →L[ℝ] ℂ,
        (∀ x v, lieMatrix (A x v) = UqSl2Mod.slMk (B0 x v) (B1 x v) (B2 x v)) →
        IsCkForm IM m B0 ∧ IsCkForm IM m B1 ∧ IsCkForm IM m B2 := by
  haveI h1 : LieGroup (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) SU₂ := lieGroup
  haveI : LieGroup (𝓡 3) n SU₂ := LieGroup.of_le (n := ((⊤ : ℕ∞) : WithTop ℕ∞)) (mod_cast le_top)
  haveI : IsManifold (𝓡 3) 1 SU₂ :=
    IsManifold.of_le (n := ((⊤ : ℕ∞) : WithTop ℕ∞)) (mod_cast le_top)
  obtain ⟨s, hs, hs', -⟩ :=
    hπ.smooth_trivial_of_group_sphere (by rw [finrank_c2]; norm_num) homeo e
  exact ⟨⟨⟨s, hs, hs'⟩, fun s hs hs' => ⟨hπ.existsUnique_connection hn hs hs',
    fun w hw => ⟨fun _ hm => hπ.isCkForm_iff_pull hm hs hs' hw,
      fun g hg => hπ.pull_gauge hn hw (hs.mdifferentiable (by norm_cast; rintro rfl; exact absurd hn (by norm_num))) hg⟩⟩⟩,
    lieMatrix_Ad, fun g hg x v i j => (lieMatrix_divRight _ _ i j).trans
      (Finset.sum_congr rfl fun q _ => congrArg (fun z : ℂ => z * _) (mfderiv_comp_apply
        (g := fun h : SU₂ => h.1 i q) (f := g) x (mdiff_entry i q _) (hg x) v).symm),
    lieMatrix_injective, mem_range_lieMatrix_iff, fun _ A => existsUnique_split (V := EM) A,
    fun _ _ hA _ _ _ h => isCkForm_split hA h⟩

end SU2Sphere

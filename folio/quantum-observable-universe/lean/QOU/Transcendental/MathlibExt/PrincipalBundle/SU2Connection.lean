import MathlibExt.UqSl2SpinOne
import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2

/-!
# `SU(2)`-connections on a trivialised bundle, and their weight split

`lem:mi-sw-abelianisation-cartan`.

* `lieMatrix ξ`: the derivatives of the matrix entries of `u ∈ SU(2)` at `1` along `ξ`, an element of
  `𝔰𝔩₂(ℂ)`. The map is injective, and its image is `𝔰𝔲(2)`: the matrices `a H + b E₊ − b̄ E₋` with
  `a` purely imaginary (`lieMatrix_injective`, `mem_range_lieMatrix_iff`);
* `connection_split`: a connection on a trivialised `SU(2)`-bundle is one `𝔰𝔲(2)`-valued `1`-form,
  another trivialisation changes it by a gauge transformation, and its values split uniquely as
  `A⁰ H + A⁺ E₊ + A⁻ E₋`, with `A⁰` purely imaginary and `A⁻ = −(A⁺)̄`.

Archimedean step: T3 SU2Sphere.connection_split
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)
local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The derivative at `1` of the first row, along `ξ`. -/
noncomputable def lieRow : 𝔤 →L[ℝ] ℂ² :=
  mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) (fun u : SU₂ => (homeo u : ℂ²)) 1

theorem contMDiff_homeo : ContMDiff (𝓡 3) (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) homeo :=
  homeo.transport_contMDiff (𝓡 3) _

theorem contMDiff_homeo_symm : ContMDiff (𝓡 3) (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) homeo.symm :=
  homeo.transport_contMDiff_symm (𝓡 3) _

theorem contMDiff_row : ContMDiff (𝓡 3) 𝓘(ℝ, ℂ²) ((⊤ : ℕ∞) : WithTop ℕ∞)
    fun u : SU₂ => (homeo u : ℂ²) :=
  contMDiff_coe_sphere.comp contMDiff_homeo

theorem mdiff_homeo : MDifferentiable (𝓡 3) (𝓡 3) homeo :=
  contMDiff_homeo.mdifferentiable (mod_cast le_top)

theorem mdiff_homeo_symm : MDifferentiable (𝓡 3) (𝓡 3) homeo.symm :=
  contMDiff_homeo_symm.mdifferentiable (mod_cast le_top)

theorem mdiff_row : MDifferentiable (𝓡 3) 𝓘(ℝ, ℂ²) fun u : SU₂ => (homeo u : ℂ²) :=
  contMDiff_row.mdifferentiable (mod_cast le_top)

theorem mdiff_coe : MDifferentiable (𝓡 3) 𝓘(ℝ, ℂ²) ((↑) : sphere (0 : ℂ²) 1 → ℂ²) :=
  (contMDiff_coe_sphere (m := ((⊤ : ℕ∞) : WithTop ℕ∞))).mdifferentiable (mod_cast le_top)

theorem lieRow_eq (ξ : 𝔤) : lieRow ξ =
    mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) ((↑) : sphere (0 : ℂ²) 1 → ℂ²) (homeo 1)
      (mfderiv (𝓡 3) (𝓡 3) homeo 1 ξ) :=
  mfderiv_comp_apply (g := ((↑) : sphere (0 : ℂ²) 1 → ℂ²)) (1 : SU₂) (mdiff_coe _) (mdiff_homeo 1) ξ

theorem lieRow_injective : Function.Injective lieRow := by
  intro ξ η h
  rw [lieRow_eq, lieRow_eq] at h
  have h1 := mfderiv_coe_sphere_injective _ h
  have key : ∀ ζ : 𝔤, mfderiv (𝓡 3) (𝓡 3) homeo.symm (homeo 1)
      (mfderiv (𝓡 3) (𝓡 3) homeo 1 ζ) = ζ := fun ζ => by
    refine (mfderiv_comp_apply (g := homeo.symm) (1 : SU₂) (mdiff_homeo_symm _)
      (mdiff_homeo 1) ζ).symm.trans ?_
    rw [homeo.symm_comp_self, mfderiv_id]; rfl
  rw [← key ξ, ← key η, h1]

theorem homeo_one_row : (homeo 1 : ℂ²) 0 = 1 ∧ (homeo 1 : ℂ²) 1 = 0 := by
  rw [homeo_zero, homeo_one, map_one]; exact ⟨rfl, rfl⟩

theorem range_lieRow (z : ℂ²) : (∃ ξ, lieRow ξ = z) ↔ (z 0).re = 0 := by
  have h1 : (∃ ξ, lieRow ξ = z) ↔ ∃ ζ, mfderiv (𝓡 3) 𝓘(ℝ, ℂ²)
      ((↑) : sphere (0 : ℂ²) 1 → ℂ²) (homeo 1) ζ = z := by
    constructor
    · rintro ⟨ξ, rfl⟩; exact ⟨_, (lieRow_eq ξ).symm⟩
    · rintro ⟨ζ, rfl⟩
      refine ⟨mfderiv (𝓡 3) (𝓡 3) homeo.symm (homeo 1) ζ, ?_⟩
      rw [lieRow_eq]
      refine congrArg _ ?_
      refine (mfderiv_comp_apply_of_eq (g := homeo) (f := homeo.symm) (homeo 1) (mdiff_homeo 1)
        (mdiff_homeo_symm _) (homeo.symm_apply_apply 1) ζ).symm.trans ?_
      rw [homeo.self_comp_symm, mfderiv_id]; rfl
  have h2 := range_mfderiv_coe_sphere (n := 3) (homeo 1)
  have h3 : (∃ ζ, mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) ((↑) : sphere (0 : ℂ²) 1 → ℂ²) (homeo 1) ζ = z) ↔
      z ∈ (Submodule.span ℝ {(homeo 1 : ℂ²)})ᗮ := by rw [← h2]; exact Iff.rfl
  rw [h1, h3, Submodule.mem_orthogonal_singleton_iff_inner_right, PiLp.inner_apply,
    Fin.sum_univ_two, homeo_one_row.1, homeo_one_row.2]
  simp [Complex.inner]

/-- The derivative at `1` of a complex function on `SU(2)`, along `ξ`. -/
noncomputable def lieDeriv (f : SU₂ → ℂ) (ξ : 𝔤) : ℂ := mfderiv (𝓡 3) 𝓘(ℝ, ℂ) f 1 ξ

theorem lieDeriv_comp (L : ℂ² →L[ℝ] ℂ) (ξ : 𝔤) :
    lieDeriv (fun u => L (homeo u)) ξ = L (lieRow ξ) := by
  refine (mfderiv_comp_apply (g := L) (f := fun u : SU₂ => (homeo u : ℂ²)) (1 : SU₂)
    L.mdifferentiableAt (mdiff_row 1) ξ).trans ?_
  rw [L.mfderiv_eq]; rfl

/-- The entries of a matrix in `SU(2)`, differentiated at `1` along `ξ`. -/
theorem lieDeriv_entries (ξ : 𝔤) :
    lieDeriv (fun u => (toSL2 u).a) ξ = lieRow ξ 0 ∧
    lieDeriv (fun u => (toSL2 u).b) ξ = lieRow ξ 1 ∧
    lieDeriv (fun u => (toSL2 u).c) ξ = -star (lieRow ξ 1) ∧
    lieDeriv (fun u => (toSL2 u).d) ξ = star (lieRow ξ 0) := by
  let p : Fin 2 → ℂ² →L[ℝ] ℂ := fun i => (EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ
  let c : ℂ →L[ℝ] ℂ := Complex.conjCLE
  refine ⟨lieDeriv_comp (p 0) ξ, lieDeriv_comp (p 1) ξ, ?_, ?_⟩
  · have : (fun u => (toSL2 u).c) = fun u => (-(c.comp (p 1))) (homeo u : ℂ²) :=
      funext fun u => (toSL2_mem u).2
    rw [this]; exact lieDeriv_comp _ ξ
  · have : (fun u => (toSL2 u).d) = fun u => (c.comp (p 0)) (homeo u : ℂ²) :=
      funext fun u => (toSL2_mem u).1
    rw [this]; exact lieDeriv_comp _ ξ

/-- The matrix of an element of the Lie algebra of `SU(2)`: the entries of `u`, differentiated at
`1`. It is traceless, by `lieDeriv_entries` and `range_lieRow`. -/
noncomputable def lieMatrix (ξ : 𝔤) : LieAlgebra.SpecialLinear.sl (Fin 2) ℂ :=
  UqSl2Mod.slMk (lieDeriv (fun u => (toSL2 u).a) ξ) (lieDeriv (fun u => (toSL2 u).b) ξ)
    (lieDeriv (fun u => (toSL2 u).c) ξ)

theorem lieMatrix_eq (ξ : 𝔤) :
    lieMatrix ξ = UqSl2Mod.slMk (lieRow ξ 0) (lieRow ξ 1) (-star (lieRow ξ 1)) := by
  obtain ⟨h1, h2, h3, -⟩ := lieDeriv_entries ξ
  rw [lieMatrix, h1, h2, h3]

theorem re_lieRow (ξ : 𝔤) : (lieRow ξ 0).re = 0 := (range_lieRow _).1 ⟨ξ, rfl⟩

/-- The fourth entry of `u`, differentiated at `1`, is the one that makes the trace zero. -/
theorem lieDeriv_d (ξ : 𝔤) :
    lieDeriv (fun u => (toSL2 u).d) ξ = -lieDeriv (fun u => (toSL2 u).a) ξ := by
  obtain ⟨h1, -, -, h4⟩ := lieDeriv_entries ξ
  rw [h1, h4]
  exact Complex.ext (by simp [re_lieRow]) (by simp)

theorem lieMatrix_injective : Function.Injective lieMatrix := by
  intro ξ η h
  rw [lieMatrix_eq, lieMatrix_eq] at h
  obtain ⟨h1, h2, -⟩ := UqSl2Mod.slMk_inj h
  refine lieRow_injective ?_
  ext i
  fin_cases i
  · exact h1
  · exact h2

/-- **The Lie algebra of `SU(2)` is `𝔰𝔲(2)`.** -/
theorem mem_range_lieMatrix_iff (x : LieAlgebra.SpecialLinear.sl (Fin 2) ℂ) :
    x ∈ range lieMatrix ↔ ∃ a b : ℂ, a.re = 0 ∧ x = UqSl2Mod.slMk a b (-star b) := by
  constructor
  · rintro ⟨ξ, rfl⟩; exact ⟨_, _, re_lieRow ξ, lieMatrix_eq ξ⟩
  · rintro ⟨a, b, ha, rfl⟩
    obtain ⟨ξ, hξ⟩ := (range_lieRow !₂[a, b]).2 ha
    refine ⟨ξ, ?_⟩
    rw [lieMatrix_eq, hξ]; rfl

/-- The weight split of an `𝔰𝔲(2)`-valued linear form. -/
theorem existsUnique_split {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (A : V →L[ℝ] 𝔤) :
    ∃! B : (V →L[ℝ] ℂ) × (V →L[ℝ] ℂ) × (V →L[ℝ] ℂ),
      (∀ v, lieMatrix (A v) = UqSl2Mod.slMk (B.1 v) (B.2.1 v) (B.2.2 v)) ∧
        ∀ v, (B.1 v).re = 0 ∧ B.2.2 v = -star (B.2.1 v) := by
  let p : Fin 2 → ℂ² →L[ℝ] ℂ := fun i => (EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ
  let c : ℂ →L[ℝ] ℂ := Complex.conjCLE
  refine ⟨((p 0).comp (lieRow.comp A), (p 1).comp (lieRow.comp A),
    -(c.comp ((p 1).comp (lieRow.comp A)))), ⟨fun v => lieMatrix_eq (A v),
      fun v => ⟨re_lieRow (A v), rfl⟩⟩, ?_⟩
  rintro ⟨B0, B1, B2⟩ ⟨h, -⟩
  have h' : ∀ v, B0 v = lieRow (A v) 0 ∧ B1 v = lieRow (A v) 1 ∧ B2 v = -star (lieRow (A v) 1) :=
    fun v => UqSl2Mod.slMk_inj ((h v).symm.trans (lieMatrix_eq (A v)))
  exact Prod.ext (ContinuousLinearMap.ext fun v => (h' v).1)
    (Prod.ext (ContinuousLinearMap.ext fun v => (h' v).2.1)
      (ContinuousLinearMap.ext fun v => (h' v).2.2))

/-- The three parts of the weight split of a `C^m` form are `C^m`. -/
theorem isCkForm_split {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
    [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
    [IsManifold IM 1 M] {m : ℕ∞} {A : ∀ x : M, TangentSpace IM x →L[ℝ] 𝔤}
    (hA : IsCkForm IM m (E := EuclideanSpace ℝ (Fin 3)) A)
    {B0 B1 B2 : ∀ x : M, TangentSpace IM x →L[ℝ] ℂ}
    (h : ∀ x v, lieMatrix (A x v) = UqSl2Mod.slMk (B0 x v) (B1 x v) (B2 x v)) :
    IsCkForm IM m B0 ∧ IsCkForm IM m B1 ∧ IsCkForm IM m B2 := by
  let p : Fin 2 → ℂ² →L[ℝ] ℂ := fun i => (EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ
  let c : ℂ →L[ℝ] ℂ := Complex.conjCLE
  have key : ∀ L : 𝔤 →L[ℝ] ℂ, ContMDiff IM.tangent 𝓘(ℝ, ℂ) m
      fun v : TangentBundle IM M => L (A v.1 v.2) := fun L =>
    ContMDiff.comp (E' := EuclideanSpace ℝ (Fin 3)) (H' := EuclideanSpace ℝ (Fin 3))
      (M' := EuclideanSpace ℝ (Fin 3)) (I' := 𝓡 3) (g := L)
      (ContinuousLinearMap.contMDiff (E := EuclideanSpace ℝ (Fin 3)) L) hA
  have h' : ∀ x v, B0 x v = lieRow (A x v) 0 ∧ B1 x v = lieRow (A x v) 1 ∧
      B2 x v = -star (lieRow (A x v) 1) :=
    fun x v => UqSl2Mod.slMk_inj ((h x v).symm.trans (lieMatrix_eq (A x v)))
  exact ⟨(key ((p 0).comp lieRow)).congr fun v => (h' v.1 v.2).1,
    (key ((p 1).comp lieRow)).congr fun v => (h' v.1 v.2).2.1,
    (key (-(c.comp ((p 1).comp lieRow)))).congr fun v => (h' v.1 v.2).2.2⟩

/-- **`lem:mi-sw-abelianisation-cartan`.** Let `π : P → M` be a principal `SU(2)`-bundle of class
`C^n`, `n ≥ 1`, over a smooth manifold homeomorphic to `ℙ¹(ℂ)`.

1. `π` has a `C^n` section. For a `C^n` section `s`, `ω ↦ s^* ω` is a bijection from the connections
   on `P` to the `1`-forms on `M` with values in the Lie algebra of `SU(2)`; `ω` is of class `C^m`,
   `m + 1 ≤ n`, if and only if `s^* ω` is; and `(g • s)^* ω = Ad_g (s^* ω) + dg · g⁻¹`.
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
      fun g hg => hπ.pull_gauge hn hw (hs.mdifferentiable (mod_cast hn)) hg⟩⟩⟩,
    lieMatrix_injective, mem_range_lieMatrix_iff, fun _ A => existsUnique_split (V := EM) A,
    fun _ _ hA _ _ _ h => isCkForm_split hA h⟩

end SU2Sphere

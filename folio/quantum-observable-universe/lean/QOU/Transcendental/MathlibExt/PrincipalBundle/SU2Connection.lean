import MathlibExt.UqSl2SpinOne
import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2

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
      funext fun u => (isSU2.mem u).2
    rw [this]; exact lieDeriv_comp _ ξ
  · have : (fun u => (toSL2 u).d) = fun u => (c.comp (p 0)) (homeo u : ℂ²) :=
      funext fun u => (isSU2.mem u).1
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

/-! ### The adjoint action and `ζ · g⁻¹` on matrices -/

/-- The entries of `u`, as real-linear functions of its first row. -/
noncomputable def entryMap (i j : Fin 2) : ℂ² →L[ℝ] ℂ :=
  let p : Fin 2 → ℂ² →L[ℝ] ℂ := fun i => (EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ
  let c : ℂ →L[ℝ] ℂ := Complex.conjCLE
  if i = 0 then p j else if j = 0 then -(c.comp (p 1)) else c.comp (p 0)

theorem entry_eq (u : SU₂) (i j : Fin 2) : u.1 i j = entryMap i j (homeo u : ℂ²) := by
  fin_cases i <;> fin_cases j
  · rfl
  · rfl
  · exact (isSU2.mem u).2
  · exact (isSU2.mem u).1

/-- The derivative at `u` of the matrix entry `(i, j)`, along `ζ`. -/
noncomputable def dEntry (u : SU₂) (ζ : TangentSpace (𝓡 3) u) (i j : Fin 2) : ℂ :=
  mfderiv (𝓡 3) 𝓘(ℝ, ℂ) (fun h : SU₂ => h.1 i j) u ζ

theorem mfderiv_clm_row (L : ℂ² →L[ℝ] ℂ) (u : SU₂) (ζ : TangentSpace (𝓡 3) u) :
    mfderiv (𝓡 3) 𝓘(ℝ, ℂ) (fun h : SU₂ => L (homeo h)) u ζ =
      L (mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) (fun h : SU₂ => (homeo h : ℂ²)) u ζ) := by
  refine (mfderiv_comp_apply (g := L) (f := fun u : SU₂ => (homeo u : ℂ²)) u
    L.mdifferentiableAt (mdiff_row u) ζ).trans ?_
  rw [L.mfderiv_eq]; rfl

theorem dEntry_eq (u : SU₂) (ζ : TangentSpace (𝓡 3) u) (i j : Fin 2) :
    dEntry u ζ i j =
      entryMap i j (mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) (fun h : SU₂ => (homeo h : ℂ²)) u ζ) := by
  rw [dEntry, funext fun h : SU₂ => entry_eq h i j]
  exact mfderiv_clm_row _ u ζ

theorem mdiff_entry (i j : Fin 2) :
    MDifferentiable (𝓡 3) 𝓘(ℝ, ℂ) fun h : SU₂ => h.1 i j := fun u => by
  rw [funext fun h : SU₂ => entry_eq h i j]
  exact (entryMap i j).mdifferentiableAt.comp u (mdiff_row u)

/-- The entries of `lieMatrix ξ` are the entries of `u`, differentiated at `1` along `ξ`. -/
theorem lieMatrix_entry (ξ : 𝔤) (i j : Fin 2) : (lieMatrix ξ).1 i j = dEntry 1 ξ i j := by
  obtain ⟨e0, e1, e2, e3⟩ := UqSl2Mod.slMk_entries (lieDeriv (fun u => (toSL2 u).a) ξ)
    (lieDeriv (fun u => (toSL2 u).b) ξ) (lieDeriv (fun u => (toSL2 u).c) ξ)
  fin_cases i <;> fin_cases j
  · exact e0
  · exact e1
  · exact e2
  · exact e3.trans (lieDeriv_d ξ).symm

/-- The derivative of `h ↦ g h k`, on matrix entries. -/
theorem mfderiv_entry_mul (g k u : SU₂) (ζ : TangentSpace (𝓡 3) u) (i j : Fin 2) :
    mfderiv (𝓡 3) 𝓘(ℝ, ℂ) (fun h : SU₂ => (g * h * k).1 i j) u ζ =
      ∑ q, (∑ p, g.1 i p * dEntry u ζ p q) * k.1 q j := by
  let L : ℂ² →L[ℝ] ℂ := ∑ q, ∑ p, (g.1 i p * k.1 q j) • entryMap p q
  have hL : ∀ z, L z = ∑ q, (∑ p, g.1 i p * entryMap p q z) * k.1 q j := fun z => by
    simp only [L, Fin.sum_univ_two, ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
      smul_eq_mul]
    ring
  have e : (fun h : SU₂ => (g * h * k).1 i j) = fun h => L (homeo h) := funext fun h => by
    rw [hL]
    simp only [← entry_eq]
    rfl
  rw [e]
  refine ((mfderiv_clm_row L u ζ).trans (hL _)).trans ?_
  simp only [dEntry_eq]

/-- **`Ad_g ξ = g ξ g⁻¹`** in matrices. -/
theorem lieMatrix_Ad (g : SU₂) (ξ : 𝔤) (i j : Fin 2) :
    (lieMatrix (Ad (𝓡 3) g ξ)).1 i j =
      ∑ q, (∑ p, g.1 i p * (lieMatrix ξ).1 p q) * (g⁻¹).1 q j := by
  haveI h1 : LieGroup (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) SU₂ := lieGroup
  have d : MDifferentiableAt (𝓡 3) (𝓡 3) (fun h : SU₂ => g * h * g⁻¹) 1 :=
    (((contMDiff_mul_right (I := 𝓡 3) (n := ((⊤ : ℕ∞) : WithTop ℕ∞)) (a := g⁻¹)).comp
      contMDiff_mul_left).mdifferentiable (mod_cast le_top)) 1
  simp only [lieMatrix_entry]
  rw [← mfderiv_entry_mul]
  exact (mfderiv_comp_apply_of_eq (g := fun h : SU₂ => h.1 i j)
    (f := fun h : SU₂ => g * h * g⁻¹) (1 : SU₂) (mdiff_entry i j 1) d (by simp) ξ).symm

/-- **`ζ · g⁻¹`** in matrices. -/
theorem lieMatrix_divRight (g : SU₂) (ζ : TangentSpace (𝓡 3) g) (i j : Fin 2) :
    (lieMatrix (divRight (𝓡 3) g ζ)).1 i j = ∑ q, dEntry g ζ i q * (g⁻¹).1 q j := by
  haveI h1 : LieGroup (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) SU₂ := lieGroup
  have d : MDifferentiableAt (𝓡 3) (𝓡 3) (fun h : SU₂ => h * g⁻¹) g :=
    (contMDiff_mul_right (I := 𝓡 3) (n := ((⊤ : ℕ∞) : WithTop ℕ∞)) (a := g⁻¹)).mdifferentiable
      (mod_cast le_top) g
  have e : (fun h : SU₂ => (1 * h * g⁻¹).1 i j) = fun h : SU₂ => (h * g⁻¹).1 i j :=
    funext fun h => by rw [one_mul]
  have h2 := mfderiv_entry_mul 1 g⁻¹ g ζ i j
  rw [e] at h2
  rw [lieMatrix_entry]
  refine (mfderiv_comp_apply_of_eq (g := fun h : SU₂ => h.1 i j)
    (f := fun h : SU₂ => h * g⁻¹) g (mdiff_entry i j 1) d (mul_inv_cancel g) ζ).symm.trans
      (h2.trans ?_)
  have h3 : ∀ a : Fin 2 → ℂ, ∑ p, (1 : SU₂).1 i p * a p = a i := fun a => by
    have : ∀ p, (1 : SU₂).1 i p = if i = p then 1 else 0 := fun p => rfl
    simp [this]
  simp only [h3]

/-- The derivative at `x` of the entry `(i, j)` of a map `g : M → SU(2)`, along `v`. -/
noncomputable def dEntryAlong {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
    [TopologicalSpace HM] (IM : ModelWithCorners ℝ EM HM) [TopologicalSpace M] [ChartedSpace HM M]
    (g : M → SU₂) (x : M) (v : TangentSpace IM x) (i j : Fin 2) : ℂ :=
  mfderiv IM 𝓘(ℝ, ℂ) (fun y => (g y).1 i j) x v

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
      fun g hg => hπ.pull_gauge hn hw (hs.mdifferentiable (mod_cast hn)) hg⟩⟩⟩,
    lieMatrix_Ad, fun g hg x v i j => (lieMatrix_divRight _ _ i j).trans
      (Finset.sum_congr rfl fun q _ => congrArg (fun z : ℂ => z * _) (mfderiv_comp_apply
        (g := fun h : SU₂ => h.1 i q) (f := g) x (mdiff_entry i q _) (hg x) v).symm),
    lieMatrix_injective, mem_range_lieMatrix_iff, fun _ A => existsUnique_split (V := EM) A,
    fun _ _ hA _ _ _ h => isCkForm_split hA h⟩

end SU2Sphere

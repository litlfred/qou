import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Determinant
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.Star.Unitary
import Mathlib.Tactic

/-!
# Rank-one projectors, `ℙ(V)` and the coadjoint orbit

Block: `thm:fai-projector-coadjoint-orbit-full`.

`V` is a two-dimensional Hermitian space with an orthonormal basis `e`, for instance `ℂ²`
with its standard basis, and `G = SU(V)`. Operators are elements of `End(V)`; the matrix
`diag(1, 0)` of the narrative is the projector `|e₀⟩⟨e₀|`. A rank-one projector is a
self-adjoint idempotent of trace one. No spectral theorem is used: a rank-one projector is
`|v⟩⟨v|` for a unit vector `v`, and `v` is the image of `e₀` under an element of `SU(V)`.
-/

namespace QOU.ProjectorOrbit

open ComplexConjugate

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `|v⟩⟨w|`, the operator `x ↦ ⟨w, x⟩ v`. -/
noncomputable def kb (v w : V) : V →L[ℂ] V := (innerSL ℂ w).smulRight v

@[simp] theorem kb_apply (v w x : V) : kb v w x = ⟪w, x⟫ • v := rfl

/-- The trace of an operator. -/
noncomputable def tr (A : V →L[ℂ] V) : ℂ := LinearMap.trace ℂ V A

/-! ## Orthonormal bases -/

section Basis

variable (e : OrthonormalBasis (Fin 2) ℂ V)

theorem e00 : ⟪e 0, e 0⟫ = 1 := by simp [e.inner_eq_ite]
theorem e11 : ⟪e 1, e 1⟫ = 1 := by simp [e.inner_eq_ite]
theorem e01 : ⟪e 0, e 1⟫ = 0 := by simp [e.inner_eq_ite]
theorem e10 : ⟪e 1, e 0⟫ = 0 := by simp [e.inner_eq_ite]

theorem expand (x : V) : x = ⟪e 0, x⟫ • e 0 + ⟪e 1, x⟫ • e 1 := by
  conv_lhs => rw [← e.sum_repr x, Fin.sum_univ_two, e.repr_apply_apply, e.repr_apply_apply]

theorem vec_ext {x y : V} (h0 : ⟪e 0, x⟫ = ⟪e 0, y⟫) (h1 : ⟪e 1, x⟫ = ⟪e 1, y⟫) : x = y := by
  rw [expand e x, expand e y, h0, h1]

theorem op_ext {A B : V →L[ℂ] V} (h0 : A (e 0) = B (e 0)) (h1 : A (e 1) = B (e 1)) : A = B := by
  ext x
  rw [expand e x, map_add, map_add, map_smul, map_smul, map_smul, map_smul, h0, h1]

theorem tr_eq (A : V →L[ℂ] V) : tr A = ⟪e 0, A (e 0)⟫ + ⟪e 1, A (e 1)⟫ := by
  haveI : Module.Finite ℂ V := Module.Finite.of_basis e.toBasis
  have h : (A : V →ₗ[ℂ] V) = ((innerSL ℂ (e 0) : V →ₗ[ℂ] ℂ)).smulRight (A (e 0))
      + ((innerSL ℂ (e 1) : V →ₗ[ℂ] ℂ)).smulRight (A (e 1)) := by
    ext x
    show A x = ⟪e 0, x⟫ • A (e 0) + ⟪e 1, x⟫ • A (e 1)
    conv_lhs => rw [expand e x, map_add, map_smul, map_smul]
  rw [tr, h, map_add, LinearMap.trace_smulRight, LinearMap.trace_smulRight]
  rfl

include e in
/-- A unit vector is the first vector of an orthonormal basis. -/
theorem exists_basis {v : V} (hv : ⟪v, v⟫ = 1) :
    ∃ c : OrthonormalBasis (Fin 2) ℂ V, c 0 = v := by
  haveI : Module.Finite ℂ V := Module.Finite.of_basis e.toBasis
  have ho : Orthonormal ℂ (({0} : Set (Fin 2)).restrict fun _ => v) := by
    refine ⟨fun _ => ?_, fun i j hij => (hij (Subsingleton.elim i j)).elim⟩
    have h := inner_self_eq_norm_sq_to_K (𝕜 := ℂ) v
    rw [hv] at h
    have h' : ‖v‖ ^ 2 = 1 := Complex.ofReal_injective (by push_cast; exact h.symm)
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg v) two_ne_zero).mp h'
  obtain ⟨c, hc⟩ := ho.exists_orthonormalBasis_extension_of_card_eq
    (by rw [Module.finrank_eq_card_basis e.toBasis])
  exact ⟨c, hc 0 rfl⟩

end Basis

theorem exists_unit {v : V} (hv : v ≠ 0) :
    ∃ (r : ℂ) (w : V), r ≠ 0 ∧ ⟪w, w⟫ = 1 ∧ v = r • w := by
  have h : (‖v‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr hv
  refine ⟨‖v‖, (‖v‖ : ℂ)⁻¹ • v, h, ?_, by rw [smul_smul, mul_inv_cancel₀ h, one_smul]⟩
  have h2 : ⟪v, v⟫ = (‖v‖ : ℂ) ^ 2 := inner_self_eq_norm_sq_to_K v
  rw [inner_smul_left, inner_smul_right, h2, map_inv₀, Complex.conj_ofReal]
  field_simp

variable [CompleteSpace V]

/-- `SU(V)`: unitary operators of determinant one. -/
def IsSU (u : V →L[ℂ] V) : Prop :=
  star u * u = 1 ∧ u * star u = 1 ∧ LinearMap.det (u : V →ₗ[ℂ] V) = 1

/-- Rank-one projectors: self-adjoint idempotents of trace one. -/
def IsProj (ρ : V →L[ℂ] V) : Prop := ρ * ρ = ρ ∧ star ρ = ρ ∧ tr ρ = 1

/-- Traceless self-adjoint `X` with `X² = ¼`. -/
def IsOrb (X : V →L[ℂ] V) : Prop :=
  X * X = (4 : ℂ)⁻¹ • (1 : V →L[ℂ] V) ∧ star X = X ∧ tr X = 0

/-- `σ(ρ) = ρ - ½`. -/
noncomputable def sigma (ρ : V →L[ℂ] V) : V →L[ℂ] V := ρ - (2 : ℂ)⁻¹ • (1 : V →L[ℂ] V)

theorem star_left (A : V →L[ℂ] V) (x y : V) : ⟪star A x, y⟫ = ⟪x, A y⟫ :=
  ContinuousLinearMap.adjoint_inner_left A y x

theorem star_right (A : V →L[ℂ] V) (x y : V) : ⟪x, star A y⟫ = ⟪A x, y⟫ :=
  ContinuousLinearMap.adjoint_inner_right A x y

theorem IsSU.inner {u : V →L[ℂ] V} (hu : IsSU u) (x y : V) : ⟪u x, u y⟫ = ⟪x, y⟫ := by
  rw [← star_right, ← ContinuousLinearMap.mul_apply, hu.1, ContinuousLinearMap.one_apply]

/-- `u |v⟩⟨w| u* = |u v⟩⟨u w|`. -/
theorem conj_kb (u : V →L[ℂ] V) (v w : V) : u * kb v w * star u = kb (u v) (u w) := by
  ext x
  show u (⟪w, star u x⟫ • v) = ⟪u w, x⟫ • u v
  rw [map_smul, star_right]

omit [CompleteSpace V] in
theorem tr_mul_comm (A B : V →L[ℂ] V) : tr (A * B) = tr (B * A) :=
  LinearMap.trace_mul_comm ℂ (A : V →ₗ[ℂ] V) (B : V →ₗ[ℂ] V)

theorem tr_conj {u : V →L[ℂ] V} (hu : IsSU u) (A : V →L[ℂ] V) : tr (u * A * star u) = tr A := by
  rw [tr_mul_comm, ← mul_assoc, hu.1, one_mul]

section Main

variable (e : OrthonormalBasis (Fin 2) ℂ V)

include e in
theorem isProj_kb {v : V} (hv : ⟪v, v⟫ = 1) : IsProj (kb v v) := by
  refine ⟨?_, ?_, ?_⟩
  · ext x
    show ⟪v, ⟪v, x⟫ • v⟫ • v = ⟪v, x⟫ • v
    rw [inner_smul_right, hv, mul_one]
  · ext x
    refine ext_inner_right ℂ fun y => ?_
    rw [star_left, kb_apply, kb_apply, inner_smul_right, inner_smul_left, inner_conj_symm, mul_comm]
  · obtain ⟨c, rfl⟩ := exists_basis e hv
    rw [tr_eq c]
    simp only [kb_apply, inner_smul_right, e00, e01, e10]
    ring

include e in
/-- A rank-one projector that fixes the unit vector `v` is `|v⟩⟨v|`. -/
theorem eq_kb_of_fix {ρ : V →L[ℂ] V} (h : IsProj ρ) {v : V} (hv : ⟪v, v⟫ = 1) (hf : ρ v = v) :
    ρ = kb v v := by
  obtain ⟨c, rfl⟩ := exists_basis e hv
  obtain ⟨h1, h2, h3⟩ := h
  have h4 : ⟪ρ (c 1), ρ (c 1)⟫ = 0 := by
    rw [← star_right, h2, ← ContinuousLinearMap.mul_apply, h1]
    rw [tr_eq c, hf, hv] at h3
    linear_combination h3
  refine op_ext c ?_ ?_
  · rw [hf, kb_apply, hv, one_smul]
  · rw [inner_self_eq_zero.mp h4, kb_apply, e01, zero_smul]

include e in
/-- Every rank-one projector is `|v⟩⟨v|` for a unit vector `v`. -/
theorem exists_kb {ρ : V →L[ℂ] V} (h : IsProj ρ) : ∃ v : V, ⟪v, v⟫ = 1 ∧ ρ = kb v v := by
  have hne : ∃ x, ρ x ≠ 0 := by
    by_contra hc
    push_neg at hc
    have h3 := h.2.2
    rw [tr_eq e, hc, hc, inner_zero_right, inner_zero_right, add_zero] at h3
    exact zero_ne_one h3
  obtain ⟨x, hx⟩ := hne
  obtain ⟨r, w, hr, hw, hrw⟩ := exists_unit hx
  refine ⟨w, hw, eq_kb_of_fix e h hw ?_⟩
  have h5 : ρ (ρ x) = ρ x := by rw [← ContinuousLinearMap.mul_apply, h.1]
  rw [hrw, map_smul] at h5
  exact smul_right_injective V hr h5

include e in
/-- `SU(V)` is transitive on unit vectors. -/
theorem exists_su {v w : V} (hv : ⟪v, v⟫ = 1) (hw : ⟪w, w⟫ = 1) : ∃ u, IsSU u ∧ u v = w := by
  obtain ⟨c, rfl⟩ := exists_basis e hv
  obtain ⟨d, rfl⟩ := exists_basis e hw
  -- the phase that corrects the determinant
  set δ : ℂ := c.toBasis.det d with hδ
  have hδ1 : conj δ * δ = 1 := by
    have h := c.det_to_matrix_orthonormalBasis d
    rw [← hδ] at h
    rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, h]; simp
  set u : V →L[ℂ] V := kb (d 0) (c 0) + conj δ • kb (d 1) (c 1) with hu
  have u0 : u (c 0) = d 0 := by
    show ⟪c 0, c 0⟫ • d 0 + conj δ • ⟪c 1, c 0⟫ • d 1 = d 0
    rw [e00, e10]; simp
  have u1 : u (c 1) = conj δ • d 1 := by
    show ⟪c 0, c 1⟫ • d 0 + conj δ • ⟪c 1, c 1⟫ • d 1 = conj δ • d 1
    rw [e11, e01]; simp
  have hs : star u * u = 1 := by
    refine op_ext c ?_ ?_ <;> refine vec_ext c ?_ ?_ <;>
      simp only [ContinuousLinearMap.mul_apply, ContinuousLinearMap.one_apply, star_right, u0, u1,
        inner_smul_left, inner_smul_right, e00, e11, e01, e10, Complex.conj_conj] <;>
      first | ring1 | linear_combination hδ1
  have hdet : LinearMap.det (u : V →ₗ[ℂ] V) = 1 := by
    have h := c.toBasis.det_comp (u : V →ₗ[ℂ] V) c.toBasis
    rw [Module.Basis.det_self, mul_one] at h
    rw [← h]
    have h' : (u : V →ₗ[ℂ] V) ∘ c.toBasis = Function.update d 1 (conj δ • d 1) := by
      funext i
      fin_cases i
      · simpa using u0
      · simpa using u1
    rw [h', AlternatingMap.map_update_smul, Function.update_eq_self, ← hδ, smul_eq_mul, hδ1]
  haveI : Module.Finite ℂ V := Module.Finite.of_basis e.toBasis
  have hs' : u * star u = 1 := by
    have h : (star u : V →L[ℂ] V).toLinearMap * u.toLinearMap = 1 :=
      congrArg ContinuousLinearMap.toLinearMap hs
    exact ContinuousLinearMap.coe_injective (LinearMap.mul_eq_one_comm.mp h)
  exact ⟨u, ⟨hs, hs', hdet⟩, u0⟩

theorem isProj_conj {u ρ : V →L[ℂ] V} (hu : IsSU u) (h : IsProj ρ) :
    IsProj (u * ρ * star u) := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨?_, ?_, by rw [tr_conj hu, h3]⟩
  · calc u * ρ * star u * (u * ρ * star u) = u * ρ * (star u * u) * ρ * star u := by
          simp only [mul_assoc]
      _ = u * (ρ * ρ) * star u := by rw [hu.1, mul_one]; simp only [mul_assoc]
      _ = u * ρ * star u := by rw [h1]
  · rw [star_mul, star_mul, star_star, h2, mul_assoc]

/-- **Every rank-one projector is `u |e₀⟩⟨e₀| u*` with `u ∈ SU(V)`.** -/
theorem exists_su_of_isProj {ρ : V →L[ℂ] V} (h : IsProj ρ) :
    ∃ u, IsSU u ∧ u * kb (e 0) (e 0) * star u = ρ := by
  obtain ⟨v, hv, rfl⟩ := exists_kb e h
  obtain ⟨u, hu, huv⟩ := exists_su e (e00 e) hv
  exact ⟨u, hu, by rw [conj_kb, huv]⟩

/-! ## The correspondence with lines -/

include e in
/-- A rank-one projector fixes exactly a line, and each line is fixed by exactly one
rank-one projector. -/
theorem proj_line_correspondence :
    (∀ ρ : V →L[ℂ] V, IsProj ρ → ∃ v : V, v ≠ 0 ∧ ∀ w, ρ w = w ↔ ∃ c : ℂ, w = c • v) ∧
    (∀ v : V, v ≠ 0 → ∃! ρ : V →L[ℂ] V, IsProj ρ ∧ ρ v = v) := by
  refine ⟨fun ρ h => ?_, fun v hv => ?_⟩
  · obtain ⟨v, hv, rfl⟩ := exists_kb e h
    refine ⟨v, fun h0 => ?_, fun w => ⟨fun hw => ⟨_, hw.symm⟩, ?_⟩⟩
    · rw [h0, inner_zero_left] at hv; exact zero_ne_one hv
    · rintro ⟨c, rfl⟩
      rw [kb_apply, inner_smul_right, hv, mul_one]
  · obtain ⟨r, w, hr, hw, rfl⟩ := exists_unit hv
    refine ⟨kb w w, ⟨isProj_kb e hw, ?_⟩, ?_⟩
    · rw [kb_apply, inner_smul_right, hw, mul_one]
    · rintro ρ ⟨hρ, hf⟩
      rw [map_smul] at hf
      exact eq_kb_of_fix e hρ hw (smul_right_injective V hr hf)

/-! ## The orbit -/

include e in
theorem isOrb_sigma_iff (ρ : V →L[ℂ] V) : IsOrb (sigma ρ) ↔ IsProj ρ := by
  have hsq : sigma ρ * sigma ρ = ρ * ρ - ρ + (4 : ℂ)⁻¹ • (1 : V →L[ℂ] V) := by
    rw [sigma]
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  have hst : star (sigma ρ) = star ρ - (2 : ℂ)⁻¹ • (1 : V →L[ℂ] V) := by
    simp [sigma, star_sub, star_smul]
  have htr : tr (sigma ρ) = tr ρ - 1 := by
    rw [tr_eq e, tr_eq e]
    simp only [sigma, ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply,
      ContinuousLinearMap.one_apply, inner_sub_right, inner_smul_right, e00, e11]
    ring
  rw [IsOrb, IsProj, hsq, hst, htr, sub_eq_zero]
  refine and_congr ?_ (and_congr ?_ Iff.rfl)
  · rw [add_eq_right, sub_eq_zero]
  · rw [sigma, sub_left_inj]

include e in
theorem sigma_bijOn :
    Set.BijOn (sigma (V := V)) {ρ | IsProj ρ} {X | IsOrb X} := by
  refine ⟨fun ρ h => (isOrb_sigma_iff e ρ).mpr h, fun a _ b _ h => sub_left_injective h, ?_⟩
  intro X hX
  have h : sigma (X + (2 : ℂ)⁻¹ • (1 : V →L[ℂ] V)) = X := add_sub_cancel_right _ _
  exact ⟨X + (2 : ℂ)⁻¹ • 1, (isOrb_sigma_iff e _).mp (by rw [h]; exact hX), h⟩

theorem sigma_conj {u : V →L[ℂ] V} (hu : IsSU u) (ρ : V →L[ℂ] V) :
    sigma (u * ρ * star u) = u * sigma ρ * star u := by
  rw [sigma, sigma, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, hu.2.1]

/-- `{X}` is the single orbit of `σ₀ = σ(|e₀⟩⟨e₀|)`. -/
theorem orb_eq_orbit :
    {X : V →L[ℂ] V | IsOrb X}
      = {X | ∃ u, IsSU u ∧ X = u * sigma (kb (e 0) (e 0)) * star u} := by
  ext X
  constructor
  · intro hX
    obtain ⟨ρ, hρ, rfl⟩ := (sigma_bijOn e).surjOn hX
    obtain ⟨u, hu, rfl⟩ := exists_su_of_isProj e hρ
    exact ⟨u, hu, sigma_conj hu _⟩
  · rintro ⟨u, hu, rfl⟩
    rw [Set.mem_setOf_eq, ← sigma_conj hu]
    exact (isOrb_sigma_iff e _).mpr (isProj_conj hu (isProj_kb e (e00 e)))

/-- The operator with matrix `[[a, b], [b̄, -a]]` in the basis `e`. -/
noncomputable def coord (a : ℝ) (b : ℂ) : V →L[ℂ] V :=
  (a : ℂ) • (kb (e 0) (e 0) - kb (e 1) (e 1)) + b • kb (e 0) (e 1) + conj b • kb (e 1) (e 0)

omit [CompleteSpace V] in
theorem coord_zero (a : ℝ) (b : ℂ) : coord e a b (e 0) = (a : ℂ) • e 0 + conj b • e 1 := by
  simp [coord]

omit [CompleteSpace V] in
theorem coord_one (a : ℝ) (b : ℂ) : coord e a b (e 1) = b • e 0 - (a : ℂ) • e 1 := by
  simp [coord]; abel

/-- The orbit is the round sphere `a² + |b|² = ¼` in the coordinates
`X = [[a, b], [b̄, -a]]` of the traceless self-adjoint operators. -/
theorem isOrb_iff_sphere (X : V →L[ℂ] V) :
    IsOrb X ↔ ∃ (a : ℝ) (b : ℂ), X = coord e a b ∧ a ^ 2 + Complex.normSq b = 1 / 4 := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    have hc : ∀ x y, conj ⟪x, X y⟫ = ⟪y, X x⟫ := fun x y => by
      rw [inner_conj_symm, ← star_right, h2]
    obtain ⟨a, ha⟩ := Complex.conj_eq_iff_real.mp (hc (e 0) (e 0))
    rw [tr_eq e, ha] at h3
    have x0 : X (e 0) = (a : ℂ) • e 0 + conj ⟪e 0, X (e 1)⟫ • e 1 := by
      rw [hc, ← ha]; exact expand e _
    refine ⟨a, ⟪e 0, X (e 1)⟫, op_ext e ?_ ?_, ?_⟩
    · rw [coord_zero, x0]
    · rw [coord_one, sub_eq_add_neg, ← neg_smul, ← eq_neg_of_add_eq_zero_right h3]
      exact expand e _
    · have h := congrArg (fun A : V →L[ℂ] V => ⟪e 0, A (e 0)⟫) h1
      simp only [ContinuousLinearMap.mul_apply, ContinuousLinearMap.smul_apply,
        ContinuousLinearMap.one_apply, inner_smul_right, e00] at h
      rw [x0, map_add, map_smul, map_smul, inner_add_right, inner_smul_right, inner_smul_right,
        ha, mul_comm (conj _), Complex.mul_conj] at h
      have : ((a ^ 2 + Complex.normSq ⟪e 0, X (e 1)⟫ : ℝ) : ℂ) = ((1 / 4 : ℝ) : ℂ) := by
        push_cast; linear_combination h
      exact_mod_cast this
  · rintro ⟨a, b, rfl, h⟩
    have h' : (a : ℂ) * a + b * conj b = 4⁻¹ := by
      rw [Complex.mul_conj]
      have : ((a ^ 2 + Complex.normSq b : ℝ) : ℂ) = ((1 / 4 : ℝ) : ℂ) := by rw [h]
      push_cast at this; linear_combination this
    refine ⟨?_, ?_, ?_⟩
    · refine op_ext e ?_ ?_ <;>
        simp only [ContinuousLinearMap.mul_apply, ContinuousLinearMap.smul_apply,
          ContinuousLinearMap.one_apply, coord_zero, coord_one, map_add, map_sub, map_smul,
          ← h'] <;> module
    · refine op_ext e ?_ ?_ <;> refine vec_ext e ?_ ?_ <;>
        simp only [star_right, coord_zero, coord_one, inner_add_left, inner_add_right,
          inner_sub_left, inner_sub_right, inner_smul_left, inner_smul_right, e00, e01, e10, e11,
          Complex.conj_ofReal, Complex.conj_conj] <;> ring
    · rw [tr_eq e, coord_zero, coord_one]
      simp only [inner_add_right, inner_sub_right, inner_smul_right, e00, e01, e10, e11]
      ring

include e in
theorem isClosed_orb : IsClosed {X : V →L[ℂ] V | IsOrb X} := by
  have h : {X : V →L[ℂ] V | IsOrb X} =
      {X | X * X = (4 : ℂ)⁻¹ • (1 : V →L[ℂ] V)} ∩ ({X | star X = X} ∩ {X | tr X = 0}) := rfl
  have ht : Continuous (tr (V := V)) := by
    have : tr (V := V) = fun A => ⟪e 0, A (e 0)⟫ + ⟪e 1, A (e 1)⟫ := funext (tr_eq e)
    rw [this]; fun_prop
  rw [h]
  exact (isClosed_eq (continuous_id.mul continuous_id) continuous_const).inter
    ((isClosed_eq continuous_star continuous_id).inter (isClosed_eq ht continuous_const))

include e in
/-- The trace form is conjugation invariant, and non-degenerate on the traceless
self-adjoint operators. -/
theorem traceForm_invariant_nondegenerate :
    (∀ u : V →L[ℂ] V, IsSU u → ∀ X Y : V →L[ℂ] V,
      tr ((u * X * star u) * (u * Y * star u)) = tr (X * Y)) ∧
    (∀ X : V →L[ℂ] V, star X = X → tr X = 0 →
      (∀ Y : V →L[ℂ] V, star Y = Y → tr Y = 0 → tr (X * Y) = 0) → X = 0) := by
  refine ⟨fun u hu X Y => ?_, fun X hX hX0 h => ?_⟩
  · have h : (u * X * star u) * (u * Y * star u) = u * (X * Y) * star u := by
      calc (u * X * star u) * (u * Y * star u) = u * X * (star u * u) * Y * star u := by
            simp only [mul_assoc]
        _ = u * (X * Y) * star u := by rw [hu.1, mul_one]; simp only [mul_assoc]
    rw [h, tr_conj hu]
  · have h1 := h X hX hX0
    have h2 : ∀ x, ⟪x, (X * X) x⟫ = ((‖X x‖ ^ 2 : ℝ) : ℂ) := fun x => by
      rw [ContinuousLinearMap.mul_apply]
      nth_rewrite 1 [← hX]
      rw [star_right]
      exact_mod_cast inner_self_eq_norm_sq_to_K (𝕜 := ℂ) (X x)
    rw [tr_eq e, h2, h2] at h1
    have h3 : ‖X (e 0)‖ ^ 2 + ‖X (e 1)‖ ^ 2 = 0 := by exact_mod_cast h1
    have z0 : ‖X (e 0)‖ = 0 := by nlinarith [sq_nonneg ‖X (e 0)‖, sq_nonneg ‖X (e 1)‖]
    have z1 : ‖X (e 1)‖ = 0 := by nlinarith [sq_nonneg ‖X (e 0)‖, sq_nonneg ‖X (e 1)‖]
    exact op_ext e (norm_eq_zero.mp z0) (norm_eq_zero.mp z1)

/-! ## `G/T` -/

variable (V) in
/-- The kernel of the determinant on the unitary group. -/
noncomputable def suSubgroup : Subgroup (unitary (V →L[ℂ] V)) :=
  ((LinearMap.det : (V →ₗ[ℂ] V) →* ℂ).comp
    ((ContinuousLinearMap.toLinearMapRingHom : (V →L[ℂ] V) →+* (V →ₗ[ℂ] V)).toMonoidHom.comp
      (unitary (V →L[ℂ] V)).subtype)).ker

variable (V) in
/-- `G = SU(V)` as a group. -/
def SU : Type _ := suSubgroup V

noncomputable instance : Group (SU V) := inferInstanceAs (Group (suSubgroup V))

/-- The operator of an element of `G`. -/
def op (u : SU V) : V →L[ℂ] V := u.1.1

theorem isSU_op (u : SU V) : IsSU (op u) :=
  ⟨u.1.2.1, u.1.2.2,
    (MonoidHom.mem_ker).mp u.2⟩

theorem exists_op {u : V →L[ℂ] V} (hu : IsSU u) : ∃ g : SU V, op g = u :=
  ⟨⟨⟨u, ⟨hu.1, hu.2.1⟩⟩, MonoidHom.mem_ker.mpr hu.2.2⟩, rfl⟩

variable (V) in
/-- The set of rank-one projectors, as a type. -/
abbrev Proj := {ρ : V →L[ℂ] V // IsProj ρ}

noncomputable instance : MulAction (SU V) (Proj V) where
  smul u ρ := ⟨op u * ρ.1 * star (op u), isProj_conj (isSU_op u) ρ.2⟩
  one_smul ρ := Subtype.ext (by
    show (1 : V →L[ℂ] V) * ρ.1 * star (1 : V →L[ℂ] V) = ρ.1
    simp)
  mul_smul u w ρ := Subtype.ext (by
    show (op u * op w) * ρ.1 * star (op u * op w)
      = op u * (op w * ρ.1 * star (op w)) * star (op u)
    simp only [star_mul, mul_assoc])

theorem smul_val (u : SU V) (ρ : Proj V) : (u • ρ).1 = op u * ρ.1 * star (op u) := rfl

/-- The base point `|e₀⟩⟨e₀|`, that is `diag(1, 0)`. -/
noncomputable def base : Proj V := ⟨kb (e 0) (e 0), isProj_kb e (e00 e)⟩

include e in
theorem isPretransitive : MulAction.IsPretransitive (SU V) (Proj V) := by
  have h : ∀ ρ : Proj V, ∃ u : SU V, u • base e = ρ := fun ρ => by
    obtain ⟨u, hu, hρ⟩ := exists_su_of_isProj e ρ.2
    obtain ⟨g, rfl⟩ := exists_op hu
    exact ⟨g, Subtype.ext hρ⟩
  refine ⟨fun ρ₁ ρ₂ => ?_⟩
  obtain ⟨u, rfl⟩ := h ρ₁
  obtain ⟨w, rfl⟩ := h ρ₂
  exact ⟨w * u⁻¹, by rw [MulAction.mul_smul, inv_smul_smul]⟩

/-- The stabiliser of `diag(1, 0)` is the diagonal torus: the elements whose two
off-diagonal coefficients in the basis `e` vanish. -/
theorem mem_stabilizer_base (u : SU V) :
    u ∈ MulAction.stabilizer (SU V) (base e) ↔
      ⟪e 0, op u (e 1)⟫ = 0 ∧ ⟪e 1, op u (e 0)⟫ = 0 := by
  have hu := isSU_op u
  have n0 : ⟪op u (e 0), op u (e 0)⟫ = 1 := by rw [hu.inner, e00]
  rw [MulAction.mem_stabilizer_iff, Subtype.ext_iff, smul_val]
  show op u * kb (e 0) (e 0) * star (op u) = kb (e 0) (e 0) ↔ _
  rw [conj_kb]
  constructor
  · intro h
    have h0 : op u (e 0) = ⟪e 0, op u (e 0)⟫ • e 0 := by
      have := congrArg (fun A : V →L[ℂ] V => A (op u (e 0))) h
      simpa only [kb_apply, n0, one_smul] using this
    refine ⟨?_, by rw [h0, inner_smul_right, e10, mul_zero]⟩
    have h1 : ⟪op u (e 0), op u (e 1)⟫ = 0 := by rw [hu.inner, e01]
    rw [h0, inner_smul_left] at h1
    refine (mul_eq_zero.mp h1).resolve_left fun hz => ?_
    rw [h0, inner_smul_left, hz, zero_mul] at n0
    exact zero_ne_one n0
  · rintro ⟨-, h1⟩
    have h0 : op u (e 0) = ⟪e 0, op u (e 0)⟫ • e 0 := by
      conv_lhs => rw [expand e (op u (e 0)), h1, zero_smul, add_zero]
    rw [h0, inner_smul_left, inner_smul_right, e00, mul_one] at n0
    ext x
    rw [h0, kb_apply, kb_apply, inner_smul_left, smul_smul, mul_right_comm, n0, one_mul]

/-- `ℙ(V) ≅ G/T`, equivariantly, with `T` the stabiliser of `diag(1, 0)`. -/
theorem proj_equiv_quotient :
    ∃ f : (SU V ⧸ MulAction.stabilizer (SU V) (base e)) ≃ Proj V,
      (∀ u : SU V, f (QuotientGroup.mk u) = u • base e) ∧
      ∀ (u : SU V) (x : SU V ⧸ MulAction.stabilizer (SU V) (base e)), f (u • x) = u • f x := by
  haveI := isPretransitive e
  refine ⟨Equiv.ofBijective (MulAction.ofQuotientStabilizer (SU V) (base e))
    ⟨MulAction.injective_ofQuotientStabilizer (SU V) (base e), fun ρ => ?_⟩, fun u => rfl,
    fun u x => ?_⟩
  · obtain ⟨u, hu⟩ := MulAction.exists_smul_eq (SU V) (base e) ρ
    exact ⟨QuotientGroup.mk u, hu⟩
  · exact MulAction.ofQuotientStabilizer_smul (SU V) (base e) u x

/-- **Rank-one projectors, `ℙ(V) ≅ G/T` and the coadjoint orbit**
(`thm:fai-projector-coadjoint-orbit-full`), for a two-dimensional Hermitian space `V` with
orthonormal basis `e` and `G = SU(V)`; `V = ℂ²` with its standard basis is the case of the
narrative, and `diag(1, 0)` is `|e₀⟩⟨e₀|`.

1. `σ` is a bijection from the rank-one projectors onto
   `{X : X² = ¼, X* = X, tr X = 0}`, equivariant for conjugation by `G`.
2. That set is the single `G`-orbit of `σ₀ = σ(diag(1,0))`, it is closed, and in the
   coordinates `[[a, b], [b̄, -a]]` it is the sphere `a² + |b|² = ¼`.
3. Conjugation preserves the trace form, which is non-degenerate on the traceless
   self-adjoint operators.
4. Rank-one projectors correspond to lines: each fixes exactly one line, and each line
   is fixed by exactly one.
5. `G` acts transitively on them with the diagonal torus `T` as the stabiliser of
   `diag(1, 0)`, giving an equivariant bijection `G/T ≅ ℙ(V)`. -/
theorem projector_coadjoint_orbit :
    (Set.BijOn (sigma (V := V)) {ρ | IsProj ρ} {X | IsOrb X} ∧
      ∀ u : V →L[ℂ] V, IsSU u → ∀ ρ, sigma (u * ρ * star u) = u * sigma ρ * star u) ∧
    ({X : V →L[ℂ] V | IsOrb X}
        = {X | ∃ u, IsSU u ∧ X = u * sigma (kb (e 0) (e 0)) * star u} ∧
      IsClosed {X : V →L[ℂ] V | IsOrb X} ∧
      ∀ X, IsOrb X ↔ ∃ (a : ℝ) (b : ℂ), X = coord e a b ∧
        a ^ 2 + Complex.normSq b = 1 / 4) ∧
    ((∀ u : V →L[ℂ] V, IsSU u → ∀ X Y : V →L[ℂ] V,
        tr ((u * X * star u) * (u * Y * star u)) = tr (X * Y)) ∧
      ∀ X : V →L[ℂ] V, star X = X → tr X = 0 →
        (∀ Y : V →L[ℂ] V, star Y = Y → tr Y = 0 → tr (X * Y) = 0) → X = 0) ∧
    ((∀ ρ : V →L[ℂ] V, IsProj ρ →
        ∃ v : V, v ≠ 0 ∧ ∀ w, ρ w = w ↔ ∃ c : ℂ, w = c • v) ∧
      ∀ v : V, v ≠ 0 → ∃! ρ : V →L[ℂ] V, IsProj ρ ∧ ρ v = v) ∧
    ((∀ u : SU V, u ∈ MulAction.stabilizer (SU V) (base e) ↔
        ⟪e 0, op u (e 1)⟫ = 0 ∧ ⟪e 1, op u (e 0)⟫ = 0) ∧
      ∃ f : (SU V ⧸ MulAction.stabilizer (SU V) (base e)) ≃ Proj V,
        (∀ u : SU V, f (QuotientGroup.mk u) = u • base e) ∧
        ∀ (u : SU V) (x : SU V ⧸ MulAction.stabilizer (SU V) (base e)), f (u • x) = u • f x) :=
  ⟨⟨sigma_bijOn e, fun _ hu ρ => sigma_conj hu ρ⟩,
   ⟨orb_eq_orbit e, isClosed_orb e, isOrb_iff_sphere e⟩,
   traceForm_invariant_nondegenerate e, proj_line_correspondence e,
   ⟨mem_stabilizer_base e, proj_equiv_quotient e⟩⟩

end Main

end QOU.ProjectorOrbit

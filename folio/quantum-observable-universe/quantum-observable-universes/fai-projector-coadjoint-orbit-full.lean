import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Topology.Instances.Matrix
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

/-!
# Rank-one projectors, `ℙ(V)` and the coadjoint orbit

Block: `thm:fai-projector-coadjoint-orbit-full`.

`V = ℂ²` with its standard Hermitian form and `G = SU(2)`. A rank-one projector is a
Hermitian idempotent of trace one. No spectral theorem is used: a rank-one projector is
`v v*` for a unit vector `v`, and `v` completes to a matrix in `SU(2)`.
-/

namespace QOU.ProjectorOrbit

open Matrix ComplexConjugate
open scoped ComplexOrder

/-- `2 × 2` complex matrices, `End(V)`. -/
abbrev M2 := Matrix (Fin 2) (Fin 2) ℂ

/-- `SU(2)`. -/
abbrev SU2 := Matrix.specialUnitaryGroup (Fin 2) ℂ

/-- Rank-one projectors: Hermitian idempotents of trace one. -/
def IsProj (ρ : M2) : Prop := ρ * ρ = ρ ∧ ρᴴ = ρ ∧ ρ.trace = 1

/-- Traceless self-adjoint `X` with `X² = ¼`. -/
def IsOrb (X : M2) : Prop := X * X = (4 : ℂ)⁻¹ • (1 : M2) ∧ Xᴴ = X ∧ X.trace = 0

/-- `σ(ρ) = ρ - ½`. -/
noncomputable def sigma (ρ : M2) : M2 := ρ - (2 : ℂ)⁻¹ • (1 : M2)

/-- The base projector `diag(1, 0)`. -/
def rho0 : M2 := !![1, 0; 0, 0]

/-- The matrix `[[a, -b̄], [b, ā]]`. -/
def su (a b : ℂ) : M2 := !![a, -conj b; b, conj a]

theorem su_mem {a b : ℂ} (h : a * conj a + b * conj b = 1) :
    su a b ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ := by
  rw [Matrix.mem_specialUnitaryGroup_iff, Matrix.mem_unitaryGroup_iff]
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [su, Matrix.mul_apply, Fin.sum_univ_two, Matrix.star_apply] <;>
      first | ring1 | linear_combination h
  · rw [su, Matrix.det_fin_two_of]; linear_combination h

theorem su_mul_star {u : M2} (hu : u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ) :
    u * uᴴ = 1 :=
  Matrix.mem_unitaryGroup_iff.mp (Matrix.mem_specialUnitaryGroup_iff.mp hu).1

theorem star_mul_su {u : M2} (hu : u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ) :
    uᴴ * u = 1 :=
  Matrix.mem_unitaryGroup_iff'.mp (Matrix.mem_specialUnitaryGroup_iff.mp hu).1

/-- `su a b · diag(1,0) · (su a b)*` is `v v*` for `v = (a, b)`. -/
theorem su_conj_rho0 (a b : ℂ) :
    su a b * rho0 * (su a b)ᴴ = !![a * conj a, a * conj b; b * conj a, b * conj b] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [su, rho0, Matrix.mul_apply, Fin.sum_univ_two, Matrix.conjTranspose_apply]

theorem isProj_conj {u ρ : M2} (hu : u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ)
    (h : IsProj ρ) : IsProj (u * ρ * uᴴ) := by
  obtain ⟨h1, h2, h3⟩ := h
  have hs := star_mul_su hu
  refine ⟨?_, ?_, ?_⟩
  · calc u * ρ * uᴴ * (u * ρ * uᴴ) = u * ρ * (uᴴ * u) * ρ * uᴴ := by simp only [mul_assoc]
      _ = u * (ρ * ρ) * uᴴ := by rw [hs, mul_one]; simp only [mul_assoc]
      _ = u * ρ * uᴴ := by rw [h1]
  · rw [conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose, h2, mul_assoc]
  · rw [Matrix.trace_mul_cycle, hs, one_mul, h3]

theorem isProj_rho0 : IsProj rho0 := by
  refine ⟨?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [rho0, Matrix.mul_apply]
  · ext i j; fin_cases i <;> fin_cases j <;> simp [rho0]
  · simp [rho0, Matrix.trace_fin_two]

/-- **Every rank-one projector is `u diag(1,0) u*` with `u ∈ SU(2)`.** -/
theorem exists_su_of_isProj {ρ : M2} (h : IsProj ρ) :
    ∃ u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ, u * rho0 * uᴴ = ρ := by
  obtain ⟨h1, h2, h3⟩ := h
  have e00 := congrFun (congrFun h1 0) 0
  have s00 := congrFun (congrFun h2 0) 0
  have s10 := congrFun (congrFun h2 1) 0
  have s11 := congrFun (congrFun h2 1) 1
  simp only [Matrix.mul_apply, Fin.sum_univ_two] at e00
  simp only [conjTranspose_apply, RCLike.star_def] at s00 s10 s11
  rw [Matrix.trace_fin_two] at h3
  -- the diagonal entries are real
  obtain ⟨x, hx⟩ : ∃ x : ℝ, (x : ℂ) = ρ 0 0 := Complex.conj_eq_iff_real.mp s00 |>.imp fun _ h => h.symm
  have hy : ρ 1 1 = ((1 - x : ℝ) : ℂ) := by push_cast; rw [hx]; linear_combination h3
  have hb : ρ 1 0 = conj (ρ 0 1) := s10.symm
  have hnorm : (Complex.normSq (ρ 0 1) : ℂ) = ((x * (1 - x) : ℝ) : ℂ) := by
    rw [← Complex.mul_conj, ← hb]; push_cast; rw [hx]; linear_combination e00
  have hnorm' : Complex.normSq (ρ 0 1) = x * (1 - x) := by exact_mod_cast hnorm
  have hx01 : 0 ≤ x * (1 - x) := hnorm' ▸ Complex.normSq_nonneg _
  have hx0 : 0 ≤ x := by nlinarith
  have hx1 : x ≤ 1 := by nlinarith
  rcases eq_or_lt_of_le hx0 with h0 | h0
  · -- `ρ = diag(0, 1)`
    have hz : ρ 0 1 = 0 := by
      apply Complex.normSq_eq_zero.mp; rw [hnorm', ← h0]; ring
    refine ⟨su 0 1, su_mem (by simp), ?_⟩
    rw [su_conj_rho0]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [← hx, ← h0, hz, hb, hy]
  · -- `v = (√x, ρ₁₀ / √x)`
    set r := Real.sqrt x with hr
    have hrr : (r : ℂ) * r = ρ 0 0 := by
      rw [← hx, ← Complex.ofReal_mul, hr, Real.mul_self_sqrt hx0]
    have hrne : (r : ℂ) ≠ 0 := by
      exact_mod_cast (Real.sqrt_pos.mpr h0).ne'
    have hbb : ρ 1 0 / r * conj (ρ 1 0 / r) = ρ 1 1 := by
      rw [map_div₀, Complex.conj_ofReal, div_mul_div_comm, hrr, hb, Complex.conj_conj,
        mul_comm (conj _), Complex.mul_conj, hnorm, ← hx, hy]
      have : (x : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
      push_cast; field_simp
    refine ⟨su r (ρ 1 0 / r), su_mem ?_, ?_⟩
    · rw [hbb, Complex.conj_ofReal, hrr]; exact h3
    · rw [su_conj_rho0]
      ext i j
      fin_cases i <;> fin_cases j
      · simpa using hrr
      · show (r : ℂ) * conj (ρ 1 0 / r) = ρ 0 1
        rw [map_div₀, Complex.conj_ofReal, hb, Complex.conj_conj]; field_simp
      · show ρ 1 0 / r * conj (r : ℂ) = ρ 1 0
        rw [Complex.conj_ofReal]; field_simp
      · exact hbb

/-! ## The correspondence with lines -/

/-- A rank-one projector fixes exactly a line, and each line is fixed by exactly one
rank-one projector. -/
theorem proj_line_correspondence :
    (∀ ρ : M2, IsProj ρ → ∃ v : Fin 2 → ℂ, v ≠ 0 ∧ ∀ w, ρ *ᵥ w = w ↔ ∃ c : ℂ, w = c • v) ∧
    (∀ v : Fin 2 → ℂ, v ≠ 0 → ∃! ρ : M2, IsProj ρ ∧ ρ *ᵥ v = v) := by
  have fix0 : ∀ w : Fin 2 → ℂ, rho0 *ᵥ w = w ↔ w 1 = 0 := by
    intro w
    constructor
    · intro h; simpa [rho0, Matrix.mulVec, dotProduct, Fin.sum_univ_two] using (congrFun h 1).symm
    · intro h; ext i; fin_cases i <;>
        simp [rho0, Matrix.mulVec, dotProduct, Fin.sum_univ_two, h]
  have fixu : ∀ u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ, ∀ w : Fin 2 → ℂ,
      (u * rho0 * uᴴ) *ᵥ w = w ↔ (uᴴ *ᵥ w) 1 = 0 := by
    intro u hu w
    rw [← fix0, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
    constructor
    · intro h
      calc rho0 *ᵥ (uᴴ *ᵥ w) = (uᴴ * u) *ᵥ (rho0 *ᵥ (uᴴ *ᵥ w)) := by
            rw [star_mul_su hu, Matrix.one_mulVec]
        _ = uᴴ *ᵥ (u *ᵥ (rho0 *ᵥ (uᴴ *ᵥ w))) := (Matrix.mulVec_mulVec _ _ _).symm
        _ = uᴴ *ᵥ w := by rw [h]
    · intro h
      rw [h, Matrix.mulVec_mulVec, su_mul_star hu, Matrix.one_mulVec]
  have line : ∀ u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ, ∀ w : Fin 2 → ℂ,
      (uᴴ *ᵥ w) 1 = 0 ↔ ∃ c : ℂ, w = c • (u *ᵥ ![1, 0]) := by
    intro u hu w
    constructor
    · intro h
      refine ⟨(uᴴ *ᵥ w) 0, ?_⟩
      have h2 : uᴴ *ᵥ w = (uᴴ *ᵥ w) 0 • ![1, 0] := by
        ext i; fin_cases i
        · simp
        · simpa using h
      calc w = u *ᵥ (uᴴ *ᵥ w) := by
            rw [Matrix.mulVec_mulVec, su_mul_star hu, Matrix.one_mulVec]
        _ = (uᴴ *ᵥ w) 0 • (u *ᵥ ![1, 0]) := by
            conv_lhs => rw [h2]
            rw [Matrix.mulVec_smul]
    · rintro ⟨c, rfl⟩
      rw [Matrix.mulVec_smul, Matrix.mulVec_mulVec, star_mul_su hu, Matrix.one_mulVec]
      simp
  refine ⟨?_, ?_⟩
  · intro ρ hρ
    obtain ⟨u, hu, rfl⟩ := exists_su_of_isProj hρ
    refine ⟨u *ᵥ ![1, 0], ?_, fun w => (fixu u hu w).trans (line u hu w)⟩
    intro h
    have := congrArg (fun z => uᴴ *ᵥ z) h
    simp only [Matrix.mulVec_mulVec, star_mul_su hu, Matrix.one_mulVec, Matrix.mulVec_zero] at this
    simpa using congrFun this 0
  · intro v hv
    have hpos : 0 < Complex.normSq (v 0) + Complex.normSq (v 1) := by
      rcases (Complex.normSq_nonneg (v 0)).lt_or_eq with h | h
      · linarith [Complex.normSq_nonneg (v 1)]
      · have h0 : v 0 = 0 := Complex.normSq_eq_zero.mp h.symm
        have h1 : v 1 ≠ 0 := fun h1 => hv (by ext i; fin_cases i <;> simp [h0, h1])
        rw [← h, zero_add]; exact Complex.normSq_pos.mpr h1
    set n := Complex.normSq (v 0) + Complex.normSq (v 1) with hn
    set r := Real.sqrt n with hr
    have hrne : (r : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.mpr hpos).ne'
    have hrr : (r : ℂ) * r = v 0 * conj (v 0) + v 1 * conj (v 1) := by
      rw [Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_mul, hr,
        Real.mul_self_sqrt hpos.le, hn]
      push_cast; ring
    have hmem := su_mem (a := v 0 / r) (b := v 1 / r) (by
      rw [map_div₀, map_div₀, Complex.conj_ofReal]
      field_simp
      linear_combination -hrr)
    have hve : v = (r : ℂ) • (su (v 0 / r) (v 1 / r) *ᵥ ![1, 0]) := by
      ext i; fin_cases i <;>
        simp [su] <;> field_simp
    refine ⟨_, ⟨isProj_conj hmem isProj_rho0, (fixu _ hmem v).mpr ((line _ hmem v).mpr ⟨_, hve⟩)⟩, ?_⟩
    rintro ρ ⟨hρ, hρv⟩
    -- both projectors kill the vector orthogonal to `v`
    obtain ⟨w, hw, rfl⟩ := exists_su_of_isProj hρ
    obtain ⟨c, hc⟩ := (line w hw v).mp ((fixu w hw v).mp hρv)
    set a := w 0 0 with ha
    set b := w 1 0 with hb
    have hwv : w *ᵥ ![1, 0] = ![a, b] := by
      ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, ha, hb]
    have h0 : v 0 = c * a := by simpa [hwv] using congrFun hc 0
    have h1 : v 1 = c * b := by simpa [hwv] using congrFun hc 1
    have hab : a * conj a + b * conj b = 1 := by
      have := congrFun (congrFun (star_mul_su hw) 0) 0
      simp only [Matrix.mul_apply, Fin.sum_univ_two, conjTranspose_apply, RCLike.star_def,
        Matrix.one_apply_eq] at this
      linear_combination this
    have hcc : (r : ℂ) * r = c * conj c := by
      rw [hrr, h0, h1, map_mul, map_mul]; linear_combination c * conj c * hab
    have hconj : w * rho0 * wᴴ = !![a * conj a, a * conj b; b * conj a, b * conj b] := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [rho0, Matrix.mul_apply, Fin.sum_univ_two, Matrix.conjTranspose_apply, ha, hb]
    rw [hconj, su_conj_rho0]
    have key : ∀ x y : ℂ, x * conj y = c * x / r * conj (c * y / r) := by
      intro x y
      have hne : c * conj c ≠ 0 := hcc ▸ mul_ne_zero hrne hrne
      rw [map_div₀, map_mul, Complex.conj_ofReal, div_mul_div_comm, hcc, eq_div_iff hne]
      ring
    rw [h0, h1]
    ext i j
    fin_cases i <;> fin_cases j <;> exact key _ _

/-! ## The orbit -/

theorem isOrb_sigma_iff (ρ : M2) : IsOrb (sigma ρ) ↔ IsProj ρ := by
  have hsq : sigma ρ * sigma ρ = ρ * ρ - ρ + (4 : ℂ)⁻¹ • (1 : M2) := by
    rw [sigma]
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    ext i j
    simp only [Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    ring
  have hst : (sigma ρ)ᴴ = ρᴴ - (2 : ℂ)⁻¹ • (1 : M2) := by
    simp [sigma, conjTranspose_sub, conjTranspose_smul]
  have htr : (sigma ρ).trace = ρ.trace - 1 := by
    simp [sigma, Matrix.trace_sub, Matrix.trace_smul]
  rw [IsOrb, IsProj, hsq, hst, htr, sub_eq_zero]
  refine and_congr ?_ (and_congr ?_ Iff.rfl)
  · rw [add_eq_right, sub_eq_zero]
  · rw [sigma, sub_left_inj]

theorem sigma_bijOn : Set.BijOn sigma {ρ | IsProj ρ} {X | IsOrb X} := by
  refine ⟨fun ρ h => (isOrb_sigma_iff ρ).mpr h, fun a _ b _ h => sub_left_injective h, ?_⟩
  intro X hX
  have e : sigma (X + (2 : ℂ)⁻¹ • (1 : M2)) = X := add_sub_cancel_right _ _
  exact ⟨X + (2 : ℂ)⁻¹ • 1, (isOrb_sigma_iff _).mp (by rw [e]; exact hX), e⟩

theorem sigma_conj {u : M2} (hu : u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ) (ρ : M2) :
    sigma (u * ρ * uᴴ) = u * sigma ρ * uᴴ := by
  rw [sigma, sigma, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, su_mul_star hu]

/-- `{X}` is the single orbit of `σ₀`. -/
theorem orb_eq_orbit :
    {X | IsOrb X} = {X | ∃ u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ, X = u * sigma rho0 * uᴴ} := by
  ext X
  constructor
  · intro hX
    obtain ⟨ρ, hρ, rfl⟩ := sigma_bijOn.surjOn hX
    obtain ⟨u, hu, rfl⟩ := exists_su_of_isProj hρ
    exact ⟨u, hu, sigma_conj hu _⟩
  · rintro ⟨u, hu, rfl⟩
    rw [Set.mem_setOf_eq, ← sigma_conj hu]
    exact (isOrb_sigma_iff _).mpr (isProj_conj hu isProj_rho0)

/-- The orbit is the round sphere `a² + |b|² = ¼` in the coordinates
`X = [[a, b], [b̄, -a]]` of the traceless self-adjoint matrices. -/
theorem isOrb_iff_sphere (X : M2) :
    IsOrb X ↔ ∃ (a : ℝ) (b : ℂ), X = !![(a : ℂ), b; conj b, -(a : ℂ)] ∧
      a ^ 2 + Complex.normSq b = 1 / 4 := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    have s00 := congrFun (congrFun h2 0) 0
    have s10 := congrFun (congrFun h2 1) 0
    simp only [conjTranspose_apply, RCLike.star_def] at s00 s10
    obtain ⟨a, ha⟩ := Complex.conj_eq_iff_real.mp s00
    rw [Matrix.trace_fin_two] at h3
    have h11 : X 1 1 = -(a : ℂ) := by rw [← ha]; linear_combination h3
    refine ⟨a, X 0 1, ?_, ?_⟩
    · ext i j; fin_cases i <;> fin_cases j <;> simp [ha, h11, s10]
    · have e := congrFun (congrFun h1 0) 0
      simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.smul_apply, Matrix.one_apply_eq,
        smul_eq_mul, mul_one, ha, ← s10, Complex.mul_conj] at e
      have : ((a ^ 2 + Complex.normSq (X 0 1) : ℝ) : ℂ) = ((1 / 4 : ℝ) : ℂ) := by
        push_cast; linear_combination e
      exact_mod_cast this
  · rintro ⟨a, b, rfl, h⟩
    have h' : (a : ℂ) * a + b * conj b = 4⁻¹ := by
      rw [Complex.mul_conj]
      have : ((a ^ 2 + Complex.normSq b : ℝ) : ℂ) = ((1 / 4 : ℝ) : ℂ) := by rw [h]
      push_cast at this; linear_combination this
    refine ⟨?_, ?_, ?_⟩
    · ext i j
      fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;>
        first | ring1 | linear_combination h'
    · ext i j; fin_cases i <;> fin_cases j <;> simp [conjTranspose_apply]
    · simp [Matrix.trace_fin_two]

theorem isClosed_orb : IsClosed {X : M2 | IsOrb X} := by
  have : {X : M2 | IsOrb X} =
      {X | X * X = (4 : ℂ)⁻¹ • (1 : M2)} ∩ ({X | Xᴴ = X} ∩ {X | X.trace = 0}) := rfl
  rw [this]
  exact (isClosed_eq (continuous_id.matrix_mul continuous_id) continuous_const).inter
    ((isClosed_eq continuous_id.matrix_conjTranspose continuous_id).inter
      (isClosed_eq continuous_id.matrix_trace continuous_const))

/-- The trace form is conjugation invariant, and non-degenerate on the self-adjoint
matrices, so it identifies adjoint and coadjoint orbits. -/
theorem traceForm_invariant_nondegenerate :
    (∀ u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ, ∀ X Y : M2,
      ((u * X * uᴴ) * (u * Y * uᴴ)).trace = (X * Y).trace) ∧
    (∀ X : M2, Xᴴ = X → X.trace = 0 →
      (∀ Y : M2, Yᴴ = Y → Y.trace = 0 → (X * Y).trace = 0) → X = 0) := by
  refine ⟨fun u hu X Y => ?_, fun X hX hX0 h => ?_⟩
  · have e : (u * X * uᴴ) * (u * Y * uᴴ) = u * (X * Y) * uᴴ := by
      calc (u * X * uᴴ) * (u * Y * uᴴ) = u * X * (uᴴ * u) * Y * uᴴ := by simp only [mul_assoc]
        _ = u * (X * Y) * uᴴ := by rw [star_mul_su hu, mul_one]; simp only [mul_assoc]
    rw [e, Matrix.trace_mul_cycle, star_mul_su hu, one_mul]
  · have h1 := h X hX hX0
    nth_rewrite 1 [← hX] at h1
    exact Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp h1

/-! ## `G/T` -/

/-- The set of rank-one projectors, as a type. -/
abbrev Proj := {ρ : M2 // IsProj ρ}

noncomputable instance : MulAction SU2 Proj where
  smul u ρ := ⟨(u : M2) * ρ.1 * (u : M2)ᴴ, isProj_conj u.2 ρ.2⟩
  one_smul ρ := Subtype.ext (by
    show ((1 : SU2) : M2) * ρ.1 * ((1 : SU2) : M2)ᴴ = ρ.1
    simp)
  mul_smul u w ρ := Subtype.ext (by
    show ((u * w : SU2) : M2) * ρ.1 * ((u * w : SU2) : M2)ᴴ
      = (u : M2) * ((w : M2) * ρ.1 * (w : M2)ᴴ) * (u : M2)ᴴ
    simp only [Submonoid.coe_mul, conjTranspose_mul, mul_assoc])

theorem smul_val (u : SU2) (ρ : Proj) : (u • ρ).1 = (u : M2) * ρ.1 * (u : M2)ᴴ := rfl

/-- The base point `diag(1, 0)`. -/
def base : Proj := ⟨rho0, isProj_rho0⟩

instance : MulAction.IsPretransitive SU2 Proj := by
  have h : ∀ ρ : Proj, ∃ u : SU2, u • base = ρ := fun ρ => by
    obtain ⟨u, hu, e⟩ := exists_su_of_isProj ρ.2
    exact ⟨⟨u, hu⟩, Subtype.ext e⟩
  refine ⟨fun ρ₁ ρ₂ => ?_⟩
  obtain ⟨u, rfl⟩ := h ρ₁
  obtain ⟨w, rfl⟩ := h ρ₂
  exact ⟨w * u⁻¹, by rw [MulAction.mul_smul, inv_smul_smul]⟩

/-- The stabiliser of `diag(1, 0)` is the diagonal torus. -/
theorem mem_stabilizer_base (u : SU2) :
    u ∈ MulAction.stabilizer SU2 base ↔ (u : M2) 0 1 = 0 ∧ (u : M2) 1 0 = 0 := by
  have hs := star_mul_su u.2
  have hconj : (u : M2) * rho0 * (u : M2)ᴴ = rho0 ↔ (u : M2) * rho0 = rho0 * (u : M2) := by
    constructor
    · intro h
      calc (u : M2) * rho0 = (u : M2) * rho0 * ((u : M2)ᴴ * u) := by rw [hs, mul_one]
        _ = rho0 * u := by rw [← mul_assoc, h]
    · intro h; rw [h, mul_assoc, su_mul_star u.2, mul_one]
  rw [MulAction.mem_stabilizer_iff, Subtype.ext_iff, smul_val]
  show (u : M2) * rho0 * (u : M2)ᴴ = rho0 ↔ _
  rw [hconj]
  constructor
  · intro h
    have h01 := congrFun (congrFun h 0) 1
    have h10 := congrFun (congrFun h 1) 0
    simp [rho0, Matrix.mul_apply, Fin.sum_univ_two] at h01 h10
    exact ⟨by simpa using h01.symm, by simpa using h10⟩
  · rintro ⟨h01, h10⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [rho0, Matrix.mul_apply, Fin.sum_univ_two, h01, h10]

/-- `ℙ(V) ≅ G/T`, equivariantly, with `T` the stabiliser of `diag(1, 0)`. -/
theorem proj_equiv_quotient :
    ∃ e : (SU2 ⧸ MulAction.stabilizer SU2 base) ≃ Proj,
      (∀ u : SU2, e (QuotientGroup.mk u) = u • base) ∧
      ∀ (u : SU2) (x : SU2 ⧸ MulAction.stabilizer SU2 base), e (u • x) = u • e x := by
  refine ⟨Equiv.ofBijective (MulAction.ofQuotientStabilizer SU2 base)
    ⟨MulAction.injective_ofQuotientStabilizer SU2 base, fun ρ => ?_⟩, fun u => rfl, fun u x => ?_⟩
  · obtain ⟨u, hu⟩ := MulAction.exists_smul_eq SU2 base ρ
    exact ⟨QuotientGroup.mk u, hu⟩
  · exact MulAction.ofQuotientStabilizer_smul SU2 base u x

/-- **Rank-one projectors, `ℙ(V) ≅ G/T` and the coadjoint orbit**
(`thm:fai-projector-coadjoint-orbit-full`), for `V = ℂ²` and `G = SU(2)`.

1. `σ` is a bijection from the rank-one projectors onto
   `{X : X² = ¼, X* = X, tr X = 0}`, equivariant for conjugation by `G`.
2. That set is the single `G`-orbit of `σ₀ = σ(diag(1,0))`, it is closed, and in the
   coordinates `[[a, b], [b̄, -a]]` it is the sphere `a² + |b|² = ¼`.
3. Conjugation preserves the trace form, which is non-degenerate on the traceless
   self-adjoint matrices, so the orbit is a coadjoint orbit.
4. Rank-one projectors correspond to lines: each fixes exactly one line, and each line
   is fixed by exactly one.
5. `G` acts transitively on them with the diagonal torus `T` as the stabiliser of
   `diag(1, 0)`, giving an equivariant bijection `G/T ≅ ℙ(V)`. -/
theorem projector_coadjoint_orbit :
    (Set.BijOn sigma {ρ | IsProj ρ} {X | IsOrb X} ∧
      ∀ u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ, ∀ ρ, sigma (u * ρ * uᴴ) = u * sigma ρ * uᴴ) ∧
    ({X | IsOrb X} =
        {X | ∃ u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ, X = u * sigma rho0 * uᴴ} ∧
      IsClosed {X : M2 | IsOrb X} ∧
      ∀ X, IsOrb X ↔ ∃ (a : ℝ) (b : ℂ), X = !![(a : ℂ), b; conj b, -(a : ℂ)] ∧
        a ^ 2 + Complex.normSq b = 1 / 4) ∧
    ((∀ u ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ, ∀ X Y : M2,
        ((u * X * uᴴ) * (u * Y * uᴴ)).trace = (X * Y).trace) ∧
      ∀ X : M2, Xᴴ = X → X.trace = 0 →
        (∀ Y : M2, Yᴴ = Y → Y.trace = 0 → (X * Y).trace = 0) → X = 0) ∧
    ((∀ ρ : M2, IsProj ρ →
        ∃ v : Fin 2 → ℂ, v ≠ 0 ∧ ∀ w, ρ *ᵥ w = w ↔ ∃ c : ℂ, w = c • v) ∧
      ∀ v : Fin 2 → ℂ, v ≠ 0 → ∃! ρ : M2, IsProj ρ ∧ ρ *ᵥ v = v) ∧
    ((∀ u : SU2, u ∈ MulAction.stabilizer SU2 base ↔
        (u : M2) 0 1 = 0 ∧ (u : M2) 1 0 = 0) ∧
      ∃ e : (SU2 ⧸ MulAction.stabilizer SU2 base) ≃ Proj,
        (∀ u : SU2, e (QuotientGroup.mk u) = u • base) ∧
        ∀ (u : SU2) (x : SU2 ⧸ MulAction.stabilizer SU2 base), e (u • x) = u • e x) :=
  ⟨⟨sigma_bijOn, fun _ hu ρ => sigma_conj hu ρ⟩,
   ⟨orb_eq_orbit, isClosed_orb, isOrb_iff_sphere⟩,
   traceForm_invariant_nondegenerate, proj_line_correspondence,
   ⟨mem_stabilizer_base, proj_equiv_quotient⟩⟩

end QOU.ProjectorOrbit

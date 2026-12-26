import QOU.StandardModel.CubicalPlaquetteWords
import QOU.Transcendental.Confinement.CompactGaugeHaarModel
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Eigenspace.Zero
import Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs
import Mathlib.LinearAlgebra.Trace
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Topology.Algebra.Module.Determinant
import Mathlib.Topology.Algebra.Module.FiniteDimension

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law for `SU(3)` lattice gauge theory with an explicit coupling (S6, `qou-f2xg`)

On any finite set `Λ` of plaquettes of the four-dimensional cubic lattice, with link variables in
`SU(3)`, Haar measure on the links, and Wilson weight `exp ((β / 3) Re tr U_q)` at each plaquette,
the Wilson loop of the `Rt × Rx` rectangle in the fundamental representation satisfies

  `|⟨Re tr U_C⟩| ≤ 3 · 2 ^ (2 (Rt + Rx)) · ((50/7) (exp (3β/2) - 1)) ^ (Rt Rx)`

for `0 ≤ β` with `exp (3β/2) ≤ 57/50`, in particular for `0 ≤ β ≤ 1/12`
(`su3_wilson_area_law`). The base of the area power is then at most `1`, and less than `1` when
the inequality on `β` is strict. The constants do not depend on `Λ`.

`SU(3)` is the group `SU V` of unitary operators of determinant `1` on a complex inner product
space `V` of dimension 3. Three facts about it are used: it is compact; `-3/2 ≤ Re tr U ≤ 3`
(`re_trace_ge`); and its centre contains the cube roots of unity, over which `Re tr` averages to
`0`. The trace bound is `2 Re tr U + 3 = |1 + x + y⁻¹|² ≥ 0` for the eigenvalues `x`, `y` and
`(x y)⁻¹`.

Nothing is claimed for larger `β`, for the infinite-volume limit or for the continuum limit.
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset
open PeelingAreaBound hiding star
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- The gauge group: unitary operators of determinant `1` on the colour space `V`. With
`dim V = 3` this is `SU(3)`; no basis is chosen. -/
def SU : Subgroup (unitary (V →L[ℂ] V)) where
  carrier := {U | (U : V →L[ℂ] V).det = 1}
  mul_mem' {U W} hU hW := by
    change LinearMap.det (((U : V →L[ℂ] V) : V →ₗ[ℂ] V) * ((W : V →L[ℂ] V) : V →ₗ[ℂ] V)) = 1
    rw [map_mul]
    change (U : V →L[ℂ] V).det * (W : V →L[ℂ] V).det = 1
    rw [hU, hW, one_mul]
  one_mem' := map_one LinearMap.det
  inv_mem' {U} hU := by
    have h : LinearMap.det ((((U⁻¹ : unitary (V →L[ℂ] V)) : V →L[ℂ] V) : V →ₗ[ℂ] V) *
        ((U : V →L[ℂ] V) : V →ₗ[ℂ] V)) = 1 := by
      have h1 : (((U⁻¹ * U : unitary (V →L[ℂ] V)) : V →L[ℂ] V) : V →ₗ[ℂ] V) = 1 := by
        rw [inv_mul_cancel]; rfl
      exact (congrArg LinearMap.det h1).trans (map_one _)
    rw [map_mul] at h
    change _ * (U : V →L[ℂ] V).det = 1 at h
    rwa [show (U : V →L[ℂ] V).det = 1 from hU, mul_one] at h

variable {V}

/-- The operator of a group element. -/
def op (U : SU V) : V →L[ℂ] V := (U : unitary (V →L[ℂ] V))

theorem op_mul (U W : SU V) : op (U * W) = op U * op W := rfl

theorem continuous_op : Continuous (op : SU V → V →L[ℂ] V) :=
  continuous_subtype_val.comp continuous_subtype_val

theorem det_op (U : SU V) : LinearMap.det (op U : V →ₗ[ℂ] V) = 1 := U.2

theorem norm_op_apply (U : SU V) (v : V) : ‖op U v‖ = ‖v‖ := unitary.norm_map U.1 v

theorem op_injective : Function.Injective (op : SU V → V →L[ℂ] V) :=
  Subtype.val_injective.comp Subtype.val_injective

instance : IsTopologicalGroup (SU V) where
  continuous_mul := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact (continuous_op.comp continuous_fst).mul (continuous_op.comp continuous_snd)
  continuous_inv := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact continuous_star.comp continuous_op

instance : CompactSpace (SU V) := by
  haveI : ProperSpace (V →L[ℂ] V) := FiniteDimensional.proper ℂ _
  have hemb : Topology.IsEmbedding (op : SU V → V →L[ℂ] V) :=
    Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
  rw [← isCompact_univ_iff, hemb.isCompact_iff, Set.image_univ]
  refine (isCompact_closedBall (0 : V →L[ℂ] V) 1).of_isClosed_subset ?_ ?_
  · have : Set.range (op : SU V → V →L[ℂ] V) =
        ({A | star A * A = 1} ∩ {A | A * star A = 1}) ∩ {A | A.det = 1} := by
      ext A
      constructor
      · rintro ⟨U, rfl⟩
        exact ⟨unitary.mem_iff.1 U.1.2, U.2⟩
      · rintro ⟨h, hd⟩
        exact ⟨⟨⟨A, unitary.mem_iff.2 h⟩, hd⟩, rfl⟩
    rw [this]
    exact ((isClosed_eq (continuous_star.mul continuous_id) continuous_const).inter
      (isClosed_eq (continuous_id.mul continuous_star) continuous_const)).inter
      (isClosed_eq ContinuousLinearMap.continuous_det continuous_const)
  · rintro _ ⟨U, rfl⟩
    rw [mem_closedBall_zero_iff]
    exact ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun v => by
      rw [norm_op_apply, one_mul]

/-- The eigenvalues of `U`, with multiplicity. -/
noncomputable def eig (U : SU V) : Multiset ℂ := (LinearMap.charpoly (op U : V →ₗ[ℂ] V)).roots

theorem card_eig (U : SU V) : (eig U).card = Module.finrank ℂ V := by
  rw [eig, Polynomial.splits_iff_card_roots.1 (IsAlgClosed.splits _), LinearMap.charpoly_natDegree]

/-- Trace and determinant are the sum and product of the eigenvalues. The statement has no basis;
the proof passes through one. -/
theorem trace_det_eig (f : V →ₗ[ℂ] V) : LinearMap.trace ℂ V f = f.charpoly.roots.sum ∧
    LinearMap.det f = f.charpoly.roots.prod := by
  let b := Module.finBasis ℂ V
  rw [← LinearMap.charpoly_toMatrix f b]
  constructor
  · rw [LinearMap.trace_eq_matrix_trace ℂ b]
    exact (LinearMap.toMatrix b b f).trace_eq_sum_roots_charpoly
  · rw [← LinearMap.det_toMatrix b]
    exact (LinearMap.toMatrix b b f).det_eq_prod_roots_charpoly

/-- Eigenvalues have absolute value `1`. -/
theorem norm_eig (U : SU V) {x : ℂ} (hx : x ∈ eig U) : ‖x‖ = 1 := by
  have hr := (Polynomial.mem_roots'.1 hx).2
  rw [Polynomial.IsRoot, LinearMap.eval_charpoly] at hr
  obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (LinearMap.bot_lt_ker_of_det_eq_zero hr).ne'
  have h : op U v = x • v := by
    rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero, Module.algebraMap_end_apply] at hv
    exact hv.symm
  have h2 := norm_op_apply U v
  rw [h, norm_smul] at h2
  exact mul_right_cancel₀ (norm_ne_zero_iff.2 hv0) (by rw [h2, one_mul])

/-- The real part of the trace. -/
noncomputable def reTr (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
    [FiniteDimensional ℂ V] : C(SU V, ℝ) :=
  ⟨fun U => (LinearMap.trace ℂ V (op U : V →ₗ[ℂ] V)).re, by
    have h : Continuous ((LinearMap.trace ℂ V).comp
        (ContinuousLinearMap.coeLM ℂ : (V →L[ℂ] V) →ₗ[ℂ] (V →ₗ[ℂ] V))) :=
      LinearMap.continuous_of_finiteDimensional _
    exact Complex.continuous_re.comp (h.comp continuous_op)⟩

theorem reTr_eq (U : SU V) : reTr V U = (eig U).sum.re := congrArg Complex.re (trace_det_eig _).1

/-- The three eigenvalues of an element of `SU(3)`. -/
theorem exists_eig (h3 : Module.finrank ℂ V = 3) (U : SU V) : ∃ x y z : ℂ, ‖x‖ = 1 ∧ ‖y‖ = 1 ∧
    ‖z‖ = 1 ∧ x * y * z = 1 ∧ reTr V U = (x + y + z).re := by
  obtain ⟨x, y, z, hxyz⟩ := Multiset.card_eq_three.1 ((card_eig U).trans h3)
  refine ⟨x, y, z, norm_eig U (by simp [hxyz]), norm_eig U (by simp [hxyz]),
    norm_eig U (by simp [hxyz]), ?_, ?_⟩
  · have h := (trace_det_eig (op U : V →ₗ[ℂ] V)).2
    rw [det_op, ← eig, hxyz] at h
    simpa [mul_assoc] using h.symm
  · rw [reTr_eq, hxyz]; simp [add_assoc]

/-- **`Re tr U ≥ -3/2` on `SU(3)`.** -/
theorem re_trace_ge (h3 : Module.finrank ℂ V = 3) (U : SU V) : -(3 / 2) ≤ reTr V U := by
  obtain ⟨x, y, z, hx, hy, -, hdet, htr⟩ := exists_eig h3 U
  have hx : Complex.normSq x = 1 := by rw [Complex.normSq_eq_norm_sq, hx, one_pow]
  have hy : Complex.normSq y = 1 := by rw [Complex.normSq_eq_norm_sq, hy, one_pow]
  have hz : z = (starRingEnd ℂ) (x * y) := by
    have h1 : (starRingEnd ℂ) (x * y) * (x * y) = 1 := by
      rw [← Complex.normSq_eq_conj_mul_self, map_mul, hx, hy]; simp
    calc z = (starRingEnd ℂ) (x * y) * (x * y) * z := by rw [h1, one_mul]
      _ = (starRingEnd ℂ) (x * y) * (x * y * z) := by ring
      _ = _ := by rw [hdet, mul_one]
  rw [htr, hz]
  rw [Complex.normSq_apply] at hx hy
  simp only [Complex.add_re, Complex.conj_re, Complex.mul_re]
  nlinarith [sq_nonneg (1 + x.re + y.re), sq_nonneg (x.im - y.im)]

theorem abs_re_trace_le (h3 : Module.finrank ℂ V = 3) (U : SU V) : |reTr V U| ≤ 3 := by
  obtain ⟨x, y, z, hx, hy, hz, -, htr⟩ := exists_eig h3 U
  rw [htr]
  refine (Complex.abs_re_le_norm _).trans ((norm_add₃_le).trans ?_)
  rw [hx, hy, hz]; norm_num

/-! ### The centre -/

/-- A primitive cube root of unity. -/
noncomputable def ω : ℂ := Complex.exp (2 * Real.pi * Complex.I / 3)

theorem ω_prim : IsPrimitiveRoot ω 3 := by
  simpa [ω] using Complex.isPrimitiveRoot_exp 3 (by norm_num)

theorem ω_normSq : (starRingEnd ℂ) ω * ω = 1 := by
  rw [← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq,
    ω_prim.norm'_eq_one (by norm_num)]
  simp

theorem scalar_unitary (n : ℕ) : (ω ^ n) • (1 : V →L[ℂ] V) ∈ unitary (V →L[ℂ] V) := by
  have h : (starRingEnd ℂ) (ω ^ n) * ω ^ n = 1 := by
    rw [map_pow, ← mul_pow, ω_normSq, one_pow]
  rw [unitary.mem_iff, star_smul, star_one, smul_mul_smul_comm, smul_mul_smul_comm, mul_one]
  change ((starRingEnd ℂ) (ω ^ n) * ω ^ n) • (1 : V →L[ℂ] V) = 1 ∧
    (ω ^ n * (starRingEnd ℂ) (ω ^ n)) • (1 : V →L[ℂ] V) = 1
  rw [mul_comm (ω ^ n), h, one_smul]
  exact ⟨rfl, rfl⟩

theorem scalar_det (h3 : Module.finrank ℂ V = 3) (n : ℕ) :
    ((ω ^ n) • (1 : V →L[ℂ] V)).det = 1 := by
  change LinearMap.det ((ω ^ n) • (1 : V →ₗ[ℂ] V)) = 1
  rw [LinearMap.det_smul, h3, map_one, mul_one, ← pow_mul, mul_comm, pow_mul, ω_prim.pow_eq_one,
    one_pow]

/-- The cube roots of unity as central elements. -/
noncomputable def centre (h3 : Module.finrank ℂ V = 3) : CentralHom 3 (SU V) where
  φ a := ⟨⟨(ω ^ a.val) • 1, scalar_unitary _⟩, scalar_det h3 _⟩
  map_zero := op_injective (by change (ω ^ (0 : ZMod 3).val) • (1 : V →L[ℂ] V) = 1; simp)
  map_add a b := op_injective (by
    change (ω ^ (a + b).val) • (1 : V →L[ℂ] V) = (ω ^ a.val) • 1 * (ω ^ b.val) • 1
    rw [smul_mul_smul_comm, mul_one, ← pow_add, ZMod.val_add]
    congr 1
    conv_rhs => rw [← Nat.div_add_mod (a.val + b.val) 3, pow_add, pow_mul, ω_prim.pow_eq_one,
      one_pow, one_mul])
  central a g := op_injective (by
    change (ω ^ a.val) • (1 : V →L[ℂ] V) * op g = op g * (ω ^ a.val) • 1
    rw [smul_mul_assoc, one_mul, mul_smul_comm, mul_one])

/-- **`Re tr` averages to zero over the centre.** -/
theorem sum_centre (h3 : Module.finrank ℂ V = 3) (g : SU V) :
    ∑ v : ZMod 3, reTr V ((centre h3).φ v * g) = 0 := by
  have h : ∀ v : ZMod 3, reTr V ((centre h3).φ v * g) =
      (ω ^ v.val * LinearMap.trace ℂ V (op g : V →ₗ[ℂ] V)).re := by
    intro v
    change (LinearMap.trace ℂ V (((ω ^ v.val) • (1 : V →L[ℂ] V) * op g : V →L[ℂ] V) :
      V →ₗ[ℂ] V)).re = _
    rw [smul_mul_assoc, one_mul, ContinuousLinearMap.coe_smul, map_smul, smul_eq_mul]
  simp only [h]
  rw [← Complex.re_sum, ← sum_mul]
  have h0 : ∑ v : ZMod 3, ω ^ v.val = 0 := ω_prim.geom_sum_eq_zero (by norm_num) ▸ by
    exact (Fin.sum_univ_eq_sum_range (fun i => ω ^ i) 3)
  rw [h0, zero_mul, Complex.zero_re]

/-! ### The Wilson weight -/

/-- The Wilson plaquette weight `exp ((β / 3) Re tr U)`. -/
noncomputable def wilson (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [CompleteSpace V] [FiniteDimensional ℂ V] (β : ℝ) : C(SU V, ℝ) :=
  ⟨fun U => Real.exp (β / 3 * reTr V U),
    Real.continuous_exp.comp (continuous_const.mul (reTr V).continuous)⟩

/-- **Area law for `SU(3)` in four dimensions**, for `0 ≤ β` with `exp (3β/2) ≤ 57/50`. -/
theorem su3_wilson_area_law_exp (h3 : Module.finrank ℂ V = 3) {T : Type*}
    [AddCommGroup T] [DecidableEq T] (ε : Fin 2 → T)
    {Λ : Finset (Plaq T (Fin 2))} (hΛ : Ordered Λ) (Rt Rx : ℕ) {β : ℝ} (h0 : 0 ≤ β)
    (h1 : Real.exp (3 * β / 2) ≤ 57 / 50) :
    |linkIntegral (Edge T (Fin 2)) (SU V) ((∏ q : Λ, ofHol (wilson V β) (pword ε q.1)) *
        ofHol (reTr V) (rword T (Fin 2) Rt Rx))| ≤
      3 * (2 ^ (2 * (Rt + Rx)) * (50 / 7 * (Real.exp (3 * β / 2) - 1)) ^ (Rt * Rx)) *
        linkIntegral (Edge T (Fin 2)) (SU V) (∏ q : Λ, ofHol (wilson V β) (pword ε q.1)) := by
  have hge : 1 ≤ Real.exp (3 * β / 2) := Real.one_le_exp (by positivity)
  have hm := haarModel (E := Edge T (Fin 2)) (centre h3) (fun q : Λ => pword ε q.1)
    (rword T (Fin 2) Rt Rx) (wilson V β) (reTr V) (a := Real.exp (-(β / 2)))
    (x := 50 / 7 * (Real.exp (3 * β / 2) - 1) * (7 / 50)) (D := 3) (Real.exp_pos _).le
    (fun g => Real.exp_le_exp.2 (by nlinarith [re_trace_ge h3 g]))
    (fun g => by
      have h2 : (1 + 50 / 7 * (Real.exp (3 * β / 2) - 1) * (7 / 50)) * Real.exp (-(β / 2)) =
          Real.exp β := by
        have : 1 + 50 / 7 * (Real.exp (3 * β / 2) - 1) * (7 / 50) = Real.exp (3 * β / 2) := by ring
        rw [this, ← Real.exp_add]; congr 1; ring
      rw [h2]
      exact Real.exp_le_exp.2 (by nlinarith [(abs_le.1 (abs_re_trace_le h3 g)).2]))
    (abs_re_trace_le h3) (sum_centre h3)
  simp only [wch_pword, wch_rword] at hm
  have h := centre_area_law_four_dim (K := ℝ) ε hΛ (x₀ := 7 / 50)
    (ρ := 50 / 7 * (Real.exp (3 * β / 2) - 1)) (by norm_num) (by linarith) (by linarith) hm
  simpa only [add_sub_cancel] using h

/-- `0 ≤ β ≤ 1/12` is in the range. -/
theorem exp_le_of_le {β : ℝ} (h : β ≤ 1 / 12) : Real.exp (3 * β / 2) ≤ 57 / 50 := by
  have h8 : Real.exp (1 / 8) ^ 8 ≤ (57 / 50 : ℝ) ^ 8 := by
    rw [← Real.exp_nat_mul]
    have : ((8 : ℕ) : ℝ) * (1 / 8) = 1 := by norm_num
    rw [this]
    exact Real.exp_one_lt_d9.le.trans (by norm_num)
  exact (Real.exp_le_exp.2 (by linarith)).trans
    (le_of_pow_le_pow_left₀ (by norm_num) (by norm_num) h8)

/-- **Area law for `SU(3)` in four dimensions**, for `0 ≤ β ≤ 1/12`. -/
theorem su3_wilson_area_law (h3 : Module.finrank ℂ V = 3) {T : Type*}
    [AddCommGroup T] [DecidableEq T] (ε : Fin 2 → T)
    {Λ : Finset (Plaq T (Fin 2))} (hΛ : Ordered Λ) (Rt Rx : ℕ) {β : ℝ} (h0 : 0 ≤ β)
    (h1 : β ≤ 1 / 12) :
    |linkIntegral (Edge T (Fin 2)) (SU V) ((∏ q : Λ, ofHol (wilson V β) (pword ε q.1)) *
        ofHol (reTr V) (rword T (Fin 2) Rt Rx))| ≤
      3 * (2 ^ (2 * (Rt + Rx)) * (50 / 7 * (Real.exp (3 * β / 2) - 1)) ^ (Rt * Rx)) *
        linkIntegral (Edge T (Fin 2)) (SU V) (∏ q : Λ, ofHol (wilson V β) (pword ε q.1)) :=
  su3_wilson_area_law_exp h3 ε hΛ Rt Rx h0 (exp_le_of_le h1)

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw

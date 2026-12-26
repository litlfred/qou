import QOU.StandardModel.CubicalPlaquetteWords
import QOU.Transcendental.Confinement.CompactGaugeHaarModel
import QOU.Transcendental.Confinement.SU3TraceBound
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Topology.Algebra.Module.FiniteDimension

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law for `SU(3)` lattice gauge theory with an explicit coupling (S6, `qou-f2xg`)

On any finite set `Λ` of plaquettes of the four-dimensional cubic lattice, with link variables in
`SU(3)`, Haar measure on the links, and Wilson weight `exp ((β / 3) Re tr U_q)` at each plaquette,
the Wilson loop of the `Rt × Rx` rectangle in the fundamental representation satisfies

  `|⟨Re tr U_C⟩| ≤ 3 · 2 ^ (2 (Rt + Rx)) · ((50/7) (exp (3β/2) - 1)) ^ (Rt Rx)`

for `0 ≤ β` with `exp (3β/2) ≤ 57/50` (`su3_wilson_area_law_exp`). The file
`SU3WilsonAreaLawExplicit` checks that `0 ≤ β ≤ 1/12` is in this range. The base of the area power is then at most `1`, and less than `1` when
the inequality on `β` is strict. The constants do not depend on `Λ`.

`SU(3)` is the group `SU V` of unitary operators of determinant `1` on a complex inner product
space `V` of dimension 3. Three facts about it are used: it is compact; `-3/2 ≤ Re tr U ≤ 3`
(`SU3TraceBound.re_trace_bounds`); and its centre contains the cube roots of unity, over which `Re tr` averages to
`0`. The trace bound is `2 Re tr U + 3 = |1 + x + y⁻¹|² ≥ 0` for the eigenvalues `x`, `y` and
`(x y)⁻¹`.

Nothing is claimed for larger `β`, for the infinite-volume limit or for the continuum limit.

Archimedean step: T3 `su3_wilson_area_law_exp`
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

instance : IsTopologicalGroup (SU V) where
  continuous_mul := by
    have hc : Continuous (op : SU V → V →L[ℂ] V) := continuous_subtype_val.comp continuous_subtype_val
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact (hc.comp continuous_fst).mul (hc.comp continuous_snd)
  continuous_inv := by
    have hc : Continuous (op : SU V → V →L[ℂ] V) := continuous_subtype_val.comp continuous_subtype_val
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact continuous_star.comp hc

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
      rw [one_mul]; exact (unitary.norm_map U.1 v).le

/-- The real part of the trace. -/
noncomputable def reTr (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
    [FiniteDimensional ℂ V] : C(SU V, ℝ) :=
  ⟨fun U => (LinearMap.trace ℂ V (op U : V →ₗ[ℂ] V)).re, by
    have h : Continuous ((LinearMap.trace ℂ V).comp
        (ContinuousLinearMap.coeLM ℂ : (V →L[ℂ] V) →ₗ[ℂ] (V →ₗ[ℂ] V))) :=
      LinearMap.continuous_of_finiteDimensional _
    exact Complex.continuous_re.comp
      (h.comp (continuous_subtype_val.comp continuous_subtype_val))⟩

/-- The cube roots of unity as central elements of `SU(3)`, together with the fact that `Re tr`
averages to `0` over them. -/
noncomputable def centre (h3 : Module.finrank ℂ V = 3) :
    {z : CentralHom 3 (SU V) // ∀ g, ∑ v : ZMod 3, reTr V (z.φ v * g) = 0} :=
  let ω : ℂ := Complex.exp (2 * Real.pi * Complex.I / 3)
  have hω : IsPrimitiveRoot ω 3 := by simpa [ω] using Complex.isPrimitiveRoot_exp 3 (by norm_num)
  have hn : ∀ n : ℕ, (starRingEnd ℂ) (ω ^ n) * ω ^ n = 1 := fun n => by
    rw [map_pow, ← mul_pow, ← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq,
      hω.norm'_eq_one (by norm_num)]
    simp
  have hu : ∀ n : ℕ, (ω ^ n) • (1 : V →L[ℂ] V) ∈ unitary (V →L[ℂ] V) := fun n => by
    rw [unitary.mem_iff, star_smul, star_one, smul_mul_smul_comm, smul_mul_smul_comm, mul_one]
    change ((starRingEnd ℂ) (ω ^ n) * ω ^ n) • (1 : V →L[ℂ] V) = 1 ∧
      (ω ^ n * (starRingEnd ℂ) (ω ^ n)) • (1 : V →L[ℂ] V) = 1
    rw [mul_comm (ω ^ n), hn, one_smul]
    exact ⟨rfl, rfl⟩
  have hd : ∀ n : ℕ, ((ω ^ n) • (1 : V →L[ℂ] V)).det = 1 := fun n => by
    change LinearMap.det ((ω ^ n) • (1 : V →ₗ[ℂ] V)) = 1
    rw [LinearMap.det_smul, h3, map_one, mul_one, ← pow_mul, mul_comm, pow_mul, hω.pow_eq_one,
      one_pow]
  have hi : Function.Injective (op : SU V → V →L[ℂ] V) :=
    Subtype.val_injective.comp Subtype.val_injective
  ⟨{ φ := fun a => ⟨⟨(ω ^ a.val) • 1, hu _⟩, hd _⟩
     map_zero := hi (by change (ω ^ (0 : ZMod 3).val) • (1 : V →L[ℂ] V) = 1; simp)
     map_add := fun a b => hi (by
       change (ω ^ (a + b).val) • (1 : V →L[ℂ] V) = (ω ^ a.val) • 1 * (ω ^ b.val) • 1
       rw [smul_mul_smul_comm, mul_one, ← pow_add, ZMod.val_add]
       congr 1
       conv_rhs => rw [← Nat.div_add_mod (a.val + b.val) 3, pow_add, pow_mul, hω.pow_eq_one,
         one_pow, one_mul])
     central := fun a g => hi (by
       change (ω ^ a.val) • (1 : V →L[ℂ] V) * op g = op g * (ω ^ a.val) • 1
       rw [smul_mul_assoc, one_mul, mul_smul_comm, mul_one]) }, fun g => by
    have h : ∀ v : ZMod 3, (LinearMap.trace ℂ V (((ω ^ v.val) • (1 : V →L[ℂ] V) * op g :
        V →L[ℂ] V) : V →ₗ[ℂ] V)).re =
        (ω ^ v.val * LinearMap.trace ℂ V (op g : V →ₗ[ℂ] V)).re := by
      intro v
      rw [smul_mul_assoc, one_mul, ContinuousLinearMap.coe_smul, map_smul, smul_eq_mul]
    refine (sum_congr rfl fun v _ => h v).trans ?_
    rw [← Complex.re_sum, ← sum_mul]
    have h0 : ∑ v : ZMod 3, ω ^ v.val = 0 :=
      (Fin.sum_univ_eq_sum_range (fun i => ω ^ i) 3).trans (hω.geom_sum_eq_zero (by norm_num))
    rw [h0, zero_mul, Complex.zero_re]⟩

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
  have hb (g : SU V) : -(3 / 2) ≤ reTr V g ∧ |reTr V g| ≤ 3 :=
    SU3TraceBound.re_trace_bounds h3 (op g) g.1.2 g.2
  have hm := haarModel (E := Edge T (Fin 2)) (centre h3).1 (fun q : Λ => pword ε q.1)
    (rword T (Fin 2) Rt Rx) (wilson V β) (reTr V) (a := Real.exp (-(β / 2)))
    (x := 50 / 7 * (Real.exp (3 * β / 2) - 1) * (7 / 50)) (D := 3) (Real.exp_pos _).le
    (fun g => Real.exp_le_exp.2 (by nlinarith [(hb g).1]))
    (fun g => by
      have h2 : (1 + 50 / 7 * (Real.exp (3 * β / 2) - 1) * (7 / 50)) * Real.exp (-(β / 2)) =
          Real.exp β := by
        have : 1 + 50 / 7 * (Real.exp (3 * β / 2) - 1) * (7 / 50) = Real.exp (3 * β / 2) := by ring
        rw [this, ← Real.exp_add]; congr 1; ring
      rw [h2]
      exact Real.exp_le_exp.2 (by nlinarith [(abs_le.1 (hb g).2).2]))
    (fun g => (hb g).2) (centre h3).2
  simp only [wch_pword, wch_rword] at hm
  have h := centre_area_law_four_dim (K := ℝ) ε hΛ (x₀ := 7 / 50)
    (ρ := 50 / 7 * (Real.exp (3 * β / 2) - 1)) (by norm_num) (by linarith) (by linarith) hm
  simpa only [add_sub_cancel] using h

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw

import QOU.Transcendental.HyperbolicVolume.Angled.FlatLink

/-!
# The cohomology of a flat surface without parallel vector fields

Spaces of functions on the corners of a flat surface, and their dimensions as traces of projections:

* `vertexFns`: functions with one value at each vertex, up to the changes of coordinates. The
  projection onto them averages around the vertex with the angles as weights, so its trace is
  the sum of all angles divided by `2π`, a sixth of the number of corners.
* `sideFns`: functions on the oriented sides. Their dimension is half the number of corners.
* `triangleFns`: functions on the triangles. Their dimension is a third of the number of corners.

This count takes the place of the Euler characteristic `0`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled.FlatLink

open Module

variable {D : Type*} (F : FlatLink D)

/-- The functions with one value at each vertex. -/
def vertexFns : Submodule ℂ (D → ℂ) where
  carrier := {f | ∀ e, f (F.around e) = F.c (F.rot e) * f e}
  add_mem' {f g} hf hg e := by
    simp only [Set.mem_setOf_eq] at hf hg
    simp only [Pi.add_apply, hf e, hg e, mul_add]
  zero_mem' e := by simp
  smul_mem' a f hf e := by
    simp only [Set.mem_setOf_eq] at hf
    simp only [Pi.smul_apply, smul_eq_mul, hf e]
    ring

/-- The functions on the oriented sides. -/
def sideFns : Submodule ℂ (D → ℂ) where
  carrier := {f | ∀ d, f (F.cross d) = -(F.c d * f d)}
  add_mem' {f g} hf hg e := by
    simp only [Set.mem_setOf_eq] at hf hg
    simp only [Pi.add_apply, hf e, hg e]
    ring
  zero_mem' e := by simp
  smul_mem' a f hf e := by
    simp only [Set.mem_setOf_eq] at hf
    simp only [Pi.smul_apply, smul_eq_mul, hf e]
    ring

/-- The functions on the triangles. -/
def triangleFns : Submodule ℂ (D → ℂ) where
  carrier := {f | ∀ d, f (F.rot d) = f d}
  add_mem' {f g} hf hg e := by
    simp only [Set.mem_setOf_eq] at hf hg
    simp only [Pi.add_apply, hf e, hg e]
  zero_mem' e := by simp
  smul_mem' a f hf e := by
    simp only [Set.mem_setOf_eq] at hf
    simp only [Pi.smul_apply, smul_eq_mul, hf e]

/-- The dimension of the image of a projection is its trace. -/
theorem finrank_eq_sum [Fintype D] [DecidableEq D] (P : (D → ℂ) →ₗ[ℂ] (D → ℂ))
    (S : Submodule ℂ (D → ℂ)) (h1 : ∀ f, P f ∈ S) (h2 : ∀ f ∈ S, P f = f) :
    (finrank ℂ S : ℂ) = ∑ e, P (Pi.single e 1) e := by
  rw [← (LinearMap.IsProj.mk h1 h2).trace, LinearMap.trace_eq_matrix_trace ℂ (Pi.basisFun ℂ D)]
  change ∑ e, LinearMap.toMatrix (Pi.basisFun ℂ D) (Pi.basisFun ℂ D) P e e = _
  simp only [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]

theorem finrank_triangleFns [Fintype D] [DecidableEq D] :
    3 * finrank ℂ F.triangleFns = Fintype.card D := by
  have h := finrank_eq_sum
    ((3⁻¹ : ℂ) • (LinearMap.id + LinearMap.funLeft ℂ ℂ F.rot +
      LinearMap.funLeft ℂ ℂ (F.rot ∘ F.rot))) F.triangleFns
    (fun f d => by
      simp only [LinearMap.smul_apply, LinearMap.add_apply, LinearMap.id_apply, Pi.smul_apply,
        Pi.add_apply, LinearMap.funLeft_apply, Function.comp_apply, F.rot_rot_rot, smul_eq_mul]
      ring)
    (fun f hf => by
      ext d
      have hf : ∀ d, f (F.rot d) = f d := hf
      simp only [LinearMap.smul_apply, LinearMap.add_apply, LinearMap.id_apply, Pi.smul_apply,
        Pi.add_apply, LinearMap.funLeft_apply, Function.comp_apply, hf, smul_eq_mul]
      ring)
  have n2 : ∀ d, F.rot (F.rot d) ≠ d := fun d e => 
    F.rot_ne d ((congrArg F.rot e).symm.trans (F.rot_rot_rot d))
  simp [LinearMap.funLeft_apply, F.rot_ne, n2] at h
  have : (3 * finrank ℂ F.triangleFns : ℂ) = Fintype.card D := by
    rw [h]
    ring
  exact_mod_cast this

theorem finrank_sideFns [Fintype D] [DecidableEq D] :
    2 * finrank ℂ F.sideFns = Fintype.card D := by
  have h := finrank_eq_sum
    ((2⁻¹ : ℂ) • (LinearMap.id - LinearMap.pi fun d =>
      (F.c d)⁻¹ • LinearMap.proj (F.cross d))) F.sideFns
    (fun f d => by
      have := F.c_ne d
      simp only [LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.id_apply, Pi.smul_apply,
        Pi.sub_apply, LinearMap.pi_apply, LinearMap.proj_apply, F.cross_cross, F.c_cross,
        smul_eq_mul, inv_inv]
      field_simp
      ring)
    (fun f hf => by
      ext d
      have hf : ∀ d, f (F.cross d) = -(F.c d * f d) := hf
      have := F.c_ne d
      simp only [LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.id_apply, Pi.smul_apply,
        Pi.sub_apply, LinearMap.pi_apply, LinearMap.proj_apply, hf, smul_eq_mul]
      field_simp
      ring)
  simp [F.cross_ne] at h
  have : (2 * finrank ℂ F.sideFns : ℂ) = Fintype.card D := by
    rw [h]
    ring
  exact_mod_cast this

/-- Transport to the next corner at the vertex. -/
noncomputable def transport : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
  LinearMap.pi fun e => (F.c (F.rot e))⁻¹ • LinearMap.proj (F.around e)

theorem transport_apply (f : D → ℂ) (e : D) :
    F.transport f e = (F.c (F.rot e))⁻¹ * f (F.around e) := rfl

theorem transport_iterate (f : D → ℂ) (e : D) (j : ℕ) : (F.transport^[j] f) e =
    F.ν (F.rot (F.rot e)) *
      Complex.exp ((∑ i ∈ Finset.range j, F.p (F.around^[i] e) : ℝ) * Complex.I) *
      (F.ν (F.rot (F.rot (F.around^[j] e))))⁻¹ * f (F.around^[j] e) := by
  induction j generalizing e with
  | zero => simp [F.ν_ne]
  | succ j ih =>
    rw [Function.iterate_succ_apply', transport_apply, ih, F.ν_around, Finset.sum_range_succ',
      Function.iterate_succ_apply]
    simp only [Function.iterate_succ_apply, Function.iterate_zero, id, Complex.ofReal_add, add_mul,
      Complex.exp_add]
    have := F.c_ne (F.rot e)
    field_simp

theorem transport_period (f : D → ℂ) (e : D) :
    (F.transport^[Function.minimalPeriod F.around e] f) e = f e := by
  rw [transport_iterate, F.sum_angle, Function.iterate_minimalPeriod]
  have := F.ν_ne (F.rot (F.rot e))
  push_cast
  rw [Complex.exp_two_pi_mul_I]
  field_simp

/-- The average around the vertex, weighted by the angles. -/
noncomputable def average : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
  LinearMap.pi fun e => ((2 * Real.pi : ℝ) : ℂ)⁻¹ •
    ∑ j ∈ Finset.range (Function.minimalPeriod F.around e),
      (F.p (F.around^[j] e) : ℂ) • LinearMap.proj e ∘ₗ F.transport ^ j

theorem average_apply (f : D → ℂ) (e : D) : F.average f e = ((2 * Real.pi : ℝ) : ℂ)⁻¹ *
    ∑ j ∈ Finset.range (Function.minimalPeriod F.around e),
      (F.p (F.around^[j] e) : ℂ) * (F.transport^[j] f) e := by
  simp [average, LinearMap.sum_apply, Module.End.pow_apply]

theorem finrank_vertexFns [Fintype D] [DecidableEq D] :
    6 * finrank ℂ F.vertexFns = Fintype.card D := by
  have hpi : ((2 * Real.pi : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (mul_pos two_pos Real.pi_pos).ne'
  have hpos : ∀ e, 0 < Function.minimalPeriod F.around e := fun e =>
    Function.minimalPeriod_pos_of_mem_periodicPts (F.around_injective.mem_periodicPts e)
  have h := finrank_eq_sum F.average F.vertexFns
    (fun f e => by
      have hc := F.c_ne (F.rot e)
      have hN : Function.minimalPeriod F.around (F.around e) = Function.minimalPeriod F.around e :=
        Function.minimalPeriod_apply (F.around_injective.mem_periodicPts e)
      rw [← inv_mul_eq_iff_eq_mul₀ hc, average_apply, average_apply, hN, mul_left_comm,
        Finset.mul_sum]
      congr 1
      have s := Finset.sum_range_succ' (fun j => (F.p (F.around^[j] e) : ℂ) *
        (F.transport^[j] f) e) (Function.minimalPeriod F.around e)
      rw [Finset.sum_range_succ, transport_period, Function.iterate_minimalPeriod] at s
      simp only [Function.iterate_zero, id] at s
      rw [add_right_cancel s]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Function.iterate_succ_apply' F.transport, transport_apply,
        Function.iterate_succ_apply F.around]
      ring)
    (fun f hf => by
      have hf : ∀ e, f (F.around e) = F.c (F.rot e) * f e := hf
      have t : F.transport f = f := by
        ext e
        rw [transport_apply, hf, inv_mul_cancel_left₀ (F.c_ne _)]
      ext e
      simp only [average_apply, Function.iterate_fixed t]
      rw [← Finset.sum_mul, ← Complex.ofReal_sum, F.sum_angle, inv_mul_cancel_left₀ hpi])
  have hd : ∀ e, F.average (Pi.single e 1) e = ((2 * Real.pi : ℝ) : ℂ)⁻¹ * F.p e := fun e => by
    rw [average_apply, Finset.sum_eq_single 0]
    · simp
    · intro j hj h0
      have : F.around^[j] e ≠ e := fun h' =>
        Function.not_isPeriodicPt_of_pos_of_lt_minimalPeriod h0 (Finset.mem_range.1 hj) h'
      rw [transport_iterate, Pi.single_eq_of_ne this, mul_zero, mul_zero]
    · intro h'
      exact absurd (Finset.mem_range.2 (hpos e)) h'
  have hrot : Function.Bijective F.rot :=
    ⟨fun a b h => by rw [← F.rot_rot_rot a, h, F.rot_rot_rot], fun d => ⟨_, F.rot_rot_rot d⟩⟩
  have hs : 3 * ∑ e, F.p e = Fintype.card D * Real.pi := by
    have e1 := hrot.sum_comp F.p
    have e2 := hrot.sum_comp fun d => F.p (F.rot d)
    have : ∑ e, (F.p e + F.p (F.rot e) + F.p (F.rot (F.rot e))) = Fintype.card D * Real.pi := by
      simp [F.p_sum]
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, e2, e1] at this
    linarith
  simp only [hd, ← Finset.mul_sum, ← Complex.ofReal_sum] at h
  have hr : (finrank ℂ F.vertexFns : ℝ) = (2 * Real.pi)⁻¹ * ∑ e, F.p e := by exact_mod_cast h
  have : (6 * finrank ℂ F.vertexFns : ℝ) = Fintype.card D := by
    rw [hr]
    have := Real.pi_ne_zero
    field_simp
    linarith
  exact_mod_cast this

end QOU.HyperbolicVolume.Angled.FlatLink

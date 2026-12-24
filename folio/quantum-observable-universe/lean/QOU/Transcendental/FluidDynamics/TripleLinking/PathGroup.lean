import QOU.Core.TripleLinking.CommutatorPairing
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusDegree
import Mathlib.Topology.Algebra.Star.Unitary

/-!
# The group of paths of maps of the 2-torus into the 3-sphere

For a map `f` into the unit imaginary quaternions, `pathGroup f` is the group of the paths `W` of periodic maps into the unit quaternions whose
two ends commute with `f`. The paths with both ends `1` close up to maps of the 3-torus. Their degree is additive, and unchanged by
conjugation in the whole group (`isCommDeg_pathGroup`).

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The unit quaternions as a topological group. -/
abbrev UQ : Type := unitary ℍ[ℝ]

lemma UQ.norm (q : UQ) : ‖(q : ℍ[ℝ])‖ = 1 := by
  have h := unitary.coe_star_mul_self q
  have : ‖star (q : ℍ[ℝ]) * q‖ = ‖(1 : ℍ[ℝ])‖ := congrArg _ h
  rw [norm_mul, norm_star, norm_one] at this
  nlinarith [norm_nonneg (q : ℍ[ℝ])]

/-- A quaternion of norm 1 as an element of the group. -/
noncomputable def toUQ (q : ℍ[ℝ]) (h : ‖q‖ = 1) : UQ := ⟨q, unitary.mem_iff.2 ⟨star_mul_self_of_norm h, mul_star_self_of_norm h⟩⟩

/-- `G` is a unit imaginary quaternion. -/
structure IsUI (g : ℍ[ℝ]) : Prop where
  im : IsIm g
  unit : ‖g‖ = 1

lemma IsUI.sq_sum {g : ℍ[ℝ]} (h : IsUI g) : g.imI ^ 2 + g.imJ ^ 2 + g.imK ^ 2 = 1 := by
  have e := normSq_coord g
  rw [h.unit, show g.re = 0 from h.im] at e
  linarith

lemma IsUI.sq {g : ℍ[ℝ]} (h : IsUI g) : g * g = -1 := im_sq h.im h.sq_sum

lemma IsUI.eq_circ {g v : ℍ[ℝ]} (h : IsUI g) (c : v * g = g * v) : v = circ v.re (-(v * g).re) g :=
  eq_circ_of_comm (isRegular_of_ne_zero two_ne_zero) h.im h.sq_sum c

/-- The centralizer of a unit imaginary quaternion is commutative. -/
lemma IsUI.comm {g v w : ℍ[ℝ]} (h : IsUI g) (hv : v * g = g * v) (hw : w * g = g * w) : v * w = w * v := by
  rw [h.eq_circ hv]
  simp only [circ, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hw]

/-- The paths of periodic maps into the unit quaternions whose ends commute with `f`. -/
noncomputable def pathGroup (f : E3 → ℍ[ℝ]) : Subgroup C(ℝ × E3, UQ) where
  carrier := {W | (∀ (t : ℝ) (x : E3) (i : Fin 3), W (t, x + Pi.single i 1) = W (t, x)) ∧
    (∀ x, (W (0, x) : ℍ[ℝ]) * f x = f x * W (0, x)) ∧ ∀ x, (W (1, x) : ℍ[ℝ]) * f x = f x * W (1, x)}
  one_mem' := ⟨fun _ _ _ => rfl, fun x => by simp, fun x => by simp⟩
  mul_mem' := fun {a b} ha hb => by
    have h : ∀ {p q g : ℍ[ℝ]}, p * g = g * p → q * g = g * q → p * q * g = g * (p * q) := fun hp hq => by rw [mul_assoc, hq, ← mul_assoc, hp, mul_assoc]
    exact ⟨fun t x i => by rw [ContinuousMap.mul_apply, ContinuousMap.mul_apply, ha.1, hb.1], fun x => h (ha.2.1 x) (hb.2.1 x),
      fun x => h (ha.2.2 x) (hb.2.2 x)⟩
  inv_mem' := fun {a} ha => by
    have h : ∀ {p : UQ} {g : ℍ[ℝ]}, (p : ℍ[ℝ]) * g = g * p → ((p⁻¹ : UQ) : ℍ[ℝ]) * g = g * (p⁻¹ : UQ) := fun {p g} hp => by
      have e1 : ((p⁻¹ : UQ) : ℍ[ℝ]) * p = 1 := unitary.coe_star_mul_self p
      have e2 : (p : ℍ[ℝ]) * (p⁻¹ : UQ) = 1 := unitary.coe_mul_star_self p
      calc _ = ((p⁻¹ : UQ) : ℍ[ℝ]) * (g * p) * (p⁻¹ : UQ) := by rw [mul_assoc, mul_assoc, e2, mul_one]
        _ = ((p⁻¹ : UQ) : ℍ[ℝ]) * p * g * (p⁻¹ : UQ) := by rw [← hp, mul_assoc _ (p : ℍ[ℝ])]
        _ = _ := by rw [e1, one_mul]
    exact ⟨fun t x i => by rw [ContinuousMap.inv_apply, ContinuousMap.inv_apply, ha.1], fun x => h (ha.2.1 x), fun x => h (ha.2.2 x)⟩

/-- The paths with both ends `1`. -/
noncomputable def loopGroup (f : E3 → ℍ[ℝ]) : Subgroup (pathGroup f) where
  carrier := {W | (∀ x, W.1 (0, x) = 1) ∧ ∀ x, W.1 (1, x) = 1}
  one_mem' := ⟨fun _ => rfl, fun _ => rfl⟩
  mul_mem' := fun {a b} ha hb => ⟨fun x => by show a.1 _ * b.1 _ = 1; rw [ha.1, hb.1, one_mul], fun x => by show a.1 _ * b.1 _ = 1; rw [ha.2, hb.2, one_mul]⟩
  inv_mem' := fun {a} ha => ⟨fun x => by show (a.1 _)⁻¹ = 1; rw [ha.1, inv_one], fun x => by show (a.1 _)⁻¹ = 1; rw [ha.2, inv_one]⟩

/-- The map of the 3-torus given by a path whose ends agree. -/
noncomputable def closeUp (W : ℝ × E3 → UQ) (x : E3) : ℍ[ℝ] := W (Int.fract (x 2), x)

/-- A family of paths whose ends agree closes up to a continuous family. -/
lemma continuous_closeUp {Y : Type*} [TopologicalSpace Y] {K : Y × (ℝ × E3) → UQ} (hK : Continuous K) (h : ∀ y x, K (y, (0, x)) = K (y, (1, x))) :
    Continuous fun p : Y × E3 => (K (p.1, (Int.fract (p.2 2), p.2)) : ℍ[ℝ]) := by
  refine continuous_subtype_val.comp ?_
  exact ContinuousOn.comp_fract (β := Y × E3) (s := fun p => p.2 2) (f := fun p t => K (p.1, (t, p.2)))
    (hK.comp (f := fun q : (Y × E3) × ℝ => (q.1.1, (q.2, q.1.2))) (by fun_prop)).continuousOn (by fun_prop) fun p => h _ _

lemma uMap_closeUp {W : C(ℝ × E3, UQ)} (p : ∀ (t : ℝ) (x : E3) (i : Fin 3), W (t, x + Pi.single i 1) = W (t, x)) (h : ∀ x, W (0, x) = W (1, x)) :
    UMap (closeUp W) := by
  refine ⟨?_, fun x i => ?_, fun x => UQ.norm _⟩
  · exact (continuous_closeUp (Y := Unit) (K := fun q => W q.2) (W.continuous.comp continuous_snd) (fun _ => h)).comp
      (continuous_const.prodMk continuous_id : Continuous fun x : E3 => ((), x))
  · have : Int.fract ((x + Pi.single i 1 : E3) 2) = Int.fract (x 2) := by
      rw [Pi.add_apply, Pi.single_apply]; split_ifs
      · exact Int.fract_add_one _
      · rw [add_zero]
    simp only [closeUp, this, p]

lemma uHtp_closeUp {K : ℝ × (ℝ × E3) → UQ} (hK : Continuous K) (p : ∀ (τ t : ℝ) (x : E3) (i : Fin 3), K (τ, (t, x + Pi.single i 1)) = K (τ, (t, x)))
    (h : ∀ τ x, K (τ, (0, x)) = K (τ, (1, x))) : UHtp (closeUp fun q => K (0, q)) (closeUp fun q => K (1, q)) :=
  ⟨fun q => K (q.1, (Int.fract (q.2 2), q.2)), continuous_closeUp hK h, fun τ =>
    (uMap_closeUp (W := ⟨fun q => K (τ, q), hK.comp (continuous_const.prodMk continuous_id)⟩) (p τ) (h τ)).per, fun _ => UQ.norm _, fun _ => rfl, fun _ => rfl⟩

/-- **The degree on the group of paths.** -/
theorem isCommDeg_pathGroup {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} (hf : ∀ x, IsUI (f x)) :
    IsCommDeg (loopGroup f) fun W : pathGroup f => D (closeUp W.1) := by
  have um : ∀ {a : pathGroup f}, a ∈ loopGroup f → UMap (closeUp a.1) := fun {a} ha => uMap_closeUp a.2.1 fun x => (ha.1 x).trans (ha.2 x).symm
  refine ⟨fun {a b} ha hb => hD.mul (um ha) (um hb), fun g k => ⟨fun x => ?_, fun x => ?_⟩, fun g {a} ha => ?_⟩
  · have c : g.1 (0, x) * k.1 (0, x) = k.1 (0, x) * g.1 (0, x) := Subtype.ext ((hf x).comm (g.2.2.1 x) (k.2.2.1 x))
    show g.1 (0, x) * k.1 (0, x) * (g.1 (0, x))⁻¹ * (k.1 (0, x))⁻¹ = 1
    rw [c]; group
  · have c : g.1 (1, x) * k.1 (1, x) = k.1 (1, x) * g.1 (1, x) := Subtype.ext ((hf x).comm (g.2.2.2 x) (k.2.2.2 x))
    show g.1 (1, x) * k.1 (1, x) * (g.1 (1, x))⁻¹ * (k.1 (1, x))⁻¹ = 1
    rw [c]; group
  · have h1 := hD.htp (uHtp_closeUp (K := fun q => g.1 (q.1 * q.2.1, q.2.2) * a.1 q.2 * (g.1 (q.1 * q.2.1, q.2.2))⁻¹)
      (((g.1.continuous.comp (by fun_prop)).mul (a.1.continuous.comp continuous_snd)).mul (g.1.continuous.comp (by fun_prop)).inv)
      (fun τ t x i => by simp only [g.2.1, a.2.1]) (fun τ x => by simp only [ha.1, ha.2, mul_one, mul_inv_cancel]))
    have e1 : (closeUp fun q => g.1 (1 * q.1, q.2) * a.1 q * (g.1 (1 * q.1, q.2))⁻¹) = closeUp (g * a * g⁻¹).1 := by
      simp only [one_mul]; rfl
    have ug : UMap fun x => (g.1 (0, x) : ℍ[ℝ]) :=
      ⟨continuous_subtype_val.comp (g.1.continuous.comp (by fun_prop)), fun x i => by simp only [g.2.1], fun x => UQ.norm _⟩
    have h2 := hD.mul (ug.mul (um ha)) ug.star
    rw [hD.mul ug (um ha)] at h2
    have h3 := hD.mul ug ug.star
    have h4 := hD.mul UMap.one UMap.one
    have e3 : (fun x => (g.1 (0, x) : ℍ[ℝ]) * star (g.1 (0, x) : ℍ[ℝ])) = fun _ => 1 * 1 := funext fun x => by
      rw [mul_star_self_of_norm (UQ.norm _), one_mul]
    rw [e3] at h3
    simp only [one_mul] at h3 h4
    have e2 : (closeUp fun q => g.1 (0 * q.1, q.2) * a.1 q * (g.1 (0 * q.1, q.2))⁻¹) =
        fun x => (g.1 (0, x) : ℍ[ℝ]) * closeUp a.1 x * star (g.1 (0, x) : ℍ[ℝ]) := by
      simp only [zero_mul]; rfl
    simp only [e1, e2] at h1
    rw [← h1, h2]
    linarith

end QOU.TripleLinking

import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger

/-!
# The degree of continuous maps of the 3-torus into the 3-sphere

`exists_isDegree`: there is one integer-valued function on the continuous maps of the 3-torus into the unit quaternions that extends the
degree of continuously differentiable maps, is invariant under homotopy, and takes products to sums.

-- Ref: [dgkmsv2009] §2; standard properties of the Brouwer degree.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A continuous map of the 3-torus into the unit quaternions. -/
structure UMap (w : E3 → ℍ[ℝ]) : Prop where
  cont : Continuous w
  per : IsPer w
  unit : ∀ x, ‖w x‖ = 1

/-- Two maps of the 3-torus into the unit quaternions are homotopic. -/
def UHtp (w w' : E3 → ℍ[ℝ]) : Prop :=
  ∃ H : ℝ × E3 → ℍ[ℝ], Continuous H ∧ (∀ t, IsPer fun x => H (t, x)) ∧ (∀ q, ‖H q‖ = 1) ∧ (∀ x, H (0, x) = w x) ∧ ∀ x, H (1, x) = w' x

/-- `D` is the degree. -/
structure IsDegree (D : (E3 → ℍ[ℝ]) → ℤ) : Prop where
  smooth : ∀ {w : E3 → ℍ[ℝ]}, UMap w → ContDiff ℝ 1 w → (D w : ℝ) = sphDeg w
  htp : ∀ {w w' : E3 → ℍ[ℝ]}, UHtp w w' → D w = D w'
  mul : ∀ {w w' : E3 → ℍ[ℝ]}, UMap w → UMap w' → D (fun x => w x * w' x) = D w + D w'

lemma UMap.mul {w w' : E3 → ℍ[ℝ]} (h : UMap w) (h' : UMap w') : UMap fun x => w x * w' x :=
  ⟨h.cont.mul h'.cont, fun x i => by simp only [h.per x i, h'.per x i], fun x => by rw [norm_mul, h.unit, h'.unit, one_mul]⟩

lemma UMap.star {w : E3 → ℍ[ℝ]} (h : UMap w) : UMap fun x => star (w x) :=
  ⟨h.cont.star, fun x i => by simp only [h.per x i], fun x => by rw [norm_star, h.unit]⟩

lemma UMap.one : UMap fun _ => (1 : ℍ[ℝ]) := ⟨continuous_const, fun _ _ => rfl, fun _ => norm_one⟩

/-- **The degree of continuous maps exists.** -/
theorem exists_isDegree : ∃ D : (E3 → ℍ[ℝ]) → ℤ, IsDegree D := by
  have key : ∀ w : E3 → ℍ[ℝ], ∃ (n : ℤ) (g : E3 → ℍ[ℝ]), UMap w → ContDiff ℝ 1 g ∧ UMap g ∧ (∀ x, ‖g x - w x‖ ≤ 1 / 4) ∧ sphDeg g = n := fun w => by
    by_cases h : UMap w
    · obtain ⟨G, G2, Gp, G1, Gu, -⟩ := exists_approx h.cont h.per h.unit
      obtain ⟨k, hk⟩ := (Gu (1 / 4) (by norm_num)).exists
      have c := (G2 k).of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2)
      obtain ⟨n, hn⟩ := exists_int_sphDeg c (Gp k) (G1 k)
      exact ⟨n, G k, fun _ => ⟨c, ⟨c.continuous, Gp k, G1 k⟩, hk, hn⟩⟩
    · exact ⟨0, w, fun h' => absurd h' h⟩
  choose D g hg using key
  refine ⟨D, ⟨fun {w} h c => ?_, fun {w w'} h => ?_, fun {w w'} h h' => ?_⟩⟩
  · obtain ⟨cg, ug, d, e⟩ := hg w h
    rw [← e]
    exact sphDeg_near cg c ug.per h.per ug.unit h.unit fun x => (d x).trans (by norm_num)
  · obtain ⟨H, cH, pH, H1, h0, h1⟩ := h
    have uw : UMap w := ⟨(cH.comp (continuous_const.prodMk continuous_id : Continuous fun x : E3 => ((0 : ℝ), x))).congr h0,
      by simpa only [h0] using pH 0, fun x => by rw [← h0, H1]⟩
    have uw' : UMap w' := ⟨(cH.comp (continuous_const.prodMk continuous_id : Continuous fun x : E3 => ((1 : ℝ), x))).congr h1,
      by simpa only [h1] using pH 1, fun x => by rw [← h1, H1]⟩
    obtain ⟨cg, ug, d, e⟩ := hg w uw
    obtain ⟨cg', ug', d', e'⟩ := hg w' uw'
    let A : ℝ × E3 → ℍ[ℝ] := fun q => (1 - cla q.1) • (g w q.2 * star (w q.2)) + cla q.1 • (g w' q.2 * star (w' q.2))
    have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
    have cA : Continuous A := ((continuous_const.sub (cc.comp continuous_fst)).smul ((ug.cont.mul uw.cont.star).comp continuous_snd)).add
      ((cc.comp continuous_fst).smul ((ug'.cont.mul uw'.cont.star).comp continuous_snd))
    have nr : ∀ {a b : ℍ[ℝ]}, ‖b‖ = 1 → ‖a - b‖ ≤ 1 / 4 → ‖a * star b - 1‖ ≤ 1 / 4 := fun {a b} hb hab => by
      rw [← mul_star_self_of_norm hb, ← sub_mul, norm_mul, norm_star, hb, mul_one]; exact hab
    have A0 : ∀ q, A q ≠ 0 := fun q h0 => by
      have hc := cla_mem q.1
      have : A q - 1 = (1 - cla q.1) • (g w q.2 * star (w q.2) - 1) + cla q.1 • (g w' q.2 * star (w' q.2) - 1) := by
        simp only [A, smul_sub, sub_smul, one_smul]; abel
      have n : ‖A q - 1‖ ≤ 1 / 4 := by
        rw [this]
        refine (norm_add_le _ _).trans ?_
        rw [norm_smul, norm_smul, Real.norm_of_nonneg (sub_nonneg.2 hc.2), Real.norm_of_nonneg hc.1]
        have a := mul_le_mul_of_nonneg_left (nr (uw.unit q.2) (d q.2)) (sub_nonneg.2 hc.2)
        have b := mul_le_mul_of_nonneg_left (nr (uw'.unit q.2) (d' q.2)) hc.1
        linarith
      rw [h0, zero_sub, norm_neg, norm_one] at n
      norm_num at n
    have : sphDeg (g w) = sphDeg (g w') := by
      refine sphDeg_homotopy cg cg' (H := fun q => nrmQ (A q) * H q) (Continuous.mul (continuous_iff_continuousAt.2 fun q => ?_) cH) (fun t x i => ?_)
        (fun q => by rw [norm_mul, norm_nrmQ (A0 q), H1, one_mul]) (fun x => ?_) fun x => ?_
      · exact ContinuousAt.comp (f := A) (contDiffAt_nrmQ (A0 q)).continuousAt cA.continuousAt
      · simp only [A, pH t x i, ug.per x i, ug'.per x i, uw.per x i, uw'.per x i]
      · have c0 : cla (0 : ℝ) = 0 := by simp [cla]
        have u : ‖g w x * star (w x)‖ = 1 := by rw [norm_mul, norm_star, ug.unit, uw.unit, one_mul]
        simp only [A, c0, sub_zero, one_smul, zero_smul, add_zero, h0]
        rw [nrmQ, u, inv_one, one_smul, mul_assoc, star_mul_self_of_norm (uw.unit x), mul_one]
      · have c0 : cla (1 : ℝ) = 1 := by simp [cla]
        have u : ‖g w' x * star (w' x)‖ = 1 := by rw [norm_mul, norm_star, ug'.unit, uw'.unit, one_mul]
        simp only [A, c0, sub_self, one_smul, zero_smul, zero_add, h1]
        rw [nrmQ, u, inv_one, one_smul, mul_assoc, star_mul_self_of_norm (uw'.unit x), mul_one]
    rw [e, e'] at this
    exact_mod_cast this
  · obtain ⟨cg, ug, d, e⟩ := hg w h
    obtain ⟨cg', ug', d', e'⟩ := hg w' h'
    obtain ⟨ch, uh, dh, eh⟩ := hg _ (h.mul h')
    have : sphDeg (g fun x => w x * w' x) = sphDeg fun x => g w x * g w' x :=
      sphDeg_near ch (cg.mul cg') uh.per (ug.mul ug').per uh.unit (ug.mul ug').unit fun x => by
        have t : g (fun x => w x * w' x) x - g w x * g w' x =
            (g (fun x => w x * w' x) x - w x * w' x) - (g w x - w x) * g w' x - w x * (g w' x - w' x) := by noncomm_ring
        rw [t]
        refine (norm_sub_le _ _).trans ?_
        have a := norm_sub_le (g (fun x => w x * w' x) x - w x * w' x) ((g w x - w x) * g w' x)
        rw [norm_mul, ug'.unit, mul_one] at a
        rw [norm_mul, h.unit, one_mul]
        linarith [dh x, d x, d' x]
    rw [sphDeg_mul cg cg' ug.per ug'.per ug.unit ug'.unit, e, e', eh] at this
    exact_mod_cast this

end QOU.TripleLinking

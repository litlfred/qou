import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals

/-!
# Conjugation of maps of the 3-torus into the 2-sphere

`Tw D G G' n`: the map `G` is homotopic to `w G' w̄` for a map `w` into the unit quaternions of degree `n`. The relation is additive in `n`, and `n` is
defined modulo `2 gcd` of the degrees of `G'` (`Tw.unique`).

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IHtp.symm {G G' : E3 → ℍ[ℝ]} (h : IHtp G G') : IHtp G' G := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  exact ⟨fun q => H (1 - q.1, q.2), cH.comp ((continuous_const.sub continuous_fst).prodMk continuous_snd), fun t => pH (1 - t), fun q => uH _,
    fun x => by simp [H1], fun x => by simp [H0]⟩

lemma IHtp.trans {G G' G'' : E3 → ℍ[ℝ]} (h : IHtp G G') (h' : IHtp G' G'') : IHtp G G'' := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  obtain ⟨K, cK, pK, uK, K0, K1⟩ := h'
  refine ⟨fun q => if q.1 ≤ 1 / 2 then H (2 * q.1, q.2) else K (2 * q.1 - 1, q.2), ?_, fun t x i => ?_, fun q => ?_, fun x => ?_, fun x => ?_⟩
  · refine Continuous.if_le (cH.comp ((continuous_const.mul continuous_fst).prodMk continuous_snd))
      (cK.comp (((continuous_const.mul continuous_fst).sub continuous_const).prodMk continuous_snd)) continuous_fst continuous_const fun q hq => ?_
    rw [hq, show (2 : ℝ) * (1 / 2) = 1 by norm_num, sub_self, H1, K0]
  · have a := pH (2 * t) x i
    have b := pK (2 * t - 1) x i
    simp only at a b ⊢
    rw [a, b]
  · dsimp only; split_ifs
    · exact uH _
    · exact uK _
  · dsimp only; rw [if_pos (by norm_num), mul_zero, H0]
  · dsimp only; rw [if_neg (by norm_num), show (2 : ℝ) * 1 - 1 = 1 by norm_num, K1]

/-- The conjugate of a unit imaginary quaternion. -/
lemma IsUI.conj {g w : ℍ[ℝ]} (h : IsUI g) (hw : ‖w‖ = 1) : IsUI (w * g * star w) := by
  have h1 : ‖w * g * star w‖ = 1 := by rw [norm_mul, norm_mul, norm_star, hw, h.unit]; norm_num
  refine ⟨?_, h1⟩
  have h2 := h.im
  simp only [IsIm] at h2 ⊢
  simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star,
    Quaternion.imK_star, h2]
  ring

/-- Conjugation of a homotopy by a map. -/
lemma IHtp.conj {G G' w : E3 → ℍ[ℝ]} (h : IHtp G G') (hw : UMap w) : IHtp (fun x => w x * G x * star (w x)) fun x => w x * G' x * star (w x) := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  refine ⟨fun q => w q.2 * H q * star (w q.2), ((hw.cont.comp continuous_snd).mul cH).mul (hw.cont.comp continuous_snd).star, fun t x i => ?_,
    fun q => (uH q).conj (hw.unit _), fun x => by simp only [H0], fun x => by simp only [H1]⟩
  have a : H (t, x + Pi.single i 1) = H (t, x) := pH t x i
  simp only [hw.per x i, a]

/-- Conjugation by homotopic maps. -/
lemma IHtp.conj_htp {G w w' : E3 → ℍ[ℝ]} (cG : Continuous G) (pG : IsPer G) (uG : ∀ x, IsUI (G x)) (h : UHtp w w') :
    IHtp (fun x => w x * G x * star (w x)) fun x => w' x * G x * star (w' x) := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  refine ⟨fun q => H q * G q.2 * star (H q), (cH.mul (cG.comp continuous_snd)).mul cH.star, fun t x i => ?_, fun q => (uG _).conj (uH q),
    fun x => by simp only [H0], fun x => by simp only [H1]⟩
  have a : H (t, x + Pi.single i 1) = H (t, x) := pH t x i
  simp only [pG x i, a]

/-- `G` is homotopic to `w G' w̄` for a map `w` of degree `n`. -/
def Tw (D : (E3 → ℍ[ℝ]) → ℤ) (G G' : E3 → ℍ[ℝ]) (n : ℤ) : Prop := ∃ w, UMap w ∧ D w = n ∧ IHtp G fun x => w x * G' x * star (w x)

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma IsDegree.one (hD : IsDegree D) : D (fun _ => 1) = 0 := by
  have := hD.mul UMap.one UMap.one
  simp only [one_mul] at this
  linarith

lemma Tw.of_iHtp (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} (h : IHtp G G') : Tw D G G' 0 := ⟨fun _ => 1, UMap.one, hD.one, by simpa using h⟩

lemma Tw.trans (hD : IsDegree D) {G G' G'' : E3 → ℍ[ℝ]} {n m : ℤ} (h : Tw D G G' n) (h' : Tw D G' G'' m) : Tw D G G'' (n + m) := by
  obtain ⟨w, hw, rfl, H⟩ := h
  obtain ⟨w', hw', rfl, H'⟩ := h'
  refine ⟨_, hw.mul hw', hD.mul hw hw', ?_⟩
  have := H.trans (H'.conj hw)
  have e : (fun x => w x * (w' x * G'' x * star (w' x)) * star (w x)) = fun x => w x * w' x * G'' x * star (w x * w' x) := funext fun x => by
    rw [star_mul]; noncomm_ring
  rwa [e] at this

lemma conj_conj_cancel {w g : ℍ[ℝ]} (h : ‖w‖ = 1) : star w * (w * g * star w) * star (star w) = g := by
  rw [star_star]
  calc _ = (star w * w) * g * (star w * w) := by noncomm_ring
    _ = g := by rw [star_mul_self_of_norm h, one_mul, mul_one]

lemma Tw.symm (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} {n : ℤ} (h : Tw D G G' n) : Tw D G' G (-n) := by
  obtain ⟨w, hw, rfl, H⟩ := h
  refine ⟨_, hw.star, hD.star hw, ?_⟩
  have := (H.conj hw.star).symm
  simpa only [conj_conj_cancel (hw.unit _)] using this

/-- **The degree is defined modulo `2 gcd (p, q, r)`.** -/
theorem Tw.unique (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (hp : HasDegs G p) {n m : ℤ} (h : Tw D G G' n) (h' : Tw D G G' m) :
    ∃ a : Fin 3 → ℤ, n - m = 2 * ∑ i, a i * p i := by
  obtain ⟨w, hw, e, H⟩ := h.trans hD (h'.symm hD)
  obtain ⟨cG, pG, uG⟩ := hp.umap
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := H.symm
  obtain ⟨W, cW, pW, W1, W0, WG⟩ := exists_lift_homotopy (w := w) (G := G) hw.cont hw.per hw.unit cH pH (fun q => (uH q).unit) (fun q => (uH q).sq) fun x => by
    rw [H0, mul_assoc (w x * G x), star_mul_self_of_norm (hw.unit x), mul_one]
  have u1 : UMap fun x => W (1, x) := ⟨cW.comp (continuous_const.prodMk continuous_id), pW 1, fun x => W1 _⟩
  obtain ⟨a, ψ, cψ, pψ, hψ⟩ := exists_angle_comm cG pG uG u1 fun x => by
    have := WG 1 (right_mem_Icc.2 zero_le_one) x
    rwa [H1] at this
  have h1 : D w = D fun x => W (1, x) := hD.htp ⟨W, cW, pW, W1, W0, fun _ => rfl⟩
  have cA : Continuous fun q : ℝ × E3 => linAng a q.2 + (1 - q.1) * ψ q.2 :=
    ((contDiff_linAng a).continuous.comp continuous_snd).add ((continuous_const.sub continuous_fst).mul (cψ.comp continuous_snd))
  have h2 : D (fun x => W (1, x)) = D (expMap a G) := hD.htp
    ⟨fun q => circ (cos (linAng a q.2 + (1 - q.1) * ψ q.2)) (sin (linAng a q.2 + (1 - q.1) * ψ q.2)) (G q.2),
      continuous_circ cA (cG.comp continuous_snd), fun t x i => by
        simp only [pG x i, pψ x i, linAng_add_single, add_right_comm _ ((a i : ℝ) * (2 * π)), cos_add_int_mul_two_pi, sin_add_int_mul_two_pi],
      fun q => norm_circ (uG _).im (uG _).unit (cos_sq_add_sin_sq _), fun x => by simp only [sub_zero, one_mul]; exact (hψ x).symm,
      fun x => by simp only [sub_self, zero_mul, add_zero]; rfl⟩
  exact ⟨a, by rw [sub_eq_add_neg, ← e, h1, h2, hp.degree hD]⟩

/-- A continuous map into the unit quaternions is homotopic to a smooth one. -/
theorem UMap.exists_smooth {w : E3 → ℍ[ℝ]} (h : UMap w) : ∃ g, ContDiff ℝ 1 g ∧ UMap g ∧ UHtp w g := by
  obtain ⟨G, G2, Gp, G1, Gu, -⟩ := exists_approx h.cont h.per h.unit
  obtain ⟨k, hk⟩ := (Gu (1 / 4) (by norm_num)).exists
  have c := (G2 k).of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2)
  refine ⟨G k, c, ⟨c.continuous, Gp k, G1 k⟩, ?_⟩
  let A : ℝ × E3 → ℍ[ℝ] := fun q => w q.2 + cla q.1 • (G k q.2 - w q.2)
  have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  have cA : Continuous A := (h.cont.comp continuous_snd).add ((cc.comp continuous_fst).smul ((c.continuous.sub h.cont).comp continuous_snd))
  have A0 : ∀ q, A q ≠ 0 := fun q e => by
    have h1 : ‖cla q.1 • (G k q.2 - w q.2)‖ ≤ 1 / 4 := by
      rw [norm_smul, Real.norm_of_nonneg (cla_mem _).1]
      exact (mul_le_of_le_one_left (norm_nonneg _) (cla_mem _).2).trans (hk _)
    have h2 : ‖w q.2‖ = ‖cla q.1 • (G k q.2 - w q.2)‖ := by
      rw [← norm_neg (w q.2)]; exact congrArg _ (neg_eq_of_add_eq_zero_right e)
    rw [← h2, h.unit] at h1
    norm_num at h1
  have n1 : ∀ {q : ℍ[ℝ]}, ‖q‖ = 1 → nrmQ q = q := fun h => by rw [nrmQ, h, inv_one, one_smul]
  refine ⟨fun q => nrmQ (A q), continuous_iff_continuousAt.2 fun q => ?_, fun t x i => ?_, fun q => norm_nrmQ (A0 q), fun x => ?_, fun x => ?_⟩
  · exact ContinuousAt.comp (f := A) (contDiffAt_nrmQ (A0 q)).continuousAt cA.continuousAt
  · simp only [A, h.per x i, Gp k x i]
  · have : A (0, x) = w x := by simp [A, cla]
    simp only [this]; exact n1 (h.unit x)
  · have : A (1, x) = G k x := by simp [A, cla]
    simp only [this]; exact n1 (G1 k x)

/-- A map that does not depend on one coordinate has the degree `0`. -/
theorem IsDegree.flat (hD : IsDegree D) {w : E3 → ℍ[ℝ]} (h : UMap w) (i : Fin 3) (hi : ∀ x, w (zeroAt i x) = w x) : D w = 0 := by
  obtain ⟨g, cg, ug, H⟩ := h.exists_smooth
  have cz : Continuous (zeroAt i) := (contDiff_zeroAt (n := 0) i).continuous
  have ug' : UMap fun x => g (zeroAt i x) := ⟨ug.cont.comp cz, isPer_zeroAt ug.per i, fun x => ug.unit _⟩
  have cg' : ContDiff ℝ 1 fun x => g (zeroAt i x) := cg.comp (contDiff_zeroAt i)
  have e : D w = D fun x => g (zeroAt i x) := by
    obtain ⟨H, cH, pH, uH, H0, H1⟩ := H
    exact hD.htp ⟨fun q => H (q.1, zeroAt i q.2), cH.comp (continuous_fst.prodMk (cz.comp continuous_snd)), fun t => isPer_zeroAt (pH t) i, fun q => uH _,
      fun x => (H0 _).trans (hi x), fun x => H1 _⟩
  have z : ∀ x, volPull (fun x => g (zeroAt i x)) x = 0 := fun x => by
    have d : pDer (fun x => g (zeroAt i x)) i x = 0 := by rw [pDer_zeroAt cg]; simp
    have l : logL (fun x => g (zeroAt i x)) i x = 0 := by rw [logL, d, mul_zero]
    rw [volPull]
    have i3 : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases i3 with rfl | rfl | rfl <;> rw [l] <;> simp [vol3]
  have : (D w : ℝ) = 0 := by
    rw [e, hD.smooth ug' cg', sphDeg]
    simp [z]
  exact_mod_cast this

end QOU.TripleLinking

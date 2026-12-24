import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant

/-!
# Two pairs of curves with the same linking number

Let `X, Y` and `X', Y'` be two pairs of disjoint closed curves with the same linking number, `b` and `b'` points of the complements. The maps
`(s, t) ↦ g(X(s), Y(t), b)` and `(s, t) ↦ g(X'(s), Y'(t), b')` of the 2-torus into the 2-sphere are conjugate by a map of the 2-torus into the unit
quaternions (`exists_conj_chB`). This is the classification of maps of the 2-torus into the 2-sphere by the degree, for these maps.

-- Ref: H. Hopf, *Die Klassen der Abbildungen der n-dimensionalen Polyeder auf die n-dimensionale Sphäre*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A constant curve has the linking number `0` with every curve. -/
lemma isLink_const (γ : ℝ → S3) (b : S3) : IsLink γ (fun _ => b) 0 := fun p _ _ => by
  simp [S3.link, gaussInt, gauss]

/-- The curve `X` as a loop in the complement of `Y` and a point `b`: a lift over the 2-torus. -/
lemma exists_lift_first {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y) {r : ℤ} (hr : IsLink X Y r) :
    ∃ W : pathGroup (chB Y (fun _ => b) (X 0)), LoopLift Y (fun _ => b) (X 0) X ![-r, 0, 0] W := by
  obtain ⟨D, hD⟩ := exists_isDegree
  have hp : CurvePair Y fun _ => b := ⟨h.smoothY, contDiff_const, h.perY, fun _ => rfl, fun s _ => hb.2 s⟩
  have bl : BaseLoop Y (fun _ => b) (X 0) X := ⟨h.curveX, fun s => ⟨fun t => (h.disj s t).symm, fun _ => (hb.1 s).symm⟩, rfl⟩
  have cX := closedCurve_of_smooth h.smoothX h.perX
  have cY := closedCurve_of_smooth h.smoothY h.perY
  have cb := closedCurve_of_smooth hp.smoothY hp.perY
  obtain ⟨p, q, hd, hl⟩ := exists_hasDegs_charQ hp (isLink_const Y b) bl.per bl.off
  obtain ⟨l1, l2⟩ := hl X cX fun _ _ => rfl
  obtain rfl := l1.unique cX cb (isLink_const X b)
  obtain rfl := l2.unique cX cY hr
  obtain ⟨a, W, hW⟩ := bl.exists_lift hp
  have := hW.ends hD hp bl hd
  exact ⟨W, by simpa using this ▸ hW⟩

/-- **The maps of the 2-torus into the 2-sphere given by two pairs of curves with the same linking number are conjugate.** -/
theorem exists_conj_chB {X Y X' Y' : ℝ → S3} (h : CurvePair X Y) (h' : CurvePair X' Y') {b b' : S3} (hb : b ∈ Off X Y) (hb' : b' ∈ Off X' Y') {r : ℤ}
    (hr : IsLink X Y r) (hr' : IsLink X' Y' r) :
    ∃ u, UMap u ∧ (∀ x, u (zeroAt 2 x) = u x) ∧ ∀ x, u x * chB X' Y' b' x = chB X Y b x * u x := by
  obtain ⟨W, hW⟩ := exists_lift_first h hb hr
  obtain ⟨W', hW'⟩ := exists_lift_first h' hb' hr'
  have fr : ∀ {X Y : ℝ → S3} (_ : CurvePair X Y) {b : S3} (_ : b ∈ Off X Y), ∃ v : ℝ → UQ, Continuous v ∧ (∀ t, v (t + 1) = v t) ∧
      ∀ x : E3, (v (x 0) : ℍ[ℝ]) * ui = chB Y (fun _ => b) (X 0) x * v (x 0) := fun {X Y} h {b} hb => by
    have hp : CurvePair Y fun _ => b := ⟨h.smoothY, contDiff_const, h.perY, fun _ => rfl, fun s _ => hb.2 s⟩
    have o : X 0 ∈ Off Y fun _ => b := ⟨fun t => (h.disj 0 t).symm, fun _ => (hb.1 0).symm⟩
    let e : ℝ → E3 := fun t => ![t, 0, 0]
    have ce : Continuous e := continuous_pi fun j => by fin_cases j <;> simp [e] <;> fun_prop
    obtain ⟨v, cv, pv, hv⟩ := exists_frame_loop (g := fun t => chB Y (fun _ => b) (X 0) (e t))
      (continuous_chB hp continuous_const ce fun _ => o) (fun t => isUI_chB hp o _) fun t => by simp [chB, e, h.perY]
    exact ⟨v, cv, pv, fun x => hv (x 0)⟩
  obtain ⟨v, cv, pv, hv⟩ := fr h hb
  obtain ⟨v', cv', pv', hv'⟩ := fr h' hb'
  let V : E3 → UQ := fun x => v (x 0) * (v' (x 0))⁻¹
  have cV : Continuous V := (cv.comp (continuous_apply 0)).mul (cv'.comp (continuous_apply 0)).inv
  have hV : ∀ x, (V x : ℍ[ℝ]) * chB Y' (fun _ => b') (X' 0) x = chB Y (fun _ => b) (X 0) x * V x := fun x => by
    show (v (x 0) : ℍ[ℝ]) * star (v' (x 0) : ℍ[ℝ]) * _ = _ * ((v (x 0) : ℍ[ℝ]) * star (v' (x 0) : ℍ[ℝ]))
    have a := hv x
    have a' := hv' x
    have s1 := star_mul_self_of_norm (UQ.norm (v' (x 0)))
    have s2 := mul_star_self_of_norm (UQ.norm (v' (x 0)))
    have a'' : star (v' (x 0) : ℍ[ℝ]) * chB Y' (fun _ => b') (X' 0) x = ui * star (v' (x 0) : ℍ[ℝ]) := by
      calc _ = star (v' (x 0) : ℍ[ℝ]) * (chB Y' (fun _ => b') (X' 0) x * v' (x 0)) * star (v' (x 0) : ℍ[ℝ]) := by rw [mul_assoc, mul_assoc, s2, mul_one]
        _ = _ := by rw [← a', ← mul_assoc, s1, one_mul]
    rw [mul_assoc, a'', ← mul_assoc, a, mul_assoc]
  let K : C(ℝ × E3, UQ) := ⟨fun q => W.1 q * V q.2 * (W'.1 q)⁻¹, (W.1.continuous.mul (cV.comp continuous_snd)).mul W'.1.continuous.inv⟩
  have pK : ∀ (t : ℝ) (x : E3) (i : Fin 3), K (t, x + Pi.single i 1) = K (t, x) := fun t x i => by
    have : V (x + Pi.single i 1) = V x := by
      show v _ * (v' _)⁻¹ = v _ * (v' _)⁻¹
      rw [Pi.add_apply, Pi.single_apply]; split_ifs
      · rw [pv, pv']
      · rw [add_zero]
    show W.1 _ * V _ * (W'.1 _)⁻¹ = W.1 _ * V _ * (W'.1 _)⁻¹
    rw [this, W.2.1, W'.2.1]
  have K0 : ∀ x, K (0, x) = V x := fun x => by show W.1 _ * V _ * (W'.1 _)⁻¹ = _; rw [hW.start, hW'.start, one_mul, inv_one, mul_one]
  have K1 : ∀ x, K (1, x) = V x := fun x => by
    show W.1 _ * V _ * (W'.1 _)⁻¹ = _
    rw [mul_inv_eq_iff_eq_mul]
    refine Subtype.ext ?_
    show (W.1 (1, x) : ℍ[ℝ]) * V x = V x * (W'.1 (1, x) : ℍ[ℝ])
    rw [hW.stop, hW'.stop, expMap, expMap]
    simp only [circ, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hV]
  have uK := uMap_closeUp pK fun x => (K0 x).trans (K1 x).symm
  let e : E3 → E3 := fun x => ![x 1, 0, x 0]
  have ce : Continuous e := continuous_pi fun j => by fin_cases j <;> simp [e] <;> fun_prop
  refine ⟨fun x => closeUp K (e x), ⟨uK.cont.comp ce, fun x i => ?_, fun x => uK.unit _⟩, fun x => ?_, fun x => ?_⟩
  · have e1 : ∀ x, closeUp K (e (x + Pi.single i 1)) = closeUp K (e x) := fun x => by
      fin_cases i
      · have : e (x + Pi.single 0 1) = e x + Pi.single 2 1 := by ext j; fin_cases j <;> simp [e]
        exact (congrArg _ this).trans (uK.per _ _)
      · have : e (x + Pi.single 1 1) = e x + Pi.single 0 1 := by ext j; fin_cases j <;> simp [e]
        exact (congrArg _ this).trans (uK.per _ _)
      · have : e (x + Pi.single 2 1) = e x := by ext j; fin_cases j <;> simp [e]
        exact congrArg _ this
    exact e1 x
  · have : e (zeroAt 2 x) = e x := by ext j; fin_cases j <;> simp [e, zeroAt]
    simp only [this]
  · have it : Int.fract (x 0) ∈ Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩
    have fx : ∀ {c : ℝ → S3}, (∀ s, c (s + 1) = c s) → c (Int.fract (x 0)) = c (x 0) := fun {c} hp => by
      have : Function.Periodic c 1 := hp
      rw [Int.fract]; simpa using this.sub_int_mul_eq ⌊x 0⌋ (x := x 0)
    have c1 : chB Y (fun _ => b) (X (Int.fract (x 0))) (e x) = chB X Y b x := by
      rw [fx h.perX]; show qI (charMap (Y (x 1)) b (X (x 0))) = qI (charMap (X (x 0)) (Y (x 1)) b); rw [charMap_cyc]
    have c2 : chB Y' (fun _ => b') (X' (Int.fract (x 0))) (e x) = chB X' Y' b' x := by
      rw [fx h'.perX]; show qI (charMap (Y' (x 1)) b' (X' (x 0))) = qI (charMap (X' (x 0)) (Y' (x 1)) b'); rw [charMap_cyc]
    have a := hW.lift _ it (e x)
    have a' := hW'.lift _ it (e x)
    rw [c1] at a
    rw [c2] at a'
    show (W.1 (Int.fract (x 0), e x) : ℍ[ℝ]) * V (e x) * star (W'.1 (Int.fract (x 0), e x) : ℍ[ℝ]) * _ = _ *
      ((W.1 (Int.fract (x 0), e x) : ℍ[ℝ]) * V (e x) * star (W'.1 (Int.fract (x 0), e x) : ℍ[ℝ]))
    have s1 := star_mul_self_of_norm (UQ.norm (W'.1 (Int.fract (x 0), e x)))
    have s2 := mul_star_self_of_norm (UQ.norm (W'.1 (Int.fract (x 0), e x)))
    have a'' : star (W'.1 (Int.fract (x 0), e x) : ℍ[ℝ]) * chB X' Y' b' x = chB Y' (fun _ => b') (X' 0) (e x) * star (W'.1 (Int.fract (x 0), e x) : ℍ[ℝ]) := by
      calc _ = star (W'.1 (Int.fract (x 0), e x) : ℍ[ℝ]) * (chB X' Y' b' x * W'.1 (Int.fract (x 0), e x)) * star (W'.1 (Int.fract (x 0), e x) : ℍ[ℝ]) := by
            rw [mul_assoc, mul_assoc, s2, mul_one]
        _ = _ := by rw [← a', ← mul_assoc, s1, one_mul]
    rw [mul_assoc, a'', ← mul_assoc, mul_assoc (W.1 _ : ℍ[ℝ]), hV, ← mul_assoc, a, mul_assoc, mul_assoc, mul_assoc]

end QOU.TripleLinking

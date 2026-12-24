import QOU.Core.TripleLinking.CommutatorRatio
import QOU.Transcendental.FluidDynamics.TripleLinking.PairClass
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist

/-!
# The composition law for two pairs of curves

Let `X, Y` and `X', Y'` be two pairs of closed curves with the same linking number, with loops `cx`, `cy` and `cx'`, `cy'` that link one curve once. For loops
`c`, `c'` with the same linking numbers `p`, `q` the two characteristic maps are conjugate by a map of the degree `ζ(c) - ζ'(c') + q i + p j`, where `i` and `j`
are the degrees for `cx`, `cx'` and `cy`, `cy'` (`exists_compare`).

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Conjugation by `V` takes the paths over `f'` to the paths over `f`. -/
noncomputable def transp {f f' : E3 → ℍ[ℝ]} (V : C(E3, UQ)) (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x)
    (hV : ∀ x, (V x : ℍ[ℝ]) * f' x = f x * V x) : pathGroup f' →* pathGroup f :=
  MonoidHom.mk' (fun W => ⟨⟨fun q => V q.2 * W.1 q * (V q.2)⁻¹, ((V.continuous.comp continuous_snd).mul W.1.continuous).mul (V.continuous.comp continuous_snd).inv⟩,
    by
      have key : ∀ {w : ℍ[ℝ]} (x : E3), w * f' x = f' x * w → (V x : ℍ[ℝ]) * w * star (V x : ℍ[ℝ]) * f x = f x * ((V x : ℍ[ℝ]) * w * star (V x : ℍ[ℝ])) :=
        fun {w} x hw => by
          have s1 := star_mul_self_of_norm (UQ.norm (V x))
          have s2 := mul_star_self_of_norm (UQ.norm (V x))
          have e : star (V x : ℍ[ℝ]) * f x = f' x * star (V x : ℍ[ℝ]) := by
            calc _ = star (V x : ℍ[ℝ]) * (f x * V x) * star (V x : ℍ[ℝ]) := by rw [mul_assoc, mul_assoc, s2, mul_one]
              _ = _ := by rw [← hV, ← mul_assoc, s1, one_mul]
          rw [mul_assoc, e, ← mul_assoc, mul_assoc (V x : ℍ[ℝ]), hw, ← mul_assoc, hV]; simp only [mul_assoc]
      exact ⟨fun t x i => by show V _ * W.1 _ * (V _)⁻¹ = V _ * W.1 _ * (V _)⁻¹; rw [pV, W.2.1], fun x => key x (W.2.2.1 x), fun x => key x (W.2.2.2 x)⟩⟩)
    fun W W' => Subtype.ext (ContinuousMap.ext fun q => by
      show V q.2 * (W.1 q * W'.1 q) * (V q.2)⁻¹ = V q.2 * W.1 q * (V q.2)⁻¹ * (V q.2 * W'.1 q * (V q.2)⁻¹)
      group)

/-- The degree does not change under the conjugation. -/
lemma degree_transp {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f f' : E3 → ℍ[ℝ]} {V : C(E3, UQ)} (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x)
    (hV : ∀ x, (V x : ℍ[ℝ]) * f' x = f x * V x) {M : pathGroup f'} (hM : M ∈ loopGroup f') :
    transp V pV hV M ∈ loopGroup f ∧ D (closeUp (transp V pV hV M).1) = D (closeUp M.1) := by
  refine ⟨⟨fun x => ?_, fun x => ?_⟩, ?_⟩
  · show V x * M.1 (0, x) * (V x)⁻¹ = 1; rw [hM.1, mul_one, mul_inv_cancel]
  · show V x * M.1 (1, x) * (V x)⁻¹ = 1; rw [hM.2, mul_one, mul_inv_cancel]
  · exact hD.conj (v := fun x => (V x : ℍ[ℝ])) ⟨continuous_subtype_val.comp V.continuous, fun x i => by simp only [pV], fun x => UQ.norm _⟩
      (uMap_closeUp M.2.1 fun x => (hM.1 x).trans (hM.2 x).symm)

lemma iHtp_charQ_refl {X Y c : ℝ → S3} (h : CurvePair X Y) (pc : PerCurve c) (oc : ∀ s, c s ∈ Off X Y) : IHtp (charQ X Y c) (charQ X Y c) :=
  IHtp.refl (qI.continuous.comp (continuous_charMap (h.curveX.cont.comp (continuous_apply 0)) (h.curveY.cont.comp (continuous_apply 1))
    (pc.cont.comp (continuous_apply 2)) (fun _ => h.disj _ _) (fun _ => (oc _).2 _) fun _ => ((oc _).1 _).symm))
    (fun x i => by simp only [charQ]; fin_cases i <;> simp [h.perX, h.perY, pc.per]) fun x => isUI_chB h (oc (x 2)) x

lemma quot_cancel {P : Type*} [Group P] (a v b : P) : a * (v * b * v⁻¹)⁻¹ * v * b = a * v := by group

lemma conj_cancel {q v w w' f f' : ℍ[ℝ]} (e : q * v * w' = w * v) (hv : v * f' = f * v) (n : ‖v‖ = 1) :
    q * v * (w' * f' * star w') * star (q * v) = w * f * star w := by
  have s2 := mul_star_self_of_norm n
  calc _ = (q * v * w') * f' * star (q * v * w') := by rw [star_mul (q * v) w']; simp only [mul_assoc]
    _ = w * (v * f') * star v * star w := by rw [e, star_mul]; simp only [mul_assoc]
    _ = _ := by rw [hv, ← mul_assoc, mul_assoc _ v, s2, mul_one]

lemma closeUp_quot {f f' : E3 → ℍ[ℝ]} {V : C(E3, UQ)} (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x)
    (hV : ∀ x, (V x : ℍ[ℝ]) * f' x = f x * V x) (W : pathGroup f) (W' : pathGroup f') (x : E3) :
    closeUp (W * (transp V pV hV W')⁻¹).1 x * (V x : ℍ[ℝ]) * closeUp W'.1 x = closeUp W.1 x * V x := by
  have e : (W * (transp V pV hV W')⁻¹).1 (Int.fract (x 2), x) = W.1 (Int.fract (x 2), x) * (V x * W'.1 (Int.fract (x 2), x) * (V x)⁻¹)⁻¹ := rfl
  have g := congrArg (fun q : UQ => (q : ℍ[ℝ])) (quot_cancel (W.1 (Int.fract (x 2), x)) (V x) (W'.1 (Int.fract (x 2), x)))
  simp only [closeUp, e]
  exact g

/-- **Lifts of two loops with the same end give a conjugation of the characteristic maps.** -/
lemma tw_of_lifts {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : CurvePair X Y) {b b' : S3}
    {V : C(E3, UQ)} (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x) (fV : D (fun x => (V x : ℍ[ℝ])) = 0)
    (hV : ∀ x, (V x : ℍ[ℝ]) * chB X' Y' b' x = chB X Y b x * V x) {c c' : ℝ → S3} (hc : BaseLoop X Y b c) (hc' : BaseLoop X' Y' b' c') {a : Fin 3 → ℤ}
    {W : pathGroup (chB X Y b)} {W' : pathGroup (chB X' Y' b')} (hW : LoopLift X Y b c a W) (hW' : LoopLift X' Y' b' c' a W') :
    W * (transp V pV hV W')⁻¹ ∈ loopGroup (chB X Y b) ∧ Tw D (charQ X Y c) (charQ X' Y' c') (D (closeUp (W * (transp V pV hV W')⁻¹).1)) := by
  have uV : UMap fun x => (V x : ℍ[ℝ]) := ⟨continuous_subtype_val.comp V.continuous, fun x i => by simp only [pV], fun x => UQ.norm _⟩
  have m : W * (transp V pV hV W')⁻¹ ∈ loopGroup (chB X Y b) := by
    refine ⟨fun x => ?_, fun x => ?_⟩
    · show W.1 (0, x) * (V x * W'.1 (0, x) * (V x)⁻¹)⁻¹ = 1
      rw [hW.start, hW'.start]; group
    · show W.1 (1, x) * (V x * W'.1 (1, x) * (V x)⁻¹)⁻¹ = 1
      rw [mul_inv_eq_one, eq_mul_inv_iff_mul_eq]
      refine Subtype.ext ?_
      show (W.1 (1, x) : ℍ[ℝ]) * V x = V x * (W'.1 (1, x) : ℍ[ℝ])
      rw [hW.stop, hW'.stop, expMap, expMap]
      simp only [circ, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hV]
  have um := uMap_closeUp (W * (transp V pV hV W')⁻¹).2.1 fun x => (m.1 x).trans (m.2 x).symm
  refine ⟨m, _, um.mul uV, by rw [hD.mul um uV, fV, add_zero], ?_⟩
  have e : (fun x => closeUp (W * (transp V pV hV W')⁻¹).1 x * (V x : ℍ[ℝ]) * charQ X' Y' c' x * star (closeUp (W * (transp V pV hV W')⁻¹).1 x * (V x : ℍ[ℝ])))
      = charQ X Y c := funext fun x => by
    rw [← hW.conjLoop_eq hc.per, ← hW'.conjLoop_eq hc'.per, conjLoop, conjLoop]
    exact conj_cancel (closeUp_quot pV hV W W' x) (hV x) (UQ.norm _)
  rw [e]
  exact iHtp_charQ_refl h hc.per hc.off

lemma degree_ratio {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f f' : E3 → ℍ[ℝ]} (uf : ∀ x, IsUI (f x))
    {V : C(E3, UQ)} (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x) (hV : ∀ x, (V x : ℍ[ℝ]) * f' x = f x * V x)
    {x y W : pathGroup f} {x' y' W' : pathGroup f'} (hx : x * (transp V pV hV x')⁻¹ ∈ loopGroup f) (hy : y * (transp V pV hV y')⁻¹ ∈ loopGroup f) {m n : ℤ}
    (hW : W * (x ^ m * y ^ n)⁻¹ ∈ loopGroup f) (hW' : W' * (x' ^ m * y' ^ n)⁻¹ ∈ loopGroup f') :
    D (closeUp (W * (transp V pV hV W')⁻¹).1) = D (closeUp (W * (x ^ m * y ^ n)⁻¹).1) - D (closeUp (W' * (x' ^ m * y' ^ n)⁻¹).1) +
      (m * D (closeUp (x * (transp V pV hV x')⁻¹).1) + n * D (closeUp (y * (transp V pV hV y')⁻¹).1)) := by
  obtain ⟨nT, eT⟩ := degree_transp hD pV hV hW'
  rw [← eT]
  have cd := isCommDeg_pathGroup hD uf
  generalize transp V pV hV = S at *
  generalize hd : (fun W : pathGroup f => D (closeUp W.1)) = d at cd
  have e : ∀ W : pathGroup f, D (closeUp W.1) = d W := fun W => congrFun hd W
  rw [e, e, e, e, e]
  exact cd.ratio_law S hx hy hW nT

/-- **The composition law for two pairs of curves.** -/
theorem exists_compare {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : CurvePair X Y) (h' : CurvePair X' Y') {b b' : S3} {r : ℤ}
    (hr : IsLink X Y r) (hr' : IsLink X' Y' r) {cx cy cx' cy' : ℝ → S3} (bx : BaseLoop X Y b cx) (dx : LoopDegs X Y r cx 0 1) (by' : BaseLoop X Y b cy)
    (dy : LoopDegs X Y r cy 1 0) (bx' : BaseLoop X' Y' b' cx') (dx' : LoopDegs X' Y' r cx' 0 1) (by'' : BaseLoop X' Y' b' cy') (dy' : LoopDegs X' Y' r cy' 1 0) :
    ∃ ζ ζ' : (ℝ → S3) → ℤ, (IsZeta X Y b r D ζ ∧ 2 * r ∣ ζ cx ∧ 2 * r ∣ ζ cy) ∧ (IsZeta X' Y' b' r D ζ' ∧ 2 * r ∣ ζ' cx' ∧ 2 * r ∣ ζ' cy') ∧
      ∃ i j : ℤ, Tw D (charQ X Y cx) (charQ X' Y' cx') i ∧ Tw D (charQ X Y cy) (charQ X' Y' cy') j ∧
        ∀ {c c' : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c → BaseLoop X' Y' b' c' → LoopDegs X Y r c p q → LoopDegs X' Y' r c' p q →
          Tw D (charQ X Y c) (charQ X' Y' c') (ζ c - ζ' c' + (q * i + p * j)) := by
  obtain ⟨u, uu, fu, hu⟩ := exists_conj_chB h h' bx.mem bx'.mem hr hr'
  let V : C(E3, UQ) := ⟨fun x => toUQ (u x) (uu.unit x), uu.cont.subtype_mk _⟩
  have pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x := fun x i => Subtype.ext (uu.per x i)
  have fV : D (fun x => (V x : ℍ[ℝ])) = 0 := hD.flat uu 2 fu
  obtain ⟨ζ, x, y, hζ, z1, z2, hx, hy, hl⟩ := exists_zeta_lift hD h hr bx dx by' dy
  obtain ⟨ζ', x', y', hζ', z1', z2', hx', hy', hl'⟩ := exists_zeta_lift hD h' hr' bx' dx' by'' dy'
  obtain ⟨mx, tx⟩ := tw_of_lifts hD h pV fV hu bx bx' hx hx'
  obtain ⟨my, ty⟩ := tw_of_lifts hD h pV fV hu by' by'' hy hy'
  refine ⟨ζ, ζ', ⟨hζ, z1, z2⟩, ⟨hζ', z1', z2'⟩, _, _, tx, ty, fun {c c' p q} hc hc' hp hp' => ?_⟩
  obtain ⟨W, hW, mW, eW⟩ := hl hc hp
  obtain ⟨W', hW', mW', eW'⟩ := hl' hc' hp'
  obtain ⟨-, tw⟩ := tw_of_lifts hD h pV fV hu hc hc' hW hW'
  rw [degree_ratio hD (isUI_chB h bx.mem) pV hu mx my mW mW', ← eW, ← eW'] at tw
  exact tw

end QOU.TripleLinking

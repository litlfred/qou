import BraidKnotOctonion.Topology.OneLoop.TorsionRecursion

/-!
# Twice the inverse torsion of a 2-bridge knot is the derivative of the last segment variable

Let the segment variables satisfy the recursion of the critical point equations and the last equation
`x p = 0`. Move `x 1` by `ε`, and let `δ` be the first-order term of `x p`. Then for the representation of the
group of the knot given by the segment variables, `2 / τ = ± δ`, where `τ` is the torsion of the adjoint
complex of Dehn's presentation, with the bases of the cohomology given by the meridian and the boundary torus
(`Word.hasInvTorsion_holonomy`). Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open OneLoopTorsion DualNumber

namespace Word

variable {n : ℕ} {A : Type*} [CommRing A]

theorem tan_para (t : A[ε]) : tan (para t 0) = ![0, 0, t.snd] := by
  ext i
  fin_cases i <;> simp [tan, para_a, para_b, para_c, para_d]

theorem startZ_eq {S : Type*} [CommRing S] (l : ℕ → Bool) (x : ℕ → S) :
    startZ l x = (if l 1 then -1 else 1) * (x 1 - 1) := by
  unfold startZ; split_ifs <;> ring

/-- The functional on the closing relation, at the coordinate `e`. -/
theorem torusClose_single (w : Word n) {p : ℕ} (hp : p + 1 = n) (c : Bool) {T : SL2 A} {P D g k : A}
    (hs : State 0 (w.lev merB T p) P D g k) :
    w.torusClose c merB (w.lev merB T n) (Pi.single 0 1) =
      -((w.sg c n (some (!w.lt n)) : ℤ) : A) * P := by
  have hD : D = -P := by linear_combination hs.rel
  have hB : trPair (merB : SL2 A) (Pi.single 0 1) = 0 := by simp [trPair_apply, merB_c]
  have hlev : w.lev merB T n = setSide (w.lt n) (w.lev merB T p) (below' merB (w.lt n) (w.lev merB T p)) := by
    subst hp; rfl
  unfold torusClose
  rw [hlev]
  cases w.lt n
  · have h : merB * (setSide false (w.lev merB T p) (below' merB false (w.lev merB T p))).2⁻¹ =
        para D g := by
      change merB * (w.lev merB T p).2⁻¹ = _
      rw [hs.right]; group
    simp only [Bool.false_eq_true, if_false, LinearMap.sub_apply, LinearMap.smul_apply, hB, h]
    simp [trPair_apply, para_c, hD]
  · have h : (setSide true (w.lev merB T p) (below' merB true (w.lev merB T p))).1 = para P (g + k) :=
      hs.left
    simp only [if_true, LinearMap.sub_apply, LinearMap.smul_apply, hB, h]
    simp [trPair_apply, para_c]

private theorem hasInvTorsion_algebra {σ P X ζ z u i δ Y Z : A}
    (hu : -σ * P * X * (2 * ζ * z) = u * (i * (P * δ) * (i * z)) * Y * Z) (hσ : σ * σ = 1)
    (hζ : ζ * ζ = 1) (hi : i * i = 1) :
    P * z * (2 * X) = P * z * (-σ * ζ * u * δ * Y * Z) := by
  linear_combination (-(σ * ζ)) * hu - (2 * P * z * X * ζ ^ 2) * hσ - (2 * P * z * X) * hζ -
    (σ * ζ * u * P * z * δ * Y * Z) * hi

/-- **Twice the inverse torsion is the derivative of the last segment variable**, up to sign. Here `y` are the
segment variables over the dual numbers, with `y 1 = x 1 + ε`; the hypothesis on `strand` says that the middle
strand that
ends at the last crossing is not the one that starts at the crossing `0`, as in a knot. -/
theorem hasInvTorsion_holonomy (w : Word n) {p : ℕ} (hp : p + 1 = n) (h1 : 1 ≤ p) {y : ℕ → A[ε]}
    (h : IsRec w.lt p y) (h0 : (y p).fst = 0) (hy : (y 1).snd = 1) {c : Bool}
    (hc : w.strand p none = some c) :
    HasInvTorsion (dZero (w.holonomy fun i => (y i).fst)) (w.dOne (w.holonomy fun i => (y i).fst))
      (meridianForm (w.holonomy fun i => (y i).fst))
      (w.torus c merB (para (startZ w.lt fun i => (y i).fst) 0)) 2 (y p).snd := by
  set x : ℕ → A := fun i => (y i).fst with hx
  set T : SL2 A := para (startZ w.lt x) 0 with hT
  have hr : w.Dehn (w.openLabels merB T) := w.dehn_holonomy hp h1 h.base h0
  have hsg : w.sg c n (some (w.lt n)) = 1 := by
    subst hp; rw [sg_succ_self, sg, hc]; simp [sgnAt]
  obtain ⟨P, D, g, k, hs, e1, e2⟩ := w.close_moveX hp h1 h h0
  have hM := hs.middle_zero
  have e3 := w.close_moveT hp hM (by rw [hc]; simp)
  -- The three deformations.
  have hbT0 : base (para (startZ w.lt y) 0) = T := by
    rw [base_para, hT]
    congr 1
    unfold startZ; split_ifs <;> simp [hx]
  have hbT1 : base (expEps ![1, 0, 0] * const T) = T := by
    rw [map_mul, base_expEps, base_const, one_mul]
  have hbB : base (expEps ![0, 0, 1] * const merB) = (merB : SL2 A) := by
    rw [map_mul, base_expEps, base_const, one_mul]
  have d0 := w.dOne_openLabels merB (para (startZ w.lt y) 0)
  have d1 := w.dOne_openLabels merB (expEps ![1, 0, 0] * const T)
  have d2 := w.dOne_openLabels (expEps (![0, 0, 1] : Fin 3 → A) * const merB) (const T)
  rw [base_merB, hbT0] at d0
  rw [base_merB, hbT1] at d1
  rw [hbB, base_const] at d2
  obtain ⟨u, hu⟩ := w.exists_det_torsionMap (c := c) (z := startZ w.lt x) (ζ := (startZ w.lt y).snd)
    hT hr hsg (fun k => congrFun tan_merB k) (fun k => congrFun (tan_para _) k)
    (fun k => congrFun tan_merB k)
    (fun k => congrFun (show tan (expEps ![1, 0, 0] * const T) = (![1, 0, 0] : Fin 3 → A) by
      rw [tan_mul, tan_expEps, tan_const, map_zero, add_zero]) k)
    (fun k => congrFun (show tan (expEps ![0, 0, 1] * const merB) = (![0, 0, 1] : Fin 3 → A) by
      rw [tan_mul, tan_expEps, tan_const, map_zero, add_zero]) k)
    (fun k => congrFun (tan_const T) k) d0 d1 d2 e1 e2 e3
  -- The signs.
  have hσ := w.sg_mul_self c n (some (!w.lt n))
  set σ : ℤˣ := ⟨_, _, hσ, hσ⟩ with hσdef
  let ζ : ℤˣ := if w.lt 1 then -1 else 1
  have hζ : (startZ w.lt y).snd = ((ζ : ℤ) : A) := by
    simp only [ζ, startZ]; split_ifs <;> simp [hy]
  have hzu : IsUnit (startZ w.lt x) := by
    rw [startZ_eq]
    refine IsUnit.mul ?_ h.base.unit_one
    split_ifs
    · exact isUnit_one.neg
    · exact isUnit_one
  refine hasInvTorsion_of_equiv (slotEquiv n) (s := -σ * ζ * u) fun pi v => ?_
  refine (hs.unitA.mul hzu).mul_left_cancel ?_
  have hu := hu pi v
  rw [w.torusClose_single hp c hs, hζ] at hu
  have hTz : T.c = startZ w.lt x := rfl
  rw [hTz] at hu
  have hss : ((if w.lt n then -1 else 1 : A)) * (if w.lt n then -1 else 1) = 1 := by
    split_ifs <;> ring
  have hζ2 : ((ζ : ℤ) : A) * ((ζ : ℤ) : A) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  have hσ2 : ((σ : ℤ) : A) * ((σ : ℤ) : A) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  change -((σ : ℤ) : A) * P * _ * _ = _ at hu
  change P * startZ w.lt x * (2 * LinearMap.det (LinearMap.funLeft A A (slotEquiv n) ∘ₗ
    torsionMap (w.dOne (w.openLabels merB T)) (meridianForm (w.openLabels merB T)) pi v)) = _
  change _ = P * startZ w.lt x * (_ * (y p).snd *
    LinearMap.det (pi ∘ₗ dZero (w.openLabels merB T)) * w.torus c merB T v)
  push_cast
  exact hasInvTorsion_algebra hu hσ2 hζ2 hss

end Word

end QOU.Core.OctahedralGluing

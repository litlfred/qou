import QOU.Core.TripleLinking.CommutatorPairing
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift

/-!
# The composition law for Pontryagin's invariant

Fix two disjoint closed curves `X`, `Y`, a base point `b`, and two loops with the linking numbers `(1, 0)` and `(0, 1)`. A lift of a loop is
compared with the product of powers of the lifts of these two loops. The degree of the quotient is an integer `ζ` modulo `2 r`. It depends only on
the homotopy class of the loop, and `ζ (c c') = ζ c + ζ c' - 2 lk (c, X) lk (c', Y)`.

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- `W` is a lift of the loop `c` that ends at `exp (2π (a·x) f)`. -/
structure LoopLift (X Y : ℝ → S3) (b : S3) (c : ℝ → S3) (a : Fin 3 → ℤ) (W : pathGroup (chB X Y b)) : Prop where
  start : ∀ x, W.1 (0, x) = 1
  stop : ∀ x, (W.1 (1, x) : ℍ[ℝ]) = expMap a (chB X Y b) x
  lift : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x, (W.1 (t, x) : ℍ[ℝ]) * chB X Y b x = chB X Y (c t) x * W.1 (t, x)
  flat : a 2 = 0

/-- A member of a lifted family. -/
noncomputable def IsParamLift.at {X Y : ℝ → S3} {b : S3} {C : ℝ × ℝ → S3} {a : Fin 3 → ℤ} {K : ℝ × (ℝ × E3) → UQ} (h : IsParamLift X Y b C a K)
    (τ : ℝ) : pathGroup (chB X Y b) :=
  ⟨⟨fun q => K (τ, q), h.cont.comp (continuous_const.prodMk continuous_id)⟩, h.per τ, fun x => by
    show (K (τ, (0, x)) : ℍ[ℝ]) * _ = _ * (K (τ, (0, x)) : ℍ[ℝ])
    rw [h.start]; simp, fun x => by
    show (K (τ, (1, x)) : ℍ[ℝ]) * _ = _ * (K (τ, (1, x)) : ℍ[ℝ])
    rw [h.stop]; exact circ_comm _ _ _⟩

lemma IsParamLift.loopLift {X Y : ℝ → S3} {b : S3} {C : ℝ × ℝ → S3} {a : Fin 3 → ℤ} {K : ℝ × (ℝ × E3) → UQ} (h : IsParamLift X Y b C a K) (τ : ℝ) :
    LoopLift X Y b (fun t => C (τ, t)) a (h.at τ) := ⟨h.start τ, h.stop τ, h.lift τ, h.flat⟩

lemma LoopLift.congr {X Y : ℝ → S3} {b : S3} {c c' : ℝ → S3} {a : Fin 3 → ℤ} {W : pathGroup (chB X Y b)} (h : LoopLift X Y b c a W)
    (e : ∀ t ∈ Icc (0 : ℝ) 1, c t = c' t) : LoopLift X Y b c' a W := ⟨h.start, h.stop, fun t ht x => e t ht ▸ h.lift t ht x, h.flat⟩

/-- A periodic loop in the complement of `X` and `Y` with the base point `b`. -/
structure BaseLoop (X Y : ℝ → S3) (b : S3) (c : ℝ → S3) : Prop where
  per : PerCurve c
  off : ∀ s, c s ∈ Off X Y
  base : c 0 = b

lemma BaseLoop.one {X Y : ℝ → S3} {b : S3} {c : ℝ → S3} (h : BaseLoop X Y b c) : c 1 = b := by
  have := h.per.per 0
  rwa [zero_add, h.base] at this

lemma BaseLoop.mem {X Y : ℝ → S3} {b : S3} {c : ℝ → S3} (h : BaseLoop X Y b c) : b ∈ Off X Y := h.base ▸ h.off 0

/-- **Loops lift.** -/
lemma BaseLoop.exists_lift {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} {c : ℝ → S3} (hc : BaseLoop X Y b c) : ∃ a W, LoopLift X Y b c a W := by
  obtain ⟨a, K, hK⟩ := exists_param_lift h hc.mem (C := fun q => c q.2) (hc.per.cont.comp continuous_snd) (fun _ => hc.off _) (fun _ => hc.base)
    fun _ => hc.one
  exact ⟨a, _, hK.loopLift 0⟩

lemma LoopLift.conjLoop_eq {X Y : ℝ → S3} {b : S3} {c : ℝ → S3} (hc : PerCurve c) {a : Fin 3 → ℤ} {W : pathGroup (chB X Y b)} (h : LoopLift X Y b c a W) :
    conjLoop W.1 (chB X Y b) = charQ X Y c := funext fun x => by
  have hp : Function.Periodic c 1 := hc.per
  have e : c (Int.fract (x 2)) = c (x 2) := by rw [Int.fract]; simpa using hp.sub_int_mul_eq ⌊x 2⌋ (x := x 2)
  rw [conjLoop, closeUp, h.lift _ ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, mul_assoc, mul_star_self_of_norm (UQ.norm _), mul_one, e]
  rfl

lemma chB_flat (X Y : ℝ → S3) (b : S3) (x : E3) : chB X Y b (zeroAt 2 x) = chB X Y b x := by simp [chB, zeroAt]

/-- The end of a lift is given by the degrees. -/
lemma LoopLift.ends {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} {c : ℝ → S3} (hc : BaseLoop X Y b c)
    {a p : Fin 3 → ℤ} {W : pathGroup (chB X Y b)} (hW : LoopLift X Y b c a W) (hp : HasDegs (charQ X Y c) p) : a = ![-p 1, p 0, 0] := by
  rw [← hW.conjLoop_eq hc.per] at hp
  obtain ⟨h1, h2⟩ := end_class hD (f := chB X Y b) (continuous_chB h continuous_const continuous_id fun _ => hc.mem) (isPer_chB h b)
    (isUI_chB h hc.mem) (chB_flat X Y b) hW.flat hW.start hW.stop hp
  ext i; fin_cases i
  · simp [h2]
  · simp [h1]
  · exact hW.flat

/-- The degrees at the constant loop. -/
lemma hasDegs_chB {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y) {r : ℤ} (hr : IsLink X Y r) :
    HasDegs (chB X Y b) ![0, 0, r] := by
  have hc : BaseLoop X Y b fun _ => b := ⟨⟨continuous_const, fun _ => rfl⟩, fun _ => hb, rfl⟩
  obtain ⟨p, q, hp, -⟩ := exists_hasDegs_charQ h hr hc.per hc.off
  have t : LoopLift X Y b (fun _ => b) 0 1 := ⟨fun _ => rfl, fun x => by show (1 : ℍ[ℝ]) = _; simp [expMap, linAng, circ],
    fun _ _ x => by show (1 : ℍ[ℝ]) * _ = _ * (1 : ℍ[ℝ]); rw [one_mul, mul_one], rfl⟩
  have e := t.ends hD h hc hp
  have e0 := congrFun e 0
  have e1 := congrFun e 1
  simp at e0 e1
  subst e0 e1
  exact hp

/-- The exponential `exp (2π (a·x) f)` as an element of the group. -/
noncomputable def expU {f : E3 → ℍ[ℝ]} (hf : ∀ x, IsUI (f x)) (x : E3) : Multiplicative (Fin 3 → ℤ) →* UQ :=
  MonoidHom.mk' (fun a => toUQ (expMap a.toAdd f x) (norm_circ (hf x).im (hf x).unit (cos_sq_add_sin_sq _))) fun a a' => Subtype.ext (by
    show expMap (a.toAdd + a'.toAdd) f x = expMap a.toAdd f x * expMap a'.toAdd f x
    rw [expMap, expMap, expMap, circ_mul (hf x).sq, ← cos_add, ← sin_add]
    have : linAng (a.toAdd + a'.toAdd) x = linAng a.toAdd x + linAng a'.toAdd x := by simp [linAng, Fin.sum_univ_three]; ring
    rw [this])

lemma LoopLift.stopU {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y) {c : ℝ → S3} {a : Fin 3 → ℤ} {W : pathGroup (chB X Y b)}
    (hW : LoopLift X Y b c a W) (x : E3) : W.1 (1, x) = expU (isUI_chB h hb) x (Multiplicative.ofAdd a) := Subtype.ext (hW.stop x)

/-- Two lifts of a loop differ by a map with a degree in `2 r ℤ`. -/
lemma LoopLift.unique {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y) {r : ℤ} (hr : IsLink X Y r)
    {c : ℝ → S3} {a : Fin 3 → ℤ} {W W' : pathGroup (chB X Y b)} (hW : LoopLift X Y b c a W) (hW' : LoopLift X Y b c a W') :
    W * W'⁻¹ ∈ loopGroup (chB X Y b) ∧ 2 * r ∣ D (closeUp (W * W'⁻¹).1) := by
  have uf := isUI_chB h hb
  have cd := isCommDeg_pathGroup hD uf
  have m : ∀ {V V' : pathGroup (chB X Y b)}, LoopLift X Y b c a V → LoopLift X Y b c a V' → V'⁻¹ * V ∈ loopGroup (chB X Y b) := fun {V V'} hV hV' =>
    ⟨fun x => by show (V'.1 _)⁻¹ * V.1 _ = 1; rw [hV.start, hV'.start, inv_one, one_mul],
      fun x => by show (V'.1 _)⁻¹ * V.1 _ = 1; rw [hV.stopU h hb, hV'.stopU h hb, inv_mul_cancel]⟩
  have m1 := m hW hW'
  have e : W * W'⁻¹ = W' * (W'⁻¹ * W) * W'⁻¹ := by group
  rw [e]
  refine ⟨cd.conj_mem _ m1, ?_⟩
  rw [cd.conj _ m1]
  have u : UMap (closeUp (W'⁻¹ * W).1) := uMap_closeUp (W'⁻¹ * W).2.1 fun x => (m1.1 x).trans (m1.2 x).symm
  have hd := hasDegs_chB hD h hb hr
  obtain ⟨a', ψ, cψ, pψ, hψ⟩ := exists_angle_comm hd.umap.1 hd.umap.2.1 uf u fun x => by
    have i : Int.fract (x 2) ∈ Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩
    have h1 := hW.lift _ i x
    have h2 := hW'.lift _ i x
    show star (W'.1 _ : ℍ[ℝ]) * (W.1 _ : ℍ[ℝ]) * _ = _ * (star (W'.1 _ : ℍ[ℝ]) * (W.1 _ : ℍ[ℝ]))
    have s1 := star_mul_self_of_norm (UQ.norm (W'.1 (Int.fract (x 2), x)))
    have s2 := mul_star_self_of_norm (UQ.norm (W'.1 (Int.fract (x 2), x)))
    rw [mul_assoc, h1, ← mul_assoc, ← mul_assoc]
    congr 1
    calc _ = star (W'.1 (Int.fract (x 2), x) : ℍ[ℝ]) * (chB X Y (c (Int.fract (x 2))) x * W'.1 (Int.fract (x 2), x)) * star (W'.1 (Int.fract (x 2), x) : ℍ[ℝ]) := by
          rw [mul_assoc, mul_assoc, s2, mul_one]
      _ = _ := by rw [← h2, ← mul_assoc, s1, one_mul]
  have cA : Continuous fun q : ℝ × E3 => linAng a' q.2 + (1 - q.1) * ψ q.2 :=
    ((contDiff_linAng a').continuous.comp continuous_snd).add ((continuous_const.sub continuous_fst).mul (cψ.comp continuous_snd))
  have := hD.htp (w := closeUp (W'⁻¹ * W).1) (w' := expMap a' (chB X Y b))
    ⟨fun q => circ (cos (linAng a' q.2 + (1 - q.1) * ψ q.2)) (sin (linAng a' q.2 + (1 - q.1) * ψ q.2)) (chB X Y b q.2),
      continuous_circ cA (hd.umap.1.comp continuous_snd), fun t x i => by
        simp only [hd.umap.2.1 x i, pψ x i, linAng_add_single, add_right_comm _ ((a' i : ℝ) * (2 * π)), cos_add_int_mul_two_pi, sin_add_int_mul_two_pi],
      fun q => norm_circ (uf _).im (uf _).unit (cos_sq_add_sin_sq _), fun x => by simp only [sub_zero, one_mul]; exact (hψ x).symm,
      fun x => by simp only [sub_self, zero_mul, add_zero]; rfl⟩
  rw [this, hd.degree hD]
  exact ⟨a' 2, by simp [Fin.sum_univ_three]; ring⟩

/-- **The product of two lifts is a lift of the composed loop**, up to a homotopy with fixed ends. -/
lemma LoopLift.trans {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y)
    {c c' e : ℝ → S3} {a a' : Fin 3 → ℤ} {W W' : pathGroup (chB X Y b)} (hW : LoopLift X Y b c a W) (hW' : LoopLift X Y b c' a' W')
    (e1 : ∀ t ∈ Icc (0 : ℝ) 1, t ≤ 1 / 2 → e t = c (2 * t)) (e2 : ∀ t ∈ Icc (0 : ℝ) 1, 1 / 2 ≤ t → e t = c' (2 * t - 1)) :
    ∃ V, LoopLift X Y b e (a + a') V ∧ ∀ M, W' * W * M ∈ loopGroup (chB X Y b) →
      V * M ∈ loopGroup (chB X Y b) ∧ D (closeUp (V * M).1) = D (closeUp (W' * W * M).1) := by
  have uf := isUI_chB h hb
  have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  have c0 : ∀ t ≤ (0 : ℝ), cla t = 0 := fun t ht => by simp [cla, ht, ht.trans zero_le_one]
  have c1 : ∀ t ≥ (1 : ℝ), cla t = 1 := fun t ht => by simp [cla, ht]
  have cm : ∀ t ∈ Icc (0 : ℝ) 1, cla t = t := fun t ht => by simp [cla, ht.1, ht.2]
  let K : ℝ × (ℝ × E3) → UQ := fun q => W'.1 ((1 - q.1) * cla (2 * q.2.1 - 1) + q.1 * q.2.1, q.2.2) * W.1 ((1 - q.1) * cla (2 * q.2.1) + q.1 * q.2.1, q.2.2)
  have cK : Continuous K := by
    refine (W'.1.continuous.comp (Continuous.prodMk ?_ (continuous_snd.comp continuous_snd))).mul
      (W.1.continuous.comp (Continuous.prodMk ?_ (continuous_snd.comp continuous_snd)))
    · exact ((continuous_const.sub continuous_fst).mul (cc.comp (by fun_prop))).add (by fun_prop)
    · exact ((continuous_const.sub continuous_fst).mul (cc.comp (by fun_prop))).add (by fun_prop)
  have pK : ∀ (τ t : ℝ) (x : E3) (i : Fin 3), K (τ, (t, x + Pi.single i 1)) = K (τ, (t, x)) := fun τ t x i => by simp only [K, W.2.1, W'.2.1]
  have K0 : ∀ τ x, K (τ, (0, x)) = 1 := fun τ x => by
    simp only [K, mul_zero, zero_sub, c0 _ le_rfl, c0 (-1) (by norm_num), add_zero, hW.start, hW'.start, one_mul]
  have K1 : ∀ τ x, K (τ, (1, x)) = W'.1 (1, x) * W.1 (1, x) := fun τ x => by
    simp only [K, mul_one, c1 2 (by norm_num), show (2 : ℝ) - 1 = 1 by norm_num, c1 1 le_rfl, sub_add_cancel]
  have E : ∀ x, W'.1 (1, x) * W.1 (1, x) = expU uf x (Multiplicative.ofAdd (a + a')) := fun x => by
    rw [hW.stopU h hb, hW'.stopU h hb, ← map_mul, ← ofAdd_add, add_comm]
  have Kc : ∀ x, ((W'.1 (1, x) * W.1 (1, x) : UQ) : ℍ[ℝ]) * chB X Y b x = chB X Y b x * (W'.1 (1, x) * W.1 (1, x) : UQ) := fun x => by
    rw [E]; exact circ_comm _ _ _
  let V : pathGroup (chB X Y b) := ⟨⟨fun q => K (0, q), cK.comp (continuous_const.prodMk continuous_id)⟩, pK 0, fun x => by
    show (K (0, (0, x)) : ℍ[ℝ]) * _ = _ * (K (0, (0, x)) : ℍ[ℝ]); rw [K0]; simp, fun x => by
    show (K (0, (1, x)) : ℍ[ℝ]) * _ = _ * (K (0, (1, x)) : ℍ[ℝ]); rw [K1]; exact Kc x⟩
  have V0 : ∀ x, V.1 (0, x) = 1 := K0 0
  have V1 : ∀ x, V.1 (1, x) = W'.1 (1, x) * W.1 (1, x) := K1 0
  refine ⟨V, ⟨V0, fun x => by rw [V1, E]; rfl, fun t ht x => ?_, by simp [hW.flat, hW'.flat]⟩, fun M hM => ⟨⟨fun x => ?_, fun x => ?_⟩, ?_⟩⟩
  · show (K (0, (t, x)) : ℍ[ℝ]) * _ = _ * (K (0, (t, x)) : ℍ[ℝ])
    simp only [K, sub_zero, one_mul, zero_mul, add_zero]
    rcases le_total t (1 / 2) with h2 | h2
    · rw [c0 (2 * t - 1) (by linarith), cm (2 * t) ⟨by linarith [ht.1], by linarith⟩, hW'.start, one_mul, e1 t ht h2]
      exact hW.lift _ ⟨by linarith [ht.1], by linarith⟩ x
    · rw [c1 (2 * t) (by linarith), cm (2 * t - 1) ⟨by linarith, by linarith [ht.2]⟩, e2 t ht h2]
      show (W'.1 (2 * t - 1, x) : ℍ[ℝ]) * (W.1 (1, x) : ℍ[ℝ]) * _ = _ * ((W'.1 (2 * t - 1, x) : ℍ[ℝ]) * (W.1 (1, x) : ℍ[ℝ]))
      rw [mul_assoc, W.2.2.2 x, ← mul_assoc, hW'.lift _ ⟨by linarith, by linarith [ht.2]⟩ x, mul_assoc]
  · have := hM.1 x
    show V.1 _ * M.1 _ = 1
    rw [V0, one_mul]
    simpa [hW.start, hW'.start] using this
  · show V.1 _ * M.1 _ = 1
    rw [V1]; exact hM.2 x
  · have := hD.htp (uHtp_closeUp (K := fun q => K q * M.1 q.2) (cK.mul (M.1.continuous.comp continuous_snd)) (fun τ t x i => by simp only [pK, M.2.1])
      fun τ x => by
        have h0 : W'.1 (0, x) * W.1 (0, x) * M.1 (0, x) = 1 := hM.1 x
        have h1 : W'.1 (1, x) * W.1 (1, x) * M.1 (1, x) = 1 := hM.2 x
        rw [hW.start, hW'.start, one_mul] at h0
        simp only [K0, K1, h0, h1])
    refine Eq.trans this (congrArg D (funext fun x => ?_))
    simp only [closeUp, K, sub_self, zero_mul, one_mul, zero_add]
    rfl

end QOU.TripleLinking

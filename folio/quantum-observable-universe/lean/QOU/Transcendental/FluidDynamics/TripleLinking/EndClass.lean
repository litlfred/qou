import QOU.Core.TripleLinking.CircleConjugation
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop

/-!
# The end of a lift determines the degrees of the loop

Let `W` be a path of maps from `1` to `exp (2π (a·x) f)`. The loop `W f W̄` has the degrees `a 1` and `-a 0` on the tori of the coordinates
`(1, 2)` and `(2, 0)` (`end_class`). The degree of the commutator of two such paths follows (`degree_commutator`).

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The loop of maps into the 2-sphere given by the path `W`. -/
noncomputable def conjLoop (W : ℝ × E3 → UQ) (f : E3 → ℍ[ℝ]) (x : E3) : ℍ[ℝ] := closeUp W x * f x * star (closeUp W x)

/-- The constant path. -/
noncomputable def constPath {f : E3 → ℍ[ℝ]} {e : E3 → ℍ[ℝ]} (he : UMap e) (h : ∀ x, e x * f x = f x * e x) : pathGroup f :=
  ⟨⟨fun q => toUQ (e q.2) (he.unit _), (he.cont.comp continuous_snd).subtype_mk _⟩,
    ⟨fun _ x i => Subtype.ext (he.per x i), h, h⟩⟩

lemma HasDegs.umap {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : HasDegs G p) : Continuous G ∧ IsPer G ∧ ∀ x, IsUI (G x) := by
  obtain ⟨g, -, H, cH, pH, uH, H0, -⟩ := h
  exact ⟨(cH.comp (continuous_const.prodMk continuous_id : Continuous fun x : E3 => ((0 : ℝ), x))).congr H0, by simpa only [H0] using pH 0,
    fun x => by rw [← H0]; exact uH _⟩

lemma IsDegree.star {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {w : E3 → ℍ[ℝ]} (h : UMap w) : D (fun x => star (w x)) = -D w := by
  have a := hD.mul h h.star
  have b := hD.mul UMap.one UMap.one
  simp only [mul_star_self_of_norm (h.unit _)] at a
  simp only [one_mul] at b
  linarith

lemma IsDegree.conj {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {v w : E3 → ℍ[ℝ]} (hv : UMap v) (h : UMap w) :
    D (fun x => v x * w x * Star.star (v x)) = D w := by
  rw [hD.mul (hv.mul h) hv.star, hD.mul hv h, hD.star hv]; ring

lemma closeUp_comm_const {f : E3 → ℍ[ℝ]} (hc : Continuous f) (hp : IsPer f) (h : ∀ x, IsUI (f x)) (W : pathGroup f) (b : Fin 3 → ℤ) (x : E3) :
    closeUp ⁅W, constPath (uMap_expMap b hc hp h) fun _ => circ_comm _ _ _⁆.1 x = expMap b (conjLoop W.1 f) x * star (expMap b f x) := by
  have hn : ‖closeUp W.1 x‖ = 1 := UQ.norm _
  show _ = circ _ _ (conjLoop W.1 f x) * _
  rw [conjLoop, ← conj_circ (mul_star_self_of_norm hn)]
  rfl

/-- The commutator with a constant path. -/
lemma degree_comm_const {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} {p q : Fin 3 → ℤ} (hf : HasDegs f q) {W : pathGroup f}
    (hW : HasDegs (conjLoop W.1 f) p) (b : Fin 3 → ℤ) :
    D (closeUp ⁅W, constPath (uMap_expMap b hf.umap.1 hf.umap.2.1 hf.umap.2.2) fun _ => circ_comm _ _ _⁆.1) = 2 * ∑ i, b i * p i - 2 * ∑ i, b i * q i := by
  have u1 := uMap_expMap b hf.umap.1 hf.umap.2.1 hf.umap.2.2
  have u2 := uMap_expMap b hW.umap.1 hW.umap.2.1 hW.umap.2.2
  rw [← hf.degree hD b, ← hW.degree hD b, sub_eq_add_neg, ← hD.star u1, ← hD.mul u2 u1.star]
  exact congrArg D (funext fun x => closeUp_comm_const hf.umap.1 hf.umap.2.1 hf.umap.2.2 W b x)

/-- The path `V` in a commutator may be replaced by its end. -/
lemma degree_comm_end {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} (hf : ∀ x, IsUI (f x)) {W V V' : pathGroup f} (hW : ∀ x, W.1 (0, x) = 1)
    (h : ∀ u x, V'.1 (u, x) = V.1 (1, x)) : D (closeUp ⁅W, V⁆.1) = D (closeUp ⁅W, V'⁆.1) := by
  have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  let K : ℝ × (ℝ × E3) → UQ := fun q => ⁅W.1 q.2, V.1 (max (cla q.2.1) (cla q.1), q.2.2)⁆
  have cV : Continuous fun q : ℝ × (ℝ × E3) => V.1 (max (cla q.2.1) (cla q.1), q.2.2) :=
    V.1.continuous.comp ((((cc.comp (continuous_fst.comp continuous_snd))).max (cc.comp continuous_fst)).prodMk (continuous_snd.comp continuous_snd))
  have cW : Continuous fun q : ℝ × (ℝ × E3) => W.1 q.2 := W.1.continuous.comp continuous_snd
  have cK : Continuous K := ((cW.mul cV).mul cW.inv).mul cV.inv
  have c1 : cla (1 : ℝ) = 1 := by simp [cla]
  have := hD.htp (uHtp_closeUp cK (fun τ t x i => by simp only [K, W.2.1, V.2.1]) fun τ x => by
    have c : W.1 (1, x) * V.1 (1, x) = V.1 (1, x) * W.1 (1, x) := Subtype.ext ((hf x).comm (W.2.2.2 x) (V.2.2.2 x))
    simp only [K, hW, commutatorElement_one_left, c1, max_eq_left (cla_mem τ).2]
    rw [commutatorElement_def, c]; group)
  have fr : ∀ x : E3, cla (Int.fract (x 2)) = Int.fract (x 2) := fun x => by
    simp [cla, Int.fract_nonneg, (Int.fract_lt_one (x 2)).le]
  have e0 : closeUp (fun q => K (0, q)) = closeUp ⁅W, V⁆.1 := funext fun x => by
    have : max (cla (Int.fract (x 2))) (cla 0) = Int.fract (x 2) := by
      rw [fr, show cla (0 : ℝ) = 0 by simp [cla]]; exact max_eq_left (Int.fract_nonneg _)
    simp only [closeUp, K, this]; rfl
  have e1 : closeUp (fun q => K (1, q)) = closeUp ⁅W, V'⁆.1 := funext fun x => by
    simp only [closeUp, K, c1, max_eq_right (cla_mem _).2, ← h (Int.fract (x 2)) x]; rfl
  rw [← e0, ← e1]; exact this

/-- **The degree of the commutator of two lifts.** -/
theorem degree_commutator {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} {p q b : Fin 3 → ℤ} (hf : HasDegs f q) {W V : pathGroup f}
    (hW : HasDegs (conjLoop W.1 f) p) (h0 : ∀ x, W.1 (0, x) = 1) (h1 : ∀ x, (V.1 (1, x) : ℍ[ℝ]) = expMap b f x) :
    D (closeUp ⁅W, V⁆.1) = 2 * ∑ i, b i * p i - 2 * ∑ i, b i * q i := by
  rw [← degree_comm_const hD hf hW b]
  exact degree_comm_end hD hf.umap.2.2 h0 fun u x => Subtype.ext (h1 x).symm

/-- A constant map has the degrees `0`. -/
lemma sphMap_const {g : ℍ[ℝ]} (h : IsUI g) : SphMap (fun _ => g) 0 :=
  ⟨contDiff_const, fun _ _ => rfl, fun _ => h.unit, fun _ => h.im, fun i s => by
    simp only [sliceInt, pDer_const_eq (c := g) (fun _ => rfl)]; simp [vol3]⟩

/-- Every unit imaginary quaternion is conjugate to `i`. -/
lemma exists_conj_ui {g : ℍ[ℝ]} (h : IsUI g) : ∃ v : UQ, (v : ℍ[ℝ]) * ui = g * v := by
  by_cases h0 : 1 - g * ui = 0
  · have : g = -ui := by
      have e : g * ui = 1 := (sub_eq_zero.1 h0).symm
      have := congrArg (· * ui) e
      simp only [mul_assoc, isUI_ui.sq, one_mul, mul_neg, mul_one] at this
      rw [← this, neg_neg]
    refine ⟨toUQ uk isUI_uk.unit, ?_⟩
    show uk * ui = g * uk
    rw [this]; ext <;> simp [uk, ui]
  · exact ⟨toUQ (rotTo ui g) (norm_nrmQ h0), rotTo_mul isUI_ui.sq h.sq⟩

lemma UQ.conj_eq {v : UQ} {a g : ℍ[ℝ]} (h : (v : ℍ[ℝ]) * a = g * v) : (v : ℍ[ℝ]) * a * star (v : ℍ[ℝ]) = g := by
  rw [h, mul_assoc, mul_star_self_of_norm (UQ.norm v), mul_one]

/-- A loop of unit imaginary quaternions `g (t)` lifts to a loop of rotations that take `i` to `g (t)`. -/
lemma exists_frame_loop {g : ℝ → ℍ[ℝ]} (hc : Continuous g) (hg : ∀ t, IsUI (g t)) (hp : ∀ t, g (t + 1) = g t) :
    ∃ v : ℝ → UQ, Continuous v ∧ (∀ t, v (t + 1) = v t) ∧ ∀ t, (v t : ℍ[ℝ]) * ui = g t * v t := by
  obtain ⟨W, cW, -, W1, W0, WG⟩ := exists_lift_homotopy (w := fun _ => 1) (G := fun _ => g 0) continuous_const (fun _ _ => rfl) (fun _ => norm_one)
    (H := fun q => g q.1) (hc.comp continuous_fst) (fun _ _ _ => rfl) (fun _ => (hg _).unit) (fun _ => (hg _).sq) fun x => by rw [one_mul, mul_one]
  let q : ℝ → ℍ[ℝ] := fun t => W (t, 0)
  have cq : Continuous q := cW.comp (continuous_id.prodMk continuous_const)
  have g1 : g 1 = g 0 := by simpa using hp 0
  have c1 : q 1 * g 0 = g 0 * q 1 := by
    have := WG 1 (right_mem_Icc.2 zero_le_one) 0
    rwa [show g ((1 : ℝ), (0 : E3)).1 = g 0 from g1] at this
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, q 1 = circ (cos γ) (sin γ) (g 0) := by
    have e := (hg 0).eq_circ c1
    have n : (q 1).re ^ 2 + (-(q 1 * g 0).re) ^ 2 = 1 := by
      have a := normSq_coord (q 1)
      have b := (hg 0).sq_sum
      have g00 : (g 0).re = 0 := (hg 0).im
      rw [show ‖q 1‖ = 1 from W1 _, e] at a
      simp only [circ, Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_smul, Quaternion.imI_smul,
        Quaternion.imJ_smul, Quaternion.imK_smul, Quaternion.re_one, Quaternion.imI_one, Quaternion.imJ_one, Quaternion.imK_one, g00, smul_eq_mul] at a
      linear_combination -a - (-(q 1 * g 0).re) ^ 2 * b
    obtain ⟨a, ψ, -, -, h⟩ := exists_angle (α := fun _ => (q 1).re) (β := fun _ => -(q 1 * g 0).re) continuous_const continuous_const (fun _ _ => rfl)
      (fun _ _ => rfl) fun _ => n
    exact ⟨_, by rw [← (h 0).1, ← (h 0).2]; exact e⟩
  obtain ⟨h, hh⟩ := exists_conj_ui (hg 0)
  let e : ℝ → ℍ[ℝ] := fun t => circ (cos (-(γ * t))) (sin (-(γ * t))) (g 0)
  have ce : Continuous e := ((continuous_cos.comp (continuous_const.mul continuous_id).neg).smul continuous_const).add
    ((continuous_sin.comp (continuous_const.mul continuous_id).neg).smul continuous_const)
  have u : ∀ t, ‖q t * e t‖ = 1 := fun t => by
    rw [norm_mul, show ‖q t‖ = 1 from W1 _, norm_circ (hg 0).im (hg 0).unit (cos_sq_add_sin_sq _), one_mul]
  let V : ℝ → UQ := fun t => toUQ (q t * e t) (u t) * h
  have cV : Continuous V := ((cq.mul ce).subtype_mk _).mul continuous_const
  have V01 : V 0 = V 1 := by
    have : q 0 * e 0 = q 1 * e 1 := by
      rw [hγ, show q 0 = 1 from W0 0]
      simp only [e]
      rw [circ_mul (hg 0).sq, mul_zero, neg_zero, mul_one, cos_zero, sin_zero, cos_neg, sin_neg,
        show cos γ * cos γ - sin γ * -sin γ = 1 by linear_combination cos_sq_add_sin_sq γ, show sin γ * cos γ + cos γ * -sin γ = 0 by ring, one_mul]
    simp only [V, toUQ, this]
  refine ⟨fun t => V (Int.fract t), ContinuousOn.comp_fract'' cV.continuousOn V01, fun t => by simp only [Int.fract_add_one], fun t => ?_⟩
  have gt : g t = g (Int.fract t) := by
    have : Function.Periodic g 1 := hp
    rw [Int.fract]; simpa using (this.sub_int_mul_eq ⌊t⌋ (x := t)).symm
  have a := WG (Int.fract t) ⟨Int.fract_nonneg _, (Int.fract_lt_one t).le⟩ 0
  have b : e (Int.fract t) * g 0 = g 0 * e (Int.fract t) := circ_comm _ _ _
  rw [gt]
  show q _ * e _ * (h : ℍ[ℝ]) * ui = g _ * (q _ * e _ * h)
  calc _ = q (Int.fract t) * (e (Int.fract t) * g 0) * h := by rw [mul_assoc, hh]; noncomm_ring
    _ = q (Int.fract t) * g 0 * e (Int.fract t) * h := by rw [b]; noncomm_ring
    _ = _ := by rw [show q (Int.fract t) * g 0 = g (Int.fract t) * q (Int.fract t) from a]; noncomm_ring

/-- The standard path as an element of the group of paths. -/
noncomputable def stdPath (j : Fin 3) : pathGroup fun _ => ui :=
  ⟨⟨fun q => toUQ (stdW q.1 (q.2 j)) (norm_stdW _ _), (contDiff_comp_coord j (f := fun q => stdW q.1 q.2) contDiff_stdW).continuous.subtype_mk _⟩,
    ⟨fun u x i => Subtype.ext (by
      show stdW u ((x + Pi.single i 1 : E3) j) = stdW u (x j)
      rw [Pi.add_apply, Pi.single_apply]; split_ifs
      · exact stdW_add_one _ _
      · rw [add_zero]),
    fun x => by show stdW 0 _ * ui = ui * stdW 0 _; rw [stdW_zero _ (by norm_num), one_mul, mul_one],
    fun x => by show stdW 1 _ * ui = ui * stdW 1 _; rw [stdW_one _ (by norm_num)]; exact circ_comm _ _ _⟩⟩

lemma stdPath_one_zpow (j : Fin 3) (n : ℤ) (x : E3) : (((stdPath j).1 (1, x) ^ n : UQ) : ℍ[ℝ]) = rI (-(2 * π * (n * x j))) := by
  let φ : Multiplicative ℝ →* UQ := MonoidHom.mk' (fun θ => toUQ (rI θ.toAdd) (norm_rI _)) fun a b => Subtype.ext (rI_add _ _).symm
  have e : (stdPath j).1 (1, x) = φ (Multiplicative.ofAdd (-(2 * π * x j))) := Subtype.ext (stdW_one _ (by norm_num))
  rw [e, ← map_zpow, ← ofAdd_zsmul]
  show rI _ = _
  congr 1
  simp only [toAdd_ofAdd, zsmul_eq_mul]; ring

lemma hasDegs_ui : HasDegs (fun _ : E3 => ui) 0 := (sphMap_const isUI_ui).hasDegs

/-- The constant path `exp (2π (b·x) i)`. -/
noncomputable def expPath (b : Fin 3 → ℤ) : pathGroup fun _ => ui :=
  constPath (uMap_expMap b hasDegs_ui.umap.1 hasDegs_ui.umap.2.1 hasDegs_ui.umap.2.2) fun _ => circ_comm _ _ _

lemma closeUp_stdPath (j : Fin 3) (x : E3) : closeUp (stdPath j).1 x = stdW (Int.fract (x 2)) (x j) := rfl

lemma conjLoop_stdPath (j : Fin 3) : conjLoop (stdPath j).1 (fun _ => ui) = stdMap j :=
  funext fun x => by rw [conjLoop, closeUp_stdPath, stdMap]

lemma degree_stdPath_expPath {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {j : Fin 3} {q : Fin 3 → ℤ} (hs : SphMap (stdMap j) q) (b : Fin 3 → ℤ) :
    D (closeUp ⁅stdPath j, expPath b⁆.1) = 2 * ∑ i, b i * q i := by
  have hW' : HasDegs (conjLoop (stdPath j).1 fun _ => ui) q := by rw [conjLoop_stdPath]; exact hs.hasDegs
  exact (degree_comm_const hD hasDegs_ui hW' b).trans (by simp)

lemma degree_expPath {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) (y : pathGroup fun _ => ui) (b : Fin 3 → ℤ)
    (hu : UMap (expMap b (conjLoop y.1 fun _ => ui))) : D (closeUp ⁅y, expPath b⁆.1) = D (expMap b (conjLoop y.1 fun _ => ui)) := by
  have uE := uMap_expMap b hasDegs_ui.umap.1 hasDegs_ui.umap.2.1 hasDegs_ui.umap.2.2
  have e := hD.mul hu uE.star
  rw [hD.star uE, hasDegs_ui.degree hD] at e
  refine (congrArg D (funext fun x => closeUp_comm_const hasDegs_ui.umap.1 hasDegs_ui.umap.2.1 hasDegs_ui.umap.2.2 y b x)).trans (e.trans (by simp))

lemma mul_stdPath_mem {j : Fin 3} {y : pathGroup fun _ => ui} {n : ℤ} (h0 : ∀ x, y.1 (0, x) = 1)
    (h1 : ∀ x, (y.1 (1, x) : ℍ[ℝ]) = rI (2 * π * (n * x j))) : y * stdPath j ^ n ∈ loopGroup fun _ => ui := by
  have co : ∀ q, (stdPath j ^ n).1 q = (stdPath j).1 q ^ n := fun q => rfl
  refine ⟨fun x => ?_, fun x => Subtype.ext ?_⟩
  · show y.1 (0, x) * (stdPath j ^ n).1 (0, x) = 1
    have : (stdPath j).1 (0, x) = 1 := Subtype.ext (stdW_zero _ (by norm_num))
    rw [h0, co, this, one_zpow, one_mul]
  · show (y.1 (1, x) : ℍ[ℝ]) * ((stdPath j ^ n).1 (1, x) : ℍ[ℝ]) = 1
    rw [h1, co, stdPath_one_zpow, rI_add, add_neg_cancel, rI_zero]

/-- The end class in one direction, for paths over the constant map `i`. -/
lemma end_class_ui {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {j : Fin 3} {q : Fin 3 → ℤ} (hs : SphMap (stdMap j) q) {y : pathGroup fun _ => ui} {n : ℤ}
    (h0 : ∀ x, y.1 (0, x) = 1) (h1 : ∀ x, (y.1 (1, x) : ℍ[ℝ]) = rI (2 * π * (n * x j))) (b : Fin 3 → ℤ) (hu : UMap (expMap b (conjLoop y.1 fun _ => ui))) :
    D (expMap b (conjLoop y.1 fun _ => ui)) = -n * (2 * ∑ i, b i * q i) := by
  have cd := isCommDeg_pathGroup hD (f := fun _ => ui) fun _ => isUI_ui
  have d := (cd.dcomm_mul_left y (stdPath j ^ n) (expPath b)).symm.trans (cd.dcomm_mem_left (mul_stdPath_mem h0 h1) (expPath b))
  have z := cd.dcomm_zpow_left (stdPath j) (expPath b) n
  have e2 := degree_expPath hD y b hu
  have e3 := degree_stdPath_expPath hD hs b
  rw [← e2, ← e3, neg_mul, eq_neg_iff_add_eq_zero, ← smul_eq_mul, ← z]
  exact d

/-- Two conjugations. -/
lemma conj_conj_star {v w g : ℍ[ℝ]} {u : ℍ[ℝ]} (h : v * u * star v = g) :
    star v * (w * g * star w) * v = star v * w * v * u * star (star v * w * v) := by
  rw [← h, star_mul, star_mul, star_star]; noncomm_ring

/-- The end class in one direction, with the sign of the standard path. -/
lemma end_class_aux {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {i j : Fin 3} (hi : i ≠ 2) (hj : j ≠ 2) (hij : i ≠ j) {σ : ℤ}
    (hs : SphMap (stdMap j) (Pi.single i σ)) {f : E3 → ℍ[ℝ]} (cf : Continuous f) (pf : IsPer f) (uf : ∀ x, IsUI (f x)) (hb : ∀ x, f (zeroAt 2 x) = f x)
    {W : pathGroup f} {p a : Fin 3 → ℤ} (ha : a 2 = 0) (h0 : ∀ x, W.1 (0, x) = 1) (h1 : ∀ x, (W.1 (1, x) : ℍ[ℝ]) = expMap a f x)
    (hW : HasDegs (conjLoop W.1 f) p) : p i = -σ * a j := by
  have k3 : ∀ k : Fin 3, k = i ∨ k = j ∨ k = 2 := by clear hs; revert i j; decide
  let g : ℝ → ℍ[ℝ] := fun t => f (Pi.single j t)
  have ej : ∀ t : ℝ, (Pi.single j (t + 1) : E3) = Pi.single j t + Pi.single j 1 := fun t => Pi.single_add _ _ _
  obtain ⟨v, cv, pv, hv⟩ := exists_frame_loop (g := g) (cf.comp (continuous_pi fun k => by
    rcases eq_or_ne k j with rfl | h
    · simpa using continuous_id
    · simpa [h] using continuous_const : Continuous fun t : ℝ => (Pi.single j t : E3))) (fun t => uf _) fun t => by
    show f _ = f _; rw [ej, pf]
  have fg : ∀ x : E3, f (zeroAt i x) = g (x j) := fun x => by
    rw [← hb]; show f _ = f _
    congr 1; ext k
    rcases k3 k with rfl | rfl | rfl
    · simp [zeroAt, hi, hij]
    · simp [zeroAt, hj, hij.symm]
    · simp [zeroAt, hj.symm]
  have cz : Continuous (zeroAt i) := (contDiff_zeroAt (n := 0) i).continuous
  let V : E3 → UQ := fun x => v (x j)
  have cV : Continuous V := cv.comp (continuous_apply j)
  have pV : ∀ (x : E3) (k : Fin 3), V (x + Pi.single k 1) = V x := fun x k => by
    show v _ = v _
    rw [Pi.add_apply, Pi.single_apply]; split_ifs
    · exact pv _
    · rw [add_zero]
  have pW : ∀ (t : ℝ) (x : E3) (k : Fin 3), W.1 (t, zeroAt i (x + Pi.single k 1)) = W.1 (t, zeroAt i x) := fun t =>
    isPer_zeroAt (G := fun x => W.1 (t, x)) (W.2.1 t) i
  have hV : ∀ x, (V x : ℍ[ℝ]) * ui = f (zeroAt i x) * V x := fun x => by rw [fg]; exact hv _
  let Y : C(ℝ × E3, UQ) := ⟨fun q => (V q.2)⁻¹ * W.1 (q.1, zeroAt i q.2) * V q.2,
    ((cV.comp continuous_snd).inv.mul (W.1.continuous.comp (continuous_fst.prodMk (cz.comp continuous_snd)))).mul (cV.comp continuous_snd)⟩
  have Y0 : ∀ x, Y (0, x) = 1 := fun x => by show (V x)⁻¹ * W.1 (0, _) * V x = 1; rw [h0, mul_one, inv_mul_cancel]
  have sV : ∀ x, star (V x : ℍ[ℝ]) * f (zeroAt i x) * V x = ui := fun x => by
    rw [mul_assoc, ← hV, ← mul_assoc, star_mul_self_of_norm (UQ.norm _), one_mul]
  have Y1 : ∀ x, (Y (1, x) : ℍ[ℝ]) = rI (2 * π * (a j * x j)) := fun x => by
    show star (V x : ℍ[ℝ]) * (W.1 (1, zeroAt i x) : ℍ[ℝ]) * V x = _
    have := conj_circ (w := star (V x : ℍ[ℝ])) (by rw [star_star]; exact star_mul_self_of_norm (UQ.norm _)) (cos (linAng a (zeroAt i x)))
      (sin (linAng a (zeroAt i x))) (f (zeroAt i x))
    rw [star_star, sV] at this
    rw [h1, expMap, this, rI]
    have l : linAng a (zeroAt i x) = 2 * π * (a j * x j) := by
      have : ∑ k, (a k : ℝ) * zeroAt i x k = a j * x j := by
        rw [Finset.sum_eq_single j (fun k _ hk => ?_) (fun h => absurd (Finset.mem_univ _) h)]
        · simp [zeroAt, hij.symm]
        · rcases k3 k with rfl | rfl | rfl
          · simp [zeroAt]
          · exact absurd rfl hk
          · simp [ha]
      rw [linAng, this]
    rw [l]
  let y : pathGroup fun _ => ui := ⟨Y, fun t x k => by show (V _)⁻¹ * W.1 (t, zeroAt i _) * V _ = _; rw [pV, pW]; rfl,
    fun x => by rw [Y0]; simp, fun x => by rw [Y1]; exact circ_comm _ _ _⟩
  have ug := (hW.slice i).umap
  have uT := uMap_expMap (Pi.single i 1) ug.1 ug.2.1 ug.2.2
  have uV : UMap fun x => (V x : ℍ[ℝ]) := ⟨continuous_subtype_val.comp cV, fun x k => by simp only [pV], fun x => UQ.norm _⟩
  have d1 : D (expMap (Pi.single i 1) fun x => conjLoop W.1 f (zeroAt i x)) = 2 * p i := by
    rw [(hW.slice i).degree hD]; simp [Pi.single_apply]
  have cj : ∀ x, conjLoop y.1 (fun _ => ui) x = star (V x : ℍ[ℝ]) * conjLoop W.1 f (zeroAt i x) * V x := fun x => by
    have z2 : zeroAt i x 2 = x 2 := by simp [zeroAt, hi.symm]
    have := conj_conj_star (w := (W.1 (Int.fract (x 2), zeroAt i x) : ℍ[ℝ])) (UQ.conj_eq (hV x))
    rw [conjLoop, conjLoop, closeUp, closeUp, z2]
    exact this.symm
  have eT : expMap (Pi.single i 1) (conjLoop y.1 fun _ => ui) =
      fun x => star (V x : ℍ[ℝ]) * expMap (Pi.single i 1) (fun x => conjLoop W.1 f (zeroAt i x)) x * star (star (V x : ℍ[ℝ])) := funext fun x => by
    rw [expMap, expMap, conj_circ (by rw [star_star]; exact star_mul_self_of_norm (UQ.norm (V x))), cj, star_star]
  have uY : UMap (expMap (Pi.single i 1) (conjLoop y.1 fun _ => ui)) := by rw [eT]; exact (uV.star.mul uT).mul uV.star.star
  have := end_class_ui hD hs (y := y) Y0 Y1 (Pi.single i 1) uY
  rw [eT, hD.conj uV.star uT, d1] at this
  simp [Pi.single_apply] at this
  linarith

/-- **The end of a lift determines the degrees of the loop.** -/
theorem end_class {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} (cf : Continuous f) (pf : IsPer f) (uf : ∀ x, IsUI (f x))
    (hb : ∀ x, f (zeroAt 2 x) = f x) {W : pathGroup f} {p a : Fin 3 → ℤ} (ha : a 2 = 0) (h0 : ∀ x, W.1 (0, x) = 1)
    (h1 : ∀ x, (W.1 (1, x) : ℍ[ℝ]) = expMap a f x) (hW : HasDegs (conjLoop W.1 f) p) : p 0 = a 1 ∧ p 1 = -a 0 := by
  have s1 : SphMap (stdMap 1) (Pi.single 0 (-1)) := by
    have : (Pi.single 0 (-1) : Fin 3 → ℤ) = ![-1, 0, 0] := by decide
    rw [this]; exact sphMap_stdMap_one
  have s0 : SphMap (stdMap 0) (Pi.single 1 1) := by
    have : (Pi.single 1 1 : Fin 3 → ℤ) = ![0, 1, 0] := by decide
    rw [this]; exact sphMap_stdMap_zero
  have e1 := end_class_aux hD (i := 0) (j := 1) (by decide) (by decide) (by decide) s1 cf pf uf hb ha h0 h1 hW
  have e0 := end_class_aux hD (i := 1) (j := 0) (by decide) (by decide) (by decide) s0 cf pf uf hb ha h0 h1 hW
  exact ⟨by rw [e1]; ring, by rw [e0]; ring⟩

end QOU.TripleLinking

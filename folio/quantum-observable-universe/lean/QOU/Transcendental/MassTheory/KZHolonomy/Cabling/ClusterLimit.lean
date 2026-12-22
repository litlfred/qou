import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GaugeRigidity
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.AnalyticParameter
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ClusterCoefficient
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep

/-!
# The monodromy of clusters of points

`N` points in clusters, point `x` at `b x + ε ζ x` (`cfg`). `psiAt z π = P(π) Φ(z ∘ π)`, with `Φ` the
flat section of the KZ connection on the region of `BraidGeometry`, so `psiAt z π · (psiAt z 1)⁻¹` is
the monodromy of the positive lift of `π`, read at the base point `z`.

* `exists_psiAt_eq_mul`: changing the base point inside the ordered chamber multiplies all `psiAt z π`
  by one unit on the left.
* `hasDerivAt_psiAt_cfg`: `ε ↦ psiAt (cfg ε) π` solves `F' = ω(cfg ε)(ζ) F`, whatever `π` is.
* `psiAt_perm_mover`: along a mover, `psiAt (cfg ε) π = P(π) U_ε(1) psiAt (cfg ε) 1`.
* **`exists_conj_movers`**: for a non-resonant residue `D = κ Σ_{b x = b y} Ω_xy`, there is one unit
  `C` with `psiOf π = C g C⁻¹ psiOf 1` for every mover, where `g = P(π) U_0(1)` is the monodromy at
  cluster size `0`.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric Finset QOU.KZ.FuchsianFormal

variable {N n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- The ordered chamber: the real parts increase with the index. -/
def Chamber (z : Fin N → ℂ) : Prop := StrictMono fun x => (z x).re

theorem Chamber.comp_mem {z : Fin N → ℂ} (h : Chamber z) (π : Equiv.Perm (Fin N)) :
    z ∘ π ∈ kzRegion N := fun x y hxy => Or.inl <| by
  rw [Complex.sub_re]
  exact sub_ne_zero.2 (h.injective.ne (π.injective.ne hxy.ne'))

omit [CompleteSpace A] in
theorem isFlatOn_kzRegion {Ω : Fin N → Fin N → A} (hΩ : General.FourT Ω) (κ : ℂ) :
    IsFlatOn (kzFormOf Ω κ) (kzForm'Of Ω κ) (kzRegion N) :=
  (kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective N)

/-- `P(π) Φ(z ∘ π)`. -/
noncomputable def psiAt (P : Equiv.Perm (Fin N) →* A) (Ω : Fin N → Fin N → A) (κ : ℂ)
    (z : Fin N → ℂ) (π : Equiv.Perm (Fin N)) : A :=
  P π * radialTransport (kzFormOf Ω κ) (kzCenter N) (z ∘ π)

variable {P : Equiv.Perm (Fin N) →* A} {Ω : Fin N → Fin N → A}

theorem isUnit_psiAt (hΩ : General.FourT Ω) (κ : ℂ) {z : Fin N → ℂ} (hz : Chamber z)
    (π : Equiv.Perm (Fin N)) : IsUnit (psiAt P Ω κ z π) := by
  refine IsUnit.mul ?_ (isUnit_radialTransport (starConvex_kzRegion N) (isFlatOn_kzRegion hΩ κ)
    (hz.comp_mem π))
  exact ⟨⟨P π, P π⁻¹, by rw [← map_mul, mul_inv_cancel, map_one],
    by rw [← map_mul, inv_mul_cancel, map_one]⟩, rfl⟩

/-- **Change of base point** in the ordered chamber. -/
theorem exists_psiAt_eq_mul (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω) (κ : ℂ)
    {z₀ z₁ : Fin N → ℂ} (h₀ : Chamber z₀) (h₁ : Chamber z₁) :
    ∃ T : Aˣ, ∀ π, psiAt P Ω κ z₁ π = T * psiAt P Ω κ z₀ π := by
  set γ : ℝ → Fin N → ℂ := fun t => z₀ + t • (z₁ - z₀) with hγ
  have hch : ∀ t ∈ Icc (0 : ℝ) 1, Chamber (γ t) := fun t ht x y hxy => by
    have a₀ : (z₀ x).re < (z₀ y).re := h₀ hxy
    have a₁ : (z₁ x).re < (z₁ y).re := h₁ hxy
    simp only [hγ, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, Complex.real_smul, Complex.add_re,
      Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, Complex.sub_re]
    rcases eq_or_lt_of_le ht.2 with rfl | h
    · linarith
    · nlinarith [ht.1, mul_nonneg ht.1 (sub_nonneg.2 a₁.le), mul_pos (sub_pos.2 h) (sub_pos.2 a₀)]
  have hd : ∀ t, HasDerivAt γ (z₁ - z₀) t := fun t =>
    (((hasDerivAt_id t).smul_const (z₁ - z₀)).const_add z₀).congr_deriv (one_smul _ _)
  have hcoef : ContinuousOn (fun t => kzFormOf Ω κ (γ t) (z₁ - z₀)) (Icc 0 1) :=
    continuousOn_transportCoeff (γ' := fun _ => z₁ - z₀)
      (fun t ht => ((isFlatOn_kzRegion hΩ κ).hasFDerivAt _
        (by simpa using (hch t ht).comp_mem 1)).continuousAt)
      (fun t _ => (hd t).continuousAt.continuousWithinAt) continuousOn_const
  obtain ⟨U, hU⟩ := exists_isFundSol hcoef
  have hUu : IsUnit (U 1) := hU.isUnit hcoef 1 ⟨zero_le_one, le_rfl⟩
  refine ⟨hUu.unit, fun π => ?_⟩
  have hV := IsTransport.comp_permOf (γ := γ) (γ' := fun _ => z₁ - z₀) hP π hU
  have key := flat_transport_eq (isOpen_kzRegion N) (starConvex_kzRegion N)
    (isFlatOn_kzRegion hΩ κ) (fun t ht => (hch t ht).comp_mem π)
    (fun t _ => (hasDerivAt_pi.2 fun x => hasDerivAt_pi.1 (hd t) (π x)).hasDerivWithinAt)
    continuousOn_const hV
  have e0 : γ 0 = z₀ := by simp [hγ]
  have e1 : γ 1 = z₁ := by simp [hγ]
  rw [e0, e1] at key
  have hPP : P π * P π⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  unfold psiAt
  rw [← key, IsUnit.unit_spec]
  simp only [← mul_assoc, hPP, one_mul]

/-- The configuration of clusters of size `ε`. -/
def cfg (b : Fin N → Fin n) (ζ : Fin N → ℝ) (ε : ℂ) : Fin N → ℂ := fun x => (b x : ℕ) + ε * ζ x

/-- The data of a clustering: `b` is monotone, and the offsets increase inside each cluster and
are bounded by `1/2`. -/
structure IsClustering (b : Fin N → Fin n) (ζ : Fin N → ℝ) : Prop where
  mono : Monotone b
  lt : ∀ x y, b x = b y → x < y → ζ x < ζ y

variable {b : Fin N → Fin n} {ζ : Fin N → ℝ}

theorem IsClustering.eventually_chamber (hb : IsClustering b ζ) :
    ∀ᶠ e : ℝ in 𝓝[>] 0, Chamber (cfg b ζ e) := by
  have : ∀ x y : Fin N, x < y → ∀ᶠ e : ℝ in 𝓝[>] 0, (cfg b ζ e x).re < (cfg b ζ e y).re := by
    intro x y hxy
    have hre : ∀ (e : ℝ) x, (cfg b ζ e x).re = (b x : ℕ) + e * ζ x := fun e x => by
      simp [cfg]
    simp only [hre]
    rcases eq_or_lt_of_le (hb.mono hxy.le) with h | h
    · filter_upwards [self_mem_nhdsWithin] with e he
      rw [h]
      have := mul_lt_mul_of_pos_left (hb.lt x y h hxy) (show (0 : ℝ) < e from he)
      linarith
    · have hc : Continuous fun e : ℝ => ((b y : ℕ) : ℝ) + e * ζ y - ((b x : ℕ) + e * ζ x) := by
        fun_prop
      have h0 : (0 : ℝ) < ((b y : ℕ) : ℝ) + 0 * ζ y - ((b x : ℕ) + 0 * ζ x) := by
        have : ((b x : ℕ) : ℝ) < (b y : ℕ) := by exact_mod_cast h
        linarith
      filter_upwards [nhdsWithin_le_nhds (hc.continuousAt.eventually (lt_mem_nhds h0))] with e he
      linarith
  have h2 : ∀ᶠ e : ℝ in 𝓝[>] 0, ∀ x y : Fin N, x < y →
      (cfg b ζ e x).re < (cfg b ζ e y).re :=
    eventually_all.2 fun x => eventually_all.2 fun y => by
      by_cases h : x < y
      · simpa [h] using this x y h
      · simp [h]
  exact h2.mono fun e he x y hxy => he x y hxy

theorem hasDerivAt_cfg (e : ℝ) :
    HasDerivAt (fun e : ℝ => cfg b ζ e) (fun x => (ζ x : ℂ)) e :=
  hasDerivAt_pi.2 fun x => by
    simpa [cfg] using ((Complex.ofRealCLM.hasDerivAt (x := e)).mul_const (ζ x : ℂ)).const_add
      ((b x : ℕ) : ℂ)

/-- All `psiAt (cfg ε) π` solve the same linear equation in `ε`. -/
theorem hasDerivAt_psiAt_cfg (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω) (κ : ℂ)
    {e : ℝ} (he : Chamber (cfg b ζ e)) (π : Equiv.Perm (Fin N)) :
    HasDerivAt (fun e : ℝ => psiAt P Ω κ (cfg b ζ e) π)
      (kzFormOf Ω κ (cfg b ζ e) (fun x => (ζ x : ℂ)) * psiAt P Ω κ (cfg b ζ e) π) e := by
  have hd : HasDerivAt (fun e : ℝ => cfg b ζ e ∘ π) ((fun x => (ζ x : ℂ)) ∘ π) e :=
    hasDerivAt_pi.2 fun x => hasDerivAt_pi.1 (hasDerivAt_cfg (b := b) (ζ := ζ) e) (π x)
  have h1 := (hasFDerivAt_radialTransport (isOpen_kzRegion N) (isFlatOn_kzRegion hΩ κ)
    (fun s hs => seg_mem_of_starConvex (starConvex_kzRegion N) (he.comp_mem π) hs)).comp_hasDerivAt
      e hd
  have hPP : P π * P π⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  refine (h1.const_mul (P π)).congr_deriv ?_
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply,
    ContinuousLinearMap.mul_apply']
  rw [kzFormOf_comp_perm hP, psiAt]
  simp only [← mul_assoc, hPP, one_mul]

/-- The coefficient `ε ω(cfg ε)(ζ)`, extended to `ε = 0`. -/
noncomputable def radCoef (b : Fin N → Fin n) (ζ : Fin N → ℝ) (Ω : Fin N → Fin N → A) (κ : ℂ)
    (ε : ℂ) : A :=
  κ • General.kzOpOf Ω fun x y => if b x = b y then (if x = y then 0 else 1 : ℂ)
    else ε * (ζ x - ζ y) / ((b x : ℕ) - (b y : ℕ) + ε * (ζ x - ζ y))

/-- The residue of the collision: `κ` times the sum of `Ω_xy` over the pairs in one cluster. -/
noncomputable def clusterResidue (b : Fin N → Fin n) (Ω : Fin N → Fin N → A) (κ : ℂ) : A :=
  κ • General.kzOpOf Ω fun x y => if b x = b y then (if x = y then 0 else 1 : ℂ) else 0

omit [CompleteSpace A] in
theorem radCoef_zero (κ : ℂ) : radCoef b ζ Ω κ 0 = clusterResidue b Ω κ := by
  simp [radCoef, clusterResidue]

omit [CompleteSpace A] in
theorem analyticAt_radCoef (κ : ℂ) : AnalyticAt ℂ (radCoef b ζ Ω κ) 0 := by
  unfold radCoef General.kzOpOf
  refine AnalyticAt.const_smul (Finset.analyticAt_fun_sum _ fun x _ =>
    Finset.analyticAt_fun_sum _ fun y _ => AnalyticAt.fun_smul ?_ analyticAt_const)
  by_cases h : b x = b y
  · simp only [h, if_true]; exact analyticAt_const
  · simp only [h, if_false]
    refine AnalyticAt.div (by fun_prop) (by fun_prop) ?_
    rw [zero_mul, add_zero, sub_ne_zero]
    exact fun e => h (Fin.ext (by exact_mod_cast e))

omit [CompleteSpace A] in
theorem smul_kzFormOf_cfg (hb : IsClustering b ζ) (κ : ℂ) {ε : ℂ} (hε : ε ≠ 0) :
    ε • kzFormOf Ω κ (cfg b ζ ε) (fun x => (ζ x : ℂ)) = radCoef b ζ Ω κ ε := by
  rw [kzFormOf_apply, radCoef, smul_comm]
  congr 1
  simp only [General.kzOpOf, Finset.smul_sum, smul_smul]
  refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
  congr 1
  unfold dlogPair cfg
  split_ifs with h1 h2
  · simp [h2]
  · have hne : (ζ x : ℂ) - ζ y ≠ 0 := by
      rw [sub_ne_zero, Ne, Complex.ofReal_inj]
      rcases lt_or_gt_of_ne h2 with h | h
      · exact (hb.lt x y h1 h).ne
      · exact (hb.lt y x h1.symm h).ne'
    rw [h1, add_sub_add_left_eq_sub, ← mul_sub]
    field_simp
  · rw [← mul_div_assoc]; congr 1; ring

variable (μ : Mover b ζ)

theorem Mover.path_zero (ε : ℂ) : μ.path ε 0 = cfg b ζ ε := by
  funext x; simp [Mover.path, cfg, μ.z_zero, μ.w_zero]

theorem Mover.path_one (ε : ℂ) : μ.path ε 1 = cfg b ζ ε ∘ μ.perm := by
  funext x; simp [Mover.path, cfg, μ.z_one, μ.w_one]

/-- Along a mover: `psiAt (cfg ε) π = P(π) U(1) psiAt (cfg ε) 1`. -/
theorem psiAt_perm_mover (hΩ : General.FourT Ω) (κ : ℂ) {ε : ℂ} (hε : ε ≠ 0)
    (hreg : ∀ t ∈ Icc (0 : ℝ) 1, μ.path ε t ∈ kzRegion N) {U : ℝ → A}
    (hU : IsFundSol (fun t => μ.coef Ω κ t ε) U) :
    psiAt P Ω κ (cfg b ζ ε) μ.perm = P μ.perm * U 1 * psiAt P Ω κ (cfg b ζ ε) 1 := by
  have hU' : IsTransport (kzFormOf Ω κ) (μ.path ε) (μ.path' ε) U := by
    unfold IsTransport; simpa only [μ.kzFormOf_path Ω κ hε] using hU
  have key := flat_transport_eq (isOpen_kzRegion N) (starConvex_kzRegion N)
    (isFlatOn_kzRegion hΩ κ) hreg (fun t _ => (μ.hasDerivAt_path ε t).hasDerivWithinAt)
    (μ.continuous_path' ε).continuousOn hU'
  rw [μ.path_zero, μ.path_one] at key
  unfold psiAt
  rw [← key, map_one, one_mul, mul_assoc]
  rfl

/-- **The monodromy of a mover near cluster size `0`.** -/
theorem eventually_psiAt_eq_conj (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω) (κ : ℂ)
    (hb : IsClustering b ζ) (hD : NonResonant (clusterResidue b Ω κ)) {H : ℂ → A}
    (hH : AnalyticAt ℂ H 0) (hH0 : H 0 = 1)
    (hHe : ∀ᶠ z in 𝓝 (0 : ℂ),
      z • deriv H z + H z * radCoef b ζ Ω κ 0 = radCoef b ζ Ω κ z * H z)
    (hreg : ∀ᶠ e : ℝ in 𝓝[>] 0, ∀ t ∈ Icc (0 : ℝ) 1, μ.path e t ∈ kzRegion N)
    {U₀ : ℝ → A} (hU₀ : IsFundSol (fun t => μ.coef Ω κ t 0) U₀)
    (hcomm : Commute (P μ.perm * U₀ 1) (clusterResidue b Ω κ)) :
    ∀ᶠ e : ℝ in 𝓝[>] 0, ∃ Y : A, psiAt P Ω κ (cfg b ζ e) μ.perm = Y * psiAt P Ω κ (cfg b ζ e) 1 ∧
      Y * H e = H e * (P μ.perm * U₀ 1) := by
  obtain ⟨r, hr, hc, hd⟩ := μ.exists_radius Ω κ
  obtain ⟨U, hU, hUd⟩ := exists_isFundSol_differentiableOn hc hd
  have h0r : (0 : ℂ) ∈ closedBall (0 : ℂ) r := mem_closedBall_self hr.le
  have hcoef0 : ContinuousOn (fun t => μ.coef Ω κ t 0) (Icc 0 1) :=
    hc.comp (f := fun t : ℝ => (t, (0 : ℂ))) (by fun_prop) fun t ht => ⟨ht, h0r⟩
  have hU0 : U 0 1 = U₀ 1 := linear_eqOn_of_hasDerivWithinAt hcoef0 (hU 0 h0r).2 hU₀.2
    ((hU 0 h0r).1.trans hU₀.1.symm) ⟨zero_le_one, le_rfl⟩
  set Y : ℂ → A := fun ε => P μ.perm * U ε 1 with hYdef
  have hY : AnalyticAt ℂ Y 0 :=
    analyticAt_const.mul (hUd.analyticAt (ball_mem_nhds 0 hr))
  have hY0 : Y 0 = P μ.perm * U₀ 1 := by rw [hYdef]; simp only [hU0]
  -- the factorisation, for small `e > 0`
  have hsmall : ∀ᶠ e : ℝ in 𝓝[>] 0, (e : ℂ) ∈ closedBall (0 : ℂ) r := by
    have : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝 0) (𝓝 0) :=
      Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero
    exact nhdsWithin_le_nhds (this.eventually (closedBall_mem_nhds 0 hr))
  have hfac : ∀ᶠ e : ℝ in 𝓝[>] 0,
      psiAt P Ω κ (cfg b ζ e) μ.perm = Y e * psiAt P Ω κ (cfg b ζ e) 1 := by
    filter_upwards [hreg, hsmall, self_mem_nhdsWithin] with e h1 h2 h3
    exact psiAt_perm_mover μ hΩ κ (Complex.ofReal_ne_zero.2 (ne_of_gt h3)) h1 (hU _ h2)
  -- the Lax equation
  have hlax : ∀ᶠ e : ℝ in 𝓝[>] 0,
      (e : ℂ) • deriv Y e = radCoef b ζ Ω κ e * Y e - Y e * radCoef b ζ Ω κ e := by
    have hYan : ∀ᶠ e : ℝ in 𝓝[>] 0, AnalyticAt ℂ Y e := by
      have : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝 0) (𝓝 0) :=
        Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero
      exact nhdsWithin_le_nhds (this.eventually hY.eventually_analyticAt)
    filter_upwards [eventually_eventually_nhdsWithin.2 hfac, hb.eventually_chamber, hYan,
      self_mem_nhdsWithin] with e h1 h2 h3 h4
    have he : (0 : ℝ) < e := h4
    have he0 : (e : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 he.ne'
    set W := kzFormOf Ω κ (cfg b ζ e) (fun x => (ζ x : ℂ)) with hW
    have hnhds : ∀ᶠ e' : ℝ in 𝓝 e,
        psiAt P Ω κ (cfg b ζ e') μ.perm = Y e' * psiAt P Ω κ (cfg b ζ e') 1 := by
      rwa [nhdsWithin_eq_nhds.2 (Ioi_mem_nhds he)] at h1
    have d1 := hasDerivAt_psiAt_cfg hΩ hP κ h2 μ.perm
    have d0 : HasDerivAt (fun e : ℝ => Y e) (deriv Y e) e := by
      simpa using HasDerivAt.scomp e h3.differentiableAt.hasDerivAt
        (Complex.ofRealCLM.hasDerivAt (x := e))
    have d2 := d0.mul
      (hasDerivAt_psiAt_cfg hΩ hP κ h2 (1 : Equiv.Perm (Fin N)))
    have d3 := (d1.congr_of_eventuallyEq (hnhds.mono fun _ h => h.symm)).unique d2
    rw [hnhds.self_of_nhds, ← hW] at d3
    have hu := isUnit_psiAt (P := P) hΩ κ h2 1
    have d4 : W * Y e = deriv Y e + Y e * W :=
      hu.mul_right_cancel (by rw [mul_assoc, d3, add_mul, mul_assoc (Y e)])
    rw [← smul_kzFormOf_cfg hb κ he0, ← hW, smul_mul_assoc, mul_smul_comm, d4, smul_add,
      add_sub_cancel_right]
  have hD' : NonResonant (radCoef b ζ Ω κ 0) := by rwa [radCoef_zero]
  have hfin := lax_eq_conj (analyticAt_radCoef κ) hD' hH hH0 hHe hY
    (by rw [hY0, radCoef_zero]; exact hcomm) hlax
  have hfin' : ∀ᶠ e : ℝ in 𝓝[>] 0, Y e * H e = H e * Y 0 := by
    have : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝 0) (𝓝 0) :=
      Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero
    exact nhdsWithin_le_nhds (this.eventually hfin)
  filter_upwards [hfac, hfin'] with e h1 h2
  exact ⟨Y e, h1, by rw [h2, hY0]⟩

/-- **Clusters of points.** One unit `C` conjugates the monodromy of every mover, read at any base
point `z₀` of the ordered chamber, to its value at cluster size `0`. -/
theorem exists_conj_movers {ι : Type*} [Finite ι] (hΩ : General.FourT Ω)
    (hP : General.Equivariant P Ω) (κ : ℂ) (hb : IsClustering b ζ)
    (hD : NonResonant (clusterResidue b Ω κ)) (μ : ι → Mover b ζ)
    (hreg : ∀ i, ∀ᶠ e : ℝ in 𝓝[>] 0, ∀ t ∈ Icc (0 : ℝ) 1, (μ i).path e t ∈ kzRegion N)
    {U₀ : ι → ℝ → A} (hU₀ : ∀ i, IsFundSol (fun t => (μ i).coef Ω κ t 0) (U₀ i))
    (hcomm : ∀ i, Commute (P (μ i).perm * U₀ i 1) (clusterResidue b Ω κ))
    {z₀ : Fin N → ℂ} (hz₀ : Chamber z₀) :
    ∃ C : Aˣ, ∀ i, psiAt P Ω κ z₀ (μ i).perm =
      C * (P (μ i).perm * U₀ i 1) * (C⁻¹ : Aˣ) * psiAt P Ω κ z₀ 1 := by
  obtain ⟨H, hH, hH0, hHe⟩ := exists_gauge (analyticAt_radCoef (Ω := Ω) (b := b) (ζ := ζ) κ)
    (by rwa [radCoef_zero])
  have hHu : ∀ᶠ e : ℝ in 𝓝[>] 0, IsUnit (H e) := by
    have : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝 0) (𝓝 0) :=
      Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero
    have h1 : ∀ᶠ z in 𝓝 (0 : ℂ), IsUnit (H z) := by
      refine hH.continuousAt.eventually (Units.isOpen.mem_nhds ?_)
      rw [hH0]; exact isUnit_one
    exact nhdsWithin_le_nhds (this.eventually h1)
  have hall := eventually_all.2 fun i => eventually_psiAt_eq_conj (μ i) hΩ hP κ hb hD hH hH0 hHe
    (hreg i) (hU₀ i) (hcomm i)
  obtain ⟨e, h1, h2, h3⟩ := (hall.and (hHu.and hb.eventually_chamber)).exists
  obtain ⟨T, hT⟩ := exists_psiAt_eq_mul hΩ hP κ hz₀ h3
  refine ⟨T⁻¹ * h2.unit, fun i => ?_⟩
  obtain ⟨Y, hY1, hY2⟩ := h1 i
  have hY : Y = h2.unit * (P (μ i).perm * U₀ i 1) * (h2.unit⁻¹ : Aˣ) := by
    rw [← mul_assoc] at hY2
    rw [Units.eq_mul_inv_iff_mul_eq, IsUnit.unit_spec, hY2, mul_assoc]
  rw [hT, hT, hY] at hY1
  have := congrArg (fun a => ((T⁻¹ : Aˣ) : A) * a) hY1
  simp only [Units.inv_mul_cancel_left] at this
  rw [this, mul_inv_rev, inv_inv]
  simp only [Units.val_mul, mul_assoc]

end KZHolonomy.Cabling

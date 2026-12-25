import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Wave-41: Four Classic Post-Newtonian General-Relativity Tests Bridge

Pure Stage-T2 (`[CommRing R]`, `[LinearOrder R]`, `[IsStrictOrderedRing R]`)
formalization of the exact algebraic laws underlying the four classic weak-field
Post-Newtonian tests of General Relativity:

1. **PPN Light-Deflection `2×` Spatial-Curvature Doubling:**
   `α_GR = 2 * α_Newt` (`γ = 1` vs `γ = 0`) and strict monotonicity in `γ`.
2. **Point-Mass Gravitational Lens Vieta & Opposite-Parity Ordering:**
   From `y^2 - u*y - 1 = 0` (`u > 0`), proves `y_+ + y_- = u`, `y_+ * y_- = -1`,
   `(y_+ - y_-)^2 = u^2 + 4`, and strict Einstein-ring straddling `-1 < y_- < 0 < 1 < y_+`.
3. **Paczyński Microlensing Magnification Difference `= 1` & Flux Amplification:**
   Proves `μ_+ - μ_- = 1` identically for every `u > 0`, strict total flux
   amplification `μ_tot = μ_+ + μ_- > 1`, and the exact `u = 1` crossing `5 * μ_tot^2 = 9`.
4. **PPN Mercury Perihelion Precession & Eccentricity Enhancement:**
   Exact `(2 + 2γ - β)/3` collapse to GR at `γ = β = 1` and strict `1/(1 - e^2)`
   elliptical enhancement `Δφ_circ < Δφ_GR`.
5. **Shapiro Radar Time-Delay `2×` Doubling & Light-Deflection Link:**
   Proves `Δt_GR = 2 * Δt_Newt` and the universal `c * Δt_GR = b * α_GR * L` relation.
6. **Physical Einstein-Ring Radius Midpoint Maximum (`2 * D_L = D_S`):**
   Exact SOS certificate `D_S^2 - 4 * D_L * (D_S - D_L) = (D_S - 2 * D_L)^2 ≥ 0`
   proving `R_E^2 ≤ R_{E,max}^2` with equality iff `2 * D_L = D_S`.

Zero `[Field]`, zero `Matrix`, zero `Classical`, zero `ℝ/ℂ/ℚ`, zero `deriv`,
zero `s^2 = q`, zero `nlinarith`, zero `sorry`, zero custom axioms.
-/

namespace QOU.StandardModel.GRLensingEinsteinRingShapiroAndMercuryBridge

/-- **Theorem 1 (PPN Light-Deflection `2×` Spatial-Curvature Doubling).**
In cleared form `c^2 * b * α = (1 + γ) * (2 * G * M)`, GR (`γ = 1`) produces
exactly twice the Newtonian (`γ = 0`) deflection angle (`α_GR = 2 * α_Newt > α_Newt > 0`),
and deflection increases strictly with the PPN curvature parameter `γ`. -/
theorem ppn_light_deflection_gr_doubling_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G M c b gamma1 gamma2 alpha_Newt alpha_GR alpha1 alpha2 : R)
    (hG : 0 < G) (hM : 0 < M) (hc : 0 < c) (hb : 0 < b)
    (hNewt : c ^ 2 * b * alpha_Newt = 2 * G * M)
    (hGR : c ^ 2 * b * alpha_GR = 4 * G * M)
    (hg12 : gamma1 < gamma2)
    (ha1 : c ^ 2 * b * alpha1 = (1 + gamma1) * (2 * G * M))
    (ha2 : c ^ 2 * b * alpha2 = (1 + gamma2) * (2 * G * M)) :
    alpha_GR = 2 * alpha_Newt ∧
    0 < alpha_Newt ∧
    alpha_Newt < alpha_GR ∧
    alpha1 < alpha2 := by
  have hc2 : 0 < c ^ 2 := by rw [sq]; exact mul_pos hc hc
  have hc2b : 0 < c ^ 2 * b := mul_pos hc2 hb
  have h2GM : 0 < 2 * G * M := mul_pos (by linarith) hM
  have hdouble : alpha_GR = 2 * alpha_Newt := by
    have hdiff : (c ^ 2 * b) * (alpha_GR - 2 * alpha_Newt) = 0 := by
      linear_combination hGR - 2 * hNewt
    rcases mul_eq_zero.mp hdiff with h0 | h0
    · linarith
    · linarith
  have hNewt_pos : 0 < alpha_Newt := by
    by_contra hnot
    push_neg at hnot
    have hle : c ^ 2 * b * alpha_Newt ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hc2b) hnot
    linarith
  have ha12 : alpha1 < alpha2 := by
    have hdiff : (c ^ 2 * b) * (alpha2 - alpha1) = (gamma2 - gamma1) * (2 * G * M) := by
      linear_combination ha2 - ha1
    have hrhs : 0 < (gamma2 - gamma1) * (2 * G * M) :=
      mul_pos (sub_pos.mpr hg12) h2GM
    by_contra hnot
    push_neg at hnot
    have hle : (c ^ 2 * b) * (alpha2 - alpha1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hc2b) (sub_nonpos.mpr hnot)
    linarith
  exact ⟨hdouble, hNewt_pos, by linarith, ha12⟩

/-- **Theorem 2 (Point-Mass Lens Equation Vieta Relations & Opposite-Parity Ordering).**
For the normalized point-mass lens equation `y^2 - u*y - 1 = 0` (`y = θ / θ_E`,
`u = β / θ_E > 0`) with distinct roots `y_m < y_p`:
1. Vieta sum `y_p + y_m = u`,
2. Vieta product `y_p * y_m = -1` (opposite parity, `θ_+ θ_- = -θ_E^2`),
3. Exact image separation `(y_p - y_m)^2 = u^2 + 4`,
4. Strict Einstein-ring straddling `-1 < y_m < 0 < 1 < y_p`. -/
theorem point_mass_lens_vieta_and_opposite_parity_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u y_p y_m : R)
    (hu : 0 < u)
    (hlt : y_m < y_p)
    (hp : y_p ^ 2 - u * y_p - 1 = 0)
    (hm : y_m ^ 2 - u * y_m - 1 = 0) :
    y_p + y_m = u ∧
    y_p * y_m = -1 ∧
    (y_p - y_m) ^ 2 = u ^ 2 + 4 ∧
    -1 < y_m ∧ y_m < 0 ∧ 0 < y_p ∧ 1 < y_p := by
  have hdiff_pos : 0 < y_p - y_m := sub_pos.mpr hlt
  have hsum : y_p + y_m = u := by
    have hfac : (y_p - y_m) * (y_p + y_m - u) = 0 := by
      linear_combination hp - hm
    rcases mul_eq_zero.mp hfac with h0 | h0
    · linarith
    · linarith
  have hprod : y_p * y_m = -1 := by
    linear_combination -hp + y_p * hsum
  have hsep : (y_p - y_m) ^ 2 = u ^ 2 + 4 := by
    linear_combination (y_p + y_m + u) * hsum - 4 * hprod
  have hym_neg : y_m < 0 := by
    by_contra hnot
    push_neg at hnot
    have hyp_pos : 0 < y_p := by linarith
    have hge : 0 ≤ y_p * y_m := mul_nonneg (le_of_lt hyp_pos) hnot
    linarith
  have hyp_pos : 0 < y_p := by
    by_contra hnot
    push_neg at hnot
    have hge : 0 ≤ (-y_p) * (-y_m) := mul_nonneg (by linarith) (by linarith)
    have hid : (-y_p) * (-y_m) = y_p * y_m := by ring
    linarith
  have hyp_gt1 : 1 < y_p := by
    have hfac : (y_p - 1) * (y_p + 1) = u * y_p := by
      linear_combination hp
    have huyp : 0 < u * y_p := mul_pos hu hyp_pos
    by_contra hnot
    push_neg at hnot
    have hle : (y_p - 1) * (y_p + 1) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
    linarith
  have hym_gt_m1 : -1 < y_m := by
    have hfac : (1 + y_m) * (1 - y_m) = u * (-y_m) := by
      linear_combination -hm
    have huym : 0 < u * (-y_m) := mul_pos hu (by linarith)
    by_contra hnot
    push_neg at hnot
    have hle : (1 + y_m) * (1 - y_m) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
    linarith
  exact ⟨hsum, hprod, hsep, hym_gt_m1, hym_neg, hyp_pos, hyp_gt1⟩

/-- **Theorem 3 (Paczyński Magnification Difference `= 1`, Flux Amplification & `u = 1` Lock).**
With `D > 0` satisfying `D^2 = u^2 * (u^2 + 4)` (cleared `u * √(u^2 + 4)`), and individual
absolute magnifications `2 * D * μ_+ = (u^2 + 2) + D`, `2 * D * μ_- = (u^2 + 2) - D`,
`μ_tot = μ_+ + μ_-`:
1. Exact difference **`μ_+ - μ_- = 1`** identically for every `u > 0`,
2. Exact gap `(u^2 + 2)^2 - D^2 = 4`, proving `D < u^2 + 2`,
3. Strict positivity `0 < μ_- < μ_+`, `1 < μ_+`, and strict total flux amplification **`1 < μ_tot`**,
4. Exact Einstein-ring crossing benchmark: if `u = 1`, then `5 * μ_tot^2 = 9` (`μ_tot = 3/√5`). -/
theorem paczynski_magnification_difference_one_and_flux_amplification_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u D mu_p mu_m mu_tot : R)
    (hu : 0 < u)
    (hD : 0 < D)
    (hD2 : D ^ 2 = u ^ 2 * (u ^ 2 + 4))
    (hmup : 2 * D * mu_p = (u ^ 2 + 2) + D)
    (hmum : 2 * D * mu_m = (u ^ 2 + 2) - D)
    (htot : mu_tot = mu_p + mu_m) :
    mu_p - mu_m = 1 ∧
    D < u ^ 2 + 2 ∧
    0 < mu_m ∧
    1 < mu_p ∧
    1 < mu_tot ∧
    (u = 1 → 5 * mu_tot ^ 2 = 9) := by
  have h2D : 0 < 2 * D := by linarith
  have hu2 : 0 < u ^ 2 := by rw [sq]; exact mul_pos hu hu
  have hdiff1 : mu_p - mu_m = 1 := by
    have hmul : (2 * D) * (mu_p - mu_m - 1) = 0 := by
      linear_combination hmup - hmum
    rcases mul_eq_zero.mp hmul with h0 | h0
    · linarith
    · linarith
  have hD_lt : D < u ^ 2 + 2 := by
    have hsq : (u ^ 2 + 2 - D) * (u ^ 2 + 2 + D) = 4 := by
      linear_combination -hD2
    by_contra hnot
    push_neg at hnot
    have hle : (u ^ 2 + 2 - D) * (u ^ 2 + 2 + D) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
    linarith
  have hmum_pos : 0 < mu_m := by
    by_contra hnot
    push_neg at hnot
    have hle : 2 * D * mu_m ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2D) hnot
    linarith
  have hmup_gt1 : 1 < mu_p := by linarith
  have htot_gt1 : 1 < mu_tot := by linarith
  refine ⟨hdiff1, hD_lt, hmum_pos, hmup_gt1, htot_gt1, ?_⟩
  intro hu1
  have hDtot : D * mu_tot = u ^ 2 + 2 := by
    have h2 : (2 * D) * mu_tot = 2 * (u ^ 2 + 2) := by
      linear_combination hmup + hmum + 2 * D * htot
    have h2' : 2 * (D * mu_tot - (u ^ 2 + 2)) = 0 := by
      linear_combination h2
    linarith
  have hD2_5 : D ^ 2 = 5 := by
    rw [hu1] at hD2
    linear_combination hD2
  have hDt_3 : D * mu_tot = 3 := by
    rw [hu1] at hDtot
    linear_combination hDtot
  linear_combination -mu_tot ^ 2 * hD2_5 + (D * mu_tot + 3) * hDt_3

/-- **Theorem 4 (PPN Mercury Perihelion Precession & Eccentricity Enhancement).**
From the PPN perihelion precession `3 * c^2 * a * (1 - e^2) * Δφ_PPN = (2 + 2γ - β) * (6πGM)`,
proves exact collapse to GR at `γ = β = 1` (`c^2 * a * (1 - e^2) * Δφ_GR = 6πGM`), exact
eccentricity relation `(1 - e^2) * Δφ_GR = Δφ_circ`, and strict elliptical enhancement
`0 < Δφ_circ < Δφ_GR` whenever `0 < e < 1`. -/
theorem ppn_mercury_perihelion_precession_and_eccentricity_enhancement_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi G M c a e dphi_GR dphi_circ : R)
    (hpi : 0 < pi) (hG : 0 < G) (hM : 0 < M) (hc : 0 < c) (ha : 0 < a)
    (he0 : 0 < e) (he1 : e < 1)
    (hPPN_GR : 3 * c ^ 2 * a * (1 - e ^ 2) * dphi_GR = (2 + 2 * 1 - 1) * (6 * pi * G * M))
    (hcirc : c ^ 2 * a * dphi_circ = 6 * pi * G * M) :
    c ^ 2 * a * (1 - e ^ 2) * dphi_GR = 6 * pi * G * M ∧
    (1 - e ^ 2) * dphi_GR = dphi_circ ∧
    0 < dphi_circ ∧
    dphi_circ < dphi_GR := by
  have hc2 : 0 < c ^ 2 := by rw [sq]; exact mul_pos hc hc
  have hc2a : 0 < c ^ 2 * a := mul_pos hc2 ha
  have h6piGM : 0 < 6 * pi * G * M := mul_pos (mul_pos (by linarith) hG) hM
  have he2_pos : 0 < e ^ 2 := by rw [sq]; exact mul_pos he0 he0
  have h1me2 : 0 < 1 - e ^ 2 := by
    have hfac : (1 - e) * (1 + e) = 1 - e ^ 2 := by ring
    have hp : 0 < (1 - e) * (1 + e) := mul_pos (by linarith) (by linarith)
    linarith
  have hGR : c ^ 2 * a * (1 - e ^ 2) * dphi_GR = 6 * pi * G * M := by
    have h3 : 3 * (c ^ 2 * a * (1 - e ^ 2) * dphi_GR - 6 * pi * G * M) = 0 := by
      linear_combination hPPN_GR
    linarith
  have hrel : (1 - e ^ 2) * dphi_GR = dphi_circ := by
    have hmul : (c ^ 2 * a) * ((1 - e ^ 2) * dphi_GR - dphi_circ) = 0 := by
      linear_combination hGR - hcirc
    rcases mul_eq_zero.mp hmul with h0 | h0
    · linarith
    · linarith
  have hcirc_pos : 0 < dphi_circ := by
    by_contra hnot
    push_neg at hnot
    have hle : c ^ 2 * a * dphi_circ ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hc2a) hnot
    linarith
  have hGR_pos : 0 < dphi_GR := by
    by_contra hnot
    push_neg at hnot
    have hle : (1 - e ^ 2) * dphi_GR ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1me2) hnot
    linarith
  have hlt : dphi_circ < dphi_GR := by
    have hgap : dphi_GR - dphi_circ = e ^ 2 * dphi_GR := by
      linear_combination hrel
    have hpos : 0 < e ^ 2 * dphi_GR := mul_pos he2_pos hGR_pos
    linarith
  exact ⟨hGR, hrel, hcirc_pos, hlt⟩

/-- **Theorem 5 (Shapiro Radar Delay `2×` Doubling & Universal Light-Deflection Link).**
From `c^3 * Δt_Newt = 2 * G * M * L`, `c^3 * Δt_GR = 4 * G * M * L`, and GR light
deflection `c^2 * b * α_GR = 4 * G * M` (`L = ln(4 r_E r_S / b^2) > 0`), proves:
1. Exact GR doubling `Δt_GR = 2 * Δt_Newt`,
2. Strict delay positivity `0 < Δt_Newt < Δt_GR`,
3. Universal `G, M`-free cross-link `c * Δt_GR = b * α_GR * L`. -/
theorem shapiro_radar_delay_positivity_and_gr_doubling_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G M c b L dt_Newt dt_GR alpha_GR : R)
    (hG : 0 < G) (hM : 0 < M) (hc : 0 < c) (hL : 0 < L)
    (hNewt : c ^ 3 * dt_Newt = 2 * G * M * L)
    (hGR : c ^ 3 * dt_GR = 4 * G * M * L)
    (halpha : c ^ 2 * b * alpha_GR = 4 * G * M) :
    dt_GR = 2 * dt_Newt ∧
    0 < dt_Newt ∧
    dt_Newt < dt_GR ∧
    c * dt_GR = b * alpha_GR * L := by
  have hc2 : 0 < c ^ 2 := by rw [sq]; exact mul_pos hc hc
  have hc3 : 0 < c ^ 3 := by
    have h1 : 0 < c ^ 2 * c := mul_pos hc2 hc
    have h2 : c ^ 3 = c ^ 2 * c := by ring
    linarith
  have h2GML : 0 < 2 * G * M * L := mul_pos (mul_pos (by linarith) hM) hL
  have hdouble : dt_GR = 2 * dt_Newt := by
    have hdiff : c ^ 3 * (dt_GR - 2 * dt_Newt) = 0 := by
      linear_combination hGR - 2 * hNewt
    rcases mul_eq_zero.mp hdiff with h0 | h0
    · linarith
    · linarith
  have hNewt_pos : 0 < dt_Newt := by
    by_contra hnot
    push_neg at hnot
    have hle : c ^ 3 * dt_Newt ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hc3) hnot
    linarith
  have hlink : c * dt_GR = b * alpha_GR * L := by
    have hmul : c ^ 2 * (c * dt_GR - b * alpha_GR * L) = 0 := by
      linear_combination hGR - L * halpha
    rcases mul_eq_zero.mp hmul with h0 | h0
    · linarith
    · linarith
  exact ⟨hdouble, hNewt_pos, by linarith, hlink⟩

/-- **Theorem 6 (Physical Einstein-Ring Radius Midpoint Maximum at `2 * D_L = D_S`).**
With physical Einstein radius `c^2 * D_S * R_E^2 = 4 * G * M * D_L * (D_S - D_L)`
and midpoint ceiling `c^2 * R_E_max^2 = G * M * D_S`, proves via exact SOS
`D_S^2 - 4 * D_L * (D_S - D_L) = (D_S - 2 * D_L)^2 ≥ 0`:
1. `0 < R_E^2` for `0 < D_L < D_S`,
2. `R_E^2 ≤ R_E_max^2` universally,
3. Exact equality `R_E^2 = R_E_max^2 ↔ 2 * D_L = D_S`. -/
theorem einstein_ring_radius_midpoint_maximum_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G M c D_L D_S R_E_sq R_E_max_sq : R)
    (hG : 0 < G) (hM : 0 < M) (hc : 0 < c)
    (hDL : 0 < D_L) (hDLS : D_L < D_S)
    (hRE : c ^ 2 * D_S * R_E_sq = 4 * G * M * D_L * (D_S - D_L))
    (hMax : c ^ 2 * R_E_max_sq = G * M * D_S) :
    0 < R_E_sq ∧
    R_E_sq ≤ R_E_max_sq ∧
    (R_E_sq = R_E_max_sq ↔ 2 * D_L = D_S) := by
  have hc2 : 0 < c ^ 2 := by rw [sq]; exact mul_pos hc hc
  have hDS : 0 < D_S := by linarith
  have hc2DS : 0 < c ^ 2 * D_S := mul_pos hc2 hDS
  have hGM : 0 < G * M := mul_pos hG hM
  have hRE_pos : 0 < R_E_sq := by
    have hrhs : 0 < 4 * G * M * D_L * (D_S - D_L) :=
      mul_pos (mul_pos (mul_pos (by linarith) hM) hDL) (sub_pos.mpr hDLS)
    by_contra hnot
    push_neg at hnot
    have hle : c ^ 2 * D_S * R_E_sq ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hc2DS) hnot
    linarith
  have hgap : (c ^ 2 * D_S) * (R_E_max_sq - R_E_sq) = G * M * (D_S - 2 * D_L) ^ 2 := by
    linear_combination D_S * hMax - hRE
  have hsq_nonneg : 0 ≤ (D_S - 2 * D_L) ^ 2 := sq_nonneg (D_S - 2 * D_L)
  have hle_max : R_E_sq ≤ R_E_max_sq := by
    have hrhs : 0 ≤ G * M * (D_S - 2 * D_L) ^ 2 := mul_nonneg (le_of_lt hGM) hsq_nonneg
    by_contra hnot
    push_neg at hnot
    have hneg : (c ^ 2 * D_S) * (R_E_max_sq - R_E_sq) < 0 :=
      mul_neg_of_pos_of_neg hc2DS (sub_neg.mpr hnot)
    linarith
  refine ⟨hRE_pos, hle_max, ?_⟩
  constructor
  · intro heq
    have h0 : G * M * (D_S - 2 * D_L) ^ 2 = 0 := by
      rw [heq, sub_self, mul_zero] at hgap
      linarith
    rcases mul_eq_zero.mp h0 with hgm0 | hsq0
    · linarith
    · have hlin : D_S - 2 * D_L = 0 := by
        rw [sq] at hsq0
        rcases mul_eq_zero.mp hsq0 with h | h <;> exact h
      linarith
  · intro hmid
    have h0 : (c ^ 2 * D_S) * (R_E_max_sq - R_E_sq) = 0 := by
      have hsub : D_S - 2 * D_L = 0 := by linarith
      rw [hsub] at hgap
      linear_combination hgap
    rcases mul_eq_zero.mp h0 with hc0 | hd0
    · linarith
    · linarith

end QOU.StandardModel.GRLensingEinsteinRingShapiroAndMercuryBridge

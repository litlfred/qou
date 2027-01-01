/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import QOU.Observations.ElectronUnitSplit
import QOU.Observations.FiniteJetNormPoleOrder

/-!
# Inhomogeneous Lepton Loop Resolvent, `4₁` Reidemeister Torsion, and Differential QED Shift

Workstream W6 / `Q-Gap-2` (beans `qou-91w7`, `qou-6gf9`, `qou-mk7u`). Formalizes the structural
resolution of the `R = τ_e / ℏ_q²` homogeneous carrier obstruction (`ElectronUnitSplit`,
`FiniteJetNormPoleOrder`, `QVolumeCarrier`) together with exact algebraic tests of the `4₁`
1-loop Reidemeister torsion (`[murakami-h2011]`) and two-term differential radiative shifts.

Every declaration in this module is stated over a generic `[Field K]` or ordered field
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (§7c: zero `ℝ`, zero empirical literals,
zero `sorry`, zero custom axioms).

## Main Results

1. **Homogeneous Pure-Trace Obstruction (`unit_ratio_gt_six`, `unit_ratio_ne_one`,
   `fig8_21_trace`, `tauFigureEight_closed_form`, `homogeneous_trace_ratio_at_one`):**
   - For the 3-strand figure-eight muon braid `β_μ = (σ₀ σ₁⁻¹)²`, the `(2,1)` character is
     `(q - q⁻¹)⁴ + 2(q - q⁻¹)² - 1` (contrasting with `0` on the Hopf electron `σ₀ σ₁ σ₀`),
     giving the exact bar-invariant closed form
     `τ_{4₁}(q) = ((q - q⁻¹)⁴ + 3(q - q⁻¹)² + 1) / (q + q⁻¹)²` with `τ_{4₁}(1) / τ_e(1) = 1/2`
     (pole order `0`).
   - Over any ordered field, `τ_e(q) / ℏ_q² > 6` (hence `τ_e(q) / ℏ_q² ≠ 1`) for **every** `q > 1`,
     and over any field `τ_e(q) / ℏ_q² = 1` forces the monic degree-9 polynomial identity
     `q⁵(q⁴ + 1) - (q - 1)²(q² + 1)² = 0`.

2. **Inhomogeneous Borel-Resummed Loop Resolvent (`InhomogeneousLoopResolvent`):**
   Decomposes `W(X; q) = W_alg(X; q) + ℏ_q⁻² Vol(X) · (1 + c_tors(X) ℏ_q + c₂(X) ℏ_q²)` into:
   - **Toroidal / Zero-Volume Contact Branch (`singPart_eq_zero_of_vol_zero`,
     `eval_eq_wAlg_of_vol_zero`):** when `Vol(e) = 0` (Hopf link or torus link `T(a,b)`), the
     singular saddle cut vanishes identically and `W(e; q) = W_alg(e; q)`.
   - **Hyperbolic / Saddle-Cut Branch (`hbar_sq_mul_eval_sub_vol`, `carrier_ratio_decomp`,
     `carrier_ratio_of_electron_unit_alg`):** when `Vol(μ) ≠ 0`, `ℏ_q² W(μ; q) - Vol(μ)` factors
     explicitly through `ℏ_q`, and normalizing `W_alg` on the `(3)` symmetric electron channel
     (`W_alg(e; q) = 1`, i.e. `Ŵ_alg(X; q) = τ_X(q) / τ_e(q)`) yields leading pole `Vol(μ) / ℏ_q²`
     without `QVolumeCarrier`'s constant-`c` scale drift (`half_div_tauElectron_lt_one`).

3. **Exact `4₁` Riley–Murakami Reidemeister Torsion & Cone Window (`reidemeisterDisc41_eq_wCoord`,
   `riley_longitude_unit_norm_identity`, `reidemeisterTorsionAbsSq_excess_pos`):**
   In terms of the bar-even coordinate `w(m) = m + m⁻¹ - 2 = m ℏ_m²`:
   - `(m + m⁻¹ + 1)(m + m⁻¹ - 3) = (w + 3)(w - 1) = w² + 2w - 3`, taking `-3` at `m = 1`
     (`T_Reid²(1) = -4/3`, untwisted inverse norm `3 = (√3)²`).
   - Riley's longitude eigenvalue satisfies `((m² - m - 2 - m⁻¹ + m⁻²)² - (m - m⁻¹)² Δ_{4₁}(m)) / 4 = 1`
     identically over every field (`char K ≠ 2`), placing `ℓ(m)` on the unit circle across the cone
     window `0 < w(m) < 1` (which covers all `1 < m ≤ 3/2`).
   - Across `0 < w(m) < 1`, the squared torsion magnitude `4 / (-Δ_{4₁}(m))` strictly exceeds its
     `m = 1` value `4/3` (`sign > 0`, opposite to a negative carrier correction).

4. **Two-Term Differential QED Shift & Satellite Additivity (`universal_qed_self_energy_cancels`,
   `differential_two_term_ratio_shift`, `differential_shift_neg_iff`,
   `satellite_torus_volume_eq_companion`):**
   Universal multiplicative self-energy cancels identically in `m_μ / m_e`; a topological two-term
   self-energy `m_ℓ = m_ℓ⁽⁰⁾(1 + ε Σ_ℓ)` shifts `m_μ / m_e` negatively iff `Σ_μ < Σ_e` (mirrored by
   the negative `(2,1)`-channel trace on `4₁` vs `0` on `Hopf`); and zero-volume torus patterns
   contribute zero simplicial volume under additive satellite gluing.

-- Ref: [leitner2026] beans qou-91w7, qou-6gf9, qou-mk7u
-- Ref: [murakami-h2011] H. Murakami, arXiv:1102.3530, Thm. 1.2–1.3 & §4.1–4.2
-- Ref: [andersen-hansen2006] J. E. Andersen, S. K. Hansen, J. Knot Theory Ramifications 15 (2006)
-- Ref: [habiro2004cyclotomic] K. Habiro, Invent. Math. 171 (2008) / RIMS 2004
-- Ref: [ohtsuki2002] T. Ohtsuki, Quantum Invariants, World Scientific 2002
-- Ref: [kashaev1997] R. M. Kashaev, Lett. Math. Phys. 39 (1997) 269–275
-- Ref: [thurston1978] W. P. Thurston, Geometry and Topology of Three-Manifolds, Ch. 6
-/

namespace QOU.Observations.InhomogeneousLeptonLoopResolvent

open QOU.QBeta.WeightSpaceMarkov
open QOU.QBeta.E0WeightCandidates
open QOU.Observations.ElectronUnitSplit
open QOU.Observations.FiniteJetNormPoleOrder

/-! ## Section 1: Pure-Trace Homogeneous Obstruction & `H₃(q)` Figure-Eight Closed Form -/

/-- **Inhomogeneous Borel-resummed loop resolvent**
`W(X; q) = W_alg(X; q) + ℏ_q⁻² Vol(X) · (1 + c_tors(X) ℏ_q + c₂(X) ℏ_q²)` separating:
* `wAlg`: the regular algebraic/contact branch `ℛ_X^reg(q)` (finite at `q = 1`), and
* `singPart`: the hyperbolic Borel saddle-cut branch `ℛ_X^sing(q)` proportional to `Vol(X)`. -/
structure InhomogeneousLoopResolvent (ι K : Type*) where
  /-- Regular rational/Habiro contact branch `W_alg(X; q)`. -/
  wAlg : ι → K → K
  /-- Simplicial / hyperbolic saddle volume `Vol(X)` (`0` on toroidal links). -/
  vol : ι → K
  /-- Subleading 1-loop Reidemeister-torsion / Stokes coefficient `c_tors(X)`. -/
  cTors : ι → K
  /-- Subleading 2-loop asymptotic coefficient `c₂(X)`. -/
  cTwo : ι → K

section RingForm

/-! ### Ring forms

Every algebraic statement of this module over a commutative ring (`q⁻¹ ↦ Ring.inverse q`,
`x / y ↦ x · Ring.inverse y`, `≠ 0 ↦ IsUnit`, `1/2 ↦ ⅟2`).  The field statements in `FieldForm`
are corollaries through the `_eq_R` bridges. -/

variable {K : Type*} [CommRing K]

theorem ringInverse_ringInverse {x : K} (hx : IsUnit x) : Ring.inverse (Ring.inverse x) = x := by
  obtain ⟨u, rfl⟩ := hx
  simp

/-- Convention-D trace of the 3-strand Hopf electron braid, over a ring. -/
noncomputable def tauElectronR (q : K) : K :=
  tauD3R q (q ^ 3) (r21aR q * r21bR q * r21aR q)

/-- `(ρ(σ₀) ρ(σ₁⁻¹))²` over a ring. -/
noncomputable def fig8Mat21R (q : K) :=
  (r21aR q * inv21R q (r21bR q)) ^ 2

/-- Convention-D trace of the 3-strand figure-eight braid, over a ring. -/
noncomputable def tauFigureEightR (q : K) : K :=
  tauD3R q 1 (fig8Mat21R q)

theorem fig8_21_traceR (q : K) (hq : IsUnit q) :
    (fig8Mat21R q).trace = (q - Ring.inverse q) ^ 4 + 2 * (q - Ring.inverse q) ^ 2 - 1 := by
  unfold fig8Mat21R
  rw [inv21R_r21bR, sq]
  simp [r21aR, Matrix.trace_fin_two]
  have e := Ring.mul_inverse_cancel q hq
  generalize Ring.inverse q = i_q at *
  · linear_combination (2*(2*q^2 - 3*q*i_q + 2*i_q^2 - 1)) * e

theorem tauFigureEight_closed_formR (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tauFigureEightR q =
      ((q - Ring.inverse q) ^ 4 + 3 * (q - Ring.inverse q) ^ 2 + 1) *
        Ring.inverse ((q + Ring.inverse q) ^ 2) := by
  have es := Ring.mul_inverse_cancel _ ((isUnit_q_add_inverse q hq hq2).pow 2)
  have e := Ring.mul_inverse_cancel q hq
  unfold tauFigureEightR tauD3R y3R y21R
  rw [fig8_21_traceR q hq]
  generalize Ring.inverse ((q + Ring.inverse q) ^ 2) = S at *
  generalize Ring.inverse q = i_q at *
  linear_combination (-1 : K) * es + 4 * S * e

theorem isUnit_inv_sq_add_one (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    IsUnit (Ring.inverse q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have h : Ring.inverse q ^ 2 + 1 = (q ^ 2 + 1) * Ring.inverse q ^ 2 := by
    linear_combination (-(q * Ring.inverse q + 1)) * e
  rw [h]; exact hq2.mul (hq.ringInverse.pow 2)

theorem tauFigureEight_barR (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tauFigureEightR (Ring.inverse q) = tauFigureEightR q := by
  rw [tauFigureEight_closed_formR _ hq.ringInverse (isUnit_inv_sq_add_one q hq hq2),
    tauFigureEight_closed_formR q hq hq2, ringInverse_ringInverse hq, add_comm (Ring.inverse q) q]
  ring

theorem two_isUnit_one_sq_add_one [Invertible (2 : K)] : IsUnit ((1 : K) ^ 2 + 1) := by
  rw [show (1 : K) ^ 2 + 1 = 2 by norm_num]; exact isUnit_of_invertible _

/-- `τ_e(1) = 1/2` over a ring with `2` invertible. -/
theorem tauElectron_at_oneR [Invertible (2 : K)] : tauElectronR (1 : K) = ⅟2 := by
  unfold tauElectronR
  rw [tau_electronR 1 isUnit_one two_isUnit_one_sq_add_one]
  rw [show ((1 : K) ^ 2 + 1) ^ 2 = 2 ^ 2 by norm_num, ← Ring.inverse_pow,
    Ring.inverse_invertible]
  have ea : (2 : K) * ⅟2 = 1 := mul_invOf_self _
  generalize ⅟(2 : K) = i_a at *
  · linear_combination (i_a) * ea

/-- `τ_{4₁}(1) = 1/4` over a ring with `2` invertible. -/
theorem tauFigureEight_at_oneR [Invertible (2 : K)] : tauFigureEightR (1 : K) = ⅟2 ^ 2 := by
  rw [tauFigureEight_closed_formR 1 isUnit_one two_isUnit_one_sq_add_one, Ring.inverse_one]
  rw [show ((1 : K) + 1) ^ 2 = 2 ^ 2 by norm_num, ← Ring.inverse_pow, Ring.inverse_invertible]
  ring

/-- `τ_{4₁}(1) / τ_e(1) = 1/2` over a ring with `2` invertible. -/
theorem homogeneous_trace_ratio_at_oneR [Invertible (2 : K)] :
    tauFigureEightR (1 : K) * Ring.inverse (tauElectronR (1 : K)) = ⅟2 := by
  rw [tauFigureEight_at_oneR, tauElectron_at_oneR, Ring.inverse_invertible, invOf_invOf]
  have ea : (2 : K) * ⅟2 = 1 := mul_invOf_self _
  linear_combination ⅟(2 : K) * ea

/-- `R(q) = τ_e(q)/ℏ_q² = 1` forces `q⁵(q⁴ + 1) - (q - 1)²(q² + 1)² = 0`, over a ring. -/
theorem unit_ratio_eq_one_poly_obstructionR (q : K) (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (hq2 : IsUnit (q ^ 2 + 1)) (heq : tauElectronR q * Ring.inverse (hbarQR q ^ 2) = 1) :
    q ^ 5 * (q ^ 4 + 1) - (q - 1) ^ 2 * (q ^ 2 + 1) ^ 2 = 0 := by
  have hh := Ring.mul_inverse_cancel _ ((isUnit_hbarQR q hq hq1).pow 2)
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (hq2.pow 2)
  unfold tauElectronR at heq
  rw [tau_electronR q hq hq2] at heq
  generalize Ring.inverse (hbarQR q ^ 2) = H at *
  unfold hbarQR QStep.stepBwd at hh
  generalize Ring.inverse ((q ^ 2 + 1) ^ 2) = T at *
  generalize Ring.inverse q = i_q at *
  linear_combination (q ^ 2 * (q ^ 2 + 1) ^ 2 * (1 - i_q) ^ 2) * heq
    - (q ^ 2 * (q ^ 3 * (q ^ 4 + 1)) * (1 - i_q) ^ 2 * H) * e2
    - (q ^ 2 * (q ^ 3 * (q ^ 4 + 1))) * hh - ((q ^ 2 + 1) ^ 2 * (2 * q - 1 - q * i_q)) * e

/-- Bar-even meridian coordinate `w(m) = m + m⁻¹ - 2`, over a ring. -/
noncomputable def wCoordR (m : K) : K := m + Ring.inverse m - 2

theorem wCoord_eq_mul_hbar_sqR (m : K) (hm : IsUnit m) : wCoordR m = m * hbarQR m ^ 2 := by
  unfold wCoordR hbarQR QStep.stepBwd
  linear_combination (2 - Ring.inverse m) * Ring.mul_inverse_cancel m hm

theorem wCoord_bar_invR (m : K) (hm : IsUnit m) : wCoordR (Ring.inverse m) = wCoordR m := by
  unfold wCoordR
  rw [ringInverse_ringInverse hm]
  ring

/-- `Δ_{4₁}(m) = (m + m⁻¹ + 1)(m + m⁻¹ - 3)` over a ring. -/
noncomputable def reidemeisterDisc41R (m : K) : K :=
  (m + Ring.inverse m + 1) * (m + Ring.inverse m - 3)

/-- `T_Reid(m)² = 4 / Δ_{4₁}(m)` over a ring. -/
noncomputable def reidemeisterTorsionSq41R (m : K) : K :=
  4 * Ring.inverse (reidemeisterDisc41R m)

theorem reidemeisterDisc41_eq_wCoordR (m : K) :
    reidemeisterDisc41R m = (wCoordR m + 3) * (wCoordR m - 1) ∧
      reidemeisterDisc41R m = wCoordR m ^ 2 + 2 * wCoordR m - 3 := by
  unfold reidemeisterDisc41R wCoordR
  exact ⟨by ring, by ring⟩

theorem reidemeisterDisc41_bar_invR (m : K) (hm : IsUnit m) :
    reidemeisterDisc41R (Ring.inverse m) = reidemeisterDisc41R m := by
  rw [(reidemeisterDisc41_eq_wCoordR _).1, (reidemeisterDisc41_eq_wCoordR m).1,
    wCoord_bar_invR m hm]

/-- `Δ_{4₁}(1) = -3` and `T_Reid(1)² = -4/3`, over a ring with `3` invertible. -/
theorem reidemeisterDisc41_at_oneR [Invertible (3 : K)] :
    reidemeisterDisc41R (1 : K) = -3 ∧ reidemeisterTorsionSq41R (1 : K) = -4 * ⅟3 := by
  have hd : reidemeisterDisc41R (1 : K) = -3 := by
    unfold reidemeisterDisc41R; rw [Ring.inverse_one]; norm_num
  refine ⟨hd, ?_⟩
  unfold reidemeisterTorsionSq41R
  rw [hd]
  have h : Ring.inverse (-3 : K) = -⅟3 := by
    have e3 : (3 : K) * ⅟3 = 1 := mul_invOf_self _
    have h1 : (-3 : K) * -⅟3 = 1 := by linear_combination e3
    exact Ring.inverse_unit ⟨_, _, h1, by rw [mul_comm]; exact h1⟩
  rw [h]; ring

/-- Riley–Murakami `4₁` longitude unit-norm identity over a ring with `2` invertible. -/
theorem riley_longitude_unit_norm_identityR [Invertible (2 : K)] (m : K) (hm : IsUnit m) :
    ((m ^ 2 - m - 2 - Ring.inverse m + Ring.inverse m ^ 2) ^ 2 -
        (m - Ring.inverse m) ^ 2 * reidemeisterDisc41R m) * Ring.inverse 4 = 1 := by
  have h4 : Ring.inverse (4 : K) = ⅟2 ^ 2 := by
    rw [show (4 : K) = 2 ^ 2 by norm_num, ← Ring.inverse_pow, Ring.inverse_invertible]
  rw [h4]
  unfold reidemeisterDisc41R
  have e := Ring.mul_inverse_cancel m hm
  have ea : (2 : K) * ⅟2 = 1 := mul_invOf_self _
  generalize Ring.inverse m = i_m at *
  generalize ⅟(2 : K) = i_a at *
  · linear_combination (m*i_m - 4*m*i_a^2 - 4*i_m*i_a^2 - 4*i_a^2 + 1) * e + (m^2*i_m^2*(2*i_a
      + 1)) * ea

/-- Universal multiplicative QED self-energy cancels in `m_μ / m_e`, over a ring. -/
theorem universal_qed_self_energy_cancelsR (me0 mmu0 δ : K) (hδ : IsUnit (1 + δ)) :
    (mmu0 * (1 + δ)) * Ring.inverse (me0 * (1 + δ)) = mmu0 * Ring.inverse me0 := by
  rw [Ring.mul_inverse_rev]
  linear_combination (mmu0 * Ring.inverse me0) * Ring.mul_inverse_cancel _ hδ

/-- Exact differential two-term radiative shift, over a ring. -/
theorem differential_two_term_ratio_shiftR (me0 mmu0 ε se smu : K)
    (hden : IsUnit (1 + ε * se)) :
    (mmu0 * (1 + ε * smu)) * Ring.inverse (me0 * (1 + ε * se)) - mmu0 * Ring.inverse me0 =
      (mmu0 * Ring.inverse me0) * (ε * (smu - se) * Ring.inverse (1 + ε * se)) := by
  rw [Ring.mul_inverse_rev]
  have ed := Ring.mul_inverse_cancel _ hden
  generalize Ring.inverse (1 + ε * se) = D at *
  generalize Ring.inverse me0 = M at *
  linear_combination (mmu0 * M) * ed

/-- `ℏ_q⁻²` over a ring. -/
noncomputable def hbarInvSqR (q : K) : K := Ring.inverse (hbarQR q ^ 2)

/-- Satellite zero-volume pattern identity, over a ring. -/
theorem satellite_torus_volume_eq_companionR (volSat volPattern volCompanion q : K)
    (hadd : volSat = volPattern + volCompanion) (hpat : volPattern = 0) :
    volSat = volCompanion ∧ hbarInvSqR q * volSat = hbarInvSqR q * volCompanion := by
  rw [hadd, hpat, zero_add]
  exact ⟨rfl, rfl⟩

namespace InhomogeneousLoopResolvent

variable {ι : Type*}

/-- Singular saddle-cut branch `ℏ_q⁻² Vol(X) (1 + c_tors ℏ_q + c₂ ℏ_q²)`, over a ring. -/
noncomputable def singPartR (R : InhomogeneousLoopResolvent ι K) (X : ι) (q : K) : K :=
  hbarInvSqR q * R.vol X * (1 + R.cTors X * hbarQR q + R.cTwo X * hbarQR q ^ 2)

/-- Full loop functional `W(X; q)` over a ring. -/
noncomputable def evalR (R : InhomogeneousLoopResolvent ι K) (X : ι) (q : K) : K :=
  R.wAlg X q + R.singPartR X q

theorem singPartR_eq_zero_of_vol_zero (R : InhomogeneousLoopResolvent ι K) {e : ι}
    (hve : R.vol e = 0) (q : K) : R.singPartR e q = 0 := by
  unfold singPartR
  rw [hve, mul_zero, zero_mul]

theorem evalR_eq_wAlg_of_vol_zero (R : InhomogeneousLoopResolvent ι K) {e : ι}
    (hve : R.vol e = 0) (q : K) : R.evalR e q = R.wAlg e q := by
  unfold evalR
  rw [R.singPartR_eq_zero_of_vol_zero hve q, add_zero]

theorem hbar_sq_mul_evalR_sub_vol (R : InhomogeneousLoopResolvent ι K) (X : ι)
    {q : K} (hh : IsUnit (hbarQR q)) :
    hbarQR q ^ 2 * R.evalR X q - R.vol X =
      hbarQR q * (R.vol X * R.cTors X + hbarQR q * (R.wAlg X q + R.vol X * R.cTwo X)) := by
  have e := Ring.mul_inverse_cancel _ (hh.pow 2)
  unfold evalR singPartR hbarInvSqR
  generalize Ring.inverse (hbarQR q ^ 2) = H at *
  generalize hbarQR q = h at *
  linear_combination (R.vol X * (1 + R.cTors X * h + R.cTwo X * h ^ 2)) * e

theorem carrier_ratio_decompR (R : InhomogeneousLoopResolvent ι K) {e mu : ι} {q : K}
    (hve : R.vol e = 0) :
    R.evalR mu q * Ring.inverse (R.evalR e q) =
      R.wAlg mu q * Ring.inverse (R.wAlg e q) +
        Ring.inverse (R.wAlg e q) * (hbarInvSqR q * R.vol mu *
          (1 + R.cTors mu * hbarQR q + R.cTwo mu * hbarQR q ^ 2)) := by
  rw [R.evalR_eq_wAlg_of_vol_zero hve q]
  unfold evalR singPartR
  ring

theorem carrier_ratio_of_electron_unit_algR (R : InhomogeneousLoopResolvent ι K) {e mu : ι}
    {q : K} (hh : IsUnit (hbarQR q)) (hve : R.vol e = 0) (hwe : R.wAlg e q = 1) :
    R.evalR mu q * Ring.inverse (R.evalR e q) - hbarInvSqR q * R.vol mu =
      R.wAlg mu q + Ring.inverse (hbarQR q) * R.vol mu * R.cTors mu + R.vol mu * R.cTwo mu := by
  rw [R.carrier_ratio_decompR hve, hwe, Ring.inverse_one]
  have e1 := Ring.mul_inverse_cancel _ hh
  unfold hbarInvSqR
  rw [← Ring.inverse_pow]
  generalize Ring.inverse (hbarQR q) = I at *
  generalize hbarQR q = h at *
  linear_combination (R.vol mu * R.cTors mu * I + R.vol mu * R.cTwo mu * (I * h + 1)) * e1

end InhomogeneousLoopResolvent

end RingForm

section RingFormOrdered

/-! ### Ordered ring forms

Over a strict ordered commutative ring; the unit hypotheses are automatic over an ordered field. -/

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem ringInverse_pos_of_pos {x : K} (hu : IsUnit x) (hx : 0 < x) : 0 < Ring.inverse x := by
  have e := Ring.mul_inverse_cancel x hu
  by_contra h
  push_neg at h
  have : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx.le h
  linarith

/-- `6 < τ_e(q)/ℏ_q²` for every `q > 1`, over a strict ordered ring with `2` invertible. -/
theorem unit_ratio_gt_sixR [Invertible (2 : K)] {q : K} (hq : 1 < q) (hqu : IsUnit q)
    (hq1u : IsUnit (q - 1)) (hq2u : IsUnit (q ^ 2 + 1)) :
    6 < tauElectronR q * Ring.inverse (hbarQR q ^ 2) := by
  have hq0 : 0 < q := by linarith
  have hsub : 0 < q - 1 := sub_pos.mpr hq
  unfold tauElectronR
  rw [unit_ratio_splitR q hqu hq1u hq2u]
  have ha : 0 < ⅟(2 : K) := invOf_pos.mpr two_pos
  have ea : (2 : K) * ⅟2 = 1 := mul_invOf_self _
  have hT : 0 < Ring.inverse ((q ^ 2 + 1) ^ 2) :=
    ringInverse_pos_of_pos (hq2u.pow 2) (by positivity)
  have hterm2 : 0 < q ^ 5 * (q + 1) ^ 2 * (⅟2 * Ring.inverse ((q ^ 2 + 1) ^ 2)) := by positivity
  -- `ℏ_q⁻² = q² / (q − 1)²`
  have eD := Ring.mul_inverse_cancel _ (hq1u.pow 2)
  have hD : 0 < Ring.inverse ((q - 1) ^ 2) := ringInverse_pos_of_pos (hq1u.pow 2) (by positivity)
  have e := Ring.mul_inverse_cancel q hqu
  have hH : Ring.inverse (hbarQR q ^ 2) = q ^ 2 * Ring.inverse ((q - 1) ^ 2) := by
    have h1 : hbarQR q ^ 2 * (q ^ 2 * Ring.inverse ((q - 1) ^ 2)) = 1 := by
      unfold hbarQR QStep.stepBwd
      generalize Ring.inverse ((q - 1) ^ 2) = D at *
      generalize Ring.inverse q = i_q at *
      linear_combination eD - (D * (2 * q - 1 - q * i_q)) * e
    exact Ring.inverse_unit ⟨_, _, h1, by rw [mul_comm]; exact h1⟩
  rw [hH]
  have hpoly : 0 < q ^ 5 - 12 * (q - 1) ^ 2 := by
    have hdiff : q ^ 5 - 12 * (q - 1) ^ 2 =
        1 + (q - 1) * (4 + (q - 2) ^ 2 + 9 * (q - 1) ^ 2) + 5 * (q - 1) ^ 4 + (q - 1) ^ 5 := by
      ring
    rw [hdiff]; positivity
  have hterm1 : q ^ 3 * (⅟2 * (q ^ 2 * Ring.inverse ((q - 1) ^ 2))) - 6 =
      ⅟2 * Ring.inverse ((q - 1) ^ 2) * (q ^ 5 - 12 * (q - 1) ^ 2) := by
    linear_combination (6 * Ring.inverse ((q - 1) ^ 2) * (q - 1) ^ 2) * ea + 6 * eD
  have : 0 < ⅟2 * Ring.inverse ((q - 1) ^ 2) * (q ^ 5 - 12 * (q - 1) ^ 2) :=
    mul_pos (mul_pos ha hD) hpoly
  linarith

/-- `τ_{4₁}(q) > 0` for a unit `q` with `q² + 1` a unit, over a strict ordered ring. -/
theorem tauFigureEight_posR {q : K} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    0 < tauFigureEightR q := by
  rw [tauFigureEight_closed_formR q hq hq2]
  have hs := isUnit_q_add_inverse q hq hq2
  have hden : 0 < (q + Ring.inverse q) ^ 2 := by
    have hne : q + Ring.inverse q ≠ 0 := fun h => not_isUnit_zero (h ▸ hs)
    exact lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hne))
  have hnum : 0 < (q - Ring.inverse q) ^ 4 + 3 * (q - Ring.inverse q) ^ 2 + 1 := by positivity
  exact mul_pos hnum (ringInverse_pos_of_pos (hs.pow 2) hden)

/-- `(1/2)/τ_e(q) < 1` for every `q > 1`, over a strict ordered ring with `2` invertible. -/
theorem half_div_tauElectron_lt_oneR [Invertible (2 : K)] {q : K} (hq : 1 < q) (hqu : IsUnit q)
    (hq2u : IsUnit (q ^ 2 + 1)) :
    ⅟2 * Ring.inverse (tauElectronR q) < 1 := by
  by_cases htu : IsUnit (tauElectronR q)
  swap
  · rw [Ring.inverse_non_unit _ htu, mul_zero]; exact one_pos
  have hq0 : 0 < q := by linarith
  have ha : 0 < ⅟(2 : K) := invOf_pos.mpr two_pos
  have ea : (2 : K) * ⅟2 = 1 := mul_invOf_self _
  have hte : tauElectronR q =
      q ^ 3 * (⅟2 + (q - Ring.inverse q) ^ 2 * (⅟2 * Ring.inverse ((q + Ring.inverse q) ^ 2))) := by
    unfold tauElectronR
    rw [tau_electron_eq_framing_mul_y3R q hqu, y3_splitR q hqu hq2u]
  have hs := isUnit_q_add_inverse q hqu hq2u
  have hden : 0 < (q + Ring.inverse q) ^ 2 := by
    have hne : q + Ring.inverse q ≠ 0 := fun h => not_isUnit_zero (h ▸ hs)
    exact lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hne))
  have hrem : 0 ≤ (q - Ring.inverse q) ^ 2 * (⅟2 * Ring.inverse ((q + Ring.inverse q) ^ 2)) :=
    mul_nonneg (sq_nonneg _) (mul_nonneg ha.le (ringInverse_pos_of_pos (hs.pow 2) hden).le)
  have hq3 : 1 < q ^ 3 := by
    have hfac : q ^ 3 - 1 = (q - 1) * (q ^ 2 + q + 1) := by ring
    have : 0 < q ^ 3 - 1 := by rw [hfac]; have := sub_pos.mpr hq; positivity
    linarith
  have hgt : ⅟2 < tauElectronR q := by rw [hte]; nlinarith
  have htpos : 0 < tauElectronR q := by linarith
  have et := Ring.mul_inverse_cancel _ htu
  have hip := ringInverse_pos_of_pos htu htpos
  nlinarith

/-- Every `m ∈ (1, 3/2]` lies in the cone window `0 < w(m) < 1`, over a strict ordered ring. -/
theorem wCoord_in_cone_of_le_three_halvesR {m : K} (hm1 : 1 < m) (hmu : IsUnit m)
    (hm32 : 2 * m ≤ 3) : 0 < wCoordR m ∧ wCoordR m < 1 := by
  have hm0 : 0 < m := by linarith
  have e := Ring.mul_inverse_cancel m hmu
  have hi := ringInverse_pos_of_pos hmu hm0
  have hw_eq : wCoordR m = (m - 1) ^ 2 * Ring.inverse m := by
    unfold wCoordR
    linear_combination (2 - m) * e
  rw [hw_eq]
  have hsub : 0 < m - 1 := sub_pos.mpr hm1
  refine ⟨by positivity, ?_⟩
  have hlt : (m - 1) ^ 2 < m := by nlinarith
  have : (m - 1) ^ 2 * Ring.inverse m < m * Ring.inverse m :=
    mul_lt_mul_of_pos_right hlt hi
  linarith

/-- On the cone window `0 < w(m) < 1`: `-3 < Δ_{4₁}(m) < 0`, over a strict ordered ring. -/
theorem reidemeisterDisc41_bounds_of_coneR {m : K} (hw0 : 0 < wCoordR m) (hw1 : wCoordR m < 1) :
    -3 < reidemeisterDisc41R m ∧ reidemeisterDisc41R m < 0 := by
  have hdisc := (reidemeisterDisc41_eq_wCoordR m).2
  have hneg : reidemeisterDisc41R m < 0 := by
    rw [(reidemeisterDisc41_eq_wCoordR m).1]
    exact mul_neg_of_pos_of_neg (by linarith) (by linarith)
  have hgt : -3 < reidemeisterDisc41R m := by rw [hdisc]; nlinarith
  exact ⟨hgt, hneg⟩

/-- On the cone window, `4/(-Δ)` exceeds its `m = 1` value `4/3` (stated as `3/(-Δ) − 1 > 0`). -/
theorem reidemeisterTorsionAbsSq_excess_posR {m : K} (hw0 : 0 < wCoordR m) (hw1 : wCoordR m < 1)
    (hdu : IsUnit (reidemeisterDisc41R m)) :
    0 < 3 * Ring.inverse (-reidemeisterDisc41R m) - 1 := by
  obtain ⟨hgt, hneg⟩ := reidemeisterDisc41_bounds_of_coneR hw0 hw1
  have hu : IsUnit (-reidemeisterDisc41R m) := hdu.neg
  have e := Ring.mul_inverse_cancel _ hu
  have hi := ringInverse_pos_of_pos hu (by linarith)
  have h : 3 * Ring.inverse (-reidemeisterDisc41R m) - 1 =
      Ring.inverse (-reidemeisterDisc41R m) * (3 + reidemeisterDisc41R m) := by
    linear_combination e
  rw [h]
  exact mul_pos hi (by linarith)

/-- Sign selection rule for the two-term radiative shift, over a strict ordered ring. -/
theorem differential_shift_neg_iffR {me0 mmu0 ε se smu : K}
    (hme0 : 0 < me0) (hmmu0 : 0 < mmu0) (hε : 0 < ε) (hden : 0 < 1 + ε * se)
    (hmu : IsUnit me0) (hdu : IsUnit (1 + ε * se)) :
    (mmu0 * (1 + ε * smu)) * Ring.inverse (me0 * (1 + ε * se)) < mmu0 * Ring.inverse me0 ↔
      smu < se := by
  have hdiff := differential_two_term_ratio_shiftR me0 mmu0 ε se smu hdu
  have hr0 : 0 < mmu0 * Ring.inverse me0 := mul_pos hmmu0 (ringInverse_pos_of_pos hmu hme0)
  have hD := ringInverse_pos_of_pos hdu hden
  constructor
  · intro hlt
    by_contra hge
    push_neg at hge
    have hnn : 0 ≤ (mmu0 * Ring.inverse me0) * (ε * (smu - se) * Ring.inverse (1 + ε * se)) :=
      mul_nonneg hr0.le (mul_nonneg (mul_nonneg hε.le (sub_nonneg.mpr hge)) hD.le)
    linarith
  · intro hlt
    have hnum : ε * (smu - se) < 0 := mul_neg_of_pos_of_neg hε (sub_neg.mpr hlt)
    have hprod : (mmu0 * Ring.inverse me0) * (ε * (smu - se) * Ring.inverse (1 + ε * se)) < 0 :=
      mul_neg_of_pos_of_neg hr0 (mul_neg_of_neg_of_pos hnum hD)
    linarith

/-- Figure-eight `(2,1)` trace is below the electron's on `1 < q ≤ 5/4`, over a strict ordered
ring (the bound stated as `4 q ≤ 5`). -/
theorem fig8_21_trace_neg_of_le_five_fourthsR {q : K} (hq1 : 1 < q) (hqu : IsUnit q)
    (hq54 : 4 * q ≤ 5) :
    (fig8Mat21R q).trace < (r21aR q * r21bR q * r21aR q).trace := by
  have hq0 : 0 < q := by linarith
  rw [fig8_21_traceR q hqu, electron_21_trace_zeroR q hqu]
  have e := Ring.mul_inverse_cancel q hqu
  have hi := ringInverse_pos_of_pos hqu hq0
  set i := Ring.inverse q
  have hi1 : i < 1 := by nlinarith
  have hh_pos : 0 < q - i := by linarith
  -- `20 (q − q⁻¹) ≤ 9`: multiply by `q > 0`, `20 q² − 9 q − 20 ≤ 0` on `[1, 5/4]`.
  have hh_le : 20 * (q - i) ≤ 9 := by
    have hq' : 20 * q ^ 2 - 9 * q - 20 ≤ 0 := by nlinarith
    have hmul : (20 * (q - i) - 9) * q = 20 * q ^ 2 - 9 * q - 20 := by
      linear_combination (-20 : K) * e
    nlinarith
  have hh2 : 400 * (q - i) ^ 2 ≤ 81 := by nlinarith
  nlinarith [sq_nonneg (q - i)]

end RingFormOrdered

section FieldForm

/-! ### Ring-inverse aliases and corollaries

Each statement below is the `Ring.inverse` form over `[CommRing K]` corresponding to its `R`-suffixed
ring form above. The ordered statements carry `[LinearOrder K] [IsStrictOrderedRing K]` themselves. -/

variable {ι K : Type*} [CommRing K]

/-- Convention-D trace `τ_e(q) = τ_D(σ₀ σ₁ σ₀)` of the 3-strand Hopf electron braid. -/
noncomputable def tauElectron (q : K) : K :=
  tauElectronR q

theorem tauElectron_eq_R (q : K) : tauElectron q = tauElectronR q := rfl

/-- The `(2,1)` representation matrix `(ρ(σ₀) ρ(σ₁⁻¹))²` of the figure-eight braid `(σ₀ σ₁⁻¹)²`. -/
noncomputable def fig8Mat21 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  fig8Mat21R q

theorem fig8Mat21_eq_R (q : K) : fig8Mat21 q = fig8Mat21R q := rfl

/-- Convention-D trace `τ_{4₁}(q) = τ_D((σ₀ σ₁⁻¹)²)` of the 3-strand figure-eight braid
(writhe `0`, so the `(3)` character is `1`). -/
noncomputable def tauFigureEight (q : K) : K :=
  tauFigureEightR q

theorem tauFigureEight_eq_R (q : K) : tauFigureEight q = tauFigureEightR q := rfl

theorem hbarInvSq_eq_R (q : K) : hbarInvSq q = hbarInvSqR q := rfl

/-- Exact `(2,1)` character of `(σ₀ σ₁⁻¹)²`: `(q - q⁻¹)⁴ + 2(q - q⁻¹)² - 1`, non-vanishing at
`q = 1` (`-1`), in contrast to `electron_21_trace_zero` (`0` on `σ₀ σ₁ σ₀`). -/
theorem fig8_21_trace (q : K) (hq : IsUnit q) :
    (fig8Mat21 q).trace = (q - Ring.inverse q) ^ 4 + 2 * (q - Ring.inverse q) ^ 2 - 1 :=
  fig8_21_traceR q hq

/-- Exact closed form `τ_{4₁}(q) = ((q - q⁻¹)⁴ + 3(q - q⁻¹)² + 1) · ((q + q⁻¹)²)⁻¹`. -/
theorem tauFigureEight_closed_form (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tauFigureEight q =
      ((q - Ring.inverse q) ^ 4 + 3 * (q - Ring.inverse q) ^ 2 + 1) *
        Ring.inverse ((q + Ring.inverse q) ^ 2) :=
  tauFigureEight_closed_formR q hq hq2

/-- **Amphichiral bar-invariance of `τ_{4₁}(q)`:** `τ_{4₁}(q⁻¹) = τ_{4₁}(q)`. -/
theorem tauFigureEight_bar (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tauFigureEight (Ring.inverse q) = tauFigureEight q :=
  tauFigureEight_barR q hq hq2

private theorem invOf_eq_ringInv {a : K} (ha : IsUnit a) [Invertible a] :
    ⅟a = Ring.inverse a := by
  rw [← one_mul (Ring.inverse a), ← invOf_mul_self a, mul_assoc,
    Ring.mul_inverse_cancel a ha, mul_one]

/-- Classical `q = 1` value of the Hopf electron trace: `τ_e(1) = 1/2`. -/
theorem tauElectron_at_one (h2 : IsUnit (2 : K)) :
    tauElectron (1 : K) = Ring.inverse 2 := by
  let : Invertible (2 : K) := h2.invertible
  simpa only [tauElectron_eq_R, invOf_eq_ringInv h2] using tauElectron_at_oneR (K := K)

/-- Classical `q = 1` value of the figure-eight trace: `τ_{4₁}(1) = 1/4`. -/
theorem tauFigureEight_at_one (h2 : IsUnit (2 : K)) :
    tauFigureEight (1 : K) = Ring.inverse 4 := by
  let : Invertible (2 : K) := h2.invertible
  have h := tauFigureEight_at_oneR (K := K)
  rw [tauFigureEight_eq_R, h, invOf_eq_ringInv h2, show (4 : K) = 2 ^ 2 by norm_num,
    Ring.inverse_pow]

/-- **Pole-order-zero homogeneous trace ratio at `q = 1`:** `τ_{4₁}(1) · τ_e(1)⁻¹ = 1/2`, matching
`FiniteJetNormPoleOrder.no_laurent_trace_ratio_pole_at_one`. -/
theorem homogeneous_trace_ratio_at_one (h2 : IsUnit (2 : K)) :
    tauFigureEight (1 : K) * Ring.inverse (tauElectron (1 : K)) = Ring.inverse 2 := by
  let : Invertible (2 : K) := h2.invertible
  simpa only [tauFigureEight_eq_R, tauElectron_eq_R, invOf_eq_ringInv h2] using
    homogeneous_trace_ratio_at_oneR (K := K)

/-- **Generic-ring polynomial obstruction to `R(q) = τ_e(q) · (ℏ_q²)⁻¹ = 1`:**
equality at unit `q, q - 1, q² + 1` forces `q⁵(q⁴ + 1) - (q - 1)²(q² + 1)² = 0`. -/
theorem unit_ratio_eq_one_poly_obstruction (q : K) (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (hq2 : IsUnit (q ^ 2 + 1)) (heq : tauElectron q * Ring.inverse (hbarQ q ^ 2) = 1) :
    q ^ 5 * (q ^ 4 + 1) - (q - 1) ^ 2 * (q ^ 2 + 1) ^ 2 = 0 :=
  unit_ratio_eq_one_poly_obstructionR q hq hq1 hq2 heq

/-- **Universal lower bound on the electron unit ratio (`q > 1`):** for **every** `q > 1` in any
strict ordered commutative ring with `2, q, q - 1, q² + 1` units, `6 < τ_e(q) · (ℏ_q²)⁻¹`. -/
theorem unit_ratio_gt_six [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) (h2 : IsUnit (2 : K)) (huq : IsUnit q)
    (hq1 : IsUnit (q - 1)) (hq2 : IsUnit (q ^ 2 + 1)) :
    6 < tauElectron q * Ring.inverse (hbarQ q ^ 2) := by
  let : Invertible (2 : K) := h2.invertible
  exact unit_ratio_gt_sixR hq huq hq1 hq2

/-- **Universal homogeneous obstruction (`R(q) ≠ 1`):** `τ_e(q) · (ℏ_q²)⁻¹ ≠ 1` for every `q > 1`. -/
theorem unit_ratio_ne_one [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) (h2 : IsUnit (2 : K)) (huq : IsUnit q)
    (hq1 : IsUnit (q - 1)) (hq2 : IsUnit (q ^ 2 + 1)) :
    tauElectron q * Ring.inverse (hbarQ q ^ 2) ≠ 1 := by
  have h6 := unit_ratio_gt_six hq h2 huq hq1 hq2
  linarith

/-- Strict positivity of `τ_{4₁}(q)` across all units `q` (with `q² + 1` a unit) in any strict
ordered commutative ring. -/
theorem tauFigureEight_pos [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    0 < tauFigureEight q :=
  tauFigureEight_posR hq hq2

/-! ## Section 2: Inhomogeneous Habiro–Ohtsuki / Makeenko–Migdal Loop Resolvent -/

namespace InhomogeneousLoopResolvent

/-- Singular saddle-cut branch `ℛ_X^sing(q) = ℏ_q⁻² Vol(X) · (1 + c_tors(X) ℏ_q + c₂(X) ℏ_q²)`. -/
noncomputable def singPart (R : InhomogeneousLoopResolvent ι K) (X : ι) (q : K) : K :=
  R.singPartR X q

theorem singPart_eq_R (R : InhomogeneousLoopResolvent ι K) (X : ι) (q : K) :
    R.singPart X q = R.singPartR X q := rfl

/-- Full inhomogeneous loop functional `W(X; q) = ℛ_X^reg(q) + ℛ_X^sing(q)`. -/
noncomputable def eval (R : InhomogeneousLoopResolvent ι K) (X : ι) (q : K) : K :=
  R.evalR X q

theorem eval_eq_R (R : InhomogeneousLoopResolvent ι K) (X : ι) (q : K) :
    R.eval X q = R.evalR X q := rfl

/-- **Toroidal / Zero-Volume Contact Branch (singular vanishing):** on any zero-volume knot or link
(`Vol(e) = 0`, including the Hopf link and torus links `T(a,b)`), `ℛ_e^sing(q) = 0` identically. -/
theorem singPart_eq_zero_of_vol_zero (R : InhomogeneousLoopResolvent ι K) {e : ι}
    (hve : R.vol e = 0) (q : K) :
    R.singPart e q = 0 :=
  R.singPartR_eq_zero_of_vol_zero hve q

/-- **Toroidal / Zero-Volume Contact Branch (exact reduction):** when `Vol(e) = 0`, the resolvent
reduces identically to its regular algebraic branch `W(e; q) = W_alg(e; q)`. -/
theorem eval_eq_wAlg_of_vol_zero (R : InhomogeneousLoopResolvent ι K) {e : ι}
    (hve : R.vol e = 0) (q : K) :
    R.eval e q = R.wAlg e q :=
  R.evalR_eq_wAlg_of_vol_zero hve q

/-- **Hyperbolic / Saddle-Cut Branch (`O(ℏ_q)` asymptotic factorization):** for unit `ℏ_q`,
`ℏ_q² W(X; q) - Vol(X) = ℏ_q · (Vol(X) c_tors(X) + ℏ_q (W_alg(X; q) + Vol(X) c₂(X)))`, proving
purely algebraically that `ℏ_q² W(X; q)` recovers `Vol(X)` up to an explicit `ℏ_q`-multiple. -/
theorem hbar_sq_mul_eval_sub_vol (R : InhomogeneousLoopResolvent ι K) (X : ι)
    {q : K} (hh : IsUnit (hbarQ q)) :
    hbarQ q ^ 2 * R.eval X q - R.vol X =
      hbarQ q * (R.vol X * R.cTors X + hbarQ q * (R.wAlg X q + R.vol X * R.cTwo X)) :=
  R.hbar_sq_mul_evalR_sub_vol X hh

/-- **Joint Lepton Ratio Decomposition:** when `Vol(e) = 0`,
`W(μ; q) · W(e; q)⁻¹` splits into the regular ratio `W_alg(μ; q) · W_alg(e; q)⁻¹` plus the
`W_alg(e; q)⁻¹`-weighted hyperbolic saddle cut. -/
theorem carrier_ratio_decomp (R : InhomogeneousLoopResolvent ι K) {e mu : ι} {q : K}
    (hve : R.vol e = 0) :
    R.eval mu q * Ring.inverse (R.eval e q) =
      R.wAlg mu q * Ring.inverse (R.wAlg e q) +
        Ring.inverse (R.wAlg e q) * (hbarInvSq q * R.vol mu *
          (1 + R.cTors mu * hbarQ q + R.cTwo mu * hbarQ q ^ 2)) :=
  R.carrier_ratio_decompR hve

/-- **Symmetric-Channel / Electron-Normalized Resolvent (`W_alg(e; q) = 1`):** when the regular
branch is normalized by the `(3)` symmetric electron reference (`Ŵ_alg(X; q) = τ_X(q) / τ_e(q)` so
`Ŵ_alg(e; q) = 1`), the leading `ℏ_q⁻²` pole of `W(μ; q) · W(e; q)⁻¹` is **exact** `Vol(μ) · ℏ_q⁻²`,
with finite-`q` remainder `W_alg(μ; q) + ℏ_q⁻¹ Vol(μ) c_tors(μ) + Vol(μ) c₂(μ)`. -/
theorem carrier_ratio_of_electron_unit_alg (R : InhomogeneousLoopResolvent ι K) {e mu : ι} {q : K}
    (hh : IsUnit (hbarQ q)) (hve : R.vol e = 0) (hwe : R.wAlg e q = 1) :
    R.eval mu q * Ring.inverse (R.eval e q) - hbarInvSq q * R.vol mu =
      R.wAlg mu q + Ring.inverse (hbarQ q) * R.vol mu * R.cTors mu + R.vol mu * R.cTwo mu :=
  R.carrier_ratio_of_electron_unit_algR hh hve hwe

end InhomogeneousLoopResolvent


/-- **Why `QVolumeCarrier`'s constant-`c` unnormalized sum drifts below `Vol / ℏ_q²` for `q > 1`:**
if `W_alg(e; q) = τ_e(q)` is left unnormalized and `c = τ_e(1) = 1/2` is held constant, then
`τ_e(q) > 1/2` for every `q > 1`, forcing `(1/2) · τ_e(q)⁻¹ < 1`. -/
theorem half_div_tauElectron_lt_one [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) (h2 : IsUnit (2 : K)) (huq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse 2 * Ring.inverse (tauElectron q) < 1 := by
  let : Invertible (2 : K) := h2.invertible
  simpa only [tauElectron_eq_R, invOf_eq_ringInv h2] using half_div_tauElectron_lt_oneR hq huq hq2

/-! ## Section 3: `4₁` 1-Loop Reidemeister Torsion & Murakami Real-`q` Cone Window (`qou-mk7u`) -/

/-- Bar-even meridian coordinate `w(m) = m + m⁻¹ - 2 = [2]_m - 2`. -/
noncomputable def wCoord (m : K) : K := wCoordR m

theorem wCoord_eq_R (m : K) : wCoord m = wCoordR m := rfl

theorem wCoord_eq_mul_hbar_sq (m : K) (hm : IsUnit m) :
    wCoord m = m * hbarQ m ^ 2 :=
  wCoord_eq_mul_hbar_sqR m hm

theorem wCoord_bar_inv (m : K) (hm : IsUnit m) : wCoord (Ring.inverse m) = wCoord m :=
  wCoord_bar_invR m hm

/-- Riley–Murakami `4₁` Reidemeister torsion discriminant `(m + m⁻¹ + 1)(m + m⁻¹ - 3)`
(`[murakami-h2011]` Thm. 1.3 & §4.1–4.2, where `m = e^u`). -/
noncomputable def reidemeisterDisc41 (m : K) : K := reidemeisterDisc41R m

theorem reidemeisterDisc41_eq_R (m : K) : reidemeisterDisc41 m = reidemeisterDisc41R m := rfl

/-- Cohomological twisted Reidemeister torsion squared `T_Reid(m)² = 4 · Δ_{4₁}(m)⁻¹`
(`[murakami-h2011]` Thm. 1.3). -/
noncomputable def reidemeisterTorsionSq41 (m : K) : K := reidemeisterTorsionSq41R m

theorem reidemeisterTorsionSq41_eq_R (m : K) :
    reidemeisterTorsionSq41 m = reidemeisterTorsionSq41R m := rfl

/-- **Exact factorization in the bar-even `w`-coordinate:**
`Δ_{4₁}(m) = (w(m) + 3)(w(m) - 1) = w(m)² + 2 w(m) - 3`. -/
theorem reidemeisterDisc41_eq_wCoord (m : K) :
    reidemeisterDisc41 m = (wCoord m + 3) * (wCoord m - 1) ∧
      reidemeisterDisc41 m = wCoord m ^ 2 + 2 * wCoord m - 3 :=
  reidemeisterDisc41_eq_wCoordR m

/-- **Exact bar-invariance (`4₁` amphichirality):** `Δ_{4₁}(m⁻¹) = Δ_{4₁}(m)`. -/
theorem reidemeisterDisc41_bar_inv (m : K) (hm : IsUnit m) :
    reidemeisterDisc41 (Ring.inverse m) = reidemeisterDisc41 m :=
  reidemeisterDisc41_bar_invR m hm

/-- **Parabolic `m = 1` (`u = 0`) specialization:** `Δ_{4₁}(1) = -3` and `T_Reid(1)² = -4/3`,
recovering `T(0) = 2 / √(-3)` and untwisted torsion norm `|4 / T(0)²| = 3 = (√3)²`. -/
theorem reidemeisterDisc41_at_one (h3 : IsUnit (3 : K)) :
    reidemeisterDisc41 (1 : K) = -3 ∧ reidemeisterTorsionSq41 (1 : K) = -4 * Ring.inverse 3 := by
  let : Invertible (3 : K) := h3.invertible
  simpa only [reidemeisterDisc41_eq_R, reidemeisterTorsionSq41_eq_R, invOf_eq_ringInv h3] using
    reidemeisterDisc41_at_oneR (K := K)

/-- **Riley–Murakami `4₁` Longitude Unit-Norm Identity (`[murakami-h2011]` §4.1):**
over any commutative ring with `2` and `m` units,
`((m² - m - 2 - m⁻¹ + m⁻²)² - (m - m⁻¹)² Δ_{4₁}(m)) · 4⁻¹ = 1`. -/
theorem riley_longitude_unit_norm_identity (m : K) (hm : IsUnit m) (h2 : IsUnit (2 : K)) :
    ((m ^ 2 - m - 2 - Ring.inverse m + Ring.inverse m ^ 2) ^ 2 -
        (m - Ring.inverse m) ^ 2 * reidemeisterDisc41 m) * Ring.inverse 4 = 1 := by
  let : Invertible (2 : K) := h2.invertible
  exact riley_longitude_unit_norm_identityR m hm

/-- Every real substrate parameter in `(1, 3/2]` (in particular `q₀ ≈ 1.11`) lies strictly inside
Murakami's hyperbolic cone-manifold window `0 < w(m) < 1` (`2 < m + m⁻¹ < 3`). -/
theorem wCoord_in_cone_of_le_three_halves [LinearOrder K] [IsStrictOrderedRing K]
    {m : K} (hm1 : 1 < m) (hm : IsUnit m) (hm32 : 2 * m ≤ 3) :
    0 < wCoord m ∧ wCoord m < 1 :=
  wCoord_in_cone_of_le_three_halvesR hm1 hm hm32

/-- On the cone window `0 < w(m) < 1`, `-3 < Δ_{4₁}(m) < 0` and the squared Reidemeister torsion
magnitude `4 / (-Δ_{4₁}(m))` strictly exceeds its `m = 1` value `4/3` (positive relative shift). -/
theorem reidemeisterTorsionAbsSq_excess_pos [LinearOrder K] [IsStrictOrderedRing K]
    {m : K} (hw0 : 0 < wCoord m) (hw1 : wCoord m < 1) (hdisc : IsUnit (-reidemeisterDisc41 m)) :
    -3 < reidemeisterDisc41 m ∧
      reidemeisterDisc41 m < 0 ∧
      0 < 3 * Ring.inverse (-reidemeisterDisc41 m) - 1 := by
  obtain ⟨hgt, hneg⟩ := reidemeisterDisc41_bounds_of_coneR hw0 hw1
  exact ⟨hgt, hneg, reidemeisterTorsionAbsSq_excess_posR hw0 hw1 (by simpa [reidemeisterDisc41] using hdisc.neg)⟩

/-! ## Section 4: Differential Two-Term QED Self-Energy & Satellite Volume Additivity -/

/-- **Universal multiplicative QED self-energy cancels in `m_μ / m_e`:** any topological-blind
1-loop multiplicative unit factor `1 + δ` cancels identically between numerator and denominator. -/
theorem universal_qed_self_energy_cancels (me0 mmu0 δ : K) (hδ : IsUnit (1 + δ)) :
    (mmu0 * (1 + δ)) * Ring.inverse (me0 * (1 + δ)) = mmu0 * Ring.inverse me0 :=
  universal_qed_self_energy_cancelsR me0 mmu0 δ hδ

/-- **Exact differential two-term radiative shift:** for `m_ℓ = m_ℓ⁽⁰⁾(1 + ε Σ_ℓ)` (`1 + ε Σ_e` a
unit), the shifted ratio satisfies
`m_μ · m_e⁻¹ - m_μ⁽⁰⁾ · (m_e⁽⁰⁾)⁻¹ = (m_μ⁽⁰⁾ · (m_e⁽⁰⁾)⁻¹) · ε (Σ_μ - Σ_e) · (1 + ε Σ_e)⁻¹`. -/
theorem differential_two_term_ratio_shift (me0 mmu0 ε se smu : K)
    (hden : IsUnit (1 + ε * se)) :
    (mmu0 * (1 + ε * smu)) * Ring.inverse (me0 * (1 + ε * se)) - mmu0 * Ring.inverse me0 =
      (mmu0 * Ring.inverse me0) * (ε * (smu - se) * Ring.inverse (1 + ε * se)) :=
  differential_two_term_ratio_shiftR me0 mmu0 ε se smu hden

/-- **Satellite zero-volume pattern identity (`T(2,7) ⋈ 4₁`):** under simplicial volume additivity
`volSat = volPattern + volCompanion`, any zero-volume torus pattern (`volPattern = 0`) leaves both
the volume and the `ℏ_q⁻²` singular saddle carrier identical to the companion's (`Vol(4₁) / ℏ_q²`). -/
theorem satellite_torus_volume_eq_companion (volSat volPattern volCompanion q : K)
    (hadd : volSat = volPattern + volCompanion) (hpat : volPattern = 0) :
    volSat = volCompanion ∧ hbarInvSq q * volSat = hbarInvSq q * volCompanion :=
  satellite_torus_volume_eq_companionR volSat volPattern volCompanion q hadd hpat

/-- **Sign selection rule for lowering a positive bare carrier overshoot:** when `m_μ⁽⁰⁾, m_e⁽⁰⁾ > 0`,
`ε > 0`, and `1 + ε Σ_e > 0` (with `m_e⁽⁰⁾` and `1 + ε Σ_e` units), the radiative shift lowers
`m_μ / m_e` strictly below `m_μ⁽⁰⁾ / m_e⁽⁰⁾` **if and only if** `Σ_μ < Σ_e`. -/
theorem differential_shift_neg_iff [LinearOrder K] [IsStrictOrderedRing K]
    {me0 mmu0 ε se smu : K}
    (hme0 : 0 < me0) (hmmu0 : 0 < mmu0) (hε : 0 < ε) (hden : 0 < 1 + ε * se)
    (hume : IsUnit me0) (huden : IsUnit (1 + ε * se)) :
    (mmu0 * (1 + ε * smu)) * Ring.inverse (me0 * (1 + ε * se)) < mmu0 * Ring.inverse me0 ↔
      smu < se :=
  differential_shift_neg_iffR hme0 hmmu0 hε hden hume huden

/-- **Opposite `(2,1)`-channel asymmetry on `1 < q ≤ 5/4`:** while the Hopf electron has `(2,1)`
trace `0` (`electron_21_trace_zero`), the figure-eight `(2,1)` trace is strictly negative across
`1 < q ≤ 5/4` (`(q - q⁻¹)² ≤ 81/400 < 1/3`, covering `q₀ ≈ 1.11`). -/
theorem fig8_21_trace_neg_of_le_five_fourths [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) (huq : IsUnit q) (hq54 : 4 * q ≤ 5) :
    (fig8Mat21 q).trace < (r21aR q * r21bR q * r21aR q).trace :=
  fig8_21_trace_neg_of_le_five_fourthsR hq1 huq hq54

end FieldForm

end QOU.Observations.InhomogeneousLeptonLoopResolvent

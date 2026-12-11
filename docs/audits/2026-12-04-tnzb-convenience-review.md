# tnzb: review of the 218 "convenience" analytic proofs (2026-12-04)

Bean `qou-tnzb` (milestone `qou-tnz0`). The 218 theorems listed as *convenience* in
`2026-12-04-transcendental-analytic-proof-triage.md` (algebraic-looking statement, analytic proof)
were read one by one.

## Outcome

- **57 were misread by the audit.** Their statements name a short analytic definition
  (`hB = √…`, `qOf = exp …`, `zC`, `sk`, `mu`, `sV`, `brS`, `dH`, …) that the via-definition check
  skipped because it only matched names of 4+ characters. The strangler branch now matches short
  names that contain a capital or digit, everywhere (`_nameable`); this PR adds the all-lowercase
  ones (`sk`, `mu`, `phi`, …), but only in the defining module and its direct importers, and only
  where the statement does not bind the name itself. They are archimedean, not lazy.
- **162 were reviewed** (161 plus `CutRealisation.exists_unique_real`, the designed real place) (worker reports below, A/B/C):
  - **MOVED to Core (14):** the polygon parametrisation of `PLAmbientIsotopy` (11, new
    `QOU/Core/PLPolygonParam.lean`) and the contact-form identities of `BringUTContactChirality`
    (3, new `QOU/Core/UTContactForm.lean`, over any commutative ring with `1/y = Ring.inverse y`).
  - **REPROVED without analysis (9):** `w_ne_zero` (from `w³ = −1`), `qDim_V_eq_qint_two`,
    `crossing_energy_one_not_on_unit_circle`, five Euclidean-norm lemmas (`‖v‖² = Σ vᵢ²` plus an
    ordered-ring step instead of `Real.sqrt`), and `norm_le_annulus` (new
    `QOU/Core/ZPowAnnulusMajorant.lean`, ordered commutative ring, in place of exp/log).
  - **ARCHIMEDEAN (≈124):** the statement itself is about exp/log/π/cos values, continuous maps,
    norm balls, `ContDiff`, a real square root or real closedness; the analytic step is essential.
  - **SKIPPED (15):** algebraic in substance but behind an analytic *definition* (`fiveTwoShape`
    built with `Real.sqrt`, `gellMannLambda` with `√3`, KZ forms bundled as continuous linear maps,
    `L6a4 line/vol`). Each needs a definitions refactor; candidates for a follow-up bean.

Per-theorem debt on the strangler branch head: 8835 → 8812 (21 from the moves in PLAmbientIsotopy
and BringUTContactChirality, 2 from the lowercase short-name reclassification). Re-proving in place does not lower the count (an
algebraic theorem left in a Transcendental file is still debt); only moves do.

Lead's corrections to the worker reports: the Core files were restated over commutative /
ordered commutative rings (no `Field`, no `field_simp`) so the base-ring ratchet does not grow;
`ZPowAnnulusMajorant` now has `pow_le_add_pow` and `inverse_pow_le_add_inverse_pow` in place of
`zpow_le_add_zpow`. Worker B's `LogarithmicFiveTermGradient` extraction was withdrawn (it needs a
field and did not lower debt); `BlochWignerFiveTermInstance` is unchanged.

Audit quirks still open (from worker B): `split_statement` cuts at a `:=` inside `letI t := …`
(the two `hessian_*_ofShape`), and `omit [...] in` is not a stop line (`spec_ne_one`, `Mc_sym`).


## Worker A report

### Worker A report (bean qou-tnzb)

#### Verdicts (65 theorems)

BraidKnotOctonion/BringResidueEnergy:mu_increasing_at_zero_conventionD — ARCHIMEDEAN — statement is `0 < log q · (…)`; `log q > 0` for q > 1 is the analytic factor
BraidKnotOctonion/CechNerveTetrahedron:exists_coboundary_of_deg_eq_one — ARCHIMEDEAN — cocycles of the presheaf of continuous maps; the algebra is already factored out in `tet_coboundary`, and the `ContinuousMap.ext`/`const` steps are about the topological object
BraidKnotOctonion/CechNerveTetrahedron:rel_of_deg_eq — ARCHIMEDEAN — same reason
BraidKnotOctonion/CechNerveValues:rel_iff_nval — ARCHIMEDEAN — same reason (continuous-section presheaf)
BraidKnotOctonion/FigureEightTriangulation:w_cube — ARCHIMEDEAN — `w := exp(iπ/3)`; `w³ = −1` is Euler's identity
BraidKnotOctonion/FigureEightTriangulation:w_im_pos — ARCHIMEDEAN — `sin(π/3) > 0`
BraidKnotOctonion/FigureEightTriangulation:w_ne_zero — REPROVED — now follows from `w_cube` (`w³ = −1`, so `w ≠ 0`) instead of `exp_ne_zero`
BraidKnotOctonion/FiveTwoNinthPower:zz_im_lt_re — SKIPPED — `fiveTwoShape` is built with `Real.sqrt` (saddle/ofRealRoot); the only analytic step is `√D² = D`. Removing it means restating the shape through its cubic, upstream of my list. Moving the nlinarith core alone would not lower debt.
BraidKnotOctonion/FiveTwoNinthPower:fiveTwoShape_im_gt_re — SKIPPED — same reason
BraidKnotOctonion/FiveTwoShapeBounds:fiveTwoShape_im_bounds — SKIPPED — same reason
BraidKnotOctonion/FiveTwoVolumeChord:hne — ARCHIMEDEAN — statement about dihedral angles (args) against π/3, π/4
BraidKnotOctonion/FlatTetrahedra:BlochWigner_lob_ofReal — ARCHIMEDEAN — `arg` of a real number is 0 or π, and the Bloch–Wigner function vanishes there
BraidKnotOctonion/HeckeCarrierSemisimpleReal:isSemisimpleRing_iwahoriHecke — ARCHIMEDEAN — exhibiting √Q for real Q > 1 is the one real step; the transport is already generic
BraidKnotOctonion/KummerRadial:arg_one_sub_eq — ARCHIMEDEAN — `arg = Im log`
BraidKnotOctonion/L6a4VolumeMaximum:line_one — SKIPPED — the proof is already `ring`-level; the statement is about the Lob-defined `vol`/`line`, so moving it would mean making `line`/`vol`/`tetVolLine` generic in the Lob function
BraidKnotOctonion/PLAmbientIsotopy:pathRaw_zero — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:param_add_one — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:param_zero — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:closedV_castSucc — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:closedV_succ — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:pathRaw_piece — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:range_param — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:exists_piece — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:param_add_int — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:param_rotate — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/PLAmbientIsotopy:rotateBy_n — MOVED — QOU/Core/PLPolygonParam.lean
BraidKnotOctonion/YoungDiagramKernelPincerReal:tiltOmega_one_eq_kernelValue — ARCHIMEDEAN — `tilt θ f = f² exp(θ log f)`; θ = 1 is `exp ∘ log = id` on the exp-defined object
BraidKnotOctonion/YoungDiagramKernelPincerReal:covLnF_eq_neg_covLnHooks — ARCHIMEDEAN — the log functional equation `log(k!/∏h) = log k! − log ∏h` on log-moments
BraidsAndKnots/Drinfeld/Braiding:βmat_natural — ARCHIMEDEAN — naturality of a matrix exponential (`exp_intertwine`)
BraidsAndKnots/Drinfeld/BraidingVV:qV_sub_inv_ne_zero — ARCHIMEDEAN — the kernel of exp (`e^{2πic} = 1 ⇒ c ∈ ℤ`)
BraidsAndKnots/Drinfeld/BraidingVV:not_hecke_unscaled — ARCHIMEDEAN — same reason (kernel of exp)
BraidsAndKnots/Drinfeld/RibbonDH:qDim_V_eq_qint_two — REPROVED — `aV ≠ 0` now comes from `aV_eq : aV = sV³` and `sV_ne_zero`, not `exp_ne_zero`
BraidsAndKnots/Drinfeld/Twist:θmat_natural — ARCHIMEDEAN — matrix-exponential intertwining
BraidsAndKnots/FuchsianParam:exists_isUnit_hpar — ARCHIMEDEAN — Neumann series in a norm ball
BraidsAndKnots/KZHexagon:mem_D₁_rho — ARCHIMEDEAN — membership in norm-ball/slit-plane domains
BraidsAndKnots/KZHexagon:mem_D₀_rho2 — ARCHIMEDEAN — same reason
BraidsAndKnots/KZHexagon:mem_D₁_rho2 — ARCHIMEDEAN — same reason
BraidsAndKnots/KZHexagon:mem_T_rho2 — ARCHIMEDEAN — same reason
BraidsAndKnots/KZHexagon:mem_L_rho2 — ARCHIMEDEAN — same reason
BraidsAndKnots/KZHexagonCentral:commute_eπ — ARCHIMEDEAN — Banach-algebra exponential
BraidsAndKnots/KZShift:phiKZ_shift_right — ARCHIMEDEAN — KZ associator as a limit of analytic solutions
BraidsAndKnots/YoungDiagramPincerRemainderBounds:tiltedCov_zero_eq_covLnF — ARCHIMEDEAN — identity between log-moment objects defined with Real.log/exp
BraidsAndKnots/YoungDiagramPincerRemainderBounds:tiltNorm_one_eq_cubeSum — ARCHIMEDEAN — `exp(log f) = f` on the exp-defined tilt
BraidsAndKnots/YoungDiagramPincerRemainderBounds:strict_pincer_legs_of_cert — ARCHIMEDEAN — uses `log 2 > 0.693…`
BringsSurface/BringUTContactChirality:reeb_alpha_eq_one — MOVED — QOU/Core/UTContactForm.lean (any field, any point (c, s) with s² + c² = 1)
BringsSurface/BringUTContactChirality:unit_speed_alpha — MOVED — QOU/Core/UTContactForm.lean
BringsSurface/BringUTContactChirality:contact_volume_coeff — MOVED — QOU/Core/UTContactForm.lean
BringsSurface/QRHReebPeriodicityAndExplicitTail:not_periodic_hasReebSpectralCoords_weilZetaExample — ARCHIMEDEAN — cpow/log/sin
BringsSurface/QRHReebPeriodicityAndExplicitTail:reeb_spec_re_eq_half — ARCHIMEDEAN — `|q^s| = q^{Re s}` and log injectivity
Calculus/LieDerivativeExtDeriv:contDiff_apply_const — ARCHIMEDEAN — smoothness (ContDiff)
Calculus/LieDerivativeExtDeriv:contDiff_curryLeft — ARCHIMEDEAN — smoothness
Calculus/SmoothVectorFields:contDiff_curryLeft_gen — ARCHIMEDEAN — smoothness
Calculus/SmoothVectorFields:contDiff_apply_fields — ARCHIMEDEAN — smoothness
Calculus/SmoothVectorFields:contDiff_extDeriv — ARCHIMEDEAN — smoothness of fderiv
Calculus/SmoothVectorFields:toCEv_curryLeft — ARCHIMEDEAN — identity of cochains on the smooth-function algebra; its terms carry ContDiff proofs
Confinement/MostowRigidityReal:unknot_volume_lt_figureEight_volume — ARCHIMEDEAN — `Cl₂(π/3) > 0`
Confinement/SilverRatioBetaDecayNullReal:silver_ratio_polynomial_root — ARCHIMEDEAN — already a one-line use of the algebraic `…_of_sq`; the only input is `√2·√2 = 2`
Confinement/SilverRatioBetaDecayNullReal:hoefsmit_b_squared_at_silver_ratio — ARCHIMEDEAN — same reason
Confinement/SilverRatioBetaDecayNullReal:crossing_energy_one_not_on_unit_circle — REPROVED — no √2 any more: with q > 0, |q| = 1 means q = 1, and E×(1) = 0 ≠ 1 by norm_num
Core/CategoricalHamiltonianLegendreReal:worldlineEnergy_rest — ARCHIMEDEAN — the energy is defined with Real.sqrt; v = 0 needs √(c²) = c
FluidDynamics/KhesinHelicityR3:jac_mul_jac — ARCHIMEDEAN — Jacobians are fderiv of a diffeomorphism (chain rule)
FluidDynamics/q_turbulence_spectrum:canonical_q_turbulence_spectrum — ARCHIMEDEAN — statement about log
HyperrealLimitTransfer:isSt_ofSeq_of_tendstoReal — ARCHIMEDEAN — standard part of a convergent sequence
LiftingDescent/AnalyticChenKZODE:kzLocalMonodromyReal_hecke_quad — ARCHIMEDEAN — exp-defined monodromy; the analytic step is exp(−η) = exp(η)⁻¹ (the rest is ring algebra with S² = 1)
LiftingDescent/AnalyticChenKZODE:kzMonodromy_trace_eq_hecke_real — ARCHIMEDEAN — same reason

Counts: MOVED 14, REPROVED 3, ARCHIMEDEAN 44, SKIPPED 4.

Also moved along with them (same files, purely algebraic, needed by or next to the listed ones): `hat`, `hat_zero`, `hat_of_one_le_abs`, `hat_of_mem_Icc`, `hat_sub_one_of_mem_Icc`, the defs `closedV`/`pathRaw`/`param`, `pathRaw_one`, `param_rotateBy` (PLAmbientIsotopy → Core.PLPolygonParam), and `contact_volume_ne_zero` (BringUTContactChirality → Core.UTContactForm). All of these are re-exported under their old names.

#### Files created
- QOU/Core/PLPolygonParam.lean (namespace QOU.Core.PLPolygonParam). Imports `BraidKnotOctonion.PLPolygonalLink` (not Transcendental) and Mathlib floor. Scalars are ℝ only because `PL.Polygon` is defined over ℝ. Only ordered-field, abs, floor and finite-sum arithmetic is used.
- QOU/Core/UTContactForm.lean (namespace QOU.Core.UTContactForm). Over any `Field K`, with hypothesis `s^2 + c^2 = 1`.

#### Files changed
- QOU/Transcendental/BraidKnotOctonion/PLAmbientIsotopy.lean: algebraic section replaced by `export` into `QOU.MathlibExt.PL` and `QOU.MathlibExt.PL.Polygon`. Dot notation `P.param`/`P.pathRaw_piece` still resolves through the alias (checked). Keeps `continuous_hat`, `continuous_pathRaw`, `continuous_param`.
- QOU/Transcendental/BringsSurface/BringUTContactChirality.lean: the 4 lemmas are replaced by `export`. The two internal uses now call `… (sin_sq_add_cos_sq θ) hy`.
- QOU/Transcendental/BraidKnotOctonion/FigureEightTriangulation.lean (w_ne_zero)
- QOU/Transcendental/BraidsAndKnots/Drinfeld/RibbonDH.lean (qDim_V_eq_qint_two)
- QOU/Transcendental/Confinement/SilverRatioBetaDecayNullReal.lean (crossing_energy_one_not_on_unit_circle)

#### Build status (cone.py -j 1)
- QOU.Core.UTContactForm green; QOU.Core.PLPolygonParam green
- PLAmbientIsotopy green; BringUTContactChirality green; FigureEightTriangulation green; RibbonDH green; SilverRatioBetaDecayNullReal green
- Downstream of PLAmbientIsotopy rebuilt green: PLDeltaIsotopy, PLDeltaMove, PLParamBiLip, PLParamSample, PLSampleBuild, PLSampleGeom, PLC1Bridge (PLC1Bridge uses `Q.range_param`, which works through the alias).
- NOT buildable here, an environment problem unrelated to this work: everything behind `BraidKnotOctonion.PLTriangulation`. That covers PLIsotopy, PLDeltaPoly, PLPolyPush, PLPrismPush, PLAlexander, PLMoise*, PLTies, PLScaling, PLLipschitz*, PLHomeo, PLDoublePoint, PLMapsTopology and the QOU.MathlibExt.PL aggregate. They fail because Mathlib's `Mathlib/Analysis/Convex/SimplicialComplex/Basic.olean` is missing in this tree. I grepped them: none of them names a moved declaration, so they are not expected to break, but CI should confirm.
- The importer of BringUTContactChirality, QOU.Transcendental.MassTheory.SegmentCollisionDatum (worker B's area), was not edited and is up to date in the cone.
- The prebuild FAIL line for BringUTContactChirality was caused by my in-progress edit (its Core import was not built yet). It is green now.

#### Audit (--check)
DRAINED PLAmbientIsotopy 31 -> 14, BringUTContactChirality 21 -> 17, RibbonDH 18 -> 17.
No GREW lines for my modules. The only GREW line is QOU/Transcendental/MassTheory/BlochWignerFiveTermInstance.lean 29 -> 30, which is worker B's area.
Total per-theorem debt at the time of the check: 8719 (baseline 8754).

#### Notes for lead
- REPROVED does not lower audit debt: a theorem left in Transcendental with an algebraic proof is still counted as "algebraic" debt. Only MOVED drains.
- FiveTwo: the debt-reducing fix is to define `fiveTwoShape` from its cubic data rather than `Real.sqrt`. That is a separate bean.

## Worker B report

### Worker B report — QOU/Transcendental/MassTheory (bean qou-tnzb)

All paths are relative to folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/.

- ArchimedeanTraceBridge:bindingFreeEnergy_pos_iff — ARCHIMEDEAN — the statement is `0 < -log I ↔ I < 1`, the sign of a log value.
- ArchimedeanTraceBridge:bindingFreeEnergy_eq_zero_iff — ARCHIMEDEAN — the statement is `-log I = 0 ↔ I = 1`, the kernel of log.
- B4NonSaturatingBracket:detGate_no_endpoint_hits — ARCHIMEDEAN — the interior `m` with `detG m = D` comes from the surjectivity of `b4 = -log detG` (an IVT/completeness step). The log is the coordinate in which that surjectivity was proved. A log-free proof would still need IVT on `detG`.
- BlochGroupComplex:blochWignerRegulator_ker_not_torsion — ARCHIMEDEAN — needs ℚ-linear independence of log 2 and log 3.
- BlochRigidity/Holomorphic:eq_zero_of_gamma_eq_zero — ARCHIMEDEAN — `fderiv = 0` on a path-connected open set implies the function is constant. That is de Rham/calculus.
- BlochWignerFiveTermInstance:gradY_zero — ARCHIMEDEAN, with its algebraic core extracted. The statement is about `cD`, which is defined through `Real.log ‖·‖`. The audit misreads `-(cD y …` as a binder `(cD`, so it ranks this as analytic-proof while ranking the twin `gradX_zero` as archimedean. The field identity behind both now lives in the new **QOU/Core/LogarithmicFiveTermGradient.lean**: it holds over any field `K`, for any `L : K → K` with `L(ab) = L a + L b`. `gradX_zero` and `gradY_zero` are now `simp only [cD_eq_coeff]; exact Core.gradX/Y_zero log_norm_mul_ofReal …`, and the one archimedean input is `log_norm_mul_ofReal` (log|·| is a logarithm).
- BlochWignerPositive:blochD_pos — ARCHIMEDEAN — positivity of the Bloch–Wigner dilogarithm (Lobachevsky sums of angles).
- BondRecurrenceReal:bond_roots — ARCHIMEDEAN — this is already the one-line `Real.sqrt` instance of the algebraic `bond_roots_of_sq`. Its only inputs are √'s defining properties.
- BridgeAColourSplit:colourFlavourForm_eq_nbodyForm — SKIPPED — an equation between `→L[ℝ]` connection forms whose type is fixed by the analytic transport API (`kzForm`/`pairDiff` live in MathlibExt/KZHolonomy, worker C's area). The pointwise content is already algebraic (`nbodyForm_apply`, `LagrangianKZ.arnoldForm`). Moving it would mean redefining the forms as linear maps across MathlibExt.
- BridgeAStokesNBody:nbodyForm_eq_kzForm — SKIPPED — same reason.
- BridgeAStokesNBody:nbodyForm_apply — SKIPPED — same reason. It is the `→L` unbundling lemma itself.
- ClassicalLogBindingCycleCount:classicalB3_nonpos_of_product — ARCHIMEDEAN — the combinatorial part (orbit-defect subadditivity, integer ≤ 0) is already algebraic. The only remaining step is `0 ≤ log 2`.
- ConeAngleIdentityReal:offset_is_load_bearing — ARCHIMEDEAN — after `simp` the only content is `π ≠ 0`.
- DilogPartBBorelCantelli:branch_gap_lower_of_fract — ARCHIMEDEAN — exp/log inequalities (`1 - e^{-a} ≥ a e^{-a}`, `log q ≥ (q-1)/q`).
- DilogPartBWindowMeasure:window_mem_Ioc — ARCHIMEDEAN — the statement is about `q ^ (real exponent)` (rpow), compared through log.
- FHWExponentWindow:mobiusInvariant_rpow_exponent_eq_neg_two — ARCHIMEDEAN — the statement is about `d ^ e` (rpow). The step is injectivity of `e ↦ 2^e`.
- FiveTwoOhtsukiBridge:ohtsuki_sum_im_eq_three_blochWigner — ARCHIMEDEAN — Complex.arg/log branch bookkeeping, and the Bloch–Wigner function.
- GammaGammaStageLadder:exists_singular_photon_iff — ARCHIMEDEAN — the `←` direction needs a real square root of an arbitrary real `t² - 4 ≥ 0` (ℝ real-closed/complete). The `→` direction is already nlinarith.
- GeodesicFaceH3:norm_hemisphereNormal — REPROVED — the proof now uses `‖v‖² = Σ vᵢ²` (`EuclideanSpace.norm_sq_eq`), the algebra, and "a nonnegative `a` with `a² = 1` is 1". `Real.sqrt` is gone.
- GeodesicFaceH3:norm_verticalPlaneNormal — REPROVED — same proof pattern.
- HyperbolicDihedralAngle:norm2_one — REPROVED — same proof pattern.
- HyperbolicMetric:abs_coord_le_norm — REPROVED — `|pᵢ|² ≤ Σ pⱼ² = ‖p‖²`, then nlinarith on nonnegatives. No sqrt monotonicity.
- HyperbolicNormalization:exists_normalization_general_isom — ARCHIMEDEAN — the normalising isometry is built from `d = √(Δx² + Δy²)` and `R = √(c² + x₂²)` for arbitrary reals. These square roots are essential, and it is a large proof.
- IdealTetrahedronShapeBridge:hessian_neg_definite_ofShape — ARCHIMEDEAN — the statement is about cos/sin of tetrahedron args, and the proof is a one-term application. The audit splits the statement at the `:=` inside `letI t := …`, so it reads the statement's trig as proof tokens.
- IdealTetrahedronShapeBridge:hessian_det_eq_one_ofShape — ARCHIMEDEAN — same `letI` misparse.
- KZHolonomy/LocalMonodromy:spec_ne_one — SKIPPED (audit artefact) — the proof is already pure `Fin` combinatorics. The audit attributes the next line, `omit [NormedAlgebra ℂ A] in` (which belongs to `conj_swap`), to this lemma's text.
- KZHolonomy/LocalMonodromy:Mc_sym — SKIPPED (audit artefact) — same: the proof is algebraic (match_scalars/ring), and the flag comes from the following `omit [NormedAlgebra ℂ A] in` line. A true move would need `Mc`, `aSp`, `resid` and `Pm` in Core.
- KohnoAssembly:countable_rootOfUnity_couplings — ARCHIMEDEAN — `exp(2πiκk) = 1 ↔ κk ∈ ℤ` is the kernel of exp (and π ≠ 0).
- LogEnergyUniqueness:mul_log_mul_add — ARCHIMEDEAN — the statement is `c·log(xy) = c·log x + c·log y`, log's multiplicativity itself.
- MTower/LogDetSubmodularReal:group_diminishing — ARCHIMEDEAN — this is already the `Real.log` instance of the generic `group_diminishing_gen`. Its only inputs are `log_mul` and `log_le_log`. The module was also SKIPPED in the prebuild because `QOU.MassTheory.MTower.LogDetSubmodular` fails (the Mathlib SchurComplement olean is missing), which is unrelated. Not edited.
- MTower/LogDetSubmodularReal:sub_pairwise — ARCHIMEDEAN — same as `group_diminishing`.
- MTower/TriangularStripReal:tri_curve_exists_unique — ARCHIMEDEAN — existence needs `√(B² - 8C)` for arbitrary real `B`, `C`. Uniqueness is already nlinarith.
- MobiusMutualChannel:realisable_inverse_square_of_le_four — ARCHIMEDEAN — needs `t = 1/√x` for arbitrary `x ∈ (0, 4]`. Every chain of isosceles steps from `f 1` to `f x` passes through a square root of `x`.
- ThreeDividesKBreaks:two_cos_recursion — ARCHIMEDEAN — the content is the cosine addition law for `Real.cos`.
- TotallyGeodesicFaces:householder_norm — REPROVED — the last step "`‖a‖² = ‖b‖²` implies `‖a‖ = ‖b‖`" is now `pow_left_inj₀` on nonnegatives, replacing `congrArg Real.sqrt` + `sqrt_sq`.

#### Counts
MOVED 0 · REPROVED 5 · ARCHIMEDEAN 25 (one of them with its algebraic core extracted to Core) · SKIPPED 5 (3 BridgeA →L-typed, 2 LocalMonodromy audit artefacts).

#### Files changed
- QOU/Transcendental/MassTheory/BlochWignerFiveTermInstance.lean
  - imports the new Core file, adds a docstring note, and adds `logNormC`, `cD_eq_coeff` and `log_norm_mul_ofReal`.
  - `gradX_zero` and `gradY_zero` are now applications of the Core lemmas.
  - removes the now-dead `cD_eq` and `log_norm_div`. Nothing references them: BlochGroupComplex has its own private `log_norm_div`. `log_norm_mul` is kept because BlochGroupComplex uses it through `open`.
- QOU/Transcendental/MassTheory/GeodesicFaceH3.lean (2 proofs)
- QOU/Transcendental/MassTheory/HyperbolicDihedralAngle.lean (1 proof)
- QOU/Transcendental/MassTheory/HyperbolicMetric.lean (1 proof)
- QOU/Transcendental/MassTheory/TotallyGeodesicFaces.lean (1 proof)

#### Files created
- QOU/Core/LogarithmicFiveTermGradient.lean
  - namespace `QOU.Core.LogarithmicFiveTermGradient`
  - declarations: `coeff`, `log_div`, `coeff_eq`, `one_sub_f4`, `gradX_zero`, `gradY_zero`
  - stated over any `Field K` and any `L` with `L(ab) = L a + L b`
  - imports Mathlib only
  - axioms: propext, Classical.choice, Quot.sound

#### Build status (lean-direct via cone.py -j 1)
- QOU.Core.LogarithmicFiveTermGradient — green
- BlochWignerFiveTermInstance — green
- GeodesicFaceH3 — green
- HyperbolicDihedralAngle — green
- HyperbolicMetric — green
- TotallyGeodesicFaces — green
- Rebuilt importers, all green: BlochGroupComplex, Cl2PentagonFromBlochWigner, NahmRegulator, LeptonBundleRegulator, BlochWignerPositive, BlochRigidity.{Regularity,Rigidity,Instance}, WhiteheadBlochClass, IdealTetVolumeRigidity, BlochWignerLobachevskyLowerHalf.
- Not built: WhiteheadRegulator and a few Catalan/Volume modules were SKIPPED because the pre-existing, unrelated `QOU.LiftingDescent.Torsion` fails (its YekutielijTriple olean is missing). None of them references the removed `cD_eq` or `log_norm_div` (checked by grep).

#### Audit
`transcendental-per-theorem-audit.py --check | grep -v DRAINED | tail -5`:
    per-theorem debt: 8718 (baseline 8754), grew 0, drained 17, bridge leaks 0
None of my modules shows a GREW line. An earlier intermediate state did grow BlochWignerFiveTermInstance 29 → 31, and removing the two dead lemmas brought it back to 29.

#### For the lead
- REPROVED does not lower audit debt: a declaration whose side is "algebraic" still counts. Only deleting declarations does. My five REPROVED proofs are proof-quality changes only.
- The audit has three parse artefacts that inflate this list:
  1. `-(cD …)` / `(Pm …)` look like binders to `bound_in`, which hides short analytic defs.
  2. `split_statement` cuts at the `:=` inside `letI t := …`.
  3. `omit [...] in` is not a STOP line, so it is attributed to the previous declaration. This is what flags spec_ne_one and Mc_sym.
- Most of this list is genuinely archimedean. These are real-closedness/completeness steps (square roots, IVT) or statements about log/exp/π/cos values. They are not convenience proofs.

## Worker C report

### Report C (MathlibExt, Nuclear, Observations, QCalculus, StandardModel, Realisation)

#### Per theorem
MathlibExt/BorelResummation:borelTransformValue_factorial — ARCHIMEDEAN — value is a limit (uniqueness of limits in ℝ); the statement is about `borelTransformValue`, a real limit.
MathlibExt/CechChernClassH2:contInt_pow_injective — ARCHIMEDEAN — statement is about `C(T, ℤ)` (continuous maps); topological, not analytic, but no ring-level restatement keeps the name (the algebra, pointwise torsion-freeness of ℤ, is already the whole proof).
MathlibExt/CechChernClassReal:circle_exp_pow — ARCHIMEDEAN — statement about `Circle.exp` (the exponential map ℝ → U(1)); `exp_add` is its defining analytic property.
MathlibExt/CechChernClassReal:roots_pow_eq_one — ARCHIMEDEAN — sections of the sheaf of continuous `μₙ`-valued functions; `ContinuousMap.ext` is the object's extensionality.
MathlibExt/CechChernGoodCoverLift:exists_continuous_realLift_of_contractible — ARCHIMEDEAN — continuous lift through the covering ℝ → U(1) (homotopy theory, T3).
MathlibExt/CechRealLiftRefinement:exists_refinement_avoidsPoints_of_shrinking — ARCHIMEDEAN — topological refinement of an open cover with circle-valued cocycle; `exp(iπ)` is the antipode on U(1).
MathlibExt/GaussianThetaBound:jacobiTheta₂_term_zero — ARCHIMEDEAN — Mathlib's `jacobiTheta₂_term` is defined by `cexp`; the statement is `exp 0 = 1` for it.
MathlibExt/GibbsRatioMonotonicity:Z_pos — ARCHIMEDEAN — positivity of a Gibbs sum Σ aᵢ e^{−Cᵢτ}; `exp > 0` is the essential input.
MathlibExt/KZHolonomy/BraidGeometry:genPath_re_mem — ARCHIMEDEAN — the path is a half-circle arc `cos(πt)`; bounds on cos are the content.
MathlibExt/KZHolonomy/BraidGeometry:goodDiff_genPath — ARCHIMEDEAN — same arc, uses sin/cos of πt on [0,1].
MathlibExt/KZHolonomy/FlatTransport:gronwallBound_zero_nonneg — ARCHIMEDEAN — Mathlib `gronwallBound` is defined with `Real.exp`.
MathlibExt/KZHolonomy/KZForm:kzForm_apply — SKIPPED — evaluation of a bundled `ContinuousLinearMap` (needed for `HasFDerivAt`); moving it means restating the KZ form as a `LinearMap` in Core and re-bundling, a refactor of the KZ holonomy cone.
MathlibExt/KZHolonomy/KZForm:kzForm'_apply — SKIPPED — same reason.
MathlibExt/KZHolonomy/KZForm:smulRight_smul_eq — SKIPPED — same (statement is about `→L[ℝ]` with complex scalars; algebraic step is already one `linear_combination`).
MathlibExt/LiouvilleThird:divisor_sum_eq_zero — ARCHIMEDEAN — Liouville's third theorem (contour integration of f'/f).
MathlibExt/MahlerJensen:mahlerMeasure_X_sub_C — ARCHIMEDEAN — Jensen's formula (circle average of log‖z−a‖).
MathlibExt/ManifoldForms:sum_symm_vanish — SKIPPED — algebraic alternation identity, but stated for `ContinuousAlternatingMap`/CLM bundles used by the manifold exterior derivative; a Core `AlternatingMap` version would need re-bundling of the ManifoldForms API.
MathlibExt/ParallelogramContour:im_log_succ_sub_log — ARCHIMEDEAN — principal branch of complex log / arg in (−π, π].
MathlibExt/RothContradiction:sqrtOrderedField_real — ARCHIMEDEAN — it IS the real-closure input (ℝ has square roots), deliberately isolated for the algebraic Roth ladder.
MathlibExt/RothFinalAssembly:approximable_nsmul — ARCHIMEDEAN — real-exponent `rpow` heights `H^{−(2+δ)}` with real δ; exp/log are how rpow is compared.
MathlibExt/RothFinalAssembly:approximable_height_of_den — ARCHIMEDEAN — same (real exponents).
MathlibExt/RothIndexGap:le_index_rational_of_taylor_witness — ARCHIMEDEAN — a non-vacuity witness for the exp-hypothesis lemma `le_index_rational_of_taylor`; its content is discharging `16·e^{−4} < 1`. (The bare ℚ inequality has a trivial direct proof, but that would delete the witness's purpose.)
MathlibExt/SerreCubePairBridge:serreCubePairBridge — ARCHIMEDEAN — homotopy lifting property (topology, T3).
MathlibExt/SerreCubePairBridge:HasHomotopyLiftingProperty.of_homeomorph — ARCHIMEDEAN — same.
Nuclear/AfreeThetaConstraintReal:exists_angle_assignment — ARCHIMEDEAN — already a one-line instantiation of the algebraic `exists_angle_assignment_of_sqrt`; `Real.sqrt` (real closure) is the one input.
Nuclear/BondWordOptionsReal:classicalBond_eq_zero_iff — ARCHIMEDEAN — the binding is `E₀·log 2·defect`; `log 2 ≠ 0` is the input.
Nuclear/BondWordOptionsReal:classicalBond_pos_iff — ARCHIMEDEAN — `log 2 > 0`.
Nuclear/C1ConnectionPoles:norm_le_annulus — REPROVED — exp/log monotonicity replaced by `QOU.Core.ZPowAnnulusMajorant.zpow_le_add_zpow` (0<r≤x≤R ⇒ xⁿ ≤ Rⁿ+rⁿ, n∈ℤ, any ordered field); remaining proof uses only the norm identity already in the statement.
Nuclear/EigenphaseCarrierVacuity:field1_holds_for_any_real — ARCHIMEDEAN — statement is −2 ≤ 2cos x ≤ 2.
Nuclear/EigenphaseCarrierVacuity:field2_holds_for_any_real — ARCHIMEDEAN — statement is evenness of cos.
Nuclear/FiveTwoArgSector:sa_lt_cb_nonvacuous — ARCHIMEDEAN — witness lives in ℚ(√7); no rational witness (searched R = p/q, q < 300; the constraints cut out a higher-genus curve), so a real √7 is needed.
Nuclear/FiveTwoEnvelopeInstance:pair_im_ne_zero — ARCHIMEDEAN — `pairIm φ = √(−disc φ)/2` with disc built from cos φ; positivity of the real root is the content.
Nuclear/FiveTwoEnvelopeInstance:re_Ypair_neg_of_disc_pos — ARCHIMEDEAN — same object, monotonicity of `Real.sqrt` on a cos-dependent discriminant.
Nuclear/FiveTwoEnvelopeInstance:pairDisc_zero_neg — ARCHIMEDEAN — `pairDisc` is defined with `cos φ`; uses cos 0 = 1.
Nuclear/FiveTwoRootLabelling:re_Ypair_lt_one — ARCHIMEDEAN — cos φ ≤ 1.
Nuclear/N1FactorUniqueness:const_free — ARCHIMEDEAN — bar-invariance of `K·cos(·)`; evenness of cos.
Nuclear/PhibSaddleA1Exact:s_pos — ARCHIMEDEAN — `s := Real.sqrt 3`; the file already routes all algebra through `PhibSaddleA1Formal` and this is its one real-root choice.
Nuclear/QTetFccDeficitClosedForm:D_pos — ARCHIMEDEAN — `D` is defined with `√`; nonnegativity of the real root.
Nuclear/QTetFccDeficitClosedForm:D_three — ARCHIMEDEAN — evaluation √16 = 4 of `Real.sqrt`.
Nuclear/QTetFccDeficitClosedForm:one_sub_cos_half_deficit — ARCHIMEDEAN — identity for cos of a difference of arccos values.
Observations/CODATAChainReal:substrate_error_bound — ARCHIMEDEAN — real square root of a measured ratio (algebra already in `substrate_error_bound_of_sq`).
Observations/CODATAChainReal:derived_q_gt_one — ARCHIMEDEAN — same.
Observations/CODATAChainReal:substrate_from_archimedean_formula — ARCHIMEDEAN — statement contains `Real.sqrt`; proof is a name alias.
Observations/ConjecturesReal:kashaev_subleading_remainder_divergence_real — ARCHIMEDEAN — already a one-line instantiation of the generic theorem at π, log 3 (needs π > 0).
Observations/ConnectorVol41ChainReal:citations_nonempty — ARCHIMEDEAN — witness uses the value 2·Cl₂(π/3) = Vol(4₁).
Observations/ConnectorVol41ChainReal:citations_with_nonAnosov_nonempty — ARCHIMEDEAN — same.
Observations/DeBroglieBoostedReebPhase:boosted_reeb_double_slit_real — ARCHIMEDEAN — algebra already in the generic `[Field R]` section; positivity of λ_dB = 2πħ/p needs π > 0.
Observations/QCltFreeEnergyDensity:term_le — ARCHIMEDEAN — bound with e (rⁿ/r! ≤ eʳ).
Observations/QCltMarkovJonesPositivity:exists_q_of_two_le — ARCHIMEDEAN — existence of a real square root of δ²−4 for arbitrary real δ (real closure); the rest is two lines of algebra.
QCalculus/GaroufalidisWheelerSlashReal:e_add — ARCHIMEDEAN — e(x) = exp(2πix).
QCalculus/GaroufalidisWheelerSlashReal:e_one — ARCHIMEDEAN — exp(2πi) = 1.
QCalculus/GaroufalidisWheelerSlashReal:e_half — ARCHIMEDEAN — exp(πi) = −1.
QCalculus/GaroufalidisWheelerSlashReal:e_int — ARCHIMEDEAN — exp(2πin) = 1.
QCalculus/GaroufalidisWheelerSlashReal:e_ne_zero — ARCHIMEDEAN — exp ≠ 0.
Realisation/CutRealisation:exists_unique_real — ARCHIMEDEAN — the designed real place (skipped per instructions).
StandardModel/ElectroweakBringSchwingerBridgeReal:ewFixedPoint_iff_cubic — ARCHIMEDEAN — already a one-line instantiation of `ewFixedPoint_iff_cubicP` at p = π.
StandardModel/ElectroweakVevFixedPointDecompositionReal:surfaceRule_ew_ne — ARCHIMEDEAN — already a one-line instantiation of `surfaceRuleP_ew_ne` with π ≠ 0.
StandardModel/ElectroweakVevGapsReal:perCarrier_ew — ARCHIMEDEAN — 3·4/(4π·3) = 1/π; π ≠ 0 is the only input (generic `perCarrierZeroModeP` already in QOU/StandardModel/ElectroweakVevGaps).
StandardModel/QuaternionicElectroweakReal:u1Y_isSU2 — ARCHIMEDEAN — already a one-line instantiation of `u1YAlg_isSU2` with cos²+sin² = 1.
StandardModel/RibbonPantBernKosowerGluonVertex:su3Gen_trace_zero_and_killing_orthonormal — SKIPPED — identities hold over any char-0 field with i² = −1, s² = 3, but `gellMannLambda` is defined with `Real.sqrt 3`; a MOVE needs a Core Gell-Mann family parametrised by (i, s) and re-proving the ~10 downstream su(3) theorems in the file; the √3² = 3 input would remain in the application anyway.
StandardModel/RibbonPantBernKosowerGluonVertex:su3_fierz_trace_completeness — SKIPPED — same.
StandardModel/Su3Su2U1Z6ComplexGroupIso:circle_exp_pow_nat — ARCHIMEDEAN — statement about `Circle.exp` (exp_add is the analytic step).

#### Summary
Counts: MOVED 0, REPROVED 1, ARCHIMEDEAN 56 (incl. CutRealisation, skipped per instruction), SKIPPED 6.

Files changed:
- folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/C1ConnectionPoles.lean (import QOU.Core.ZPowAnnulusMajorant; `norm_le_annulus` key step now the Core lemma; exp/log removed)

Files created:
- folio/quantum-observable-universe/lean/QOU/Core/ZPowAnnulusMajorant.lean (namespace QOU.Core.ZPowAnnulusMajorant, `zpow_le_add_zpow` over any ordered field; imports Mathlib only)

Build: QOU.Core.ZPowAnnulusMajorant green; QOU.Transcendental.Nuclear.C1ConnectionPoles green (cone.py, 2/2). Its prebuild FAIL was only the not-yet-built Core olean from my in-progress edit.

Notes for lead:
- Prebuild FAIL of QOU.Transcendental.MathlibExt.CechRealLiftRefinement is unrelated to me (missing Mathlib olean Mathlib/Topology/Compactness/Paracompact); I did not edit it.
- The REPROVED theorem does not lower audit debt (it stays in the Transcendental file; the statement contains a norm). It removes the exp/log detour only.
- The six SKIPPED are not analytic either: KZForm (3) and ManifoldForms.sum_symm_vanish are linear-algebra statements bundled as ContinuousLinearMap/ContinuousAlternatingMap, and the two su(3) theorems are char-0-field identities in i and s = √3. Each would need a definitions refactor (LinearMap or a Gell-Mann family parametrised by (i, s) in Core) to MOVE. That could be a follow-up bean.
- Audit `--check` (grep -v DRAINED | tail): only GREW line is QOU/Transcendental/MassTheory/BlochWignerFiveTermInstance.lean 29 -> 30 (worker B's area, not mine). No GREW for my modules. Total debt 8719 (baseline 8754).

## Round 2: the 15 skipped ones (derived, 2026-12-04)

On request ("derive what you can"), the 15 SKIPPED theorems were done. The existing ℝ/ℂ
definitions are kept unchanged; algebraic versions go to Core and each analytic definition is
identified with its Core counterpart once.

- **fiveTwoShape (3):** `QOU/Core/FiveTwoShapeRoot.lean`. `RootData` over an ordered commutative
  ring: a root `t` of the 5₂ cubic and a formal root `s` with `s² = 3t² − 4t + 8`. It proves
  `t·s < t² − 2t + 2`, `2 − t < s` and `13 < 5s ∧ 25s < 66`, with the bracket on `t` read off the
  cubic. The real data is `fiveTwoRootData` (its `s_sq` field is `Real.sq_sqrt`, the one analytic
  step). `zz_im_lt_re`, `fiveTwoShape_im_gt_re` and `fiveTwoShape_im_bounds` no longer use `Real.sqrt`.
- **L6a4 `line_one` (1):** `QOU/Core/L6a4SegmentLine.lean`, generic in the function `L` and the
  scale `c`, over any commutative ring. `line` and `vol` unfold to it at `L = Lob`, `c = π`.
- **su(3) (2):** `QOU/Core/GellMannFormalRoot.lean`. The Gell-Mann family over a commutative ring
  with `i² = −1`, `s² = 3`, `s` a unit and `⅟2`. It proves tracelessness, `tr(λₐλ_b) = 2δ` and
  the Fierz identity. Bridge: `su3Gen_eq_coreGellMann` (`i = I`, `s = √3`).
- **KZ / n-body / manifold forms (7):** `QOU/Core/ArnoldFormLinear.lean` (the Arnold form as an
  S-linear map over a commutative algebra) and `QOU/Core/AlternationSymmetricVanish.lean`
  (`sum_symm_vanish` for `AlternatingMap`, exported). The single bridge, `coe_arnoldSum`, is in
  `QOU/Transcendental/MassTheory/KZHolonomy/ArnoldSumBridge.lean`; it is that module's only
  archimedean declaration. `kzForm_apply`, `kzForm'_apply`, `smulRight_smul_eq`, `nbodyForm_apply`,
  `nbodyForm_eq_kzForm` and `colourFlavourForm_eq_nbodyForm` are re-proved through it with no
  `field_simp`.
- **`spec_ne_one`, `Mc_sym` (2):** their proofs were already algebraic. They are flagged only
  because the audit attaches the following `omit [NormedAlgebra ℂ A] in` line to them. Adding
  `omit`/`include` as stop lines fixes this, but it also reclassifies about 100 declarations
  across the tree: for example, the global name `coeff` (an analytic def in FuchsianParam) stops
  marking every `.coeff` statement as analytic. That is left to the strangler hub.

Audit: `split_statement` no longer cuts at a `letI t := …` inside the statement (fixes the
`hessian_*_ofShape` pair and a few others). Per-theorem debt 8812 → 8811.

Re-proving changes the proofs, not the counts: these statements name the analytic definitions, so
they stay archimedean in the text audit.

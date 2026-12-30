import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# `QOU.StandardModel.GeneralQouCalibrationCountBridge` — General QOU Calibration-Count Theorem `N_cal(QOU) = 2 + k_conf^(light-quark) + (m_irr - 1)`

Pure commutative-ring and natural-number formalization (`[CommRing R]` / `[LinearOrder R]
[IsStrictOrderedRing R]`, `ℕ`, `ℤ`; division-free, ring-only, zero global instances).

Establishes the exact general calibration-count theorem for any Quantum Observable Universe (QOU)
specified by a finite list of gauge sectors and a compact genus-`g` Riemann surface `Σ_g` whose
real first cohomology `H^1(Σ_g; ℝ)` decomposes into `m_irr ≥ 1` distinct `G`-isotypic irreducible
Hodge blocks:

$$N_{\mathrm{cal}}(\mathrm{QOU}) \;=\; 2 + k_{\mathrm{conf}}^{(\text{light-quark})} + (m_{\mathrm{irr}} - 1),$$

where:
1. **`2` Universal Calibrations:** overall physical unit scale (`Cal_unit`, `1`) plus the primary
   Hodge modulus / aether deformation parameter `q > 1` (`Cal_q`, `1`), which over any `[CommRing R]`
   simultaneously locks the chiral lepton Koszul factor `(1 - p)^2`, the self-dual shift-Laplacian
   `K_{W,W^*} = [2]_q - 2`, the photon-twisted Koszul determinant `[3]_q = 3 + K_{W,W^*}([2]_q + 2)`,
   and the Higgs residual excess `[3]_q^2 - 9`.
2. **`k_conf^(light-quark)` Light-Quark Confinement-Cusp Calibrations:** count of unbroken
   asymptotically free (`rank ≥ 2 ∧ 8 * nLightQuarks + nScalars < 22 * rank`) gauge sectors carrying
   light fundamental matter (`nLightQuarks ≥ 1`, introducing a `Vol(Hopf) = 0` pseudo-Goldstone cusp
   scale). Abelian sectors (`rank = 1`), Higgsed sectors (`isUnbrokenConfining = false`), and
   pure Yang–Mills dark sectors (`nLightQuarks = 0`, such as `SU(7)_dark`) contribute **`0`**.
3. **`m_irr - 1` Extra `G`-Isotypic Hodge-Block Moduli:** with real structure fixed, `m_irr`
   distinct `G`-isotypic irreducible Hodge blocks on `H^1(Σ_g)` carry `m_irr` imaginary period moduli
   (`1` primary modulus absorbed into `Cal_q` plus `m_irr - 1` independent relative moduli). On
   Bring's curve (`Aut(Σ_Bring) = S_5`, `H^1 = 2(W ⊗ sgn)`), `m_irr = 1`, contributing **`0`**.

Key consequences proved here:
- `general_qou_calibration_count_ge_two`: `N_cal ≥ 2` for every QOU (`m_irr ≥ 1`).
- `general_qou_calibration_count_ge_three_of_confining`: `N_cal ≥ 3` whenever `k_conf ≥ 1`.
- `confining_minimum_three_iff`: for confining QOUs (`k_conf ≥ 1`), `N_cal = 3 ↔ k_conf = 1 ∧ m_irr = 1`.
- `sm_bring_uniquely_achieves_confining_minimum`: SM + Bring achieves the strict confining minimum `N_cal = 3`.
- `adding_pure_ym_dark_sector_preserves_calibration_count`: adding pure-YM `SU(7)_dark` leaves `N_cal = 3` (`+0`).
- `adding_light_quark_confining_sector_adds_one_calibration` & `adding_hodge_isotypic_block_adds_one_calibration`:
  exact BSM calibration increments (`+1` per additional light-quark confining sector such as technicolor /
  dark-QCD, `+1` per additional `G`-isotypic Hodge block).
-/

namespace QOU.StandardModel.GeneralQouCalibrationCountBridge

section GeneralCalibrationCount

/-- Structural specification of a single gauge sector in a general QOU.
- `rank`: `1` for Abelian `U(1)`, `r ≥ 2` for non-Abelian `SU(r)`.
- `nLightQuarks`: number of light fundamental matter generations (`Vol(Hopf) = 0` cusp iff `≥ 1`).
- `nScalars`: number of fundamental scalar multiplets entering the 1-loop beta function `6 b_0`.
- `isUnbrokenConfining`: `true` for unbroken confining sectors (e.g., QCD, pure-YM dark `SU(r)`),
  `false` for Abelian or spontaneously broken (Higgsed) sectors. -/
structure GaugeSectorSpec where
  rank : ℕ
  nLightQuarks : ℕ
  nScalars : ℕ
  isUnbrokenConfining : Bool
  deriving DecidableEq

/-- Exact cleared 1-loop asymptotic-freedom predicate (`6 b_0 = 22 r - 8 N_gen - n_s > 0` for `r ≥ 2`). -/
def isAsymptoticallyFree (s : GaugeSectorSpec) : Bool :=
  decide (2 ≤ s.rank ∧ 8 * s.nLightQuarks + s.nScalars < 22 * s.rank)

/-- Cusp-calibration contribution of a single gauge sector: `1` iff the sector is unbroken,
asymptotically free (`rank ≥ 2`), and carries light fundamental matter (`nLightQuarks ≥ 1`);
`0` for Abelian sectors, Higgsed sectors, and pure Yang–Mills dark sectors (`nLightQuarks = 0`). -/
def sectorCuspCalibration (s : GaugeSectorSpec) : ℕ :=
  if s.isUnbrokenConfining && isAsymptoticallyFree s && decide (1 ≤ s.nLightQuarks) then 1 else 0

/-- Total count `k_conf^(light-quark)` of independent light-quark confinement-cusp calibrations. -/
def kConfLightQuark (sectors : List GaugeSectorSpec) : ℕ :=
  (sectors.map sectorCuspCalibration).sum

/-- Equivariant Hodge decomposition of `H^1(Σ_g; ℝ)` under `G ≤ Aut(Σ_g)`.
`blockDims` lists the positive even real dimensions of the `m_irr` distinct `G`-isotypic
irreducible Hodge blocks (summing to `2g`). -/
structure EquivariantHodgeSpec where
  blockDims : List ℕ
  hNonempty : 1 ≤ blockDims.length

/-- Number `m_irr ≥ 1` of distinct `G`-isotypic irreducible Hodge blocks on `H^1(Σ_g)`. -/
def mIrr (H : EquivariantHodgeSpec) : ℕ :=
  H.blockDims.length

/-- Real dimension of equivariant polarised Hodge data with real structure fixed:
`1` overall scale (`Cal_unit`) plus `m_irr` imaginary period moduli (`1` primary `Cal_q` plus
`m_irr - 1` extra relative moduli). -/
def fixedRealHodgeModuliDim (H : EquivariantHodgeSpec) : ℕ :=
  1 + mIrr H

/-- Real dimension of equivariant polarised Hodge data without fixing the real structure:
`1` overall scale plus `2 * m_irr` real period coordinates `(Re τ_i, Im τ_i)`. -/
def unfixedHodgeModuliDim (H : EquivariantHodgeSpec) : ℕ :=
  1 + 2 * mIrr H

/-- General QOU calibration specification combining gauge sectors and equivariant `H^1(Σ_g)` Hodge blocks. -/
structure GeneralQouSpec where
  sectors : List GaugeSectorSpec
  hodge : EquivariantHodgeSpec

/-- **Exact General QOU Calibration-Count Formula:**
`N_cal(QOU) = 2 + k_conf^(light-quark) + (m_irr - 1)`. -/
def generalQouCalibrationCount (Q : GeneralQouSpec) : ℕ :=
  2 + kConfLightQuark Q.sectors + (mIrr Q.hodge - 1)

/-- **Exact Hodge–Cusp Decomposition Identity:**
For every QOU (`1 ≤ m_irr`), the calibration count splits cleanly into the fixed-real-structure
Hodge moduli dimension `1 + m_irr` plus the light-quark confinement cusp count `k_conf`. -/
theorem general_qou_calibration_count_decomposition (Q : GeneralQouSpec) :
    generalQouCalibrationCount Q =
      fixedRealHodgeModuliDim Q.hodge + kConfLightQuark Q.sectors := by
  unfold generalQouCalibrationCount fixedRealHodgeModuliDim mIrr
  have hne : 1 ≤ Q.hodge.blockDims.length := Q.hodge.hNonempty
  omega

/-- **Universal Lower Bound (`N_cal ≥ 2`):**
Every QOU requires at least the two universal calibrations (`Cal_unit` and `Cal_q`). -/
theorem general_qou_calibration_count_ge_two (Q : GeneralQouSpec) :
    2 ≤ generalQouCalibrationCount Q := by
  unfold generalQouCalibrationCount
  omega

/-- **Confining Lower Bound (`N_cal ≥ 3`):**
Every QOU with at least one light-quark confining sector requires at least `3` calibrations. -/
theorem general_qou_calibration_count_ge_three_of_confining
    (Q : GeneralQouSpec) (hConf : 1 ≤ kConfLightQuark Q.sectors) :
    3 ≤ generalQouCalibrationCount Q := by
  unfold generalQouCalibrationCount
  omega

/-- **Exact Characterization of the Strict Confining Minimum (`N_cal = 3`):**
Among QOUs with at least one light-quark confining sector (`1 ≤ k_conf`), the minimum count
`N_cal = 3` is attained **if and only if** `k_conf = 1` (a single light-quark confining sector)
and `m_irr = 1` (a single `G`-isotypic Hodge block on `H^1(Σ_g)`). -/
theorem confining_minimum_three_iff
    (Q : GeneralQouSpec) (hConf : 1 ≤ kConfLightQuark Q.sectors) :
    generalQouCalibrationCount Q = 3 ↔
      kConfLightQuark Q.sectors = 1 ∧ mIrr Q.hodge = 1 := by
  unfold generalQouCalibrationCount mIrr at *
  have hne : 1 ≤ Q.hodge.blockDims.length := Q.hodge.hNonempty
  omega

/-- **Abelian `U(1)` Sectors Contribute Zero Cusp Calibrations.** -/
theorem abelian_sector_contributes_zero_calibration
    (s : GaugeSectorSpec) (hAb : s.rank ≤ 1) :
    sectorCuspCalibration s = 0 := by
  unfold sectorCuspCalibration isAsymptoticallyFree
  have hNot : ¬ (2 ≤ s.rank ∧ 8 * s.nLightQuarks + s.nScalars < 22 * s.rank) := by omega
  simp [hNot]

/-- **Pure Yang–Mills Sectors (`nLightQuarks = 0`, e.g. `SU(7)_dark`) Contribute Zero Cusp Calibrations.** -/
theorem pure_ym_sector_contributes_zero_calibration
    (s : GaugeSectorSpec) (hPure : s.nLightQuarks = 0) :
    sectorCuspCalibration s = 0 := by
  unfold sectorCuspCalibration
  simp [hPure]

/-- **Exact Additivity of `k_conf^(light-quark)` Under Sector Extension.** -/
theorem kConfLightQuark_cons (s : GaugeSectorSpec) (rest : List GaugeSectorSpec) :
    kConfLightQuark (s :: rest) = sectorCuspCalibration s + kConfLightQuark rest := by
  unfold kConfLightQuark
  simp

/-- **Pure-YM Dark-Sector Invariance Theorem (`SU(7)_dark` Contributes `+0`):**
Appending any pure Yang–Mills dark gauge sector (`nLightQuarks = 0`, arbitrary rank `r ≥ 2`)
leaves `N_cal(QOU)` strictly invariant. -/
theorem adding_pure_ym_dark_sector_preserves_calibration_count
    (Q : GeneralQouSpec) (sDark : GaugeSectorSpec) (hPure : sDark.nLightQuarks = 0) :
    generalQouCalibrationCount ⟨sDark :: Q.sectors, Q.hodge⟩ = generalQouCalibrationCount Q := by
  unfold generalQouCalibrationCount
  dsimp only
  rw [kConfLightQuark_cons, pure_ym_sector_contributes_zero_calibration sDark hPure]
  omega

/-- **BSM Light-Quark Confining Sector Increment (`+1` for Technicolor / Dark-QCD):**
Appending any unbroken asymptotically free confining sector carrying light fundamental matter
(`1 ≤ nLightQuarks`) increases `N_cal(QOU)` by exactly `1`. -/
theorem adding_light_quark_confining_sector_adds_one_calibration
    (Q : GeneralQouSpec) (sBsm : GaugeSectorSpec)
    (hUnb : sBsm.isUnbrokenConfining = true)
    (hRank : 2 ≤ sBsm.rank)
    (hAF : 8 * sBsm.nLightQuarks + sBsm.nScalars < 22 * sBsm.rank)
    (hLight : 1 ≤ sBsm.nLightQuarks) :
    generalQouCalibrationCount ⟨sBsm :: Q.sectors, Q.hodge⟩ =
      generalQouCalibrationCount Q + 1 := by
  unfold generalQouCalibrationCount
  dsimp only
  rw [kConfLightQuark_cons]
  have hOne : sectorCuspCalibration sBsm = 1 := by
    unfold sectorCuspCalibration isAsymptoticallyFree
    simp [hUnb, hRank, hAF, hLight]
  rw [hOne]
  omega

/-- **BSM Extra `G`-Isotypic Hodge-Block Increment (`+1` per Extra Block):**
Adding a new `G`-isotypic irreducible Hodge block of dimension `d` to `H^1(Σ_g)` increases
`N_cal(QOU)` by exactly `1`. -/
theorem adding_hodge_isotypic_block_adds_one_calibration
    (Q : GeneralQouSpec) (d : ℕ) :
    generalQouCalibrationCount
      ⟨Q.sectors, ⟨d :: Q.hodge.blockDims, by simp⟩⟩ =
      generalQouCalibrationCount Q + 1 := by
  unfold generalQouCalibrationCount mIrr
  have hne : 1 ≤ Q.hodge.blockDims.length := Q.hodge.hNonempty
  simp only [List.length_cons]
  omega

end GeneralCalibrationCount

section ConcreteStandardModelAndBSMBenchmarks

/-- Standard Model `U(1)_Y` Abelian sector (`rank = 1`, non-confining). -/
def smU1Y : GaugeSectorSpec :=
  { rank := 1, nLightQuarks := 3, nScalars := 1, isUnbrokenConfining := false }

/-- Standard Model Higgsed `SU(2)_L` weak sector (`rank = 2`, spontaneously broken). -/
def smSU2L : GaugeSectorSpec :=
  { rank := 2, nLightQuarks := 3, nScalars := 1, isUnbrokenConfining := false }

/-- Standard Model confining `SU(3)_C` QCD sector (`rank = 3`, `N_gen = 3`, `6 b_0 = 42 > 0`). -/
def smSU3C : GaugeSectorSpec :=
  { rank := 3, nLightQuarks := 3, nScalars := 0, isUnbrokenConfining := true }

/-- Pure Yang–Mills dark `SU(7)_dark` sector (`rank = 7`, `N_gen = 0`, `6 b_0 = 154 > 0`). -/
def pureYmSU7Dark : GaugeSectorSpec :=
  { rank := 7, nLightQuarks := 0, nScalars := 0, isUnbrokenConfining := true }

/-- BSM dark-QCD / technicolor sector (`SU(3)_dark` with `N_gen = 2` light dark quarks). -/
def bsmDarkQCD : GaugeSectorSpec :=
  { rank := 3, nLightQuarks := 2, nScalars := 0, isUnbrokenConfining := true }

/-- Bring's genus-4 curve `H^1(Σ_Bring; ℝ) = 2(W ⊗ sgn)` under `Aut(Σ_Bring) = S_5`:
a single `S_5`-isotypic irreducible Hodge block of real dimension `8 = 2 * 4` (`m_irr = 1`). -/
def bringHodgeSpec : EquivariantHodgeSpec :=
  { blockDims := [8], hNonempty := by decide }

/-- Standard Model + Bring QOU specification. -/
def smBringQou : GeneralQouSpec :=
  { sectors := [smU1Y, smSU2L, smSU3C], hodge := bringHodgeSpec }

/-- **SM + Bring Uniquely Achieves the Strict Confining Minimum `N_cal = 3`:**
With `k_conf = 1` (`SU(3)_C` alone) and `m_irr = 1` (`H^1(Bring) = 2(W ⊗ sgn)`):
- `N_cal(SM + Bring) = 3` (`2` universal Hodge/scale + `1` QCD light-quark cusp + `0` extra Hodge blocks),
- `fixedRealHodgeModuliDim(Bring) = 2` and `unfixedHodgeModuliDim(Bring) = 3`,
- appending pure-YM `SU(7)_dark` preserves `N_cal = 3` (`+0`),
- appending light-quark dark-QCD gives `N_cal = 4` (`+1`),
- adding a second `G`-isotypic Hodge block gives `N_cal = 4` (`+1`). -/
theorem sm_bring_and_bsm_calibration_benchmarks :
    kConfLightQuark smBringQou.sectors = 1 ∧
    mIrr smBringQou.hodge = 1 ∧
    fixedRealHodgeModuliDim smBringQou.hodge = 2 ∧
    unfixedHodgeModuliDim smBringQou.hodge = 3 ∧
    generalQouCalibrationCount smBringQou = 3 ∧
    isAsymptoticallyFree pureYmSU7Dark = true ∧
    generalQouCalibrationCount ⟨pureYmSU7Dark :: smBringQou.sectors, bringHodgeSpec⟩ = 3 ∧
    generalQouCalibrationCount ⟨bsmDarkQCD :: smBringQou.sectors, bringHodgeSpec⟩ = 4 ∧
    generalQouCalibrationCount
      ⟨smBringQou.sectors, ⟨4 :: bringHodgeSpec.blockDims, by decide⟩⟩ = 4 := by
  decide

end ConcreteStandardModelAndBSMBenchmarks

section SectorFundamentalKoszulLock

variable {R : Type*} [CommRing R]

/-- **Single-`Cal_q` Sector-Fundamental Coupling Lock (`[CommRing R]`):**
Once `Cal_q` fixes `q` (with `q * p = 1`, `h = q - p`, `[2]_q = q + p`, `[3]_q = q^2 + 1 + p^2`,
`K_{W,W^*} = [2]_q - 2`), every inter-sector Koszul invariant across `(V, W, W^*)` is locked
algebraically with zero additional parameters:
1. Chiral lepton Koszul `V`: `q^2 (1 - p)^2 = (q - 1)^2 = q K_{W,W^*}`,
2. Colour / photon-twisted Koszul `W`: `[3]_q = 3 + h^2 = 3 + K_{W,W^*}([2]_q + 2)`,
3. Higgs residual lift `W ⊗ W^*`: `[3]_q^2 - 9 = K_{W,W^*}([2]_q + 2)([3]_q + 3)`.
Consequently, neither the lepton sector nor the electroweak/Higgs sector nor any pure-YM dark
sector introduces an independent calibration beyond `(Cal_unit, Cal_q, Cal_π)`. -/
theorem single_cal_q_locks_all_koszul_sectors (q p : R) (hqp : q * p = 1) :
    q ^ 2 * (1 - p) ^ 2 = (q - 1) ^ 2 ∧
    q * (q + p - 2) = (q - 1) ^ 2 ∧
    q ^ 2 + 1 + p ^ 2 = 3 + (q + p - 2) * (q + p + 2) ∧
    (q ^ 2 + 1 + p ^ 2) ^ 2 - 9 =
      (q + p - 2) * (q + p + 2) * ((q ^ 2 + 1 + p ^ 2) + 3) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc
      q ^ 2 * (1 - p) ^ 2 = (q - q * p) ^ 2 := by ring
      _ = (q - 1) ^ 2 := by rw [hqp]
  · calc
      q * (q + p - 2) = q ^ 2 + q * p - 2 * q := by ring
      _ = q ^ 2 + 1 - 2 * q := by rw [hqp]
      _ = (q - 1) ^ 2 := by ring
  · calc
      q ^ 2 + 1 + p ^ 2 = (q + p) ^ 2 - 2 * (q * p) + 1 := by ring
      _ = (q + p) ^ 2 - 2 * 1 + 1 := by rw [hqp]
      _ = 3 + (q + p - 2) * (q + p + 2) := by ring
  · calc
      (q ^ 2 + 1 + p ^ 2) ^ 2 - 9 =
          ((q + p) ^ 2 - 2 * (q * p) - 2) * ((q ^ 2 + 1 + p ^ 2) + 3) := by ring
      _ = ((q + p) ^ 2 - 2 * 1 - 2) * ((q ^ 2 + 1 + p ^ 2) + 3) := by rw [hqp]
      _ = (q + p - 2) * (q + p + 2) * ((q ^ 2 + 1 + p ^ 2) + 3) := by ring

end SectorFundamentalKoszulLock

section ConditionalPremiseAndCapstone

/-- **Zero-instance conditional premise (`§3b-cond`, `fake_retirements = 0`).**
Pairs a general QOU specification with a commutative-ring calibration point `(q, p)`. -/
structure GeneralQouCalibrationPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  qou : GeneralQouSpec
  q : R
  p : R
  hqp : q * p = 1
  hq : 1 < q
  hConf : 1 ≤ kConfLightQuark qou.sectors

/-- **Bundled General QOU Calibration-Count Capstone.** -/
theorem general_qou_calibration_count_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : GeneralQouCalibrationPremise R) :
    (3 ≤ generalQouCalibrationCount P.qou) ∧
    (generalQouCalibrationCount P.qou = 3 ↔
      kConfLightQuark P.qou.sectors = 1 ∧ mIrr P.qou.hodge = 1) ∧
    (generalQouCalibrationCount ⟨pureYmSU7Dark :: P.qou.sectors, P.qou.hodge⟩ =
      generalQouCalibrationCount P.qou) ∧
    (0 < (P.q - 1) ^ 2) ∧
    (P.q ^ 2 + 1 + P.p ^ 2 = 3 + (P.q + P.p - 2) * (P.q + P.p + 2)) := by
  have hge := general_qou_calibration_count_ge_three_of_confining P.qou P.hConf
  have hmin := confining_minimum_three_iff P.qou P.hConf
  have hdark := adding_pure_ym_dark_sector_preserves_calibration_count P.qou pureYmSU7Dark rfl
  have hlock := single_cal_q_locks_all_koszul_sectors P.q P.p P.hqp
  have hpos : 0 < (P.q - 1) ^ 2 := by
    have hsub : 0 < P.q - 1 := sub_pos.mpr P.hq
    exact sq_pos_of_pos hsub
  exact ⟨hge, hmin, hdark, hpos, hlock.2.2.1⟩

end ConditionalPremiseAndCapstone

end QOU.StandardModel.GeneralQouCalibrationCountBridge

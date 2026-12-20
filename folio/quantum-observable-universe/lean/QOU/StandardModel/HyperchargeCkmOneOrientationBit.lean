/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.StandardModel.TwistChargeAnomalyReduction
import QOU.StandardModel.ComplexSkewCayleyJarlskog

/-!
# One orientation bit for the hypercharge sign and the CKM CP sign; Check A premises

Bean `qou-n24q` (hypercharge bit; chirality bit `qou-h0zz`), follow-on to the CKM CP sign row
(PR #15589, on the Hodge-dual route of PR #15461, conditional on `conj:ckm-hodge-dual-coupling`,
bean `qou-jyhx`). Audit: `/mnt/project-files/n12-electroweak-attack-2026-12-18/
followon-hypercharge-bit-qou-n24q.md`.

## Results

1. **One bit for `sign Y` and `sign J_CKM` (§1).** Two signs of the bit pair `(χ, C)` that both
   have character `C` determine each other: `sign J = κ · sign Y` with `κ` independent of
   `(χ, C)` (`signJ_eq_kappa_mul_signY`). The pair takes two values, not four
   (`pair_takes_two_values`). With one `χ`-row (the GMO `ε`) the readout is injective, so two bits
   remain overall (`two_bits_remain`).
2. **`J` is `C`-odd, unconditionally (§2).** Conjugating all four Cayley steps negates the
   Jarlskog plaquette (`jarlskog_conj_odd`); on the Hodge-dual shape (purely imaginary up steps,
   real down steps) this is exactly the orientation reversal `rJ ↦ −rJ`
   (`jarlskog_hodge_shape_orientation_odd`).
3. **`κ` is not a universal constant (§3).** At two positive rational points of the Hodge-dual
   shape the plaquette has opposite signs (`hodge_shape_plaquette_signs`). So `κ` is the sign of
   a polynomial in the coupling magnitudes: `C`-invariant (not a bit), but not fixed by the
   orientation or by the positivity conventions. It is fixed only once the magnitudes are.
4. **Check A (§4).** (N) The untwisted neutrino follows from `def:neutrino-knot`'s data (word
   `σ₁`, writhe `+1`, framing `+1`) by Călugăreanu's `Lk = Tw + Wr` (`neutrino_tw_zero`), provided
   charge reads `Tw`, not `Lk`; reading `Lk` gives a gravitational anomaly
   (`selfLinking_reading_anomalous`). The CP image alone cannot give (N): `ν ≠ ν̄` on framed words.
   (H) Under the CP image with isospin reversal `ι T = 3 − T`, the four allowed doublet pairs fall
   into two orbits, both closed under `ι` (`iota_orbits`); hydrogen neutrality is the choice of the
   orbit of `(2, 0)`, i.e. one common matter orientation for quarks and leptons
   (`hydrogen_iff_common_orientation`). `def:antiparticle` maps each orbit to itself, so it cannot
   make that choice. On the `5̄ ⊕ Λ²5` pattern, (H) follows from a neutral upper lepton
   (`hydrogen_of_su5Pattern`).
5. **Check A's fields from the premises (§5).** `checkA_fields_of_premises` gives both fields of
   `CategoricalRibbonHyperchargeDerivationHypothesis` from the `5̄ ⊕ Λ²5` pattern and a neutral
   upper lepton. No term or instance of the class is built (Rule 13a): the premises are not
   derived here. `checkA_premises_consistent` shows they are satisfiable.

Integer, rational and commutative-ring algebra only. No measured value enters, no sign is
adopted, no `sorry`, no axiom.

-- Ref: [calugareanu1961] G. Călugăreanu, Czechoslovak Math. J. 11 (1961) 588.
-- Ref: [white1969] J. H. White, Amer. J. Math. 91 (1969) 693.
-- Ref: [jarlskog1985] C. Jarlskog, Phys. Rev. Lett. 55 (1985) 1039.
-- Ref: [foot-lew-volkas1993] R. Foot, H. Lew, R. R. Volkas, J. Phys. G 19 (1993) 361.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HyperchargeCkmOneOrientationBit

/-! ## 1. Two `C`-rows are one bit -/

/-- A sign of the bit pair `(χ, C)` with character `C`: blind to `χ`, flipped by `C`. -/
def HasCharC (s : ℤˣ × ℤˣ → ℤˣ) : Prop :=
  (∀ a b, s (-a, b) = s (a, b)) ∧ (∀ a b, s (a, -b) = -s (a, b))

/-- A sign with character `χ`: flipped by `χ`, blind to `C`. -/
def HasCharChi (s : ℤˣ × ℤˣ → ℤˣ) : Prop :=
  (∀ a b, s (-a, b) = -s (a, b)) ∧ (∀ a b, s (a, -b) = s (a, b))

theorem eq_of_charC {s : ℤˣ × ℤˣ → ℤˣ} (h : HasCharC s) (a b : ℤˣ) :
    s (a, b) = s (1, 1) * b := by
  rcases Int.units_eq_one_or a with rfl | rfl <;>
    rcases Int.units_eq_one_or b with rfl | rfl <;> simp [h.1, h.2]

theorem eq_of_charChi {s : ℤˣ × ℤˣ → ℤˣ} (h : HasCharChi s) (a b : ℤˣ) :
    s (a, b) = s (1, 1) * a := by
  rcases Int.units_eq_one_or a with rfl | rfl <;>
    rcases Int.units_eq_one_or b with rfl | rfl <;> simp [h.1, h.2]

/-- The product of two `C`-rows is blind to both bits. -/
theorem product_invariant {sY sJ : ℤˣ × ℤˣ → ℤˣ} (hY : HasCharC sY) (hJ : HasCharC sJ)
    (a b : ℤˣ) : sJ (a, b) * sY (a, b) = sJ (1, 1) * sY (1, 1) := by
  rw [eq_of_charC hY, eq_of_charC hJ]
  rcases Int.units_eq_one_or b with rfl | rfl <;> simp

/-- **`sign J = κ · sign Y`**, with `κ = sJ(1,1)·sY(1,1)` independent of the bits. -/
theorem signJ_eq_kappa_mul_signY {sY sJ : ℤˣ × ℤˣ → ℤˣ} (hY : HasCharC sY) (hJ : HasCharC sJ)
    (p : ℤˣ × ℤˣ) : sJ p = (sJ (1, 1) * sY (1, 1)) * sY p := by
  obtain ⟨a, b⟩ := p
  rw [← product_invariant hY hJ a b, mul_assoc, ← sq, Int.units_sq, mul_one]

/-- And conversely `sign Y = κ · sign J`. -/
theorem signY_eq_kappa_mul_signJ {sY sJ : ℤˣ × ℤˣ → ℤˣ} (hY : HasCharC sY) (hJ : HasCharC sJ)
    (p : ℤˣ × ℤˣ) : sY p = (sJ (1, 1) * sY (1, 1)) * sJ p := by
  rw [signJ_eq_kappa_mul_signY hY hJ p, ← mul_assoc, mul_comm (sJ (1, 1) * sY (1, 1)),
    ← sq, Int.units_sq, one_mul]

/-- The two rows have the same fibres: they flip together. -/
theorem same_fibres {sY sJ : ℤˣ × ℤˣ → ℤˣ} (hY : HasCharC sY) (hJ : HasCharC sJ)
    (p p' : ℤˣ × ℤˣ) : sY p = sY p' ↔ sJ p = sJ p' := by
  rw [signJ_eq_kappa_mul_signY hY hJ p, signJ_eq_kappa_mul_signY hY hJ p']
  exact ⟨fun h => by rw [h], fun h => mul_left_cancel h⟩

/-- **One bit:** the pair `(sign Y, sign J)` takes two values, not four. -/
theorem pair_takes_two_values {sY sJ : ℤˣ × ℤˣ → ℤˣ} (hY : HasCharC sY) (hJ : HasCharC sJ)
    (p : ℤˣ × ℤˣ) :
    (sY p, sJ p) = (sY (1, 1), sJ (1, 1)) ∨ (sY p, sJ p) = (-sY (1, 1), -sJ (1, 1)) := by
  obtain ⟨a, b⟩ := p
  rw [eq_of_charC hY a b, eq_of_charC hJ a b]
  rcases Int.units_eq_one_or b with rfl | rfl
  · left; simp
  · right; simp

/-- **Two bits remain:** with one `χ`-row (the GMO `ε`, `MurphyOctetQDeformedGmo`), the readout
`(sign ε, sign Y)` separates all four bit pairs. -/
theorem two_bits_remain {sE sY : ℤˣ × ℤˣ → ℤˣ} (hE : HasCharChi sE) (hY : HasCharC sY) :
    Function.Injective (fun p => (sE p, sY p)) := by
  rintro ⟨a, b⟩ ⟨a', b'⟩ h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only at h1 h2
  rw [eq_of_charChi hE a b, eq_of_charChi hE a' b'] at h1
  rw [eq_of_charC hY a b, eq_of_charC hY a' b'] at h2
  exact Prod.ext (mul_left_cancel h1) (mul_left_cancel h2)

/-! ## 2. The Jarlskog plaquette is odd under complex conjugation -/

section Conj

open QOU.StandardModel.ComplexSkewCayleyJarlskog

variable {R : Type*} [CommRing R]

/-- Entrywise complex conjugation of a `3 × 3` matrix over `CkmGauss R`. -/
def conjMat (A : CkmMat3 R) : CkmMat3 R :=
  { a11 := CkmGauss.conj A.a11, a12 := CkmGauss.conj A.a12, a13 := CkmGauss.conj A.a13
    a21 := CkmGauss.conj A.a21, a22 := CkmGauss.conj A.a22, a23 := CkmGauss.conj A.a23
    a31 := CkmGauss.conj A.a31, a32 := CkmGauss.conj A.a32, a33 := CkmGauss.conj A.a33 }

theorem numer_conj (z12 z23 : CkmGauss R) :
    cayleySectorNumer (CkmGauss.conj z12) (CkmGauss.conj z23) =
      conjMat (cayleySectorNumer z12 z23) := by
  ext <;> dsimp only [cayleySectorNumer, conjMat, CkmGauss.conj, CkmGauss.mul,
    CkmGauss.scaleReal, CkmGauss.ofReal, CkmGauss.normSq] <;> ring

theorem conjMat_mul (A B : CkmMat3 R) :
    conjMat (CkmMat3.mul A B) = CkmMat3.mul (conjMat A) (conjMat B) := by
  ext <;> dsimp only [conjMat, CkmMat3.mul, CkmMat3.sum3, CkmGauss.add, CkmGauss.conj,
    CkmGauss.mul] <;> ring

theorem conjMat_conjTranspose (A : CkmMat3 R) :
    CkmMat3.conjTranspose (conjMat A) = conjMat (CkmMat3.conjTranspose A) := by
  ext <;> rfl

theorem plaquette_conjMat (V : CkmMat3 R) :
    jarlskogPlaquette1122 (conjMat V) = -jarlskogPlaquette1122 V := by
  simp only [jarlskogPlaquette1122, conjMat, CkmGauss.mul, CkmGauss.conj]; ring

/-- **The CKM CP sign is `C`-odd:** conjugating the four Cayley steps negates the plaquette.
No hypothesis on the steps. -/
theorem jarlskog_conj_odd (w12 w23 z12 z23 : CkmGauss R) :
    jarlskogPlaquette1122 (ckmTwoSectorNumer (CkmGauss.conj w12) (CkmGauss.conj w23)
        (CkmGauss.conj z12) (CkmGauss.conj z23)) =
      -jarlskogPlaquette1122 (ckmTwoSectorNumer w12 w23 z12 z23) := by
  simp only [ckmTwoSectorNumer, numer_conj, conjMat_conjTranspose, ← conjMat_mul,
    plaquette_conjMat]

/-- On the Hodge-dual shape (up steps `i a_u`, `i c_u`; down steps real), reversing the
orientation `rJ ↦ −rJ` negates the plaquette. -/
theorem jarlskog_hodge_shape_orientation_odd (au cu ad cd : R) :
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, -au⟩ ⟨0, -cu⟩ ⟨ad, 0⟩ ⟨cd, 0⟩) =
      -jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, au⟩ ⟨0, cu⟩ ⟨ad, 0⟩ ⟨cd, 0⟩) := by
  have h := jarlskog_conj_odd (R := R) ⟨0, au⟩ ⟨0, cu⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
  simpa [CkmGauss.conj] using h

end Conj

/-! ## 3. The relative constant `κ` is not fixed by the orientation -/

open QOU.StandardModel.ComplexSkewCayleyJarlskog in
/-- **Probe P-n24q-1 (preregistered).** At two positive rational points of the Hodge-dual shape,
with the same orientation and the same positivity conventions, the plaquette has opposite
signs. So the sign of `J` at a fixed orientation, hence `κ`, depends on the coupling magnitudes. -/
theorem hodge_shape_plaquette_signs :
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℚ) ⟨0, 1 / 10⟩ ⟨0, 1 / 5⟩ ⟨3 / 10, 0⟩
        ⟨1 / 10, 0⟩) = -193817547 / 62500000000 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℚ) ⟨0, 1 / 10⟩ ⟨0, 1 / 2⟩ ⟨1 / 5, 0⟩
        ⟨1 / 10, 0⟩) = 4463684253 / 312500000000 := by
  constructor <;>
    norm_num [jarlskogPlaquette1122, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul,
      CkmMat3.conjTranspose, CkmMat3.sum3, CkmGauss.mul, CkmGauss.conj, CkmGauss.add,
      CkmGauss.scaleReal, CkmGauss.ofReal, CkmGauss.normSq]

/-! ## 4. Check A: the two premises -/

open QOU.StandardModel.AnomalyFreeHypercharge
open QOU.StandardModel.TwistChargeAnomalyReduction

/-- **(N) from `def:neutrino-knot`.** Călugăreanu–White: `Lk = Tw + Wr`. The neutrino is the
closure of `σ₁ ∈ B₂` (writhe `+1`) with framing `+1`; the antineutrino `σ₁⁻¹` (writhe `−1`) with
framing `−1`. Both have `Tw = 0`. -/
theorem neutrino_tw_zero (Lk Tw Wr : ℤ) (hC : Lk = Tw + Wr) (hLk : Lk = 1) (hWr : Wr = 1) :
    Tw = 0 := by omega

theorem antineutrino_tw_zero (Lk Tw Wr : ℤ) (hC : Lk = Tw + Wr) (hLk : Lk = -1)
    (hWr : Wr = -1) : Tw = 0 := by omega

/-- With the twist reading `Q = Tw/3`, the untwisted neutrino gives Check A's neutrino premise. -/
theorem neutrino_charge_zero (Lk Tw Wr : ℤ) (hC : Lk = Tw + Wr) (hLk : Lk = 1) (hWr : Wr = 1) :
    ((Tw : ℚ) / 3) = 0 := by
  rw [neutrino_tw_zero Lk Tw Wr hC hLk hWr]; norm_num

/-- **Reading charge off the self-linking `Lk` instead of `Tw` is anomalous:** `Q_ν = Lk/3 = 1/3`
gives gravitational anomaly `1/3`. So (N) is exactly "charge reads `Tw`, not `Lk`". -/
theorem selfLinking_reading_anomalous (Qu : ℚ) :
    anomGrav (doubletCharges Qu ((1 : ℚ) / 3)) ≠ 0 ∧ ¬ AnomalyFree (doubletCharges Qu (1 / 3)) := by
  refine ⟨by rw [anomGrav_doublet]; norm_num, ?_⟩
  rw [anomalyFree_doublet_iff]; norm_num

/-- The CP image on a doublet's total twists, with isospin reversal: `(T_up, T_up − 3) ↦
(−(T_up − 3), −T_up)`, i.e. `T_up ↦ 3 − T_up`. -/
def iota (T : ℤ) : ℤ := 3 - T

theorem iota_involutive (T : ℤ) : iota (iota T) = T := by unfold iota; ring

/-- `ι` swaps the two allowed quark doublets and the two allowed lepton doublets. -/
theorem iota_swaps_allowed :
    iota 1 = 2 ∧ iota 2 = 1 ∧ iota 0 = 3 ∧ iota 3 = 0 := by decide

/-- The CP image is a doublet's conjugate doublet: twists negate and the isospin order reverses. -/
theorem iota_is_cp_image (T : ℤ) : (iota T, iota T - 3) = (-(T - 3), -T) := by
  unfold iota; simp only [Prod.mk.injEq]; constructor <;> ring

/-- Quarks and leptons labelled with one common matter orientation: `(T_u, T_ν)` lies in the
`ι × ι` orbit of the survivor `(2, 0)`. -/
def CommonOrientation (Tu Tnu : ℤ) : Prop := (Tu = 2 ∧ Tnu = 0) ∨ (Tu = 1 ∧ Tnu = 3)

/-- **Both orbits are closed under the joint CP image**, so `def:antiparticle` cannot select the
common-orientation orbit. -/
theorem iota_orbits (Tu Tnu : ℤ) :
    CommonOrientation (iota Tu) (iota Tnu) ↔ CommonOrientation Tu Tnu := by
  unfold CommonOrientation iota; omega

/-- **(H) is the common orientation.** For allowed doublets with an untwisted neutrino, hydrogen
neutrality holds iff quarks and leptons share one matter orientation. -/
theorem hydrogen_iff_common_orientation (Tu : ℤ) :
    (2 * Tu + (Tu - 3) + (0 - 3) = 0) ↔ CommonOrientation Tu 0 := by
  unfold CommonOrientation; omega

/-- Among allowed doublet pairs, anomaly freedom is (N) plus the common orientation. -/
theorem anomalyFree_iff_N_and_common (Tu Tnu : ℤ) :
    AnomalyFree (twistCharges Tu Tnu) ↔ Tnu = 0 ∧ CommonOrientation Tu Tnu := by
  rw [anomalyFree_twist_iff]; unfold CommonOrientation; omega

/-- **(H) on the `5̄ ⊕ Λ²5` pattern:** a neutral upper (`T₃ = +½`) lepton gives hydrogen
neutrality, `Q(uud) + Q(e) = 0`. -/
theorem hydrogen_of_su5Pattern (c : Charges ℚ) (hp : IsSU5Pattern c)
    (hν : charge c (.L 0) = 0) (a : Fin 3) :
    2 * charge c (.Q a 0) + charge c (.Q a 1) + charge c (.L 1) = 0 := by
  have hy := ((hypercharge_sign_is_neutrino_isospin c hp).1).1 hν
  obtain ⟨y2, y3, htr, hL, -, hQ, -, -⟩ := hp
  simp only [charge, twoT3, hyp, hL, hQ]
  rw [hQ] at hy
  linarith

/-! ## 5. Check A's two fields from the premises (no carrier instance) -/

/-- **Check A from the `5̄ ⊕ Λ²5` pattern and a neutral upper lepton:** the two fields
(`anomalyFree`, `neutral`) of
`HopfFramingAndHirzebruchDefect.CategoricalRibbonHyperchargeDerivationHypothesis`.
No term or instance of the class is built (Rule 13a): neither premise is derived from the QOU
axioms here. -/
theorem checkA_fields_of_premises (c : Charges ℚ) (hp : IsSU5Pattern c)
    (hν : charge c (.L 0) = 0) : AnomalyFree c ∧ HasNeutralLepton c :=
  ⟨su5Pattern_anomalyFree c hp, ⟨0, hν⟩⟩

/-- The premises are satisfiable (non-vacuity): `yQ = 1/6` on the pattern. -/
theorem checkA_premises_consistent :
    ∃ c : Charges ℚ, IsSU5Pattern c ∧ charge c (.L 0) = 0 := by
  refine ⟨⟨1 / 6, -2 / 3, 1 / 3, -1 / 2, 1⟩, ⟨-1 / 2, 1 / 3, by norm_num, rfl, rfl, by norm_num,
    by norm_num, by norm_num⟩, ?_⟩
  simp only [charge, twoT3, hyp]; norm_num

end QOU.StandardModel.HyperchargeCkmOneOrientationBit

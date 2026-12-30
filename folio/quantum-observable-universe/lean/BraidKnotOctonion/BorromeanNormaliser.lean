import BraidKnotOctonion.BorromeanTraceExpansion
import BraidKnotOctonion.ThreeStrandStarForm
import HeckeTemperleyLieb.SignLineBar
import HeckeTemperleyLieb.HeckeH3AlgebraLaws

/-!
# The normaliser of the Borromean observable

`normaliser_every_item` states every claim of the remark on the normaliser `[3]_q!/q³`. The algebra `H₃(q)` is the free module on
`1, σ₀, σ₁, σ₁σ₀, σ₀σ₁, σ₀σ₁σ₀` with the product `mulNF`, over any commutative ring in which `q` and `[2]_q` are invertible.
-/

namespace QOU.BraidKnot.BorromeanNormaliser

open PowerSeries QOU.Machinery.H3 QOU.MassTheory.Backing.H3MarkovWenzlWeights
open QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon QOU.BraidKnot.BorromeanTrace

section ring
variable {R : Type*} [CommRing R]

/-- `[3]_q! = (q + q⁻¹)(q² + 1 + q⁻²)`. -/
def fac (q qi : R) : R := (q + qi) * (q ^ 2 + 1 + qi ^ 2)

/-- The unnormalised antisymmetriser `∑_w (-q)^{-ℓ(w)} σ_w`. -/
def anti (qi : R) : Fin 6 → R := ![1, -qi, -qi, qi ^ 2, qi ^ 2, -qi ^ 3]

/-- `σ₀⁻¹` and `σ₁⁻¹`. -/
def inv₀ (h : R) : Fin 6 → R := ![-h, 1, 0, 0, 0, 0]
@[inherit_doc inv₀] def inv₁ (h : R) : Fin 6 → R := ![-h, 0, 1, 0, 0, 0]

/-- The weight of the trivial partition, `[4]_q / [2]_q³`. -/
def y3 (q qi u : R) : R := (q ^ 3 + q + qi + qi ^ 3) * u ^ 3

/-- The coefficient of `1` in a product: `σ_w` and `σ_{w⁻¹}` are dual bases (the coordinates 3 and 4 are inverse to each other). -/
theorem coeff_one_mul (h : R) (v w : Fin 6 → R) :
    mulNF h v w 0 = v 0 * w 0 + v 1 * w 1 + v 2 * w 2 + v 3 * w 4 + v 4 * w 3 + v 5 * w 5 := by
  simp [mulNF, mulσ₀, mulσ₁]; ring

/-- The form `(v, w) ↦ τ(v w)` is perfect. -/
theorem perfect (h : R) (f : (Fin 6 → R) →ₗ[R] R) : ∃! w : Fin 6 → R, ∀ v, f v = mulNF h v w 0 := by
  let e : Fin 6 → Fin 6 → R := fun i => Pi.single i 1
  have hf : ∀ v, f v = v 0 * f (e 0) + v 1 * f (e 1) + v 2 * f (e 2) + v 3 * f (e 3) + v 4 * f (e 4) + v 5 * f (e 5) := fun v => by
    conv_lhs => rw [← Finset.univ_sum_single v]
    rw [map_sum, Fin.sum_univ_six]
    have : ∀ i, f (Pi.single i (v i)) = v i * f (e i) := fun i => by
      rw [← smul_eq_mul, ← map_smul]; congr 1; funext j; simp [e, Pi.single_apply]
    simp only [this]
  refine ⟨![f (e 0), f (e 1), f (e 2), f (e 4), f (e 3), f (e 5)], fun v => ?_, fun w hw => ?_⟩
  · rw [coeff_one_mul, hf]; simp
  · funext i
    fin_cases i <;> simp [hw, coeff_one_mul, e]

/-- The decomposition of the symmetrising trace, without denominators. -/
theorem decomposition (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) (v : Fin 6 → R) :
    fac q qi * v 0 = qi ^ 3 * chi1 q v + q ^ 3 * chi1 (-qi) v + (q + qi) * (rho21 q qi u v).trace := by
  rw [chi21 q qi u hq hu]
  simp only [fac, chi1]
  have e2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  grind

/-- The three constants are the Schur elements, and nothing else is. -/
theorem schur (q qi u a b c : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    (∀ v : Fin 6 → R, v 0 = a * chi1 q v + b * chi1 (-qi) v + c * (rho21 q qi u v).trace) ↔
      q ^ 3 * fac q qi * a = 1 ∧ qi ^ 3 * fac q qi * b = 1 ∧ (q ^ 2 + 1 + qi ^ 2) * c = 1 := by
  have e2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  constructor
  · intro H
    have h0 := H ![1, 0, 0, 0, 0, 0]
    have h3 := H ![0, 0, 0, 1, 0, 0]
    have h5 := H ![0, 0, 0, 0, 0, 1]
    rw [chi21 q qi u hq hu] at h0 h3 h5
    simp [chi1] at h0 h3 h5
    have hc : c = a * q ^ 2 + b * qi ^ 2 := by linear_combination h3
    have hb : b = a * q ^ 6 := by linear_combination q ^ 3 * h5 - b * e3
    have ha : a * (1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6) = 1 := by
      rw [hc, hb] at h0
      linear_combination -h0 - 2 * a * q ^ 4 * e2
    have f : q ^ 3 * fac q qi = 1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6 := by
      simp only [fac]
      grind
    have f' : qi ^ 3 * fac q qi * q ^ 6 = q ^ 3 * fac q qi := by linear_combination q ^ 3 * fac q qi * e3
    refine ⟨by rw [f]; linear_combination ha, by rw [hb]; linear_combination a * f' + a * f + ha, ?_⟩
    rw [hc, hb]
    grind
  · rintro ⟨ha, hb, hc⟩ v
    have d := decomposition q qi u hq hu v
    have ef : fac q qi * (q ^ 3 * a) = 1 := by linear_combination ha
    have ea : a = qi ^ 3 * (q ^ 3 * a) := by linear_combination -a * e3
    have eb : b = q ^ 3 * (q ^ 3 * a) := by linear_combination q ^ 3 * (q ^ 3 * a) * hb - b * ef - b * fac q qi * q ^ 3 * a * e3
    have ec : c = (q + qi) * (q ^ 3 * a) := by
      have : (q ^ 2 + 1 + qi ^ 2) * ((q + qi) * (q ^ 3 * a)) = 1 := Eq.trans (by simp only [fac]; ring) ef
      linear_combination (q + qi) * (q ^ 3 * a) * hc - c * this
    rw [ec, eb]
    linear_combination (q ^ 3 * a) * d - v 0 * ef + chi1 q v * (-ea)

/-- `x₋² = c_sign x₋`. -/
theorem anti_sq (q qi : R) (hq : q * qi = 1) :
    mulNF (q - qi) (anti qi) (anti qi) = (qi ^ 3 * fac q qi) • anti qi := by
  have f : qi ^ 3 * fac q qi = 1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6 := by
    simp only [fac]
    grind
  rw [f]
  funext i
  fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁, anti] <;> grind

/-- The Markov weights at `z = q²/[2]_q`, and the comparison of `q³/[3]_q!` with the trivial one. -/
theorem weights (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    (q ^ 2 + 1) * (q ^ 2 * u) = q ^ 3 ∧ (q ^ 2 + 1) ^ 2 * y3 q qi u = q ^ 4 + 1 ∧
    (∀ a : R, fac q qi * a = 1 → (q ^ 3 * a = y3 q qi u ↔ 2 * q ^ 4 + q ^ 2 + 1 = 0)) := by
  have h1 : q ^ 2 + 1 = q * (q + qi) := by linear_combination -hq
  have hy : (q ^ 2 + 1) ^ 2 * y3 q qi u = q ^ 4 + 1 := by
    have e : y3 q qi u = ((q - qi) ^ 2 + 2) * u ^ 2 := by simp only [y3]; exact (algebra hq hu).2.1
    have e2 : ((q + qi) * u) ^ 2 = 1 := by rw [hu, one_pow]
    rw [h1, e]
    linear_combination q ^ 2 * ((q - qi) ^ 2 + 2) * e2 + (q * qi + 1 - 2 * q ^ 2) * hq
  refine ⟨by rw [h1]; linear_combination q ^ 3 * hu, hy, fun a ha => ?_⟩
  have fc : q ^ 3 * fac q qi = (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) := by simp only [fac]; grind
  have key : q ^ 6 * (q ^ 2 + 1) ^ 2 - (q ^ 4 + 1) * (q ^ 3 * fac q qi) = -(q ^ 2 + 1) * (2 * q ^ 4 + q ^ 2 + 1) := by
    rw [fc]; ring
  have un : (q ^ 2 + 1) * (qi * u) = 1 := by rw [h1]; linear_combination (q + qi) * u * hq + hu
  have uq : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  constructor
  · intro h
    have h' : (q ^ 2 + 1) ^ 2 * (q ^ 3 * a) = q ^ 4 + 1 := by rw [h, hy]
    have : (q ^ 2 + 1) * (2 * q ^ 4 + q ^ 2 + 1) = 0 := by
      linear_combination key - q ^ 3 * fac q qi * h' + (q ^ 2 + 1) ^ 2 * q ^ 6 * ha
    linear_combination qi * u * this - (2 * q ^ 4 + q ^ 2 + 1) * un
  · intro h
    have h' : q ^ 3 * fac q qi * ((q ^ 2 + 1) ^ 2 * (q ^ 3 * a) - (q ^ 4 + 1)) = 0 := by
      linear_combination key - (q ^ 2 + 1) * h + (q ^ 2 + 1) ^ 2 * q ^ 6 * ha
    have h2 : (q ^ 2 + 1) ^ 2 * (q ^ 3 * a) = q ^ 4 + 1 := by
      linear_combination qi ^ 3 * a * h' - ((q ^ 2 + 1) ^ 2 * (q ^ 3 * a) - (q ^ 4 + 1)) * (q ^ 3 * qi ^ 3 * ha + uq)
    have h3 : (q ^ 2 + 1) ^ 2 * (q ^ 3 * a - y3 q qi u) = 0 := by linear_combination h2 - hy
    linear_combination (qi * u) ^ 2 * h3 - (q ^ 3 * a - y3 q qi u) * ((q ^ 2 + 1) * (qi * u) + 1) * un

/-- The letters, their inverses and the Jones normalisation of a three-strand closure of writhe zero. -/
theorem jones_normalisation (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    trM (q ^ 2 * u) (q - qi) ![0, 1, 0, 0, 0, 0] = q ^ 2 * u ∧ trM (q ^ 2 * u) (q - qi) ![0, 0, 1, 0, 0, 0] = q ^ 2 * u ∧
    mulNF (q - qi) ![0, 1, 0, 0, 0, 0] (inv₀ (q - qi)) = unitNF ∧ mulNF (q - qi) ![0, 0, 1, 0, 0, 0] (inv₁ (q - qi)) = unitNF ∧
    q ^ 2 * u * trM (q ^ 2 * u) (q - qi) (inv₀ (q - qi)) = u ^ 2 ∧
    q ^ 2 * u * trM (q ^ 2 * u) (q - qi) (inv₁ (q - qi)) = u ^ 2 ∧ (q + qi) ^ 2 * u ^ 2 = 1 ∧
    (q + qi) ^ 2 * trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) = murasugiBorromeanJones (q ^ 2) (qi ^ 2) := by
  have e : q ^ 2 * u * (q ^ 2 * u - (q - qi)) = u ^ 2 := by
    linear_combination q ^ 2 * u * (q - qi) * hu + u ^ 2 * (q * qi + 1) * hq
  have e2 : (q + qi) ^ 2 * u ^ 2 = 1 := by linear_combination ((q + qi) * u + 1) * hu
  refine ⟨by simp [trM, TRM, Fin.sum_univ_six], by simp [trM, TRM, Fin.sum_univ_six], ?_, ?_, ?_, ?_, e2, ?_⟩
  · funext i; fin_cases i <;> simp [mulNF, mulσ₀, inv₀, unitNF]
  · funext i; fin_cases i <;> simp [mulNF, mulσ₁, inv₁, unitNF]
  · rw [← e]; simp [trM, TRM, Fin.sum_univ_six, inv₀]; ring
  · rw [← e]; simp [trM, TRM, Fin.sum_univ_six, inv₁]; ring
  · have hJ : murasugiBorromeanJones (q ^ 2) (qi ^ 2) =
        -(q ^ 2 + qi ^ 2) ^ 3 + 3 * (q ^ 2 + qi ^ 2) ^ 2 + (q ^ 2 + qi ^ 2) - 2 := by
      unfold murasugiBorromeanJones
      linear_combination (3 * (q ^ 2 + qi ^ 2) - 6) * (q * qi + 1) * hq
    rw [(algebra hq hu).2.2.2.2.2.1, hJ, show q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 by linear_combination 2 * hq]
    linear_combination (4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) * e2

/-- The cube of `V = σ₀σ₁⁻¹` and of its mirror image `σ₀⁻¹σ₁`. -/
theorem word_cube (z h : R) :
    let V := mulNF h ![0, 1, 0, 0, 0, 0] (inv₁ h)
    let W := mulNF h (inv₀ h) ![0, 0, 1, 0, 0, 0]
    borromeanNF h = mulNF h (mulNF h W W) W ∧ trM z h (mulNF h (mulNF h V V) V) = trM z h (borromeanNF h) := by
  intro V W
  have hV : V = ![0, -h, 0, 0, 1, 0] := by funext i; fin_cases i <;> simp [V, mulNF, mulσ₀, mulσ₁, inv₁]
  have hW : W = ![0, 0, -h, 0, 1, 0] := by funext i; fin_cases i <;> simp [W, mulNF, mulσ₀, mulσ₁, inv₀]
  have hV2 : mulNF h V V = ![h ^ 2, h ^ 3, -h, 1, -h ^ 2, 0] := by
    rw [hV]; funext i; fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring
  have hW2 : mulNF h W W = ![h ^ 2, -h, h ^ 3, 1, -h ^ 2, 0] := by
    rw [hW]; funext i; fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring
  have hV3 : mulNF h (mulNF h V V) V = ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0] := by
    rw [hV2, hV]; funext i; fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring
  refine ⟨?_, ?_⟩
  · rw [hW2, hW, borromeanNF_eq]; funext i; fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring
  · rw [hV3, borromeanNF_eq]; simp [trM, TRM, Fin.sum_univ_six]; ring

/-- `[3]_q!/q³` in terms of `h = q - q⁻¹` and `q⁻¹`. -/
theorem fac_h (q qi : R) (hq : q * qi = 1) :
    qi ^ 3 * fac q qi = ((q - qi) ^ 2 + 3) * (2 + (q - qi) ^ 2 - (3 * (q - qi) + (q - qi) ^ 3) * qi) := by
  simp only [fac]; grind

/-- The Markov trace of the Borromean braid has constant term `1`. -/
theorem trace_const {q p u : R⟦X⟧} (hq : q * p = 1) (hX : q - p = X) (hu : (q + p) * u = 1) :
    constantCoeff (trM (q ^ 2 * u) (q - p) (borromeanNF (q - p))) = 1 := by
  have hu2 : (X ^ 2 + 4) * u ^ 2 = 1 := by
    rw [← hX]; linear_combination ((q + p) * u + 1) * hu - 4 * u ^ 2 * hq
  rw [(algebra hq hu).2.2.2.2.2.1, hX, show (4 + X ^ 2 - 3 * X ^ 4 - X ^ 6) * u ^ 2 = 1 + X * (-(3 * X ^ 3 + X ^ 5) * u ^ 2) by
    linear_combination hu2]
  rw [map_add, map_mul, map_one, constantCoeff_X, zero_mul, add_zero]

/-- The first seven coefficients of `q⁻¹` in `R⟦h⟧`. -/
theorem qi_coeff {e : R} (he : 2 * e = 1) {q p : R⟦X⟧} (h0 : constantCoeff q = 1) (hq : q * p = 1) (hX : q - p = X) :
    coeff 0 p = 1 ∧ coeff 1 p = -e ∧ coeff 2 p = e ^ 3 ∧ coeff 3 p = 0 ∧ coeff 4 p = -e ^ 7 ∧ coeff 5 p = 0 := by
  have a0 : coeff 0 p = 1 := by
    have := congrArg constantCoeff hq
    rw [map_mul, h0, one_mul, map_one] at this
    rwa [coeff_zero_eq_constantCoeff_apply]
  have hp : p * p + X * p = 1 := by rw [← hX, ← hq]; ring
  have E : ∀ n, coeff (n + 1) (p * p) + coeff n p = 0 := fun n => by
    have := congrArg (coeff (n + 1)) hp
    rwa [map_add, coeff_succ_X_mul, coeff_one, if_neg (Nat.succ_ne_zero n)] at this
  have half : ∀ {x y : R}, 2 * x = y → x = e * y := fun {x y} h => by rw [← h]; linear_combination -x * he
  have E1 := E 0
  have E2 := E 1
  have E3 := E 2
  have E4 := E 3
  have E5 := E 4
  simp only [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, Finset.sum_range_succ, Finset.sum_range_zero, Nat.sub_zero,
    Nat.sub_self, Nat.reduceSub, Nat.reduceAdd, zero_add, a0] at E1 E2 E3 E4 E5
  have a1 : coeff 1 p = -e := by rw [half (x := coeff 1 p) (y := -1) (by linear_combination E1)]; ring
  rw [a1] at E2 E3 E4 E5
  have a2 : coeff 2 p = e ^ 3 := by
    rw [half (x := coeff 2 p) (y := e - e ^ 2) (by linear_combination E2)]
    linear_combination -(e ^ 2) * he
  rw [a2] at E3 E4 E5
  have a3 : coeff 3 p = 0 := by
    rw [half (x := coeff 3 p) (y := 0) (by linear_combination E3 + e ^ 3 * he), mul_zero]
  rw [a3] at E4 E5
  have a4 : coeff 4 p = -e ^ 7 := by
    rw [half (x := coeff 4 p) (y := -e ^ 6) (by linear_combination E4)]; ring
  rw [a4] at E5
  have a5 : coeff 5 p = 0 := by
    rw [half (x := coeff 5 p) (y := 0) (by linear_combination E5 - e ^ 7 * he), mul_zero]
  exact ⟨a0, a1, a2, a3, a4, a5⟩

/-- The expansion of `F_Bor` to order six. -/
theorem expansion {e : R} (he : 2 * e = 1) {q p u : R⟦X⟧} (h0 : constantCoeff q = 1) (hq : q * p = 1) (hX : q - p = X)
    (hu : (q + p) * u = 1) :
    let c : ℕ → R := fun n => coeff n (trM (q ^ 2 * u) (q - p) (borromeanNF (q - p)) * (p ^ 3 * fac q p))
    c 0 = 6 ∧ c 1 = -9 ∧ c 2 = 19 * e ∧ c 3 = -57 * e ^ 3 ∧ c 4 = -e ∧ c 5 = 649 * e ^ 7 ∧ c 6 = -7 := by
  intro c
  obtain ⟨a0, a1, a2, a3, a4, a5⟩ := qi_coeff he h0 hq hX
  have hu2 : (X ^ 2 + 4) * u ^ 2 = 1 := by
    rw [← hX]; linear_combination ((q + p) * u + 1) * hu - 4 * u ^ 2 * hq
  have hP : (X ^ 2 + 4) * (trM (q ^ 2 * u) (q - p) (borromeanNF (q - p)) * (p ^ 3 * fac q p)) =
      C 24 + C 26 * X ^ 2 + C (-9) * X ^ 4 + C (-20) * X ^ 6 + C (-36) * (X ^ 1 * p) + C (-33) * (X ^ 3 * p) + C 17 * (X ^ 5 * p) +
        X ^ 7 * (-(8 * X + X ^ 3) + (26 + 9 * X ^ 2 + X ^ 4) * p) := by
    rw [fac_h q p hq, (algebra hq hu).2.2.2.2.2.1, hX]
    simp only [map_neg, map_ofNat]
    linear_combination (4 + X ^ 2 - 3 * X ^ 4 - X ^ 6) * (X ^ 2 + 3) * (2 + X ^ 2 - (3 * X + X ^ 3) * p) * hu2
  obtain ⟨c0, c1, cn⟩ := coeff_rec hP
  have cc : ∀ {x y : R}, 4 * x = y → x = e ^ 2 * y := fun {x y} h => by
    rw [← h]; linear_combination (-(2 * e + 1) * x) * he
  have c2 := cn 0
  have c3 := cn 1
  have c4 := cn 2
  have c5 := cn 3
  have c6 := cn 4
  simp only [map_add, coeff_C_mul, coeff_X_pow, coeff_C, coeff_X_pow_mul', Nat.reduceAdd, Nat.reduceSub, Nat.reduceLeDiff, Nat.reduceEqDiff,
    if_true, if_false, zero_add, a0, a1, a2, a3, a4, a5, mul_zero, mul_one, add_zero, OfNat.ofNat_ne_zero, one_ne_zero,
    OfNat.zero_ne_ofNat, OfNat.one_ne_ofNat] at c0 c1 c2 c3 c4 c5 c6
  have k2 : 4 * e ^ 2 = 1 := by linear_combination (2 * e + 1) * he
  have k3 : 8 * e ^ 3 = 1 := by linear_combination 2 * e * k2 + he
  have k7 : 128 * e ^ 7 = 1 := by linear_combination 2 * e * (8 * e ^ 3 + 1) * k3 + he
  have d0 : c 0 = 6 := by linear_combination cc c0 + 6 * k2
  have d1 : c 1 = -9 := by linear_combination cc c1 - 9 * k2
  have d2 : c 2 = 19 * e := by
    linear_combination cc (show 4 * c 2 = 26 + 36 * e - 6 by linear_combination c2 - d0) + (9 * e + 5) * k2 - 5 * he
  have d3 : c 3 = -57 * e ^ 3 := by
    linear_combination cc (show 4 * c 3 = -36 * e ^ 3 - 24 by linear_combination c3 - d1) - 9 * e ^ 3 * k2 + 24 * e ^ 2 * he
  have d4 : c 4 = -e := by
    linear_combination cc (show 4 * c 4 = -9 + 14 * e by linear_combination c4 - d2) + (7 * e ^ 2 - e) * he
  have d5 : c 5 = 649 * e ^ 7 := by
    linear_combination cc (show 4 * c 5 = 36 * e ^ 7 + 24 * e ^ 3 + 17 by linear_combination c5 - d3) + 9 * e ^ 7 * k2 -
      24 * e ^ 5 * k2 - 17 * e ^ 2 * (8 * e ^ 3 * k2 + k3)
  have d6 : c 6 = -7 := by
    linear_combination cc (show 4 * c 6 = -20 - 16 * e by linear_combination c6 - d4) - 5 * k2 - 2 * k3
  exact ⟨d0, d1, d2, d3, d4, d5, d6⟩

/-- The series `q` with `q - q⁻¹ = h` and `q(0) = 1` is unique. -/
theorem q_unique {e : R} (he : 2 * e = 1) {q p q' p' : R⟦X⟧} (h0 : constantCoeff q = 1) (hq : q * p = 1) (hX : q - p = X)
    (h0' : constantCoeff q' = 1) (hq' : q' * p' = 1) (hX' : q' - p' = X) : q = q' := by
  have hu : IsUnit (q + p') := by
    rw [isUnit_iff_constantCoeff, map_add, h0, show p' = q' - X by rw [← hX']; ring, map_sub, h0', constantCoeff_X]
    exact isUnit_iff_exists_inv.2 ⟨e, by linear_combination he⟩
  obtain ⟨w, hw⟩ := isUnit_iff_exists_inv.1 hu
  have : (q - q') * (q + p') = 0 := by linear_combination q * (hX - hX') + hq - hq'
  linear_combination w * this - (q - q') * hw

/-- Powers of `q` times a regular element. -/
theorem power_iff (q : Rˣ) {f : R} (hf : ∀ x : R, x * f = 0 → x = 0) (a b : ℤ) :
    ((q ^ a : Rˣ) : R) * f = ((q ^ b : Rˣ) : R) * f ↔ q ^ (a - b) = 1 := by
  rw [zpow_sub, mul_inv_eq_one, Units.ext_iff]
  exact ⟨fun h => sub_eq_zero.1 (hf _ (by rw [sub_mul, h, sub_self])), fun h => by rw [h]⟩

/-- Which powers of `q` turn `[3]_q!` into the Schur element of a linear character, and which are bar-invariant. -/
theorem exponent (q : Rˣ) (k : ℤ) (hf : ∀ x : R, x * fac (q : R) ((q⁻¹ : Rˣ) : R) = 0 → x = 0) :
    (((q ^ k : Rˣ) : R) * fac (q : R) ((q⁻¹ : Rˣ) : R) = (q : R) ^ 3 * fac (q : R) ((q⁻¹ : Rˣ) : R) ↔ q ^ (k - 3) = 1) ∧
    (((q ^ k : Rˣ) : R) * fac (q : R) ((q⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 3 * fac (q : R) ((q⁻¹ : Rˣ) : R) ↔ q ^ (k + 3) = 1) ∧
    ((((q⁻¹) ^ k : Rˣ) : R) * fac ((q⁻¹ : Rˣ) : R) (q : R) = ((q ^ k : Rˣ) : R) * fac (q : R) ((q⁻¹ : Rˣ) : R) ↔ q ^ (2 * k) = 1) := by
  have fs : fac ((q⁻¹ : Rˣ) : R) (q : R) = fac (q : R) ((q⁻¹ : Rˣ) : R) := by simp only [fac]; ring
  refine ⟨?_, ?_, ?_⟩
  · rw [← power_iff q hf]; rfl
  · rw [← sub_neg_eq_add, ← power_iff q hf, zpow_neg]
    norm_cast
  · rw [fs, eq_comm, inv_zpow, ← zpow_neg, power_iff q hf, sub_neg_eq_add, two_mul]

theorem ordered {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (q : Sˣ) (h1 : 1 < (q : S)) :
    0 < ((q⁻¹ : Sˣ) : S) ∧ (∀ n : ℤ, q ^ n = 1 ↔ n = 0) ∧ ∀ x : S, x * fac (q : S) ((q⁻¹ : Sˣ) : S) = 0 → x = 0 := by
  have h0 : 0 < ((q⁻¹ : Sˣ) : S) := by
    refine pos_of_mul_pos_right (a := (q : S)) ?_ (zero_le_one.trans h1.le)
    rw [q.mul_inv]; exact one_pos
  have hn : ∀ n : ℕ, q ^ n = 1 → n = 0 := fun n h => by
    by_contra hn
    have := one_lt_pow₀ h1 hn
    rw [← Units.val_pow_eq_pow_val, h] at this
    exact lt_irrefl _ this
  refine ⟨h0, fun n => ⟨fun h => ?_, fun h => by rw [h, zpow_zero]⟩, fun x hx => ?_⟩
  · obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
    · rw [zpow_natCast] at h; exact_mod_cast hn m h
    · rw [zpow_neg, inv_eq_one, zpow_natCast] at h; simp [hn m h]
  · have hp : 0 < fac (q : S) ((q⁻¹ : Sˣ) : S) := by
      have : (0 : S) < q := one_pos.trans h1
      simp only [fac]; positivity
    exact (mul_eq_zero.1 hx).resolve_right hp.ne'

/-- The Markov trace of the Borromean braid is positive when `(q - q⁻¹)² ≤ 1`. -/
theorem trace_pos {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {q qi u : S} (hq : q * qi = 1)
    (hu : (q + qi) * u = 1) (h : (q - qi) ^ 2 ≤ 1) : 0 < trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) := by
  rw [(algebra hq hu).2.2.2.2.2.1]
  have hu0 : u ≠ 0 := fun h => by rw [h, mul_zero] at hu; exact zero_ne_one hu
  have h0 := sq_nonneg (q - qi)
  set t := (q - qi) ^ 2 with ht
  have h4 : (q - qi) ^ 4 = t ^ 2 := by rw [ht]; ring
  have h6 : (q - qi) ^ 6 = t ^ 3 := by rw [ht]; ring
  rw [h4, h6]
  have a1 : t ^ 2 ≤ 1 := pow_le_one₀ h0 h
  have a2 : t ^ 3 ≤ t := by
    have := mul_le_mul_of_nonneg_left a1 h0
    linarith [this, show t * t ^ 2 = t ^ 3 by ring]
  exact mul_pos (by linarith) (by positivity)

end ring

open SchurWeyl SchurWeyl.SignLineBar in
/-- **The normaliser of the Borromean observable: every statement of the remark.** -/
theorem normaliser_every_item :
    (∀ (R : Type*) [CommRing R] (q qi u : R), q * qi = 1 → (q + qi) * u = 1 →
      -- the coefficient of `1` is a symmetrising trace, and its Schur elements are the three constants and no others
      (∀ v w : Fin 6 → R, mulNF (q - qi) v w 0 = mulNF (q - qi) w v 0) ∧
      (∀ v w : Fin 6 → R, mulNF (q - qi) v w 0 = v 0 * w 0 + v 1 * w 1 + v 2 * w 2 + v 3 * w 4 + v 4 * w 3 + v 5 * w 5) ∧
      (∀ f : (Fin 6 → R) →ₗ[R] R, ∃! w : Fin 6 → R, ∀ v, f v = mulNF (q - qi) v w 0) ∧
      -- the three characters come from representations
      (∀ v w : Fin 6 → R, chi1 q (mulNF (q - qi) v w) = chi1 q v * chi1 q w ∧
        chi1 (-qi) (mulNF (q - qi) v w) = chi1 (-qi) v * chi1 (-qi) w ∧
        rho21 q qi u (mulNF (q - qi) v w) = rho21 q qi u v * rho21 q qi u w) ∧
      (∀ v : Fin 6 → R, fac q qi * v 0 = qi ^ 3 * chi1 q v + q ^ 3 * chi1 (-qi) v + (q + qi) * (rho21 q qi u v).trace) ∧
      (∀ a b c : R, (∀ v : Fin 6 → R, v 0 = a * chi1 q v + b * chi1 (-qi) v + c * (rho21 q qi u v).trace) ↔
        q ^ 3 * fac q qi * a = 1 ∧ qi ^ 3 * fac q qi * b = 1 ∧ (q ^ 2 + 1 + qi ^ 2) * c = 1) ∧
      -- the antisymmetriser
      mulNF (q - qi) (anti qi) (anti qi) = (qi ^ 3 * fac q qi) • anti qi ∧
      -- the Markov parameter and the Jones normalisation of a closure of writhe zero
      ((q ^ 2 + 1) * (q ^ 2 * u) = q ^ 3 ∧ trM (q ^ 2 * u) (q - qi) ![0, 1, 0, 0, 0, 0] = q ^ 2 * u ∧
        trM (q ^ 2 * u) (q - qi) ![0, 0, 1, 0, 0, 0] = q ^ 2 * u ∧
        mulNF (q - qi) ![0, 1, 0, 0, 0, 0] (inv₀ (q - qi)) = unitNF ∧ mulNF (q - qi) ![0, 0, 1, 0, 0, 0] (inv₁ (q - qi)) = unitNF ∧
        q ^ 2 * u * trM (q ^ 2 * u) (q - qi) (inv₀ (q - qi)) = u ^ 2 ∧
        q ^ 2 * u * trM (q ^ 2 * u) (q - qi) (inv₁ (q - qi)) = u ^ 2 ∧ (q + qi) ^ 2 * u ^ 2 = 1 ∧
        (q + qi) ^ 2 * trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) = murasugiBorromeanJones (q ^ 2) (qi ^ 2)) ∧
      -- `β = V³` with `V = σ₀σ₁⁻¹`, and its mirror image `(σ₀⁻¹σ₁)³`, have the same Markov trace
      (let V := mulNF (q - qi) ![0, 1, 0, 0, 0, 0] (inv₁ (q - qi))
       let W := mulNF (q - qi) (inv₀ (q - qi)) ![0, 0, 1, 0, 0, 0]
       borromeanNF (q - qi) = mulNF (q - qi) (mulNF (q - qi) W W) W ∧
         trM (q ^ 2 * u) (q - qi) (mulNF (q - qi) (mulNF (q - qi) V V) V) = trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi))) ∧
      -- the Markov weights
      (∀ v : Fin 6 → R, trM (q ^ 2 * u) (q - qi) v = y3 q qi u * chi1 q v + u ^ 2 * (rho21 q qi u v).trace + 0 * chi1 (-qi) v) ∧
      (q ^ 2 + 1) ^ 2 * y3 q qi u = q ^ 4 + 1 ∧
      (∀ a : R, fac q qi * a = 1 → (q ^ 3 * a = y3 q qi u ↔ 2 * q ^ 4 + q ^ 2 + 1 = 0)) ∧
      -- the other root of the quadratic relation
      (-qi - -q = q - qi ∧ -qi * -q = 1 ∧ (-qi + -q) * -u = 1 ∧ (∀ v : Fin 6 → R, chi1 (- -q) v = chi1 q v ∧
          (rho21 (-qi) (-q) (-u) v).trace = (rho21 q qi u v).trace) ∧
        (-qi) ^ 3 * fac (-qi) (-q) = qi ^ 3 * fac q qi ∧ (-q) ^ 3 * fac (-qi) (-q) = q ^ 3 * fac q qi ∧
        ∀ a : R, fac q qi * a = 1 → (-qi) ^ 3 * fac (-qi) (-q) * (q ^ 3 * a) = 1) ∧
      -- the character of degree two
      (rho21 q qi u unitNF).trace = 2) ∧
    -- the exponent of `q`
    (∀ (R : Type*) [CommRing R] (k : ℤ), (((1 : Rˣ) ^ k : Rˣ) : R) * fac 1 1 = 6) ∧
    (∀ (R : Type*) [CommRing R] (q : Rˣ) (k : ℤ), (∀ x : R, x * fac (q : R) ((q⁻¹ : Rˣ) : R) = 0 → x = 0) →
      (((q ^ k : Rˣ) : R) * fac (q : R) ((q⁻¹ : Rˣ) : R) = (q : R) ^ 3 * fac (q : R) ((q⁻¹ : Rˣ) : R) ↔ q ^ (k - 3) = 1) ∧
      (((q ^ k : Rˣ) : R) * fac (q : R) ((q⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 3 * fac (q : R) ((q⁻¹ : Rˣ) : R) ↔ q ^ (k + 3) = 1) ∧
      ((((q⁻¹) ^ k : Rˣ) : R) * fac ((q⁻¹ : Rˣ) : R) (q : R) = ((q ^ k : Rˣ) : R) * fac (q : R) ((q⁻¹ : Rˣ) : R) ↔ q ^ (2 * k) = 1)) ∧
    (∀ (S : Type*) [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (q : Sˣ) (k : ℤ), 1 < (q : S) →
      (((q ^ k : Sˣ) : S) * fac (q : S) ((q⁻¹ : Sˣ) : S) = (q : S) ^ 3 * fac (q : S) ((q⁻¹ : Sˣ) : S) ↔ k = 3) ∧
      (((q ^ k : Sˣ) : S) * fac (q : S) ((q⁻¹ : Sˣ) : S) = ((q⁻¹ : Sˣ) : S) ^ 3 * fac (q : S) ((q⁻¹ : Sˣ) : S) ↔ k = -3) ∧
      ((((q⁻¹) ^ k : Sˣ) : S) * fac ((q⁻¹ : Sˣ) : S) (q : S) = ((q ^ k : Sˣ) : S) * fac (q : S) ((q⁻¹ : Sˣ) : S) ↔ k = 0)) ∧
    -- the trace is positive near `q = 1`, and `q³/[3]_q!` is never the weight of the trivial partition over an ordered ring
    (∀ (S : Type*) [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (q qi u : S), q * qi = 1 → (q + qi) * u = 1 →
      ((q - qi) ^ 2 ≤ 1 → |trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi))| = trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi))) ∧
      ∀ a : S, fac q qi * a = 1 → q ^ 3 * a ≠ y3 q qi u) ∧
    -- `V³` is a pure braid of writhe zero, so a framing character is trivial on it
    (((Equiv.swap (0 : Fin 3) 1) * (Equiv.swap (1 : Fin 3) 2)⁻¹) ^ 3 = 1 ∧
      ∀ (G : Type*) [CommGroup G] (φ : FreeGroup (Fin 2) →* G), φ (.of 0) = φ (.of 1) → φ ((.of 0 * (.of 1)⁻¹) ^ 3) = 1) ∧
    -- the bar-invariant generator of the sign line has square constant `[3]_q!`
    (∀ (K : Type*) [CommRing K] (q : Kˣ), signGen q * signGen q = fac (q : K) ((q⁻¹ : Kˣ) : K) • signGen q ∧
      ∀ (τ : K →+* K) (bar : Hecke K (q : K) ((q⁻¹ : Kˣ) : K) 2 →+* Hecke K (q : K) ((q⁻¹ : Kˣ) : K) 2), τ q = ((q⁻¹ : Kˣ) : K) →
        (∀ c, bar (algebraMap K _ c) = algebraMap K _ (τ c)) →
        (∀ i, bar (Hecke.σ K (q : K) ((q⁻¹ : Kˣ) : K) 2 i) = Hecke.σInv K (q : K) ((q⁻¹ : Kˣ) : K) 2 i) →
        bar (signGen q) = signGen q ∧
        ∀ (ε : ℤˣ) (m : ℤ), bar ((((ε : ℤ) : K) * ((q ^ m : Kˣ) : K)) • signGen q) =
          (((ε : ℤ) : K) * ((q ^ m : Kˣ) : K)) • signGen q ↔ q ^ (2 * m) = 1) ∧
    -- the expansion in `h = q - q⁻¹`, over a ring in which `2` has the inverse `e`, and over `ℚ`
    (∀ (R : Type*) [CommRing R] (e : R), 2 * e = 1 →
      (∃ q qi u : R⟦X⟧, constantCoeff q = 1 ∧ q * qi = 1 ∧ q - qi = X ∧ (q + qi) * u = 1) ∧
      (∀ q p q' p' : R⟦X⟧, constantCoeff q = 1 → q * p = 1 → q - p = X → constantCoeff q' = 1 → q' * p' = 1 → q' - p' = X → q = q') ∧
      ∀ q qi u : R⟦X⟧, constantCoeff q = 1 → q * qi = 1 → q - qi = X → (q + qi) * u = 1 →
        constantCoeff (trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi))) = 1 ∧
        let c : ℕ → R := fun n => coeff n (trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) * (qi ^ 3 * fac q qi))
        c 0 = 6 ∧ c 1 = -9 ∧ c 2 = 19 * e ∧ c 3 = -57 * e ^ 3 ∧ c 4 = -e ∧ c 5 = 649 * e ^ 7 ∧ c 6 = -7) ∧
    (∀ q qi u : ℚ⟦X⟧, constantCoeff q = 1 → q * qi = 1 → q - qi = X → (q + qi) * u = 1 →
      let c : ℕ → ℚ := fun n => coeff n (trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) * (qi ^ 3 * fac q qi))
      c 0 = 6 ∧ c 1 = -9 ∧ c 2 = 19 / 2 ∧ c 3 = -57 / 8 ∧ c 4 = -1 / 2 ∧ c 5 = 649 / 128 ∧ c 6 = -7) ∧
    -- the two integers
    (Fintype.card (Equiv.Perm (Fin 3)) = 6 ∧ (1 + 1) * (1 + 1 + 1 ^ 2) = Fintype.card (Equiv.Perm (Fin 3)) ∧
      12 = 2 * Fintype.card (Equiv.Perm (Fin 3))) := by
  refine ⟨fun R _ q qi u hq hu => ⟨fun v w => ?_, coeff_one_mul _, perfect _,
      fun v w => ⟨ThreeStrandGram.chi1_mul (by linear_combination hq) v w,
        ThreeStrandGram.chi1_mul (by linear_combination hq) v w, ThreeStrandGram.rho21_mul hq hu v w⟩,
      decomposition q qi u hq hu, fun a b c => schur q qi u a b c hq hu, anti_sq q qi hq,
      ⟨(weights q qi u hq hu).1, jones_normalisation q qi u hq hu⟩, ?_, (h3_markov_wenzl_weights q qi u hq hu).1,
      (weights q qi u hq hu).2.1, (weights q qi u hq hu).2.2, ⟨by ring, by linear_combination hq, by linear_combination hu, fun v =>
        ⟨by rw [neg_neg], ?_⟩, by simp only [fac]; ring, by simp only [fac]; ring, fun a ha => ?_⟩, ?_⟩,
    fun R _ k => ?_, fun R _ q k hf => exponent q k hf, fun S _ _ _ q k h1 => ?_, fun S _ _ _ q qi u hq hu => ⟨fun h => ?_,
      fun a ha h => ?_⟩, ⟨by decide, fun G _ φ h => ?_⟩, fun K _ q => ?_, fun R _ e he => ⟨exists_q he,
      fun q p q' p' a b c d f g => q_unique he a b c d f g,
      fun q qi u h0 hq hX hu => ⟨?_, expansion he h0 hq hX hu⟩⟩, fun q qi u h0 hq hX hu => ?_, by decide, by decide, by decide⟩
  · simp [mulNF, mulσ₀, mulσ₁]; try ring
  · exact word_cube _ _
  · rw [chi21 q qi u hq hu, chi21 (-qi) (-q) (-u) (by linear_combination hq) (by linear_combination hu)]; ring
  · have e3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
    rw [show (-qi) ^ 3 * fac (-qi) (-q) = qi ^ 3 * fac q qi by simp only [fac]; ring]
    linear_combination q ^ 3 * qi ^ 3 * ha + e3
  · rw [chi21 q qi u hq hu]; simp [unitNF]
  · rw [one_zpow, Units.val_one]; simp only [fac]; norm_num
  · obtain ⟨-, hn, hf⟩ := ordered q h1
    obtain ⟨a, b, c⟩ := exponent q k hf
    rw [a, b, c, hn, hn, hn]
    exact ⟨by omega, by omega, by omega⟩
  · exact abs_of_pos (trace_pos hq hu h)
  · have := ((weights q qi u hq hu).2.2 a ha).1 h
    have p : 0 < 2 * q ^ 4 + q ^ 2 + 1 := by positivity
    exact p.ne' this
  · rw [map_pow, map_mul, map_inv, h, mul_inv_cancel, one_pow]
  · obtain ⟨-, h1, -, -, h5⟩ := sign_line_every_item (q := q)
    refine ⟨h1, fun τ bar ht hc hs => ?_⟩
    have := h5 τ bar ht hc hs
    exact ⟨this.1, this.2.2.2.2⟩
  · exact trace_const hq hX hu
  · obtain ⟨c0, c1, c2, c3, c4, c5, c6⟩ := expansion (e := (1 / 2 : ℚ)) (by norm_num) h0 hq hX hu
    exact ⟨c0, c1, c2.trans (by norm_num), c3.trans (by norm_num), c4.trans (by norm_num), c5.trans (by norm_num), c6⟩

end QOU.BraidKnot.BorromeanNormaliser

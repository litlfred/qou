/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelOfDatum
import QOU.StandardModel.GaugeEmbeddingVsSAxioms
import QOU.StandardModel.WZFibreSurfaceChoiceIndependence
import QOU.StandardModel.SelectedKHAndHiggsMidpointIndependence

/-!
# Electroweak choices over a model of S0–S2

Audit `docs/audits/2027-01-02-ew-gaps-formalize.md`.

Three files prove that an electroweak choice is not fixed by the axioms S0–S2 of
`def:standard-model`, but leave the last step by hand: the axioms are a proposition `P`, and the
models are paired with a proof of `P` only in prose. Here that step is in Lean. Everything is
stated over a model of the axioms built by `axioms_of_datum`.

**The model.** Let `K` be a principal ideal domain and `s` a unit of `K` with `s^m - 1` a unit for
every `m > 0`, and let the strand algebras of `oneQDatum s` be flat (over a field: `s` not a root of
unity; flatness is `UniverseDatum.flat_of_isField`). These are the hypotheses of `axioms_hold`. The
quantum universe `oneQDatum s` has a strand of degree two and one of degree three, both with
`q = s⁶`, and it satisfies `Axioms` (`sm_model`). `SMModel s k` says: some datum, strands, charge and generations
satisfy `Axioms` with charges `(-2k, 3k)`, and the degree-two (weak) strand has `q = s⁶`. So the `q`
of every readout below is the `q` of the weak strand of a model of S0–S2.

**What is paired with the model.**

* (a) the two Higgs objects of `GaugeEmbeddingVsSAxioms` (`higgs_objects_over_model`): with the same
  model, the tensor object fails the gauge embedding and the restriction of scalars satisfies it;
* (b) the two W/Z readings of `WZFibreSurfaceChoiceIndependence` (`wz_choice_over_model`);
* (c) the two rungs `k_H = 1, 2` and the two readings of the Plancherel premise of
  `SelectedKHAndHiggsMidpointIndependence` (`kH_over_model`, `higgs_reading_over_model`).

**The remaining electroweak premises.** `def:wz-carrier-fibre-surface-mass` has rules 1 (weight
`D^(2k-2)`, `CarrierMassOnFibreSurface`) and 3 (one scale, `MassLinear`); the Higgs row has the
Plancherel premise `6 m_H = [3]_q v` (`HiggsPlancherelAndCriticalityClass`). None is derived from
S0–S2, because `Axioms` takes no mass, trace factor or weight. Each is proved free here by two
readouts over the same model that agree on everything except the premise and report different
ratios:

* rule 1 against the genus weight `D^(k-1)`, the Euler weight with parameter `λ`, `λ² = D`
  (`rule1_free`, `rule1_free_over_model`);
* rule 3 against one scale per carrier (`rule3_free`, `rule3_free_over_model`);
* the Plancherel premise against the undeformed `2 m = v` (`plancherel_free`,
  `plancherel_free_over_model`).

The non-vanishing of the trace factors used there is `plancherelTwoP_ne_zero`: at a `q` that is
not a root of unity, `2 P_n(q - q⁻¹) ≠ 0` for every `n`.

Models are over a principal ideal domain, as in `axioms_hold`; every identity is over
`[CommRing R]` or `[IsDomain R]`. No placeholder proof, no new axiom, no
matrix type, no bundled linear map, no fraction, no measured value, no `classical`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory
open QOU.QuantumUniverse QOU.StandardModel.StrandGrid
open QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12
open QOU.StandardModel.CarrierFibreSurfaceMassRatio
open QOU.StandardModel.WZFibreSurfaceChoiceIndependence
open QOU.StandardModel.GaugeEmbeddingVsSAxioms
open QOU.StandardModel.SelectedKHAndHiggsMidpointIndependence
open QOU.StandardModel.HiggsPlancherelAndSpectralTrace
open QOU.StandardModel.TwoStageWeinbergThresholdRG
open QOU.StandardModel.TwoStageWeinbergThreeStageRG

universe u

namespace QOU.StandardModel.EWChoicesOverSMModel

/-! ## The model of S0–S2 -/

section Model

variable {K : Type u} [CommRing K] [IsDomain K] [IsPrincipalIdealRing K]

/-- **A model of S0–S2 with weak `q = s⁶`.** Some datum, two strands, a charge and three
generations satisfy `Axioms` with charges `(-2k, 3k)`, and the degree-two strand has `q = s⁶`. -/
def SMModel (s : Kˣ) (k : ℤ) : Prop :=
  ∃ (D : UniverseDatum K) (i j : Fin D.n) (g : D.G) (M : Fin 3 → Position → D.Cat),
    Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i)
      (D.Y j) (D.Y' j) (-2 * k) (3 * k) 3 M ∧ (D.strand i).q = s ^ 6

omit [IsPrincipalIdealRing K] in
/-- In a domain, `s^m - 1` a unit for every `m > 0` says that `s` is not a root of unity. -/
theorem ne_one_of_isUnit (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1)) :
    ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1 := fun m hm h =>
  (hs m hm).ne_zero (by rw [h, sub_self])

/-- **The model exists**: `axioms_of_datum` at `oneQDatum s`, with the hypotheses of
`axioms_hold` (over a field, `hf` is `UniverseDatum.flat_of_isField`). -/
theorem sm_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ} (hk : k ≠ 0) : SMModel s k := by
  refine ⟨oneQDatum s, (0 : Fin 2), (1 : Fin 2), ⟨.ofAdd 1⟩, _,
    axioms_of_datum _ hf (show (0 : Fin 2) ≠ 1 by decide) rfl rfl
      (oneQDatum_generic s hs _) (oneQDatum_generic s hs _) (oneQDatum_q s) ⟨.ofAdd 1⟩
      (oneQDatum_charge s fun m hm => sub_ne_zero.1 (hs m hm).ne_zero) hk, ?_⟩
  change (s ^ 3) ^ 2 = s ^ 6
  rw [← pow_mul]

omit [IsDomain K] [IsPrincipalIdealRing K] in
/-- The weak `q = s⁶` and its inverse `s⁻⁶` multiply to one. -/
theorem q_mul_qi (s : Kˣ) : (s : K) ^ 6 * ((s⁻¹ : Kˣ) : K) ^ 6 = 1 := by
  rw [← mul_pow, ← Units.val_mul, mul_inv_cancel, Units.val_one, one_pow]

omit [IsDomain K] [IsPrincipalIdealRing K] in
/-- The weak `q = s⁶` is not a root of unity. -/
theorem q_not_root (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) :
    ∀ m : ℕ, 0 < m → ((s : K) ^ 6) ^ m ≠ 1 := fun m hm => by
  rw [← pow_mul]; exact hs _ (Nat.mul_pos (by norm_num) hm)

omit [IsDomain K] [IsPrincipalIdealRing K] in
/-- `[2]_q = s⁶ + s⁻⁶` is a unit: `s⁶ (s⁶ + s⁻⁶) (s¹² - 1) = s²⁴ - 1`. -/
theorem qplus_isUnit (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1)) :
    IsUnit ((s : K) ^ 6 + ((s⁻¹ : Kˣ) : K) ^ 6) := by
  have hq := q_mul_qi s
  have e : ((s : K) ^ 6 + ((s⁻¹ : Kˣ) : K) ^ 6) * ((s : K) ^ 6 * ((s : K) ^ 12 - 1))
      = (s : K) ^ 24 - 1 := by linear_combination ((s : K) ^ 12 - 1) * hq
  have hu := hs 24 (by norm_num)
  rw [← e] at hu
  exact isUnit_of_mul_isUnit_left hu

end Model

/-! ## Facts about a `q` that is not a root of unity -/

section NotRoot

variable {R : Type*} [CommRing R]

theorem sq_ne_one_of_not_root {q : R} (hqn : ∀ m : ℕ, 0 < m → q ^ m ≠ 1) : q ^ 2 ≠ 1 :=
  hqn 2 (by norm_num)

/-- `[2]_q = q + q⁻¹ ≠ 0`. -/
theorem qplus_ne_zero {q qi : R} (hq : q * qi = 1) (hqn : ∀ m : ℕ, 0 < m → q ^ m ≠ 1) :
    q + qi ≠ 0 := by
  intro h
  apply hqn 4 (by norm_num)
  have e : q ^ 2 = -1 := by linear_combination q * h - hq
  calc q ^ 4 = (q ^ 2) ^ 2 := by ring
    _ = 1 := by rw [e]; ring

/-- `h = q - q⁻¹ ≠ 0`. -/
theorem h_ne_zero {q qi : R} (hq : q * qi = 1) (hqn : ∀ m : ℕ, 0 < m → q ^ m ≠ 1) :
    q - qi ≠ 0 := by
  intro h
  apply hqn 2 (by norm_num)
  linear_combination q * h + hq

/-- The dressing `D` with `2D = q + q⁻¹` is neither `0` nor `1`. -/
theorem dressing_ne [IsDomain R] {q qi D : R} (hq : q * qi = 1) (hqn : ∀ m : ℕ, 0 < m → q ^ m ≠ 1)
    (hD : 2 * D = q + qi) : D ≠ 0 ∧ D ≠ 1 := by
  refine ⟨fun h0 => qplus_ne_zero hq hqn (by rw [← hD, h0, mul_zero]), fun h1 => ?_⟩
  have e : (q - 1) ^ 2 = 0 := by linear_combination -q * hD + 2 * q * h1 - hq
  apply hqn 1 one_pos
  rw [pow_one]
  exact sub_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 e)

/-- **The trace factors do not vanish.** At a `q` that is not a root of unity,
`2 P_n(q - q⁻¹) ≠ 0` for every `n`: by `plancherelTwoP_laurent_schur_identity`,
`[2]_q · 2P_n = q^(2n+1) + q^(-(2n+1))`, and `q^(2n+1) + q^(-(2n+1)) = 0` would make
`q^(4n+2) = -1`, so `q^(8n+4) = 1`. -/
theorem plancherelTwoP_ne_zero {q qi : R} (hq : q * qi = 1) (hqn : ∀ m : ℕ, 0 < m → q ^ m ≠ 1)
    (n : ℕ) : plancherelTwoP n (q - qi) ≠ 0 := by
  intro h0
  have hl := plancherelTwoP_laurent_schur_identity hq n
  rw [h0, mul_zero] at hl
  have hp : (q * qi) ^ (2 * n + 1) = 1 := by rw [hq, one_pow]
  have e : q ^ (4 * n + 2) = -1 := by
    have : q ^ (4 * n + 2) = q ^ (2 * n + 1) * q ^ (2 * n + 1) := by rw [← pow_add]; ring_nf
    rw [this]
    rw [mul_pow] at hp
    linear_combination q ^ (2 * n + 1) * hl.symm - hp
  apply hqn (8 * n + 4) (by omega)
  calc q ^ (8 * n + 4) = (q ^ (4 * n + 2)) ^ 2 := by rw [← pow_mul]; ring_nf
    _ = 1 := by rw [e]; ring

end NotRoot

/-! ## Rule 1 of `def:wz-carrier-fibre-surface-mass` is free -/

section Rule1

variable {R : Type*} [CommRing R]

/-- The genus weight of carrier `k`: `D^g` with `g = k - 1` the genus of the fibre surface of
`T(2,2k)`, in place of the Euler weight `D^(-χ) = D^(2g)`. Since `-χ = 2g` for these surfaces, it is
the Euler weight `λ^(-χ)` with `λ² = D`: the two readouts differ in the Euler parameter. -/
def genusWeight (D : R) (k : ℕ) : R := D ^ (k - 1)

/-- Mass read with the Plancherel trace factor, a weight `w` and one scale `c`. -/
def readMass (h c : R) (w : ℕ → R) (k : ℕ) : R := c * plancherelTwoP k h * w k

theorem readMass_linear (h c : R) (w : ℕ → R) :
    MassLinear (readMass h c w) (fun k => plancherelTwoP k h) w := ⟨⟨c, fun _ => rfl⟩⟩

theorem readMass_step (h : R) : StepFromHeckeTrace h (fun k => plancherelTwoP k h) := ⟨fun _ => rfl⟩

/-- The genus weight fails rule 1 unless `D² = D`. -/
theorem genusWeight_not_rule1 [IsDomain R] (D : R) (h0 : D ≠ 0) (h1 : D ≠ 1) :
    ¬ CarrierMassOnFibreSurface D (genusWeight D) := by
  intro hc
  have e := hc.fibre_weight 2 (by norm_num)
  change D ^ 1 = D ^ 2 at e
  have : D * (D - 1) = 0 := by linear_combination -e
  rcases mul_eq_zero.1 this with h | h
  · exact h0 h
  · exact h1 (sub_eq_zero.1 h)

/-- The cross difference of the Euler and genus readings is `c² · 2P₂ · 2P₃ · D⁴ · (D - 1)`. -/
theorem rule1_cross (D h c : R) :
    readMass h c (fibreWeight D) 3 * readMass h c (genusWeight D) 2
      - readMass h c (genusWeight D) 3 * readMass h c (fibreWeight D) 2
      = c ^ 2 * plancherelTwoP 2 h * plancherelTwoP 3 h * D ^ 4 * (D - 1) := by
  simp only [readMass, fibreWeight, genusWeight]
  norm_num
  ring

/-- **Rule 1 is free.** For every proposition `P` with a proof, at a `q` that is not a root of
unity, two readouts with the same trace factor `2P_k(h)` and the same scale: the first meets the
whole of `def:wz-carrier-fibre-surface-mass`, the second meets rules 2 and 3 with the genus weight
but not rule 1. Their `M_Z/M_W` differ. -/
theorem rule1_free [IsDomain R] (P : Prop) (hP : P) (q qi D c : R) (hq : q * qi = 1)
    (hqn : ∀ m : ℕ, 0 < m → q ^ m ≠ 1) (hD : 2 * D = q + qi) (hc : c ≠ 0) :
    ∃ (m₁ w₁ m₀ w₀ t : ℕ → R),
      (P ∧ WZCarrierFibreSurfaceMass D (q - qi) m₁ t w₁) ∧
      (P ∧ StepFromHeckeTrace (q - qi) t ∧ MassLinear m₀ t w₀ ∧
        ¬ CarrierMassOnFibreSurface D w₀) ∧
      m₁ 3 * m₀ 2 ≠ m₀ 3 * m₁ 2 := by
  obtain ⟨hD0, hD1⟩ := dressing_ne hq hqn hD
  refine ⟨readMass (q - qi) c (fibreWeight D), fibreWeight D, readMass (q - qi) c (genusWeight D),
    genusWeight D, fun k => plancherelTwoP k (q - qi),
    ⟨hP, wzCarrierFibreSurfaceMass_consistent D (q - qi) c⟩,
    ⟨hP, readMass_step _, readMass_linear _ _ _, genusWeight_not_rule1 D hD0 hD1⟩, ?_⟩
  intro heq
  have e := rule1_cross D (q - qi) c
  rw [heq, sub_self] at e
  have hne : c ^ 2 * plancherelTwoP 2 (q - qi) * plancherelTwoP 3 (q - qi) * D ^ 4 * (D - 1) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hc)
      (plancherelTwoP_ne_zero hq hqn 2)) (plancherelTwoP_ne_zero hq hqn 3)) (pow_ne_zero _ hD0))
      (sub_ne_zero.2 hD1)
  exact hne e.symm

end Rule1

/-! ## Rule 3 of `def:wz-carrier-fibre-surface-mass` is free -/

section Rule3

variable {R : Type*} [CommRing R]

/-- Mass read with a second scale `c'` on the `Z` carrier `k = 3`, and `c` elsewhere. -/
def twoScaleMass (h c c' : R) (w : ℕ → R) (k : ℕ) : R :=
  (if k = 3 then c' else c) * plancherelTwoP k h * w k

/-- The two-scale reading fails rule 3 when the `W` and `Z` products `2P_k · w_k` are nonzero and
`c' ≠ c`. -/
theorem twoScale_not_linear [IsDomain R] (h c c' : R) (w : ℕ → R) (hcc : c' ≠ c)
    (h2 : plancherelTwoP 2 h * w 2 ≠ 0) (h3 : plancherelTwoP 3 h * w 3 ≠ 0) :
    ¬ MassLinear (twoScaleMass h c c' w) (fun k => plancherelTwoP k h) w := by
  rintro ⟨c₀, hc₀⟩
  have e2 : c * plancherelTwoP 2 h * w 2 = c₀ * plancherelTwoP 2 h * w 2 := hc₀ 2
  have e3 : c' * plancherelTwoP 3 h * w 3 = c₀ * plancherelTwoP 3 h * w 3 := hc₀ 3
  have a2 : (c - c₀) * (plancherelTwoP 2 h * w 2) = 0 := by linear_combination e2
  have a3 : (c' - c₀) * (plancherelTwoP 3 h * w 3) = 0 := by linear_combination e3
  have b2 := sub_eq_zero.1 ((mul_eq_zero.1 a2).resolve_right h2)
  have b3 := sub_eq_zero.1 ((mul_eq_zero.1 a3).resolve_right h3)
  exact hcc (b3.trans b2.symm)

/-- The cross difference of the one-scale and two-scale readings is
`c (c - c') · 2P₂ w₂ · 2P₃ w₃`. -/
theorem rule3_cross (h c c' : R) (w : ℕ → R) :
    readMass h c w 3 * twoScaleMass h c c' w 2 - twoScaleMass h c c' w 3 * readMass h c w 2
      = c * (c - c') * (plancherelTwoP 2 h * w 2) * (plancherelTwoP 3 h * w 3) := by
  have e2 : twoScaleMass h c c' w 2 = c * plancherelTwoP 2 h * w 2 := rfl
  have e3 : twoScaleMass h c c' w 3 = c' * plancherelTwoP 3 h * w 3 := rfl
  rw [e2, e3]
  simp only [readMass]
  ring

/-- **Rule 3 is free.** For every proposition `P` with a proof, at a `q` that is not a root of
unity, two readouts with the same weight `D^(2k-2)` and the same trace factor: the first meets the
whole of `def:wz-carrier-fibre-surface-mass`, the second meets rules 1 and 2 with a second scale on
the `Z` carrier, and not rule 3. Their `M_Z/M_W` differ. -/
theorem rule3_free [IsDomain R] (P : Prop) (hP : P) (q qi D c c' : R) (hq : q * qi = 1)
    (hqn : ∀ m : ℕ, 0 < m → q ^ m ≠ 1) (hD : 2 * D = q + qi) (hc : c ≠ 0) (hcc : c' ≠ c) :
    ∃ (m₁ m₀ t w : ℕ → R),
      (P ∧ WZCarrierFibreSurfaceMass D (q - qi) m₁ t w) ∧
      (P ∧ CarrierMassOnFibreSurface D w ∧ StepFromHeckeTrace (q - qi) t ∧
        ¬ MassLinear m₀ t w) ∧
      m₁ 3 * m₀ 2 ≠ m₀ 3 * m₁ 2 := by
  obtain ⟨hD0, -⟩ := dressing_ne hq hqn hD
  have hp : ∀ k, plancherelTwoP k (q - qi) * fibreWeight D k ≠ 0 := fun k =>
    mul_ne_zero (plancherelTwoP_ne_zero hq hqn k) (pow_ne_zero _ hD0)
  refine ⟨readMass (q - qi) c (fibreWeight D), twoScaleMass (q - qi) c c' (fibreWeight D),
    fun k => plancherelTwoP k (q - qi), fibreWeight D,
    ⟨hP, wzCarrierFibreSurfaceMass_consistent D (q - qi) c⟩,
    ⟨hP, framed_fibre_surface D, readMass_step _,
      twoScale_not_linear _ c c' _ hcc (hp 2) (hp 3)⟩, ?_⟩
  intro heq
  have e := rule3_cross (q - qi) c c' (fibreWeight D)
  rw [heq, sub_self] at e
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero hc (sub_ne_zero.2 hcc.symm)) (hp 2)) (hp 3) e.symm

end Rule3

/-! ## The Plancherel premise `6 m_H = [3]_q v` is free -/

section Plancherel

variable {R : Type*} [CommRing R]

/-- The Plancherel premise holds at `v = 6u`, `m = [3]_q u`. -/
theorem plancherel_model (q qi u : R) (hq : q * qi = 1) :
    HiggsPlancherelAndCriticalityClass q qi (6 * u) (qDimSpin1 q qi * u) (qDimSpin1 q qi ^ 2)
      (qDimSpin1 q qi - 3) :=
  { q_mul_inv := hq
    six_mHPl_eq := by ring
    seventyTwo_lambdaPl_eq := rfl
    twentyFour_lambdaUV_eq := rfl }

/-- **The Plancherel premise is free.** For every proposition `P` with a proof, at `q` with
`q² ≠ 1` in a domain with `6 ≠ 0` and a nonzero `u`: with the same `q` and the same `v = 6u`, one
readout meets `HiggsPlancherelAndCriticalityClass` (`6 m = [3]_q v`), the other meets the
undeformed `2 m' = v` (the premise at `q = 1`) and not the premise; `m - m' = (q - q⁻¹)² u ≠ 0`. -/
theorem plancherel_free [IsDomain R] (P : Prop) (hP : P) (q qi u : R) (hq : q * qi = 1)
    (hq2 : q ^ 2 ≠ 1) (h6 : (6 : R) ≠ 0) (hu : u ≠ 0) :
    ∃ (v m m' lam72 lamUV24 : R),
      (P ∧ HiggsPlancherelAndCriticalityClass q qi v m lam72 lamUV24) ∧
      (P ∧ 2 * m' = v ∧ 6 * m' ≠ qDimSpin1 q qi * v) ∧ m ≠ m' := by
  have hh : (q - qi) ^ 2 ≠ 0 := pow_ne_zero 2 fun h0 => hq2 (by linear_combination q * h0 + hq)
  have hsk := qDimSpin1_minus_three_eq_skein_sq q qi hq
  refine ⟨6 * u, qDimSpin1 q qi * u, 3 * u, qDimSpin1 q qi ^ 2, qDimSpin1 q qi - 3,
    ⟨hP, plancherel_model q qi u hq⟩, ⟨hP, by ring, fun e => ?_⟩, fun e => ?_⟩
  · have : 6 * u * (q - qi) ^ 2 = 0 := by linear_combination -e - 6 * u * hsk
    exact mul_ne_zero (mul_ne_zero h6 hu) hh this
  · have : (q - qi) ^ 2 * u = 0 := by linear_combination e - u * hsk
    exact (mul_ne_zero hh hu) this

end Plancherel

/-! ## Everything over the model of S0–S2 -/

section OverModel

variable {K : Type u} [CommRing K] [IsDomain K] [IsPrincipalIdealRing K]

/-- **(a) The two Higgs objects over a model of S0–S2.** With the model `SMModel s k`: the tensor
object `V_y ⊗ V_y^*` carries S0's strand action (`XHIsTensor`) and fails the gauge embedding; the
restriction of scalars carries it (`XHIsRestriction`) and satisfies the gauge embedding. Both are
terms of `HiggsGaugeAction K`. Needs `2 ≠ 0` in `K` (`[i, k] = -2j`). -/
theorem higgs_objects_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ}
    (hk : k ≠ 0) (h2 : (2 : K) ≠ 0) :
    (SMModel s k ∧ XHIsTensor (naturalAction : HiggsGaugeAction K) ∧
        ¬ GaugeEmbedding (naturalAction : HiggsGaugeAction K)) ∧
    (SMModel s k ∧ XHIsRestriction (realifiedAction : HiggsGaugeAction K) ∧
        GaugeEmbedding (realifiedAction : HiggsGaugeAction K)) := by
  have hM := sm_model s hs hf hk
  refine ⟨⟨hM, natural_isTensor, ?_⟩, ⟨hM, realified_isRestriction,
    restriction_gaugeEmbedding _ realified_isRestriction⟩⟩
  rintro ⟨hK, -, -, -⟩
  have e := congrArg QuaternionAlgebra.imJ (hK qI 1)
  simp [naturalAction, qI, qK] at e
  exact h2 (by linear_combination -e)

/-- **(b) The W/Z framing shift over a model of S0–S2.** `wz_choice_independent` with
`P := SMModel s k`, at the weak `q = s⁶` of the model. -/
theorem wz_choice_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ} (hk : k ≠ 0)
    (D c : K) (hD : 2 * D = (s : K) ^ 6 + ((s⁻¹ : Kˣ) : K) ^ 6) (hc : c ≠ 0) :
    ∃ (m₁ t₁ m₀ t₀ w : ℕ → K),
      (SMModel s k ∧
        WZCarrierFibreSurfaceMass D ((s : K) ^ 6 - ((s⁻¹ : Kˣ) : K) ^ 6) m₁ t₁ w) ∧
      (SMModel s k ∧ CarrierMassOnFibreSurface D w ∧ MassLinear m₀ t₀ w ∧
        ¬ StepFromHeckeTrace ((s : K) ^ 6 - ((s⁻¹ : Kˣ) : K) ^ 6) t₀) ∧
      m₁ 3 * m₀ 2 ≠ m₀ 3 * m₁ 2 := by
  have hq := q_mul_qi s
  have hqn := q_not_root s (ne_one_of_isUnit s hs)
  exact wz_choice_independent (SMModel s k) (sm_model s hs hf hk) _ _ D c hq
    (sq_ne_one_of_not_root hqn) (qplus_isUnit s hs) hD hc

/-- **(c) The rung `k_H` over a model of S0–S2.** The two instances of `kH_independent`, each
with the model. -/
theorem kH_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ} (hk : k ≠ 0) :
    (SMModel s k ∧ SweedlerRungSplit (4 : ℤ) 1 1 3 1 ∧
      ThreeStageWeinbergThresholdRGClass ℤ
        1290 42 (-70) 2 126 (-90) 3 123 (-95) 1 2355 11730
        3 1 0 1 2 3 2 3 3 1 1 1875 785 30 3910 1 1 1 1 1 1 2 4) ∧
    (SMModel s k ∧ SweedlerRungSplit (4 : ℤ) 2 1 2 2 ∧
      ThreeStageWeinbergThresholdRGClass ℤ
        1290 42 (-70) 2 126 (-90) 2 123 (-95) 2 2340 11700
        3 1 0 1 2 3 2 2 3 1 2 1872 780 30 3900 1 1 1 1 1 1 2 4) ∧
    (2355 : ℤ) * 11700 - 2340 * 11730 ≠ 0 := by
  have hM := sm_model s hs hf hk
  obtain ⟨h1, h2, -, -, h5⟩ := kH_independent
  exact ⟨⟨hM, h1⟩, ⟨hM, h2⟩, h5⟩

/-- **(c′) The reading of the Plancherel premise over a model of S0–S2.** -/
theorem higgs_reading_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ}
    (hk : k ≠ 0) :
    (SMModel s k ∧ HiggsPlancherelReading (1 : ℤ) 1 6 3 9 0 3) ∧
    (SMModel s k ∧ HiggsPlancherelReading (1 : ℤ) 1 6 3 9 (-7) 4) ∧ (3 : ℤ) ≠ 4 := by
  have hM := sm_model s hs hf hk
  obtain ⟨h1, h2, h3⟩ := higgs_reading_independent
  exact ⟨⟨hM, h1⟩, ⟨hM, h2⟩, h3⟩

/-- **Rule 1 over the model**, at the weak `q = s⁶`. -/
theorem rule1_free_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ}
    (hk : k ≠ 0) (D c : K) (hD : 2 * D = (s : K) ^ 6 + ((s⁻¹ : Kˣ) : K) ^ 6) (hc : c ≠ 0) :
    ∃ (m₁ w₁ m₀ w₀ t : ℕ → K),
      (SMModel s k ∧
        WZCarrierFibreSurfaceMass D ((s : K) ^ 6 - ((s⁻¹ : Kˣ) : K) ^ 6) m₁ t w₁) ∧
      (SMModel s k ∧ StepFromHeckeTrace ((s : K) ^ 6 - ((s⁻¹ : Kˣ) : K) ^ 6) t ∧
        MassLinear m₀ t w₀ ∧ ¬ CarrierMassOnFibreSurface D w₀) ∧
      m₁ 3 * m₀ 2 ≠ m₀ 3 * m₁ 2 :=
  rule1_free (SMModel s k) (sm_model s hs hf hk) _ _ D c (q_mul_qi s) (q_not_root s (ne_one_of_isUnit s hs)) hD hc

/-- **Rule 3 over the model**, at the weak `q = s⁶`. -/
theorem rule3_free_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ}
    (hk : k ≠ 0) (D c c' : K) (hD : 2 * D = (s : K) ^ 6 + ((s⁻¹ : Kˣ) : K) ^ 6) (hc : c ≠ 0)
    (hcc : c' ≠ c) :
    ∃ (m₁ m₀ t w : ℕ → K),
      (SMModel s k ∧
        WZCarrierFibreSurfaceMass D ((s : K) ^ 6 - ((s⁻¹ : Kˣ) : K) ^ 6) m₁ t w) ∧
      (SMModel s k ∧ CarrierMassOnFibreSurface D w ∧
        StepFromHeckeTrace ((s : K) ^ 6 - ((s⁻¹ : Kˣ) : K) ^ 6) t ∧ ¬ MassLinear m₀ t w) ∧
      m₁ 3 * m₀ 2 ≠ m₀ 3 * m₁ 2 :=
  rule3_free (SMModel s k) (sm_model s hs hf hk) _ _ D c c' (q_mul_qi s) (q_not_root s (ne_one_of_isUnit s hs)) hD hc hcc

/-- **The Plancherel premise over the model**, at the weak `q = s⁶`. -/
theorem plancherel_free_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ}
    (hk : k ≠ 0) (h6 : (6 : K) ≠ 0) (u : K) (hu : u ≠ 0) :
    ∃ (v m m' lam72 lamUV24 : K),
      (SMModel s k ∧
        HiggsPlancherelAndCriticalityClass ((s : K) ^ 6) (((s⁻¹ : Kˣ) : K) ^ 6) v m lam72 lamUV24) ∧
      (SMModel s k ∧ 2 * m' = v ∧
        6 * m' ≠ qDimSpin1 ((s : K) ^ 6) (((s⁻¹ : Kˣ) : K) ^ 6) * v) ∧ m ≠ m' :=
  plancherel_free (SMModel s k) (sm_model s hs hf hk) _ _ u (q_mul_qi s)
    (sq_ne_one_of_not_root (q_not_root s (ne_one_of_isUnit s hs))) h6 hu

end OverModel

end QOU.StandardModel.EWChoicesOverSMModel

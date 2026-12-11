import QOU.BraidsAndKnots.BurauB3Faithful
import QOU.StandardModel.HeckeH3Model
import QOU.StandardModel.GaugeHeckeCanonicalFaithfulness

/-!
# QOU.StandardModel.GaugeHeckeB3Faithful — the canonical Hecke quotient is faithful on `B₃`

`conj:gauge-hecke-realization`, canonical reading (`GaugeHeckeCanonical.FaithfulVia`), at
`n = 3`. The braid group `B₃` maps to the units of the Iwahori–Hecke algebra `H₃(q)` by
`σᵢ ↦ Tᵢ`; here `H₃(q)` is the concrete model `QOU.HeckeH3Model` (left regular
representation on `R⁶`, basis `T_e, T₀, T₁, T₀₁, T₁₀, T₀₁₀`, `h = q − q⁻¹`).

**Theorem (`heckeB3_injective`).** If `q⁻²` generates a Laurent polynomial ring inside the
commutative ring `R` (for example `R = ℤ[q, q⁻¹]`, `heckeB3_generic_injective`), the
canonical map `B₃ → H₃(q)ˣ` is injective.

**Proof idea.** `H₃(q)` contains two sub-representations of `B₃` that together see every
braid:

* the *trivial line* spanned by `Σ_w q^{ℓ(w)} T_w = (1, q, q, q², q², q³)`, on which every
  `Tᵢ` acts by `q` (`gen_vTriv`); so a braid `g` acts there by `q^{writhe(g)}`;
* a *Burau plane*, the image of `iotaH : R² → R⁶` with columns
  `(−q, 1, −q², q, 0, 0)` and `(0, −q², 0, −q³, q, q²)`, on which `Tᵢ` acts as
  `q · Burau(σᵢ)` at `t = q⁻²` (`gen_iotaH`); `iotaH` is injective because coordinates
  `1` and `5` recover the input (`iotaH_injective`).

If `g` maps to `1`, the trivial line forces `q^{writhe(g)} = 1`, the plane then forces the
reduced Burau matrix of `g` to be the identity, and the Burau representation of `B₃` is
faithful (`QOU.BurauB3.burau_laurent_injective`, via the kernel `⟨Δ⁴⟩` of `B₃ → SL(2, ℤ)`).
So `g = 1`. This is the classical route (Magnus–Peluso) through the Burau summand; the two
intertwiners were found by solving the linear intertwining equations exactly
(rational functions in `q`, no numerics) and are checked here entry by entry.

Base: any commutative ring with a unit `q`; nothing archimedean, no numerical value of `q`.

-- Ref: [kassel2008] Ch. 3 (Burau representation, faithful for `n = 3`); Ch. 4 (Iwahori–Hecke)
-- Ref: [birman1974] §3 (Burau; Magnus–Peluso faithfulness for `n = 3`)
-/

namespace QOU.StandardModel.GaugeHeckeB3

open QOU.MathlibExt.Braid QOU.BurauB3 QOU.HeckeH3Model Matrix

variable {R : Type*} [CommRing R] (qU : Rˣ)

/-- `h = q − q⁻¹`. -/
abbrev hq : R := (qU : R) - ((qU⁻¹ : Rˣ) : R)

theorem heckeL0_unit :
    heckeL0 (hq qU) * (heckeL0 (hq qU) - hq qU • 1) = 1 := by
  have := (model_rel (hq qU)).quad_a
  rw [mul_sub, this, mul_smul_comm, mul_one]; abel

theorem heckeL0_unit' :
    (heckeL0 (hq qU) - hq qU • 1) * heckeL0 (hq qU) = 1 := by
  have := (model_rel (hq qU)).quad_a
  rw [sub_mul, this, smul_mul_assoc, one_mul]; abel

theorem heckeL1_unit :
    heckeL1 (hq qU) * (heckeL1 (hq qU) - hq qU • 1) = 1 := by
  have := (model_rel (hq qU)).quad_b
  rw [mul_sub, this, mul_smul_comm, mul_one]; abel

theorem heckeL1_unit' :
    (heckeL1 (hq qU) - hq qU • 1) * heckeL1 (hq qU) = 1 := by
  have := (model_rel (hq qU)).quad_b
  rw [sub_mul, this, smul_mul_assoc, one_mul]; abel

/-- `T₀` as a unit of the model of `H₃(q)`. -/
def T0U : (M6 R)ˣ := ⟨heckeL0 (hq qU), _, heckeL0_unit qU, heckeL0_unit' qU⟩

/-- `T₁` as a unit of the model of `H₃(q)`. -/
def T1U : (M6 R)ˣ := ⟨heckeL1 (hq qU), _, heckeL1_unit qU, heckeL1_unit' qU⟩

/-- **The canonical Hecke quotient** `B₃ → H₃(q)ˣ`, `σ₁ ↦ T₀`, `σ₂ ↦ T₁`. -/
def heckeB3 : B3 →* (M6 R)ˣ :=
  b3Lift (T0U qU) (T1U qU) (Units.ext (model_rel (hq qU)).braid)

theorem heckeB3_s1 : (heckeB3 qU s1 : M6 R) = heckeL0 (hq qU) := by
  rw [heckeB3, b3Lift_s1]; rfl

theorem heckeB3_s2 : (heckeB3 qU s2 : M6 R) = heckeL1 (hq qU) := by
  rw [heckeB3, b3Lift_s2]; rfl

/-! ### The trivial line -/

/-- `Σ_w q^{ℓ(w)} T_w`. -/
def vTriv : Fin 6 → R :=
  ![1, (qU : R), (qU : R), (qU : R) ^ 2, (qU : R) ^ 2, (qU : R) ^ 3]

theorem gen_vTriv (i : Fin 2) (r : R) :
    (heckeB3 qU (σ i) : M6 R) (r • vTriv qU) = ((chi qU (σ i) : R) * r) • vTriv qU := by
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  rw [chi_of]
  fin_cases i
  · show (heckeB3 qU s1 : M6 R) (r • vTriv qU) = _
    rw [heckeB3_s1]
    funext k; fin_cases k
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-r) * hq
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-(qU : R)*r) * hq
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-(qU : R)^2*r) * hq
  · show (heckeB3 qU s2 : M6 R) (r • vTriv qU) = _
    rw [heckeB3_s2]
    funext k; fin_cases k
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-r) * hq
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-(qU : R)*r) * hq
    · simp [vTriv] <;> linear_combination (-(qU : R)^2*r) * hq

theorem heckeB3_vTriv (g : B3) (r : R) :
    (heckeB3 qU g : M6 R) (r • vTriv qU) = ((chi qU g : R) * r) • vTriv qU :=
  intertwine (heckeB3 qU) (chi qU) (fun u r => (u : R) * r) (fun r => by simp)
    (fun a b r => by simp [mul_assoc]) (fun r => r • vTriv qU) (gen_vTriv qU) g r

/-! ### The Burau plane -/

/-- `x ↦ x₀ (−q, 1, −q², q, 0, 0) + x₁ (0, −q², 0, −q³, q, q²)`. -/
def iotaH (x : Fin 2 → R) : Fin 6 → R :=
  ![-((qU : R) * x 0), x 0 - (qU : R) ^ 2 * x 1, -((qU : R) ^ 2 * x 0),
    (qU : R) * x 0 - (qU : R) ^ 3 * x 1, (qU : R) * x 1, (qU : R) ^ 2 * x 1]

theorem iotaH_injective : Function.Injective (iotaH qU) := by
  intro x y h
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  have h1 := congrFun h 1
  have h4 := congrFun h 4
  simp only [iotaH, Matrix.cons_val] at h1 h4
  have e1 : x 1 = y 1 := by
    linear_combination ((qU⁻¹ : Rˣ) : R) * h4 + (y 1 - x 1) * hq
  funext k; fin_cases k
  · show x 0 = y 0
    linear_combination h1 + (qU : R) ^ 2 * e1
  · exact e1

theorem gen_iotaH {t : Rˣ} (ht : (t : R) = ((qU⁻¹ : Rˣ) : R) ^ 2) (i : Fin 2) (x : Fin 2 → R) :
    (heckeB3 qU (σ i) : M6 R) (iotaH qU x) = iotaH qU ((burauQ qU t (σ i)).val *ᵥ x) := by
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  have hB : (burauQ qU t (σ i)).val = (scalU qU).val * (burau t (σ i)).val := by
    simp [burauQ, chi_of]
  rw [hB]
  fin_cases i
  · show (heckeB3 qU s1 : M6 R) (iotaH qU x) = iotaH qU (((scalU qU).val * (burau t s1).val) *ᵥ x)
    rw [heckeB3_s1, burau_s1, scalU_val]
    funext k; fin_cases k
    · simp [iotaH, bu1, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-x 0*((qU : R)*((qU⁻¹ : Rˣ) : R) + 1)) * hq
    · simp [iotaH, bu1, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination ((qU : R)*x 1 + ((qU⁻¹ : Rˣ) : R)*x 0) * hq
    · simp [iotaH, bu1, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-(qU : R)*x 0*((qU : R)*((qU⁻¹ : Rˣ) : R) + 1)) * hq
    · simp [iotaH, bu1, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination ((qU : R)*((qU : R)*x 1 + ((qU⁻¹ : Rˣ) : R)*x 0)) * hq
    · simp [iotaH, bu1, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hq
    · simp [iotaH, bu1, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-(qU : R)*x 1) * hq
  · show (heckeB3 qU s2 : M6 R) (iotaH qU x) = iotaH qU (((scalU qU).val * (burau t s2).val) *ᵥ x)
    rw [heckeB3_s2, burau_s2, scalU_val]
    funext k; fin_cases k
    · simp [iotaH, bu2, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (0) * hq
    · simp [iotaH, bu2, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination ((qU : R)*(x 0 - x 1)*((qU : R)*((qU⁻¹ : Rˣ) : R) + 1)) * hq
    · simp [iotaH, bu2, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination ((qU : R)*x 0) * hq
    · simp [iotaH, bu2, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination ((qU : R)^2*(x 0 - x 1)*((qU : R)*((qU⁻¹ : Rˣ) : R) + 1)) * hq
    · simp [iotaH, bu2, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-(qU : R)*((qU⁻¹ : Rˣ) : R)*x 0 + (qU : R)*((qU⁻¹ : Rˣ) : R)*x 1 - x 0) * hq
    · simp [iotaH, bu2, ht, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.mul_apply] <;> linear_combination (-(qU : R)*((qU : R)*((qU⁻¹ : Rˣ) : R)*x 0 - (qU : R)*((qU⁻¹ : Rˣ) : R)*x 1 + x 0)) * hq

theorem heckeB3_iotaH {t : Rˣ} (ht : (t : R) = ((qU⁻¹ : Rˣ) : R) ^ 2) (g : B3) (x : Fin 2 → R) :
    (heckeB3 qU g : M6 R) (iotaH qU x) = iotaH qU ((burauQ qU t g).val *ᵥ x) :=
  intertwine (heckeB3 qU) (burauQ qU t) (fun M x => M.val *ᵥ x) (fun x => by simp)
    (fun a b x => by simp [Matrix.mulVec_mulVec]) (iotaH qU) (gen_iotaH qU ht) g x

/-! ### Faithfulness -/

/-- **The canonical Hecke quotient `B₃ → H₃(q)ˣ` is faithful** whenever `q⁻²` generates a
Laurent polynomial ring inside `R`. -/
theorem heckeB3_injective (φ : LaurentPolynomial ℤ →+* R) (hφ : Function.Injective φ)
    (hφT : φ (LaurentPolynomial.T 1) = ((qU⁻¹ : Rˣ) : R) ^ 2) :
    Function.Injective (heckeB3 qU) := by
  set t : Rˣ := Units.map φ.toMonoidHom tL with htdef
  have ht : (t : R) = ((qU⁻¹ : Rˣ) : R) ^ 2 := by
    rw [htdef, Units.coe_map]; exact hφT
  have hB := burau_injective_of_base burau_laurent_injective φ hφ
  rw [injective_iff_map_eq_one]
  intro g hg
  -- the trivial line: the writhe character is trivial on `g`
  have hchi : chi qU g = 1 := by
    have h := heckeB3_vTriv qU g 1
    rw [hg, Units.val_one, Module.End.one_apply] at h
    have h0 := congrFun h 0
    simp [vTriv] at h0
    exact Units.ext h0.symm
  -- the Burau plane: `burauQ g` fixes every vector
  have hfix : ∀ x : Fin 2 → R, (burauQ qU t g).val *ᵥ x = x := by
    intro x
    have h := heckeB3_iotaH qU ht g x
    rw [hg, Units.val_one, Module.End.one_apply] at h
    exact (iotaH_injective qU h).symm
  have hQ : burauQ qU t g = burau t g := by
    show scalU (chi qU g) * burau t g = burau t g
    rw [hchi, map_one, one_mul]
  apply (injective_iff_map_eq_one _).mp hB
  rw [← hQ]
  apply Units.ext
  ext i j
  have h := congrFun (hfix (Pi.single j 1)) i
  rw [Matrix.mulVec_single_one] at h
  simpa [Matrix.one_apply, Pi.single_apply, eq_comm] using h

/-- **`n = 3` instance of the canonical reading of `conj:gauge-hecke-realization`:** for
generic `q` (`R = ℤ[q, q⁻¹]`), `B₃ → H₃(q)ˣ` is faithful. -/
theorem heckeB3_generic_injective :
    GaugeHeckeCanonical.FaithfulVia (heckeB3 (R := LaurentPolynomial ℤ) tL) := by
  refine heckeB3_injective tL sqInvSub sqInvSub_injective ?_
  rw [sqInvSub_T]
  show LaurentPolynomial.T (-2 * 1) = (LaurentPolynomial.T (-1)) ^ 2
  rw [LaurentPolynomial.T_pow]
  norm_num

end QOU.StandardModel.GaugeHeckeB3

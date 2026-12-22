import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy
import QOU.BraidsAndKnots.TitsLift
import MathlibExt.PowerSeriesToeplitz
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Analysis.Matrix
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The formal monodromy of the Casimir connection, over `A⟦h⟧`

`formalRep D : B_{m+1} → (A⟦h⟧)ˣ` is the monodromy of the connection

  `d − h Σ_{a,b} Ω_ab d log(z_a − z_b)`

with `h` a formal variable. It sends `σ_j` to `S_j Σ_k h^k u_k`, where `u_k` is the iterated
integral of the connection form along the half-turn `γ_j` (`dyson`): `u_0 = 1` and
`u_{k+1}(t) = ∫₀ᵗ ω(γ_j(s))(γ_j'(s)) u_k(s) ds`.

The braid relations hold because they hold modulo `h^N` for every `N`. Modulo `h^N` the formal
connection is an ordinary one: its coefficients are the matrices `toeplitz N (h Ω_ab)` over `A`,
and `BraidedResidues.gen_braid` applies to them. The truncated series `Σ_{k<N} h^k u_k` solves the
transport equation of that connection (`isFundSol_toeplitz`), so by uniqueness it is the transport.

`casimirFormalRep` is the case of an integrable `𝔤𝔩_{m+1}`-module, with the Tits lifts: the
representation on the left of Toledano Laredo's theorem. The sum over `a, b` counts each pair
twice, so the variable `h` here is half of the one in `d − h Σ_{a<b} Ω_ab d log(z_a − z_b)`.

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), §3 and Theorem 7.1.

Archimedean step: T3 `formalRep` (iterated integrals along half-turns).
-/

set_option autoImplicit false

open Set MeasureTheory

namespace KZHolonomy

open QOU.MathlibExt.Braid PowerSeries

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-! ### Iterated integrals -/

/-- The iterated integrals of `Y`: `u_0 = 1`, `u_{k+1}(t) = ∫₀ᵗ Y(s) u_k(s) ds`. -/
noncomputable def dyson (Y : ℝ → A) : ℕ → ℝ → A
  | 0 => fun _ => 1
  | k + 1 => fun t => ∫ s in (0 : ℝ)..t, Y s * dyson Y k s

lemma hasDerivWithinAt_dyson {Y : ℝ → A} (hY : ContinuousOn Y (Icc 0 1)) (k : ℕ) :
    ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (dyson Y (k + 1)) (Y t * dyson Y k t) (Icc 0 1) t := by
  have main : ∀ j, ContinuousOn (dyson Y j) (Icc 0 1) →
      ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (dyson Y (j + 1)) (Y t * dyson Y j t) (Icc 0 1) t := by
    intro j hj t ht
    have hc : ContinuousOn (fun s => Y s * dyson Y j s) (Icc 0 1) := hY.mul hj
    haveI : Fact (t ∈ Icc (0 : ℝ) 1) := ⟨ht⟩
    exact intervalIntegral.integral_hasDerivWithinAt_right
      ((hc.mono (by rw [uIcc_of_le ht.1]; exact Icc_subset_Icc_right ht.2)).intervalIntegrable)
      (hc.stronglyMeasurableAtFilter_nhdsWithin measurableSet_Icc t) (hc t ht)
  have hcont : ∀ j, ContinuousOn (dyson Y j) (Icc 0 1) := fun j => by
    induction j with
    | zero => exact continuousOn_const
    | succ j ih => exact fun t ht => (main j ih t ht).continuousWithinAt
  exact main k (hcont k)

/-- The generating series `Σ_k u_k(t) h^k`. -/
noncomputable def dysonSeries (Y : ℝ → A) (t : ℝ) : A⟦X⟧ := PowerSeries.mk fun k => dyson Y k t

omit [CompleteSpace A] in
lemma dysonSeries_zero (Y : ℝ → A) : dysonSeries Y 0 = 1 := by
  ext k
  rw [dysonSeries, coeff_mk, coeff_one]
  cases k <;> simp [dyson]

/-! ### Reduction modulo `h^N` -/

section Truncated

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (N : ℕ)

omit [NormedAlgebra ℂ A] in
/-- Matrices over a complete algebra are complete. -/
theorem completeSpace_matrix : CompleteSpace (Matrix (Fin N) (Fin N) A) :=
  inferInstanceAs (CompleteSpace (Fin N → Fin N → A))

attribute [local instance] completeSpace_matrix

/-- `a ↦ toeplitz N (a h^k)` as a continuous linear map. -/
noncomputable def diagCLM (k : ℕ) : A →L[ℝ] Matrix (Fin N) (Fin N) A where
  toFun a := toeplitz N (PowerSeries.C a * PowerSeries.X ^ k)
  map_add' a b := by rw [map_add, add_mul, map_add]
  map_smul' c a := by
    ext i j
    simp only [toeplitz_apply, coeff_C_mul_X_pow, Matrix.smul_apply, RingHom.id_apply]
    split_ifs <;> simp
  cont := by
    refine continuous_matrix fun i j => ?_
    simp only [toeplitz_apply, coeff_C_mul_X_pow]
    split_ifs
    exacts [continuous_id, continuous_const, continuous_const]

omit [CompleteSpace A] in
lemma toeplitz_mk (a : ℕ → A) :
    toeplitz N (PowerSeries.mk a) = ∑ k ∈ Finset.range N, diagCLM N k (a k) := by
  show _ = ∑ k ∈ Finset.range N, toeplitz N (PowerSeries.C (a k) * PowerSeries.X ^ k)
  rw [← map_sum]
  refine toeplitz_congr fun k hk => ?_
  rw [map_sum, coeff_mk]
  simp only [coeff_C_mul_X_pow]
  rw [Finset.sum_ite_eq, if_pos (Finset.mem_range.2 hk)]

/-- **Modulo `h^N`, the series of iterated integrals solves the transport equation.** -/
theorem isFundSol_toeplitz {Y : ℝ → A} (hY : ContinuousOn Y (Icc 0 1)) :
    IsFundSol (fun t => toeplitz N (PowerSeries.X * PowerSeries.C (Y t)))
      (fun t => toeplitz N (dysonSeries Y t)) := by
  refine ⟨by simp only [dysonSeries_zero, map_one], fun t ht => ?_⟩
  have hd : ∀ k, HasDerivWithinAt (dyson Y k)
      (coeff k (PowerSeries.X * PowerSeries.C (Y t) * dysonSeries Y t)) (Icc 0 1) t := by
    rintro (_ | k)
    · rw [mul_assoc, coeff_zero_X_mul]; exact hasDerivWithinAt_const t _ _
    · rw [mul_assoc, coeff_succ_X_mul, coeff_C_mul, dysonSeries, coeff_mk]
      exact hasDerivWithinAt_dyson hY k t ht
  have h := HasDerivWithinAt.fun_sum fun k (_ : k ∈ Finset.range N) =>
    (diagCLM (A := A) N k).hasFDerivAt.comp_hasDerivWithinAt t (hd k)
  simp only [Function.comp_def, ← toeplitz_mk] at h
  rw [← map_mul]
  convert h using 2
  ext k; simp

variable {m : ℕ} (D : BraidedResidues m A)

/-- The connection with residues `h Ω_ab`, modulo `h^N`. -/
noncomputable def BraidedResidues.trunc : BraidedResidues m (Matrix (Fin N) (Fin N) A) :=
  D.scale ((toeplitz N).comp PowerSeries.C) (toeplitz N PowerSeries.X)
    fun a => (commute_X (PowerSeries.C a)).symm.map (toeplitz N)

omit [CompleteSpace A] in
lemma kzFormOf_trunc (z u : Fin (m + 1) → ℂ) :
    kzFormOf (D.trunc N).Ω 1 z u =
      toeplitz N (PowerSeries.X * PowerSeries.C (kzFormOf D.Ω 1 z u)) := by
  have hsmul : ∀ (c : ℂ) (a : A), toeplitz N (PowerSeries.C (c • a)) =
      c • toeplitz N (PowerSeries.C a) := fun c a => by
    ext i j
    simp only [toeplitz_apply, coeff_C, Matrix.smul_apply]
    split_ifs <;> simp
  rw [kzFormOf_apply, kzFormOf_apply, one_smul, one_smul, General.kzOpOf, General.kzOpOf]
  simp only [map_sum, map_mul, Finset.mul_sum, hsmul, mul_smul_comm]
  rfl

/-- The transport of the truncated connection is the truncated series of iterated integrals. -/
theorem gen_trunc (j : Fin m) :
    ((D.trunc N).gen 1 j : Matrix (Fin N) (Fin N) A) = toeplitz N (PowerSeries.C (D.S j : A) *
      dysonSeries (fun t => kzFormOf D.Ω 1 (genPath j t) (genPath' j t)) 1) := by
  have h := isFundSol_toeplitz N (continuousOn_coeffOf 1 D.fourT j)
  have hU := (D.trunc N).halfTurn_spec 1 j
  have e := linear_eqOn_of_hasDerivWithinAt (continuousOn_coeffOf 1 (D.trunc N).fourT j) hU.2
    (W' := fun t => toeplitz N
      (dysonSeries (fun t => kzFormOf D.Ω 1 (genPath j t) (genPath' j t)) t))
    (fun t ht => by rw [kzFormOf_trunc]; exact h.2 t ht) (hU.1.trans h.1.symm)
    ⟨zero_le_one, le_rfl⟩
  rw [BraidedResidues.gen_val, e, map_mul]
  rfl

end Truncated

/-! ### The representation -/

namespace BraidedResidues

variable {m : ℕ} (D : BraidedResidues m A)

/-- The transport over `A⟦h⟧` along the half-turn `γ_j`: a series of iterated integrals. -/
noncomputable def formalTransport (j : Fin m) : A⟦X⟧ :=
  dysonSeries (fun t => kzFormOf D.Ω 1 (genPath j t) (genPath' j t)) 1

omit [CompleteSpace A] in
lemma isUnit_formalTransport (j : Fin m) : IsUnit (D.formalTransport j) := by
  have h : constantCoeff (D.formalTransport j) = ((1 : Aˣ) : A) := by
    rw [← coeff_zero_eq_constantCoeff_apply, formalTransport, dysonSeries, coeff_mk]; rfl
  exact ⟨⟨_, invOfUnit _ 1, mul_invOfUnit _ 1 h, invOfUnit_mul _ 1 h⟩, rfl⟩

/-- `S_j Σ_k h^k u_k`. -/
noncomputable def formalGen (j : Fin m) : A⟦X⟧ˣ :=
  Units.map (PowerSeries.C : A →+* A⟦X⟧) (D.S j) * (D.isUnit_formalTransport j).unit

omit [CompleteSpace A] in
lemma formalGen_val (j : Fin m) :
    (D.formalGen j : A⟦X⟧) = PowerSeries.C (D.S j : A) * D.formalTransport j := rfl

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
  completeSpace_matrix in
lemma toeplitz_formalGen (N : ℕ) (j : Fin m) :
    toeplitz N (D.formalGen j : A⟦X⟧) = (D.trunc N).gen 1 j :=
  (gen_trunc N D j).symm

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
  completeSpace_matrix in
lemma formalGen_braid (i k : Fin m) (hk : (k : ℕ) = i + 1) :
    D.formalGen i * D.formalGen k * D.formalGen i =
      D.formalGen k * D.formalGen i * D.formalGen k := by
  refine Units.ext (eq_of_toeplitz fun N => ?_)
  simp only [Units.val_mul, map_mul, toeplitz_formalGen]
  exact congrArg Units.val ((D.trunc N).gen_braid 1 i k hk)

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
  completeSpace_matrix in
lemma formalGen_comm (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) :
    D.formalGen i * D.formalGen j = D.formalGen j * D.formalGen i := by
  refine Units.ext (eq_of_toeplitz fun N => ?_)
  simp only [Units.val_mul, map_mul, toeplitz_formalGen]
  exact congrArg Units.val ((D.trunc N).gen_comm 1 i j h)

lemma lift_formalGen_relators : ∀ r ∈ braidRelators m, FreeGroup.lift D.formalGen r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [D.formalGen_comm i j hij]; group
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [D.formalGen_braid i ⟨(i : ℕ) + 1, h⟩ rfl, mul_inv_cancel]

/-- **The formal monodromy representation** `B_{m+1} → (A⟦h⟧)ˣ`, `σ_j ↦ S_j Σ_k h^k u_k`. -/
noncomputable def formalRep : BraidGroup m →* A⟦X⟧ˣ :=
  PresentedGroup.toGroup D.lift_formalGen_relators

theorem formalRep_σ (j : Fin m) :
    (D.formalRep (σ j) : A⟦X⟧) = PowerSeries.C (D.S j : A) * D.formalTransport j :=
  congrArg Units.val (PresentedGroup.toGroup.of D.lift_formalGen_relators (x := j))

/-- At `h = 0` the formal monodromy is the braided lift `σ_j ↦ S_j`. -/
theorem constantCoeff_formalRep_σ (j : Fin m) :
    constantCoeff (D.formalRep (σ j) : A⟦X⟧) = D.S j := by
  rw [formalRep_σ, map_mul, constantCoeff_C, ← coeff_zero_eq_constantCoeff_apply,
    formalTransport, dysonSeries, coeff_mk]
  exact mul_one _

end BraidedResidues

/-- **The formal monodromy of the Casimir connection** of an integrable `𝔤𝔩_{m+1}`-module: `x_ab`
satisfy the `𝔤𝔩_{m+1}` commutation relations in `A`, with `x_ab` nilpotent for `a ≠ b`. The
residues are `x_ab x_ba + x_ba x_ab` and `S_j = exp(x_{j,j+1}) exp(−x_{j+1,j}) exp(x_{j,j+1})`. -/
noncomputable def casimirFormalRep {m : ℕ} [Algebra ℚ A] {x : Fin (m + 1) → Fin (m + 1) → A}
    (hx : QOU.BraidsAndKnots.CasimirFlatness.GLRelations x)
    (hnil : ∀ a b, a ≠ b → IsNilpotent (x a b)) : BraidGroup m →* A⟦X⟧ˣ :=
  (QOU.BraidsAndKnots.CasimirFlatness.titsResidues hx hnil).formalRep

end KZHolonomy

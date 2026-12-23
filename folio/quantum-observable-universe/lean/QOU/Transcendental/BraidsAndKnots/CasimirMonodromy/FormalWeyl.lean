import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ModuleFormal
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ResidueGen
import BraidKnotOctonion.LusztigBaseChange
import MathlibExt.PowerSeriesOperators
import MathlibExt.LiftedIntertwiner

/-!
# Toledano Laredo's theorem for `𝔰𝔩_{m+1}` over `ℂ⟦h⟧`

Let `q = e^{4πih} ∈ ℂ⟦h⟧`.

**`formal_weyl`**: let `𝔰𝔩_{m+1}` act on `ℂ^ι`, and `U_q(𝔰𝔩_{m+1})` on `ℂ⟦h⟧^ι`, such that the reduction modulo `h` has the same weight multiplicities. One automorphism of
`ℂ⟦h⟧^ι` carries the formal monodromy of the Casimir connection to Lusztig's operators `T_j`.

*Proof.* Over the field of fractions this is `module_formal`. To lift the isomorphism to `ℂ⟦h⟧` use `exists_lift` with the Tits lifts `S_j` and the residues `Ω_j`. An intertwiner `Y`
satisfies `y S_j = T_j(0) y` for its reduction `y`. Moreover `S_j⁴ = 1`, `T_j(0)⁴ = 1`, and the coefficient of `h` in the monodromy of `σ_j⁴` is `8πi Ω_j`. So `y Ω_j = b_j y`, with
`8πi b_j` the coefficient of `h` in `T_j⁴`. Subspaces stable under the `S_j`, `Ω_j` have commuting projections (`exists_commuting_proj`), and operators that commute with the `S_j`, `Ω_j`
commute with the formal monodromy (`coeff_of_commute`). ∎

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `formal_weyl`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 SaturatedReduction

variable {m : ℕ}

theorem sO_mul : (sS 1 zero_le_one).1 * (siS 1 zero_le_one).1 = (1 : ℂ⟦X⟧) := congrArg Subtype.val (sS_mul one_pos)

/-- `q = e^{4πih}`, the square of `s = e^{2πih}`. -/
noncomputable def qO : ℂ⟦X⟧ˣ := ⟨(sS 1 zero_le_one).1 ^ 2, (siS 1 zero_le_one).1 ^ 2, by rw [← mul_pow, sO_mul, one_pow], by
  rw [← mul_pow, mul_comm, sO_mul, one_pow]⟩

theorem qO_map : Units.map (algebraMap ℂ⟦X⟧ KS).toMonoidHom qO = qK := Units.ext (map_pow (algebraMap ℂ⟦X⟧ KS) (sS 1 zero_le_one).1 2)

theorem qO_const : Units.map (constantCoeff (R := ℂ)).toMonoidHom qO = 1 := Units.ext (by
  change constantCoeff ((sS 1 zero_le_one).1 ^ 2) = 1
  rw [map_pow, ← coeff_zero_eq_constantCoeff_apply]
  change (coeff 0 (mk fun n => (2 * (Real.pi * Complex.I)) ^ n / (n.factorial : ℂ))) ^ 2 = 1
  rw [coeff_mk]; simp)

theorem qO_fact (r : ℕ) : IsUnit (qfactOf ((qO ^ 1 : ℂ⟦X⟧ˣ) : ℂ⟦X⟧) (((qO ^ 1)⁻¹ : ℂ⟦X⟧ˣ) : ℂ⟦X⟧) r) := by
  rw [PowerSeries.isUnit_iff_constantCoeff, map_qfactOf]
  have h1 : constantCoeff ((qO ^ 1 : ℂ⟦X⟧ˣ) : ℂ⟦X⟧) = 1 := by rw [pow_one]; exact congrArg Units.val qO_const
  have h2 : constantCoeff (((qO ^ 1)⁻¹ : ℂ⟦X⟧ˣ) : ℂ⟦X⟧) = 1 := by
    rw [pow_one]; exact (congrArg Units.val (map_inv (Units.map (constantCoeff (R := ℂ)).toMonoidHom) qO)).trans (by rw [qO_const, inv_one]; rfl)
  rw [h1, h2, qfactOf]
  exact isUnit_iff_ne_zero.2 (Finset.prod_ne_zero_iff.2 fun i _ => by rw [QOU.SchurWeyl.PolyGl.qintOf_at_one]; exact_mod_cast i.succ_ne_zero)

variable {ι : Type} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)}

/-- Over the field of fractions, and then over `ℂ⟦h⟧` with nonzero determinant. -/
theorem formal_weyl_det (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧)))
    (hwt : ∀ μ, Module.finrank ℂ (LinearMap.range (ρ.P μ)) = Module.finrank ℂ (LinearMap.range (mapEnd (constantCoeff (R := ℂ)) (σ'.P μ))))
    {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ T : Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧), LinearMap.det T ≠ 0 ∧ ∀ j, T * expand (casimirCoeff hx j) = σ'.lusztigT N j * T := by
  let φ := algebraMap ℂ⟦X⟧ KS
  have hφ : Function.Injective φ := IsFractionRing.injective ℂ⟦X⟧ KS
  let σK := σ'.map φ (mapEnd φ) (mapEnd_smul φ)
  obtain ⟨e1, e2, e3⟩ := cast_fields qO_map σK
  haveI := finite_coord KS ι
  obtain ⟨U, hU⟩ := module_formal hx ρ hE hF (W := ι → KS) (qO_map ▸ σK) (fun μ => by
    rw [hwt, e3]
    exact (finrank_range_eq hφ (constantCoeff (R := ℂ)) (by rw [σ'.P_mul, if_pos rfl])).symm) (N := N) fun j => by
      rw [e1]
      change mapEnd φ (σ'.E j) ^ N = 0
      rw [← map_pow, hN, map_zero]
  haveI : Infinite ℂ⟦X⟧ := Infinite.of_injective _ (algebraMap ℂ ℂ⟦X⟧).injective
  refine exists_intertwiner (Z := Unit) (fun _ => φ) (fun f hf => ⟨(), fun h => hf (hφ (h.trans (map_zero φ).symm))⟩) (fun j => expand (casimirCoeff hx j))
    (fun j => σ'.lusztigT N j) fun _ => ⟨U.toLinearMap, U.isUnit_det'.ne_zero, fun j => LinearMap.ext fun v => (hU j v).trans ?_⟩
  rw [cast_lusztigT, ← map_lusztigT φ (mapEnd φ) (mapEnd_smul φ) σ' N j qO_fact]
  rfl

/-- The coefficient of `h` in the monodromy of `σ_j⁴`, and its constant term. -/
theorem fourth_power (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc) (j : Fin m) :
    let A := expand (casimirCoeff hx j)
    cf 0 ((A * A) * (A * A)) = 1 ∧ cf 1 ((A * A) * (A * A)) = (8 * (Real.pi * Complex.I)) • casimirK x j.castSucc j.succ := by
  intro A
  have h4 : titsEnd x j * titsEnd x j * (titsEnd x j * titsEnd x j) = 1 := LinearMap.ext fun v => titsEnd_four ρ hE hF j v
  have hc := titsEnd_casimirK hx j
  have a0 : cf 0 (A * A) = titsEnd x j * titsEnd x j := by rw [cf_zero, map_mul, ← cf_zero, cf_expand, casimirCoeff_zero]
  have a1 : cf 1 (A * A) = (4 * (Real.pi * Complex.I)) • (casimirK x j.castSucc j.succ * (titsEnd x j * titsEnd x j)) := by
    rw [cf_one_mul, cf_expand, cf_expand, casimirCoeff_sq]
  refine ⟨by rw [cf_zero, map_mul, ← cf_zero, a0, h4], ?_⟩
  rw [cf_one_mul, a0, a1, mul_smul_comm, smul_mul_assoc, ← smul_add]
  have h5 : titsEnd x j * titsEnd x j * (casimirK x j.castSucc j.succ * (titsEnd x j * titsEnd x j)) = casimirK x j.castSucc j.succ := by
    rw [← mul_assoc, ((show Commute _ _ from hc).mul_left hc).eq, mul_assoc, h4, mul_one]
  rw [h5, mul_assoc, h4, mul_one, ← two_smul ℂ, smul_smul]
  congr 1; ring

theorem formal_weyl (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧)))
    (hwt : ∀ μ, Module.finrank ℂ (LinearMap.range (ρ.P μ)) = Module.finrank ℂ (LinearMap.range (mapEnd (constantCoeff (R := ℂ)) (σ'.P μ))))
    {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ U : (Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧))ˣ, ∀ j, (U : Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧)) * expand (casimirCoeff hx j) = σ'.lusztigT N j * U := by
  obtain ⟨T, hT, hTA⟩ := formal_weyl_det hx ρ hE hF σ' hwt hN
  let π := constantCoeff (R := ℂ)
  let B := fun j => σ'.lusztigT N j
  let σ0 := σ'.map π (mapEnd π) (mapEnd_smul π)
  obtain ⟨e1, -, -⟩ := cast_fields qO_const σ0
  have hB : ∀ j, cf 0 ((B j * B j) * (B j * B j)) = 1 := fun j => by
    have h1 : mapEnd π (B j) = (qO_const ▸ σ0 : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))).lusztigT N j := by
      rw [cast_lusztigT]; exact map_lusztigT π (mapEnd π) (mapEnd_smul π) σ' N j qO_fact
    rw [cf_zero, map_mul, map_mul, h1]
    refine LinearMap.ext fun v => lusztigT_four _ ?_ v
    rw [e1]
    change mapEnd π (σ'.E j) ^ N = 0
    rw [← map_pow, hN, map_zero]
  refine exists_lift (k := ℂ) (π := π) (h := X) (a := liftsAndResidues x)
    (b := Sum.elim (fun j => mapEnd π (B j)) fun j => (8 * (Real.pi * Complex.I))⁻¹ • cf 1 ((B j * B j) * (B j * B j)))
    (fun c => ?_) (fun c hc => X_dvd_iff.2 hc) X_ne_zero constantCoeff_X (fun c hc => isUnit_iff_constantCoeff.2 (isUnit_iff_ne_zero.2 hc)) hT hTA
    (fun c hc j => ?_) (fun K hK => ?_) fun Y hY i => ?_
  · exact constantCoeff_C c
  · have h1 : ∀ n, c * casimirCoeff hx j n = casimirCoeff hx j n * c := fun n => coeff_of_commute hx (c := c) hc j n
    change _ * _ = _ * _
    rw [mapEnd_C_mul, expand_mul_C]
    exact congrArg expand (funext h1)
  · obtain ⟨e, h1, h2, h3⟩ := exists_commuting_proj ρ hE hF K hK
    exact ⟨e, h1, h2, h3⟩
  · rcases i with j | j
    · have h1 := congrArg (mapEnd π) (hY j)
      rw [map_mul, map_mul, ← cf_zero (expand _), cf_expand, casimirCoeff_zero] at h1
      exact h1
    · obtain ⟨h1, h2⟩ := fourth_power hx ρ hE hF j
      have h3 : Y * ((expand (casimirCoeff hx j) * expand (casimirCoeff hx j)) * (expand (casimirCoeff hx j) * expand (casimirCoeff hx j))) =
          ((B j * B j) * (B j * B j)) * Y := by
        have h4 : SemiconjBy Y (expand (casimirCoeff hx j)) (B j) := hY j
        exact (h4.mul_right h4).mul_right (h4.mul_right h4)
      have h5 := cf_one_intertwine h3 h1 (hB j)
      have h6 : (8 * (Real.pi * Complex.I) : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
      change mapEnd π Y * casimirK x j.castSucc j.succ = ((8 * (Real.pi * Complex.I))⁻¹ • cf 1 ((B j * B j) * (B j * B j))) * mapEnd π Y
      rw [smul_mul_assoc, ← h5, h2, mul_smul_comm, smul_smul, inv_mul_cancel₀ h6, one_smul]

end KZHolonomy

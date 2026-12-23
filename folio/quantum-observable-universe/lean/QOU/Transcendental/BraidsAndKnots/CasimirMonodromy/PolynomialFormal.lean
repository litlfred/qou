import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.GenericPoints
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeff
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.PolynomialWeyl
import BraidKnotOctonion.RowsGeneric

/-!
# Toledano Laredo's theorem on polynomials, over the fractions of power series

Let `K` be the field of fractions of `ℂ⟦h⟧` and `q = e^{4πih} ∈ K`.

**`polynomial_formal`**: on the polynomials in a matrix with row degrees `ν`, one invertible operator over `K` carries the formal monodromy of the Casimir connection to
Lusztig's operators `T_j` for `q`.

*Proof.* Both families have coefficients in the ring of convergent power series on a small disc. At each `h` in the disc with `q` not a root of unity an invertible
operator carries the values of the first family to those of the second (`polynomial_weyl`). So such an operator exists over the ring (`exists_intertwiner`). ∎

The variable `h` is half of the coupling of the connection `d − κ Σ_{a<b} …`, because the sum here runs over ordered pairs.

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `polynomial_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

/-- The field of fractions of `ℂ⟦h⟧`. -/
abbrev KS : Type := FractionRing ℂ⟦X⟧

/-- The inclusion of the convergent power series. -/
noncomputable def toK {r : ℝ} (hr : 0 ≤ r) : Conv r hr →+* KS := (algebraMap ℂ⟦X⟧ KS).comp (Conv r hr).val.toRingHom

theorem toK_injective {r : ℝ} (hr : 0 ≤ r) : Function.Injective (toK hr) := (IsFractionRing.injective ℂ⟦X⟧ KS).comp Subtype.val_injective

/-- `s = e^{2πih}` in `K`. -/
noncomputable def sK : KS := toK zero_le_one (sS 1 zero_le_one)

/-- `s⁻¹` in `K`. -/
noncomputable def siK : KS := toK zero_le_one (siS 1 zero_le_one)

theorem sK_mul : sK * siK = 1 := by rw [sK, siK, ← map_mul, sS_mul one_pos, map_one]

theorem sK_notRoot (n : ℕ) (hn : 0 < n) : (sK ^ 2) ^ n ≠ 1 := fun e => by
  have h1 : (sS 1 zero_le_one ^ 2) ^ n = 1 := toK_injective zero_le_one (by rw [map_pow, map_pow, map_one]; exact e)
  have hI : ‖Complex.I‖ ≤ 1 := Complex.norm_I.le
  have h2 := congrArg (ev zero_le_one hI) h1
  rw [map_pow, map_pow, map_one, ev_sS, sC_sq] at h2
  exact notRoot_of_im (h := Complex.I) (by simp) n hn h2

/-- The operator over `ℂ⟦h⟧` with the coefficients `c n` of `hⁿ`. -/
noncomputable def expand {ι : Type*} [Fintype ι] [DecidableEq ι] (c : ℕ → Module.End ℂ (ι → ℂ)) : Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧) :=
  ofEnt fun a b => mk fun n => ent (c n) a b

variable {m n : ℕ}

/-- The coefficients of the formal monodromy on `rows ν`, in the basis of monomials. -/
noncomputable def rowsCoeff (ν : Fin (n + 1) → ℕ) (j : Fin m) (k : ℕ) : Module.End ℂ (rowSet m ν → ℂ) :=
  coordE ℂ m ν (casimirCoeff (rE_relations (R := ℂ) (m := m) ν) j k)

/-- The formal monodromy of `σ_j` on `rows ν`, over `K`. -/
noncomputable def casimirK (ν : Fin (n + 1) → ℕ) (j : Fin m) : Module.End KS (rows KS m ν) :=
  (coordE KS m ν).symm (mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (rowsCoeff ν j)))

theorem hasSum_ent (ν : Fin (n + 1) → ℕ) (j : Fin m) (κ : ℂ) (a b : rowSet m ν) : HasSum (fun k => ent (rowsCoeff ν j k) a b * κ ^ k)
    (ent (coordE ℂ m ν (casimirRep (rE_relations (R := ℂ) (m := m) ν) κ (σ j) : Module.End ℂ (rows ℂ m ν))) a b) := by
  let φ : Module.End ℂ (rows ℂ m ν) →ₗ[ℂ] ℂ :=
    { toFun := fun T => ent (coordE ℂ m ν T) a b
      map_add' := fun S T => by rw [map_add]; rfl
      map_smul' := fun c T => by rw [map_smul]; rfl }
  exact (hasSum_casimirCoeff (rE_relations (R := ℂ) (m := m) ν) j κ φ).congr_fun fun k => mul_comm _ _

/-- The formal monodromy converges on every disc. -/
noncomputable def rowsA (r : ℝ) (hr : 0 ≤ r) (ν : Fin (n + 1) → ℕ) (j : Fin m) : Module.End (Conv r hr) (rowSet m ν → Conv r hr) :=
  ofEnt fun a b => ⟨mk fun k => ent (rowsCoeff ν j k) a b, by
    refine (hasSum_ent ν j r a b).summable.norm.congr fun k => ?_
    rw [coeff_mk, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hr]⟩

theorem ev_rowsA {r : ℝ} (hr : 0 ≤ r) {κ : ℂ} (hκ : ‖κ‖ ≤ r) (ν : Fin (n + 1) → ℕ) (j : Fin m) : mapEnd (ev hr hκ : Conv r hr →+* ℂ) (rowsA r hr ν j) =
    coordE ℂ m ν (casimirRep (rE_relations (R := ℂ) (m := m) ν) κ (σ j) : Module.End ℂ (rows ℂ m ν)) := ext_ent fun a b => by
  rw [ent_mapEnd, rowsA, ent_ofEnt]
  refine ev_eq hκ _ ((hasSum_ent ν j κ a b).congr_fun fun k => ?_)
  rw [coeff_mk]

/-- On a small disc the quantum factorials up to `[k]!` are units. -/
theorem exists_unit_disc (k : ℕ) : ∃ (r : ℝ) (hr : 0 < r), ∀ l ≤ k, IsUnit (qfactOf (sS r hr.le ^ 2) (siS r hr.le ^ 2) l) := by
  have h0 : coeff 0 (qfactOf (sS 1 zero_le_one ^ 2) (siS 1 zero_le_one ^ 2) k).1 ≠ 0 := by
    have h1 : ‖(0 : ℂ)‖ ≤ 1 := by simp
    have h2 : ev zero_le_one h1 (qfactOf (sS 1 zero_le_one ^ 2) (siS 1 zero_le_one ^ 2) k) = coeff 0 (qfactOf (sS 1 zero_le_one ^ 2) (siS 1 zero_le_one ^ 2) k).1 := by
      refine (tsum_eq_single 0 fun n hn => by rw [zero_pow hn, mul_zero]).trans ?_
      rw [pow_zero, mul_one]
    have h3 : sC (2 * 0) = 1 := by rw [sC, mul_zero, zero_mul, Complex.exp_zero]
    rw [← h2]
    change (ev zero_le_one h1 : Conv 1 zero_le_one →+* ℂ) _ ≠ 0
    rw [map_qfactOf, map_pow, map_pow]
    change qfactOf (ev zero_le_one h1 _ ^ 2) (ev zero_le_one h1 _ ^ 2) k ≠ 0
    rw [ev_sS, ev_siS, h3, inv_one, one_pow, qfactOf]
    exact Finset.prod_ne_zero_iff.2 fun i _ => by
      rw [QOU.SchurWeyl.PolyGl.qintOf_at_one]; exact_mod_cast i.succ_ne_zero
  obtain ⟨r, hr, hle, hu⟩ := exists_isUnit one_pos _ h0
  refine ⟨r, hr, fun l hl => isUnit_of_dvd_unit (Finset.prod_dvd_prod_of_subset _ _ _ (Finset.range_subset_range.2 hl)) ?_⟩
  have h4 := map_qfactOf (res zero_le_one hr.le hle : Conv 1 zero_le_one →+* Conv r hr.le) (sS 1 zero_le_one ^ 2) (siS 1 zero_le_one ^ 2) k
  rw [map_pow, map_pow] at h4
  change _ = qfactOf (sS r hr.le ^ 2) (siS r hr.le ^ 2) k at h4
  rw [← qfactOf, ← h4]
  exact hu

theorem polynomial_formal (ν : Fin (n + 1) → ℕ) {N : ℕ}
    (hN : ∀ {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (j : Fin m), (rowsC m hκ ν).E j ^ N = 0) :
    ∃ U : (Module.End KS (rows KS m ν))ˣ, ∀ j : Fin m,
      (U : Module.End KS (rows KS m ν)) * casimirK ν j = (rowsF sK_mul sK_notRoot ν).lusztigT N j * U := by
  obtain ⟨k, hk⟩ := ((rowWts m ν).biUnion fun μ => Finset.univ.image fun j => 2 * N + (μ j).toNat).exists_le
  have hk' : ∀ (j : Fin m), ∀ μ ∈ rowWts m ν, 2 * N + (μ j).toNat ≤ k := fun j μ hμ =>
    hk _ (Finset.mem_biUnion.2 ⟨μ, hμ, Finset.mem_image_of_mem _ (Finset.mem_univ j)⟩)
  obtain ⟨r, hr, hu⟩ := exists_unit_disc k
  haveI : Infinite (Conv r hr.le) := Infinite.of_injective _ (algebraMap ℂ (Conv r hr.le)).injective
  let B : Fin m → Module.End (Conv r hr.le) (rowSet m ν → Conv r hr.le) := fun j => coordE _ m ν (rowT (sS r hr.le) (siS r hr.le) N ν j)
  obtain ⟨X, hX, hXA⟩ := exists_intertwiner (fun z : {κ : ℂ // ‖κ‖ ≤ r ∧ GenericParameter.NotRootOfUnity (qC (2 * κ))} =>
    (ev hr.le z.2.1 : Conv r hr.le →+* ℂ)) (exists_generic_ne hr) (rowsA r hr.le ν) B fun ⟨κ, h1, h2⟩ => by
      obtain ⟨U, hU⟩ := polynomial_weyl h2 ν (hN h2)
      refine ⟨coordE ℂ m ν U, ?_, fun j => ?_⟩
      · exact det_unit_ne_zero ν U
      · have h3 := hU j
        rw [mul_div_cancel_left₀ _ (two_ne_zero' ℂ)] at h3
        change _ * mapEnd (ev hr.le h1 : Conv r hr.le →+* ℂ) _ = mapEnd (ev hr.le h1 : Conv r hr.le →+* ℂ) _ * _
        rw [ev_rowsA, ← map_mul, h3, map_mul, ← coordE_rowsMap, map_rowT _ hu (hk' j)]
        change _ = coordE ℂ m ν (rowT (ev hr.le h1 (sS r hr.le)) (ev hr.le h1 (siS r hr.le)) N ν j) * _
        rw [ev_sS, ev_siS, rowsC, lusztigT_rowsQuantum]
  obtain ⟨U, hU⟩ := exists_unit_of_det (toK_injective hr.le) ν hX hXA
  refine ⟨U, fun j => ?_⟩
  have hA : casimirK ν j = (coordE KS m ν).symm (mapEnd (toK hr.le) (rowsA r hr.le ν j)) := congrArg (coordE KS m ν).symm (ext_ent fun a b => by
    rw [ent_mapEnd, ent_mapEnd, expand, ent_ofEnt, rowsA, ent_ofEnt]; rfl)
  have hB : (rowsF sK_mul sK_notRoot ν).lusztigT N j = (coordE KS m ν).symm (mapEnd (toK hr.le) (B j)) := by
    rw [lusztigT_rowsF, ← coordE_rowsMap, map_rowT _ hu (hk' j)]
    exact ((coordE KS m ν).symm_apply_apply _).symm
  rw [hA, hB]
  exact hU j

end KZHolonomy

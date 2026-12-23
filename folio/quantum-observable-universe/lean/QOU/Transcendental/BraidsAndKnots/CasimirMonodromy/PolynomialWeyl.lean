import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirKZ
import BraidKnotOctonion.MatrixQuantumModule
import BraidKnotOctonion.QuantumWeylModule

/-!
# Toledano Laredo's theorem for `𝔰𝔩_{m+1}` on polynomials in a matrix

Let `q = e^{2πiκ}` be not a root of unity, and `rows ν` the polynomials in a matrix with `m+1` columns and `n+1` rows, of degree `ν_l` in
the row `l`. Both `𝔰𝔩_{m+1}` (`rowsClassical`) and `U_q(𝔰𝔩_{m+1})` (`rowsQuantum`) act on them.

**`polynomial_weyl`**: one operator carries the monodromy of the Casimir connection with coupling `κ/2` to Lusztig's operators `T_j`.

*Proof.* The Casimir monodromy is the KZ monodromy of `𝔤𝔩_{n+1}` times `(−1)^{d_j} s^{d_j + d_{j+1}}` (`casimir_kz`), and `T_j` is the braiding
by the R-matrix of `U_q(𝔤𝔩_{n+1})` times `(−q)^{d_j}` (`colL_weylOp`). By the Drinfeld–Kohno theorem (`polyKZ_conj`) one operator `Φ` carries the KZ
monodromy to the braiding. It keeps the degrees of the columns and of the rows, and conjugation by `∏_a s^{a d_a}` carries one
diagonal factor to the other (`ramp_twist`). ∎

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `polynomial_weyl`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.KZ.AssociatorLaws KZHolonomy.Cabling QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL
open QOU.SchurWeyl.MatrixFock QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.PolyR QOU.SchurWeyl.PolyBraid QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QuantumWeight QuantumWeight.QWt QOU.Mass.QuantumSl2 QOU.SchurWeyl.SiteEmbedding

variable {n m : ℕ}

theorem sC_pow_unit {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) : IsUnit (sC κ ^ 2 - (sC κ)⁻¹ ^ 2) ∧
    ∀ r, IsUnit (qintOf (sC κ ^ 2) ((sC κ)⁻¹ ^ 2) (r + 1)) := by
  have hqq : qC κ * (qC κ)⁻¹ = 1 := mul_inv_cancel₀ (qC_ne_zero κ)
  have hsi : (sC κ)⁻¹ ^ 2 = (qC κ)⁻¹ := by rw [inv_pow, sC_sq]
  have hpow : ∀ r, 0 < r → IsUnit (qC κ ^ r - 1) := fun r hr => isUnit_iff_ne_zero.2 (sub_ne_zero.2 (hκ r hr))
  rw [sC_sq, hsi]
  refine ⟨isUnit_sub_inv hqq hpow, fun r => ?_⟩
  have := isUnit_qfactOf hqq hpow (r + 1)
  rw [qfactOf_succ] at this
  exact isUnit_of_mul_isUnit_right this

/-- `q = e^{2πiκ}` as a unit. -/
noncomputable def qU (κ : ℂ) : ℂˣ := Units.mk0 (qC κ) (qC_ne_zero κ)

theorem qU_int {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (r : ℤ) (hr : r ≠ 0) : IsUnit (qIntZ (A := ℂ) (qU κ) r) := by
  refine isUnit_iff_ne_zero.2 fun h0 => ?_
  have h1 := sub_mul_qIntZ (qU κ) r
  rw [h0, mul_zero, zpow_neg, eq_comm, sub_eq_zero] at h1
  have h2 : (qU κ) ^ r = ((qU κ) ^ r)⁻¹ := Units.ext h1
  have h3 : (qU κ) ^ (2 * r) = 1 := by rw [two_mul, zpow_add]; nth_rw 2 [h2]; exact mul_inv_cancel _
  have h4 : (qU κ) ^ (2 * r).natAbs = 1 := by
    rcases Int.natAbs_eq (2 * r) with e | e
    · rw [e, zpow_natCast] at h3; exact h3
    · rw [e, zpow_neg, zpow_natCast, inv_eq_one] at h3; exact h3
  exact hκ (2 * r).natAbs (by omega) (by have := congrArg Units.val h4; rwa [Units.val_pow_eq_pow_val] at this)

/-- `U_q(𝔰𝔩_{m+1})` on the polynomials with row degrees `ν`, for `q = e^{2πiκ}`. -/
noncomputable def rowsC (m : ℕ) {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (ν : Fin (n + 1) → ℕ) :
    QWt (qU κ) (cartanA m) (fun _ => 1) (Module.End ℂ (rows ℂ m ν)) :=
  rowsQuantum (sC_mul κ) (sC_pow_unit hκ).1 (sC_pow_unit hκ).2 (qU κ) (sC_sq κ).symm (by rw [inv_pow, sC_sq]; rfl) (qU_int hκ) ν

theorem polynomial_weyl {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (ν : Fin (n + 1) → ℕ) {N : ℕ}
    (hN : ∀ j, (rowsC m hκ ν).E j ^ N = 0) : ∃ U : (Module.End ℂ (rows ℂ m ν))ˣ, ∀ j : Fin m,
      (U : Module.End ℂ (rows ℂ m ν)) * (casimirRep (rE_relations (R := ℂ) (m := m) ν) (κ / 2) (σ j) : Module.End ℂ (rows ℂ m ν)) =
        (rowsC m hκ ν).lusztigT N j * U := by
  set k := ∑ l, ν l with hk
  have hfin : Finite {a : Fin (n + 1) → ℕ // ∑ l, a l ≤ k + 1} := ((Set.finite_Iic fun _ : Fin (n + 1) => k + 1).subset fun a ha l =>
    (Finset.single_le_sum (f := a) (fun _ _ => Nat.zero_le _) (Finset.mem_univ l)).trans ha).to_subtype
  obtain ⟨D, ⟨e⟩⟩ := Finite.exists_equiv_fin {a : Fin (n + 1) → ℕ // ∑ l, a l ≤ k + 1}
  let mon : Num n (k + 1) D := e.symm
  let K := max N (2 * (k + 1) + 1)
  obtain ⟨Φ, hΦ1, hΦ2, hΦ3⟩ := polyKZ_conj mon hκ (K := K) (lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)) m
  obtain ⟨G, hG⟩ := casimir_kz (m := m) mon κ ν
  let Ud : (Module.End ℂ (Tensor ℂ D (m + 1)))ˣ := ⟨ramp mon (sC κ), ramp mon (sC κ)⁻¹, ramp_unit mon (sC_mul κ),
    ramp_unit mon ((mul_comm _ _).trans (sC_mul κ))⟩
  obtain ⟨u, hu⟩ := exists_rows_unit (m := m) mon (ν := ν) (Nat.le_succ _) (Φ * Ud) fun l => (hΦ2 l).mul_left (ramp_commute mon _ l)
  set L := colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype with hL
  have hinj : Function.Injective L := colL_injective_rows mon (Nat.le_succ _)
  -- Lusztig's operators
  have hT : ∀ j, L ∘ₗ (rowsC m hκ ν).lusztigT N j =
      (braidP (sC κ) (sC κ)⁻¹ K m mon j * degS mon j.castSucc fun d => (-sC κ ^ 2) ^ d) ∘ₗ L := fun j => rows_ext fun M hM => by
    have hw : (rowsC m hκ ν).P (wt M) ⟨Finsupp.single M 1, mon_mem_rows hM⟩ = ⟨Finsupp.single M 1, mon_mem_rows hM⟩ :=
      Subtype.ext ((wtP_mon _ _).trans (if_pos rfl))
    have hdeg : ∀ c, ∑ l, M c l ≤ k := fun c =>
      Finset.sum_le_sum fun l _ => (Finset.single_le_sum (f := fun a => M a l) (fun _ _ => Nat.zero_le _) (Finset.mem_univ c)).trans_eq (hM l)
    rw [← lusztigT_stable _ (hN j) (le_max_left N (2 * (k + 1) + 1)), LinearMap.comp_apply, lusztigT_weight _ _ _ hw]
    have h1 := colL_weylOp (sC_mul κ) (sC_pow_unit hκ).1 (sC_pow_unit hκ).2 mon j (K := K) (M := M) (fun c => (hdeg c).trans (Nat.le_succ _))
      (lt_of_lt_of_le (by have := hdeg j.castSucc; have := hdeg j.succ; omega) (le_max_right N (2 * (k + 1) + 1)))
    refine Eq.trans (congrArg (colL ℂ m mon) ?_) h1
    rw [weylOp_eq_wop]
    have h2 : (((qU κ) ^ 1 : ℂˣ) : ℂ) = sC κ ^ 2 := by rw [pow_one, sC_sq]; rfl
    have h3 : ((((qU κ) ^ 1)⁻¹ : ℂˣ) : ℂ) = (sC κ)⁻¹ ^ 2 := by rw [pow_one, inv_pow, sC_sq]; rfl
    rw [h2, h3]
    exact wop_intertwine (f := (rows ℂ m ν).subtype) (fun _ => rfl) (fun _ => rfl) K _ _
  refine ⟨u * G⁻¹, fun j => ?_⟩
  obtain ⟨hK, hc⟩ := polyKZ_split (m := m) mon κ j
  set C : Module.End ℂ (rows ℂ m ν) := (casimirRep (rE_relations (R := ℂ) (m := m) ν) (κ / 2) (σ j) : Module.End ℂ (rows ℂ m ν)) with hC
  have key : (u : Module.End ℂ (rows ℂ m ν)) * ((↑G⁻¹ : Module.End ℂ (rows ℂ m ν)) * C * (G : Module.End ℂ (rows ℂ m ν))) =
      (rowsC m hκ ν).lusztigT N j * u := LinearMap.ext fun f => hinj (by
    have a1 := fun x => LinearMap.congr_fun hu x
    have a2 := LinearMap.congr_fun (hG j) f
    have a3 := fun x => LinearMap.congr_fun (hT j) x
    have a4 := fun x => LinearMap.congr_fun (hΦ3 j) x
    have a5 := fun x => LinearMap.congr_fun (ramp_twist mon (sC κ) j hc) x
    rw [← hK] at a5
    have a6 := fun x => LinearMap.congr_fun (commute_degS_of mon (hΦ1 j.castSucc) fun d => (-sC κ ^ 2) ^ d).eq x
    simp only [LinearMap.comp_apply, Units.val_mul] at a1 a2 a3
    refine (a1 _).trans ?_
    refine (congrArg (Φ * Ud : (Module.End ℂ (Tensor ℂ D (m + 1)))ˣ).1 a2).trans ?_
    refine Eq.trans ?_ (((a3 _).trans (congrArg _ (a1 f))).symm)
    change (Φ : Module.End ℂ (Tensor ℂ D (m + 1))) (ramp mon (sC κ) _) = _
    rw [← Module.End.mul_apply (ramp mon (sC κ)), a5]
    refine (a4 _).trans ?_
    exact congrArg (braidP (sC κ) (sC κ)⁻¹ K m mon j) (a6 _))
  rw [Units.val_mul]
  have h := congrArg (· * (↑G⁻¹ : Module.End ℂ (rows ℂ m ν))) key
  simp only [mul_assoc, Units.mul_inv, mul_one] at h
  rw [mul_assoc]; exact h

end KZHolonomy

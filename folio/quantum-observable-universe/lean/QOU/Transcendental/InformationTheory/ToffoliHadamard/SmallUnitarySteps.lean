import QOU.Transcendental.InformationTheory.ToffoliHadamard.WireOperators
import QOU.InformationTheory.QubitPlacement
import QOU.Transcendental.SolovayKitaev.UnitaryRoots
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.LinearAlgebra.Eigenspace.Minpoly

/-!
# A complex gate as a product of orthogonal operators near the identity

Real states on `m + 1` wires are complex states on `m` wires, and this turns a unitary gate on `m`
wires into an orthogonal operator on `m + 1`. A unitary in finite dimension has finite spectrum, so
it is a power of a unitary near the identity (`exists_near_one_prod_eq`). The passage to real states
is multiplicative and does not increase the distance from the identity.

Archimedean step: T3 `exists_near_one_list`
-/

namespace QOU.InformationTheory.ToffoliHadamard

/-- Complex states on `m` wires, with the Hilbert space norm. -/
abbrev CSpace (m : ℕ) : Type := EuclideanSpace ℂ (BitVec m)

/-- A pair of reals as a complex number. -/
def toC (z : ℝ × ℝ) : ℂ := ⟨z.1, z.2⟩

/-- A state given by real and imaginary parts, as a vector. -/
def cvec {m : ℕ} (ψ : ComplexQState ℝ m) : CSpace m := WithLp.toLp 2 (fun x => toC (ψ x) : BitVec m → ℂ)

/-- Real states on `m + 1` wires are complex states on `m` wires: the last wire selects the real or the
imaginary part. This is an isometry over the reals. -/
noncomputable def realify (m : ℕ) : WireSpace (m + 1) ≃ₗᵢ[ℝ] CSpace m where
  toFun Φ := WithLp.toLp 2 (fun x => toC (Φ (snocBits x false), Φ (snocBits x true)) : BitVec m → ℂ)
  invFun ψ := WithLp.toLp 2 (encodeReal fun x => ((ψ x).re, (ψ x).im) : BitVec (m + 1) → ℝ)
  map_add' Φ Ψ := by ext x; apply Complex.ext <;> rfl
  map_smul' c Φ := by
    ext x
    change toC (c * Φ _, c * Φ _) = (c : ℝ) • toC (Φ _, Φ _)
    apply Complex.ext <;> simp [toC]
  left_inv Φ := by
    ext z
    change encodeReal (fun x => (Φ (snocBits x false), Φ (snocBits x true))) z = Φ z
    unfold encodeReal
    conv_rhs => rw [← snocBits_initBits z]
    cases z (Fin.last m) <;> rfl
  right_inv ψ := by
    ext x
    apply Complex.ext
    · have h : ∀ φ : ComplexQState ℝ m, encodeReal φ (snocBits x false) = (φ x).1 := by
        simp [encodeReal]
      exact h fun x => ((ψ x).re, (ψ x).im)
    · have h : ∀ φ : ComplexQState ℝ m, encodeReal φ (snocBits x true) = (φ x).2 := by
        simp [encodeReal]
      exact h fun x => ((ψ x).re, (ψ x).im)
  norm_map' Φ := by
    refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 ?_
    rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_eq,
      Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _),
      Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _), sum_bitVec_succ]
    refine Finset.sum_congr rfl fun x _ => ?_
    change ‖toC (Φ _, Φ _)‖ ^ 2 = _
    rw [Complex.sq_norm, Complex.normSq_apply, Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs]
    simp only [toC]; ring

/-- The complex-linear operator of a complex gate. -/
noncomputable def complexOp {m : ℕ} (V : ComplexGate ℝ m) : CSpace m →L[ℂ] CSpace m :=
  LinearMap.toContinuousLinearMap
    { toFun := fun v => WithLp.toLp 2 (fun x => ∑ y, toC (V x y) * v y : BitVec m → ℂ)
      map_add' := fun v w => by
        ext x
        change ∑ y, toC (V x y) * (v y + w y) = ∑ y, toC (V x y) * v y + ∑ y, toC (V x y) * w y
        rw [← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun y _ => mul_add _ _ _
      map_smul' := fun c v => by
        ext x
        change ∑ y, toC (V x y) * (c * v y) = c * ∑ y, toC (V x y) * v y
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun y _ => mul_left_comm _ _ _ }

/-- An operator on complex states of `m` wires as an operator on real states of `m + 1` wires. -/
noncomputable def transport {m : ℕ} (A : CSpace m →L[ℂ] CSpace m) : WireOp (m + 1) :=
  ((realify m).symm.toContinuousLinearEquiv : CSpace m →L[ℝ] WireSpace (m + 1)) ∘L
    A.restrictScalars ℝ ∘L ((realify m).toContinuousLinearEquiv : WireSpace (m + 1) →L[ℝ] CSpace m)

/-- A unitary operator on the complex states of `m` wires as an orthogonal operator on the real states
of `m + 1` wires. -/
noncomputable def transportHom (m : ℕ) :
    unitary (CSpace m →L[ℂ] CSpace m) →* unitary (WireOp (m + 1)) where
  toFun A := ⟨transport A.1, by
    have hmul : ∀ A B : CSpace m →L[ℂ] CSpace m,
        transport (A * B) = transport A * transport B := by
      intro A B
      ext1 v
      change (realify m).symm (A (B (realify m v))) =
        (realify m).symm (A (realify m ((realify m).symm (B (realify m v)))))
      rw [LinearIsometryEquiv.apply_symm_apply]
    have hone : transport (1 : CSpace m →L[ℂ] CSpace m) = 1 := by
      ext1 v; exact (realify m).symm_apply_apply v
    have h1 : star (transport A.1) * transport A.1 = 1 := by
      refine (ContinuousLinearMap.norm_map_iff_adjoint_comp_self (transport A.1)).1 fun v => ?_
      change ‖(realify m).symm (A.1 (realify m v))‖ = ‖v‖
      rw [LinearIsometryEquiv.norm_map,
        (ContinuousLinearMap.norm_map_iff_adjoint_comp_self A.1).2 (Unitary.mem_iff.1 A.2).1,
        LinearIsometryEquiv.norm_map]
    have h2 : transport A.1 * transport (star A.1) = 1 := by
      rw [← hmul, (Unitary.mem_iff.1 A.2).2, hone]
    have h3 : star (transport A.1) = transport (star A.1) := by
      calc star (transport A.1) = star (transport A.1) * (transport A.1 * transport (star A.1)) := by
            rw [h2, mul_one]
        _ = _ := by rw [← mul_assoc, h1, one_mul]
    exact Unitary.mem_iff.2 ⟨h1, by rw [h3, h2]⟩⟩
  map_one' := Subtype.ext (by ext1 v; exact (realify m).symm_apply_apply v)
  map_mul' A B := Subtype.ext (by
    ext1 v
    change (realify m).symm (A.1 (B.1 (realify m v))) =
      (realify m).symm (A.1 (realify m ((realify m).symm (B.1 (realify m v)))))
    rw [LinearIsometryEquiv.apply_symm_apply])

/-- The real encoding of a unitary gate is a product of orthogonal operators at distance at most `r`
from the identity, for any `r > 0`. -/
theorem exists_near_one_list {m : ℕ} {V : ComplexGate ℝ m} (hV : V.IsUnitary) {r : ℝ} (hr : 0 < r) :
    ∃ us : List (unitary (WireOp (m + 1))), (∀ u ∈ us, ‖(u : WireOp (m + 1)) - 1‖ ≤ r) ∧
      ((us.prod : unitary (WireOp (m + 1))) : WireOp (m + 1)) = kernelOp (encodeRealGate V) := by
  have norm_sq_cvec : ∀ ψ : ComplexQState ℝ m, ‖cvec ψ‖ ^ 2 = ∑ x, complexBorn ψ x := by
    intro ψ
    rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)]
    refine Finset.sum_congr rfl fun x _ => ?_
    change ‖toC (ψ x)‖ ^ 2 = _
    rw [Complex.sq_norm, Complex.normSq_apply]; simp only [toC, complexBorn]; ring
  have complexOp_apply : ∀ (ψ : ComplexQState ℝ m) (x : BitVec m),
      complexOp V (cvec ψ) x = toC (applyComplexGate V ψ x) := by
    intro ψ x
    change ∑ y, toC (V x y) * toC (ψ y) = toC (∑ y, complexMul (V x y) (ψ y))
    let f : ℝ × ℝ →+ ℂ := { toFun := toC, map_zero' := rfl, map_add' := fun _ _ => rfl }
    change _ = f _
    rw [map_sum]
    exact Finset.sum_congr rfl fun y _ => by apply Complex.ext <;> simp [toC, complexMul, f] <;> rfl
  have realify_kernelOp : ∀ Φ : WireSpace (m + 1),
      realify m (kernelOp (encodeRealGate V) Φ) = complexOp V (realify m Φ) := by
    intro Φ
    have h := encodeReal_simulates_gate V fun x => (Φ (snocBits x false), Φ (snocBits x true))
    have h1 : encodeReal (fun x => (Φ (snocBits x false), Φ (snocBits x true))) = (Φ : BitVec (m+1) → ℝ) :=
      congrArg WithLp.ofLp ((realify m).left_inv Φ)
    rw [h1] at h
    ext x
    refine Eq.trans ?_ (complexOp_apply (fun x => (Φ (snocBits x false), Φ (snocBits x true))) x).symm
    change toC (applyRealOp (encodeRealGate V) Φ _, applyRealOp (encodeRealGate V) Φ _) = _
    rw [h]
    simp [encodeReal]
  have complexOp_mem :
      complexOp V ∈ unitary (CSpace m →L[ℂ] CSpace m) := by
    have h1 : star (complexOp V) * complexOp V = 1 := by
      refine (ContinuousLinearMap.norm_map_iff_adjoint_comp_self (complexOp V)).1 fun v => ?_
      refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 ?_
      have h2 : complexOp V v = cvec (applyComplexGate V fun y => ((v y).re, (v y).im)) := by
        ext x; exact complexOp_apply (fun y => ((v y).re, (v y).im)) x
      rw [h2, norm_sq_cvec, hV, ← norm_sq_cvec]; rfl
    refine Unitary.mem_iff.2 ⟨h1, ?_⟩
    have h2 : (star (complexOp V)).toLinearMap * (complexOp V).toLinearMap = 1 :=
      congrArg ContinuousLinearMap.toLinearMap h1
    have h3 := mul_eq_one_comm.1 h2
    ext1 v
    exact LinearMap.congr_fun h3 v
  have norm_transport_sub_one_le : ∀ A : CSpace m →L[ℂ] CSpace m,
      ‖transport A - 1‖ ≤ ‖A - 1‖ := by
    intro A
    refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun v => ?_
    have : (transport A - 1) v = (realify m).symm ((A - 1) (realify m v)) := by
      change (realify m).symm (A (realify m v)) - v = (realify m).symm (A (realify m v) - realify m v)
      rw [map_sub, LinearIsometryEquiv.symm_apply_apply]
    rw [this, LinearIsometryEquiv.norm_map]
    exact ((A - 1).le_opNorm _).trans_eq (by rw [LinearIsometryEquiv.norm_map])
  have hfin : (spectrum ℂ (complexOp V)).Finite := by
    refine (Module.End.finite_spectrum (complexOp V).toLinearMap).subset ?_
    exact AlgHom.spectrum_apply_subset
      ({ toFun := fun f => LinearMap.toContinuousLinearMap f, map_one' := rfl,
         map_mul' := fun _ _ => rfl, map_zero' := rfl, map_add' := fun _ _ => rfl,
         commutes' := fun _ => rfl } :
        Module.End ℂ (CSpace m) →ₐ[ℂ] (CSpace m →L[ℂ] CSpace m)) (complexOp V).toLinearMap
  obtain ⟨n, v, hv, hvn⟩ := exists_near_one_prod_eq complexOp_mem hfin hr
  refine ⟨List.replicate n (transportHom m v), fun u hu => ?_, ?_⟩
  · rw [List.eq_of_mem_replicate hu]
    exact (norm_transport_sub_one_le _).trans hv
  · have hv' : v ^ n = ⟨complexOp V, complexOp_mem⟩ := Subtype.ext hvn
    rw [List.prod_replicate, ← map_pow, hv']
    ext1 Φ
    change (realify m).symm (complexOp V (realify m Φ)) = _
    rw [← realify_kernelOp, LinearIsometryEquiv.symm_apply_apply]

end QOU.InformationTheory.ToffoliHadamard

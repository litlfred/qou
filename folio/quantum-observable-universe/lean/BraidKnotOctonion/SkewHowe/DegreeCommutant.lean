import BraidKnotOctonion.SkewHowe.DegreeAction
import BraidKnotOctonion.SkewHowe.Commutant

/-!
# The parts of the quantum exterior algebra as coinvariants of the Hecke algebra

For `K = m + 1` the part of degree `K` of `QExt q n n'` is `C ⊗_H F`, where `C`, `F` are the `K`-th
tensor powers of `R^n`, `R^{n'}` and `H` is the Hecke algebra with the parameter `q⁻¹`, acting on `F`
through `σ ↦ -σ⁻¹` (`degEquiv`). Operators of `C` and of `F` that commute with the braids act on it
(`leftFun`, `rightFun`), and each family is the commutant of the other (`exists_rightFun`,
`exists_leftFun`).

-- Ref: [cautis-kamnitzer-morrison2014] Theorem 4.2.2 (2).
-/

namespace QOU.SkewHowe

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing MathlibExt.QuantumExterior GenericParameter
open scoped TensorProduct
open MulOpposite

variable {R : Type*} [CommRing R] (q : Rˣ) {n n' m : ℕ}

/-- The action of the Hecke algebra with parameter `q⁻¹` on the tensor power. -/
noncomputable abbrev rhoInv (n m : ℕ) :
    Hecke R ((q⁻¹ : Rˣ) : R) q m →ₐ[R] Module.End R (Tensor R n (m + 1)) :=
  rhoGL ((q⁻¹ : Rˣ) : R) q q.inv_mul m

/-- The same as a right action, through `σ ↦ -σ⁻¹`. -/
noncomputable abbrev rhoRight (n m : ℕ) :
    Hecke R ((q⁻¹ : Rˣ) : R) q m →ₐ[R] (Module.End R (Tensor R n (m + 1)))ᵐᵒᵖ :=
  flavourRight q.inv_mul (rhoInv q n m)

theorem act_sub_eq_strandRel (a : Fin m) (w : Tensor R n (m + 1) ⊗[R] Tensor R n' (m + 1)) :
    act (rhoInv q n m) (rhoRight q n' m) (Hecke.σ R _ _ m a) 1 w
      - act (rhoInv q n m) (rhoRight q n' m) 1 (Hecke.σ R _ _ m a) w = strandRel q a w := by
  rw [act, act, unop_flavourRight, unop_flavourRight, twist_σ, map_one, map_one, unop_one, unop_op,
    map_one, map_neg, Hecke.σInv, map_sub, map_smul, map_one, rhoGL_σ, rhoGL_σ, strandRel]
  generalize braidEnd ((q⁻¹ : Rˣ) : R) q a = X
  generalize braidEnd ((q⁻¹ : Rˣ) : R) q a = Y
  suffices H : TensorProduct.map X (1 : Module.End R (Tensor R n' (m + 1)))
      - TensorProduct.map (1 : Module.End R (Tensor R n (m + 1))) (-(Y - (((q⁻¹ : Rˣ) : R) - q) • 1))
      = TensorProduct.map X 1 + TensorProduct.map 1 Y - (((q⁻¹ : Rˣ) : R) - q) • 1 from
    LinearMap.congr_fun H w
  refine TensorProduct.ext' fun x y => ?_
  simp only [TensorProduct.map_tmul, LinearMap.neg_apply, LinearMap.sub_apply, LinearMap.add_apply,
    LinearMap.smul_apply, Module.End.one_apply, TensorProduct.tmul_neg, TensorProduct.tmul_sub,
    TensorProduct.tmul_smul]
  abel

/-- **The span of the braid relations is the span of all `h c ⊗ f - c ⊗ f h`.** -/
theorem strandSpan_eq :
    strandSpan q n n' m = cobalanced (rhoInv q n m) (rhoRight q n' m) := by
  apply le_antisymm
  · refine iSup_le fun a => ?_
    rintro _ ⟨w, rfl⟩
    rw [← act_sub_eq_strandRel]
    exact sub_mem_cobalanced _ _ _ w
  · refine cobalanced_le _ _ (HeckeInclusion.adjoin_range_σ_eq_top R _ _ m) ?_
    rintro _ ⟨a, rfl⟩ w
    rw [act_sub_eq_strandRel]
    exact Submodule.mem_iSup_of_mem a ⟨w, rfl⟩

variable (n n') in
/-- The part of degree `K`: the span of the products of `K` generators. -/
noncomputable def degPart (K : ℕ) : Submodule R (QExt q n n') := LinearMap.range (prodMap q n n' K)

theorem prodMap_mem {K : ℕ} (w : Tensor R n K ⊗[R] Tensor R n' K) :
    prodMap q n n' K w ∈ degPart q n n' K := ⟨w, rfl⟩

/-- It is the homogeneous part of the grading by word length. -/
theorem degPart_eq (K : ℕ) : degPart q n n' K = part q n (fun _ => 1) K := by
  apply le_antisymm
  · rintro _ ⟨w, rfl⟩
    suffices H : ∀ w, prodMap q n n' K w ∈ part q n (fun _ => 1) K from H w
    intro w
    have hw : w ∈ Submodule.span R (Set.range (pairKet (R := R) (n := n) (n' := n') (K := K))) := by
      have : Set.range (pairKet (R := R) (n := n) (n' := n') (K := K))
          = Set.range (pairBasis (R := R) K) := by
        ext x
        constructor
        · rintro ⟨g, rfl⟩; exact ⟨_, pairBasis_eq g⟩
        · rintro ⟨p, rfl⟩; exact ⟨fun k => (p.1 k, p.2 k), (pairBasis_eq _).symm⟩
      rw [this, (pairBasis K).span_eq]; trivial
    induction hw using Submodule.span_induction with
    | mem _ h =>
      obtain ⟨g, rfl⟩ := h
      rw [prodMap_pairKet]
      have := letters_mem (q := q) (fun _ => 1) g
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul, mul_one, nsmul_eq_mul, Nat.cast_id] at this; exact this
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
    | smul r _ _ h => rw [map_smul]; exact Submodule.smul_mem _ r h
  · refine (part_le_span _ K).trans (Submodule.span_le.2 ?_)
    rintro _ ⟨K', g, hg, rfl⟩
    have : K' = K := by simpa using hg
    subst this
    exact ⟨pairKet g, prodMap_pairKet q g⟩

theorem ker_prodMap_eq (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) :
    cobalanced (rhoInv q n m) (rhoRight q n' m) = LinearMap.ker (prodMap q n n' (m + 1)) := by
  rw [ker_prodMap q h2, strandSpan_eq]

variable (n n' m) in
/-- **The part of degree `m + 1` is `C ⊗_H F`.** -/
noncomputable def degEquiv (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) :
    ((Tensor R n (m + 1) ⊗[R] Tensor R n' (m + 1)) ⧸ cobalanced (rhoInv q n m) (rhoRight q n' m))
      ≃ₗ[R] degPart q n n' (m + 1) :=
  (Submodule.quotEquivOfEq _ _ (ker_prodMap_eq q h2)).trans (prodMap q n n' (m + 1)).quotKerEquivRange

theorem degEquiv_cl (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)))
    (w : Tensor R n (m + 1) ⊗[R] Tensor R n' (m + 1)) :
    (degEquiv q n n' m h2 (cl _ _ w) : QExt q n n') = prodMap q n n' (m + 1) w := rfl

/-! ## Operators -/

/-- The operators of the tensor power that commute with the braids. -/
noncomputable def braidComm (n m : ℕ) : Subalgebra R (Module.End R (Tensor R n (m + 1))) :=
  Subalgebra.centralizer R (Set.range (rhoInv q n m))

theorem mem_braidComm {g : Module.End R (Tensor R n (m + 1))} :
    g ∈ braidComm q n m ↔ ∀ h, g * rhoInv q n m h = rhoInv q n m h * g := by
  rw [braidComm, Subalgebra.mem_centralizer_iff]
  exact ⟨fun h k => (h _ ⟨k, rfl⟩).symm, fun h k => by rintro ⟨k, rfl⟩; exact (h k).symm⟩

theorem comm_of_neg_sub {A : Type*} [Ring A] [Algebra R A] {g X : A} {c : R}
    (h : g * -(X - c • 1) = -(X - c • 1) * g) : g * X = X * g := by
  rw [mul_neg, neg_mul, neg_inj, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one,
    one_mul] at h
  exact sub_left_injective h

theorem unop_rhoRight_σ (i : Fin m) : unop (rhoRight q n m (Hecke.σ R _ _ m i)) =
    -(rhoInv q n m (Hecke.σ R _ _ m i) - (((q⁻¹ : Rˣ) : R) - q) • 1) := by
  rw [unop_flavourRight, twist_σ, unop_op, map_neg, Hecke.σInv, map_sub, map_smul, map_one]

/-- Commuting with the right action is the same as commuting with the braids. -/
theorem mem_braidComm_right {g : Module.End R (Tensor R n (m + 1))} :
    g ∈ braidComm q n m ↔ ∀ h, g * unop (rhoRight q n m h) = unop (rhoRight q n m h) * g := by
  rw [mem_braidComm]
  constructor
  · intro h k
    rw [unop_flavourRight]
    exact h _
  · intro h
    have hσ : ∀ i, g * rhoInv q n m (Hecke.σ R _ _ m i) = rhoInv q n m (Hecke.σ R _ _ m i) * g :=
      fun i => comm_of_neg_sub (R := R) (c := ((q⁻¹ : Rˣ) : R) - q) (by
        rw [← unop_rhoRight_σ]; exact h _)
    exact commute_of_commute_σ (rhoInv q n m) g hσ

theorem degPart_ext {K : ℕ} {Z Z' : Module.End R (degPart q n n' K)}
    (h : ∀ w, (Z ⟨_, prodMap_mem q w⟩ : QExt q n n') = Z' ⟨_, prodMap_mem q w⟩) : Z = Z' := by
  refine LinearMap.ext ?_
  rintro ⟨_, w, rfl⟩
  exact Subtype.ext (h w)

variable (n') in
/-- The operator of the part of degree `m + 1` given by an operator of `C`. -/
noncomputable def leftFun (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (g : braidComm q n m) :
    Module.End R (degPart q n n' (m + 1)) :=
  (degEquiv q n n' m h2).conj (leftOp _ _ g.1 ((mem_braidComm q).1 g.2))

theorem leftFun_apply (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (g : braidComm q n m) (w) :
    (leftFun q n' h2 g ⟨_, prodMap_mem q w⟩ : QExt q n n')
      = prodMap q n n' (m + 1) (TensorProduct.map g.1 1 w) := by
  have : (degEquiv q n n' m h2).symm ⟨_, prodMap_mem q w⟩ = cl _ _ w :=
    (LinearEquiv.symm_apply_eq _).2 (Subtype.ext (degEquiv_cl q h2 w).symm)
  rw [leftFun, LinearEquiv.conj_apply_apply, this, leftOp_cl, degEquiv_cl]

variable (n) in
/-- The operator of the part of degree `m + 1` given by an operator of `F`. -/
noncomputable def rightFun (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (g : braidComm q n' m) :
    Module.End R (degPart q n n' (m + 1)) :=
  (degEquiv q n n' m h2).conj (rightOp _ _ g.1 ((mem_braidComm_right q).1 g.2))

theorem rightFun_apply (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (g : braidComm q n' m) (w) :
    (rightFun q n h2 g ⟨_, prodMap_mem q w⟩ : QExt q n n')
      = prodMap q n n' (m + 1) (TensorProduct.map 1 g.1 w) := by
  have : (degEquiv q n n' m h2).symm ⟨_, prodMap_mem q w⟩ = cl _ _ w :=
    (LinearEquiv.symm_apply_eq _).2 (Subtype.ext (degEquiv_cl q h2 w).symm)
  rw [rightFun, LinearEquiv.conj_apply_apply, this, rightOp_cl, degEquiv_cl]

/-- An operator that commutes with those from `C` comes from `F`. -/
theorem exists_rightFun (hq : GenericUnits ((q⁻¹ : Rˣ) : R))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)))
    (T : ∀ lam : Nat.Partition (m + 1), Tab lam)
    (hM : ∀ lam, (∀ x : tabPart (rhoInv q n m) (T lam), x = 0) ∨
      UnitTrace R (tabPart (rhoInv q n m) (T lam)))
    (Y : Module.End R (degPart q n n' (m + 1)))
    (hY : ∀ g : braidComm q n m, Y * leftFun q n' h2 g = leftFun q n' h2 g * Y) :
    ∃ g, Y = rightFun q n h2 g := by
  have hM' : ∀ l, (∀ x : leftPart (rhoInv q n m) (heckeSplit q.inv_mul hq T) l, x = 0) ∨
      UnitTrace R (leftPart (rhoInv q n m) (heckeSplit q.inv_mul hq T) l) := by
    intro l
    have := hM l
    rwa [tabPart, ← heckeSplit_e q.inv_mul hq T] at this
  let e := degEquiv q n n' m h2
  obtain ⟨g, hg, h⟩ := exists_right_of_commute (rhoInv q n m) (rhoRight q n' m)
    (heckeSplit q.inv_mul hq T) hM' (e.symm.conj Y) fun g hg => by
      have := congrArg e.symm.conj (hY ⟨g, (mem_braidComm q).2 hg⟩)
      rw [Module.End.mul_eq_comp, Module.End.mul_eq_comp, LinearEquiv.conj_comp,
        LinearEquiv.conj_comp] at this
      have e2 : e.symm.conj (leftFun q n' h2 ⟨g, (mem_braidComm q).2 hg⟩) = leftOp _ _ g hg :=
        e.conj.symm_apply_apply _
      rw [e2] at this
      exact this
  refine ⟨⟨g, (mem_braidComm_right q).2 hg⟩, ?_⟩
  rw [rightFun, ← h]
  exact (e.conj.apply_symm_apply Y).symm

/-! ## The exchange of the factors -/

variable (n n') in
/-- The exchange of the two factors on the part of degree `K`. -/
noncomputable def degSwap (K : ℕ) : degPart q n n' K ≃ₗ[R] degPart q n' n K :=
  (transpose q n n').toLinearEquiv.ofSubmodules _ _ (by
    ext x
    constructor
    · rintro ⟨_, ⟨w, rfl⟩, rfl⟩
      exact ⟨_, (prodMap_comm q w).symm⟩
    · rintro ⟨w, rfl⟩
      refine ⟨_, ⟨TensorProduct.comm R _ _ w, rfl⟩, ?_⟩
      change transpose q n n' (prodMap q n n' K _) = _
      rw [prodMap_comm]
      congr 1
      exact (TensorProduct.comm R _ _).symm_apply_apply w)

theorem degSwap_apply {K : ℕ} (a : degPart q n n' K) :
    (degSwap q n n' K a : QExt q n' n) = transpose q n n' a := rfl

theorem degSwap_prodMap {K : ℕ} (w : Tensor R n K ⊗[R] Tensor R n' K) :
    degSwap q n n' K ⟨_, prodMap_mem q w⟩ = ⟨_, prodMap_mem q (TensorProduct.comm R _ _ w)⟩ :=
  Subtype.ext (prodMap_comm q w)

theorem degSwap_symm_apply {K : ℕ} (a : degPart q n' n K) :
    (degSwap q n n' K).symm a = degSwap q n' n K a := by
  rw [LinearEquiv.symm_apply_eq]
  refine Subtype.ext ?_
  rw [degSwap_apply, degSwap_apply, transpose_transpose]

/-- The exchange carries the operators from `F` to those from `C`. -/
theorem degSwap_conj_right (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (g : braidComm q n' m) :
    (degSwap q n n' (m + 1)).conj (rightFun q n h2 g) = leftFun q n h2 g := by
  refine degPart_ext q fun w => ?_
  rw [LinearEquiv.conj_apply_apply, degSwap_symm_apply, degSwap_prodMap, degSwap_apply,
    rightFun_apply, prodMap_comm, comm_map, leftFun_apply]
  congr 3
  exact (TensorProduct.comm R _ _).symm_apply_apply w

/-- An operator that commutes with those from `F` comes from `C`. -/
theorem exists_leftFun (hq : GenericUnits ((q⁻¹ : Rˣ) : R))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)))
    (T : ∀ lam : Nat.Partition (m + 1), Tab lam)
    (hM : ∀ lam, (∀ x : tabPart (rhoInv q n' m) (T lam), x = 0) ∨
      UnitTrace R (tabPart (rhoInv q n' m) (T lam)))
    (Y : Module.End R (degPart q n n' (m + 1)))
    (hY : ∀ g : braidComm q n' m, Y * rightFun q n h2 g = rightFun q n h2 g * Y) :
    ∃ g, Y = leftFun q n' h2 g := by
  let e := degSwap q n n' (m + 1)
  obtain ⟨g, hg⟩ := exists_rightFun q hq h2 T hM (e.conj Y) fun g => by
    have := congrArg e.conj (hY g)
    rwa [Module.End.mul_eq_comp, Module.End.mul_eq_comp, LinearEquiv.conj_comp,
      LinearEquiv.conj_comp, degSwap_conj_right] at this
  refine ⟨g, ?_⟩
  rw [← degSwap_conj_right, ← hg]
  refine LinearMap.ext fun a => ?_
  have h1 : (degSwap q n' n (m + 1)).symm a = e a := degSwap_symm_apply q a
  rw [LinearEquiv.conj_apply_apply, LinearEquiv.conj_apply_apply, ← degSwap_symm_apply, h1,
    LinearEquiv.symm_apply_apply]
  exact congrArg Y (e.symm_apply_apply a).symm

end QOU.SkewHowe

import BraidKnotOctonion.SchurWeylSeparatedRing
import MathlibExt.SplitAlgebraInvolution

set_option backward.isDefEq.respectTransparency false

/-!
# Balanced tensors over the Hecke algebra, and the invariants of `S_n` in a tensor product

`R` is a commutative ring, `q` a unit such that `1 + q² + ⋯ + q^{2(k-1)}` is a unit for
`2 ≤ k ≤ n = m + 1` (`QIntUnits q (m + 1)`), and `H = H_n(q)`. The seminormal modules `V_λ`,
`λ ⊢ n`, are the blocks of `H` (`splitting`).

* `rev`: the anti-automorphism of `H` with `σ_i ↦ σ_i`. It fixes the Jucys–Murphy elements
  (`rev_jm`), hence the diagonal matrix units of all blocks (`rev_unit_diag`).
* `heckePairing`: for `H`-modules `X`, `Y`, the tensors `t ∈ X ⊗ Y` with
  `(σ_i ⊗ 1) t = (1 ⊗ σ_i) t` for all `i` form a module isomorphic to
  `⨁_λ Hom_H (V_λ, X) ⊗ Hom_H (V_λ, Y)`.
* `groupSplitting`: `R[S_n] ≅ ∏_λ End(V_λ)` when `n!` is a unit of `R`.
* `invariantsPairing`: for representations `X`, `Y` of `S_n` over such a ring, the invariants of
  `X ⊗ Y` are `⨁_λ Hom (V_λ, X) ⊗ Hom (V_λ, Y)`.

-- Ref: [fulton-harris1991] §4.1, §6.1
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.CauchyPairing

open QOU.SchurWeyl.SeparatedRing (qIntUnits_one_iff)
open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.SemisimpleCriterion hiding rep rep_σ rep_qJM repAll repAll_apply repAll_bijective
  repAll_surjective diagAlg isUnit_coupling single_elem_mem single_elem_self_mem
open MathlibExt.SplitPairing
open QOU.SchurWeyl.HeckeSeparable (jm)
open scoped TensorProduct

universe v w

noncomputable section

/-! ## The matrix units of a split algebra -/

section Split

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable {L : Type*} [Fintype L] [DecidableEq L] {n : L → Type*} [∀ l, Fintype (n l)]
  [∀ l, DecidableEq (n l)]

/-- The free module with basis `n l`, on which `A` acts through the `l`-th factor of `e`. -/
@[nolint unusedArguments]
def BlockModule (_e : A ≃ₐ[R] ∀ l, Module.End R (n l → R)) (l : L) : Type _ := n l → R

variable (e : A ≃ₐ[R] ∀ l, Module.End R (n l → R)) (l : L)

instance : AddCommGroup (BlockModule e l) := inferInstanceAs (AddCommGroup (n l → R))
instance : Module R (BlockModule e l) := inferInstanceAs (Module R (n l → R))

instance : Module A (BlockModule e l) :=
  Module.compHom (n l → R) (((Pi.evalAlgHom R _ l).comp e.toAlgHom).toRingHom)

omit [Fintype L] [DecidableEq L] [∀ l, Fintype (n l)] [∀ l, DecidableEq (n l)] in
theorem smul_def (a : A) (f : BlockModule e l) :
    a • f = (e a l (show n l → R from f) : n l → R) := rfl

instance : IsScalarTower R A (BlockModule e l) where
  smul_assoc r a f := by
    rw [smul_def, map_smul]
    rfl

/-- The basis of indicator functions. -/
def blockBasis : Module.Basis (n l) R (BlockModule e l) := Pi.basisFun R (n l)

omit [Fintype L] [DecidableEq L] in
theorem blockBasis_apply (i : n l) : blockBasis e l i = (Pi.single i 1 : n l → R) :=
  Pi.basisFun_apply R (n l) i

/-- The matrix unit `E_ij` of the `l`-th block. -/
def unit (i j : n l) : A := e.symm (Pi.single l (elem i j))

theorem matrixUnits : MatrixUnits (unit e) (blockBasis e) where
  mul_same l i j k m := by
    have h : elem (R := R) i j * elem k m = if j = k then elem i m else 0 := by
      refine LinearMap.ext fun f => ?_
      rw [Module.End.mul_apply, elem_apply, elem_apply]
      split_ifs with hj
      · subst hj; rw [Pi.single_eq_same, elem_apply]
      · rw [Pi.single_eq_of_ne hj, Pi.single_zero]; rfl
    rw [unit, unit, ← map_mul, ← Pi.single_mul, h]
    split_ifs
    · rfl
    · rw [Pi.single_zero, map_zero]
  mul_ne l l' hl i j k m := by
    rw [unit, unit, ← map_mul]
    have : (Pi.single l (elem i j) : ∀ l, Module.End R (n l → R))
        * Pi.single l' (elem k m) = 0 := by
      funext u
      rw [Pi.mul_apply, Pi.zero_apply]
      by_cases hu : u = l
      · subst hu; rw [Pi.single_eq_of_ne hl, mul_zero]
      · rw [Pi.single_eq_of_ne hu, zero_mul]
    rw [this, map_zero]
  sum_one := by
    have h1 : ∀ l, ∑ i, elem (R := R) i i = (1 : Module.End R (n l → R)) := fun l => by
      refine LinearMap.ext fun f => ?_
      rw [LinearMap.sum_apply]
      exact Finset.univ_sum_single f
    simp only [unit]
    rw [← map_one e.symm, ← Finset.univ_sum_single (1 : ∀ l, Module.End R (n l → R)), map_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [← map_sum]
    congr 1
    rw [Pi.one_apply, ← h1 l]
    exact (map_sum (LinearMap.single R (fun l => Module.End R (n l → R)) l) _ _).symm
  span := by
    rw [eq_top_iff]
    intro a _
    rw [← e.symm_apply_apply a, ← Finset.univ_sum_single (e a), map_sum]
    refine Submodule.sum_mem _ fun l _ => ?_
    have h : ∀ φ : Module.End R (n l → R), (Pi.single l φ : ∀ l, Module.End R (n l → R))
      = LinearMap.single R (fun l => Module.End R (n l → R)) l φ := fun _ => rfl
    rw [h, eq_sum_elem (e a l), map_sum, map_sum]
    refine Submodule.sum_mem _ fun i _ => ?_
    rw [map_sum, map_sum]
    refine Submodule.sum_mem _ fun j _ => ?_
    rw [map_smul, map_smul]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨l, i, j, rfl⟩)
  smul_same l i j k := by
    rw [smul_def, unit, AlgEquiv.apply_symm_apply, Pi.single_eq_same, blockBasis_apply,
      elem_apply, blockBasis_apply]
    split_ifs with hj
    · subst hj; rw [Pi.single_eq_same]
    · rw [Pi.single_eq_of_ne hj, Pi.single_zero]
  smul_ne l l' hl i j k := by
    rw [smul_def, unit, AlgEquiv.apply_symm_apply, Pi.single_eq_of_ne hl.symm]
    rfl

end Split

/-! ## The anti-automorphism that fixes the generators -/

section Hecke

variable {R : Type*} [CommRing R] (q : Rˣ) (m : ℕ)

/-- The algebra `H_{m+1}(q)`. -/
abbrev H : Type _ := Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m

/-- The algebra map `H → Hᵐᵒᵖ` with `σ_i ↦ σ_i`. -/
def revHom : H q m →ₐ[R] (H q m)ᵐᵒᵖ :=
  Hecke.lift R _ _ m (fun i => MulOpposite.op (Hecke.σ R _ _ m i))
    (fun i => by
      rw [← MulOpposite.op_mul, Hecke.σ_quadratic]
      simp)
    (fun i hi => by
      simp only [← MulOpposite.op_mul, ← mul_assoc]
      rw [Hecke.σ_braid])
    (fun i j h => by rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, Hecke.σ_commute _ _ _ _ _ _ h])

/-- The anti-automorphism `rev` of `H` with `σ_i ↦ σ_i`. -/
def rev : H q m →ₗ[R] H q m :=
  (MulOpposite.opLinearEquiv R).symm.toLinearMap ∘ₗ (revHom q m).toLinearMap

theorem rev_apply (x : H q m) : rev q m x = (revHom q m x).unop := rfl

@[simp] theorem rev_σ (i : Fin m) : rev q m (Hecke.σ R _ _ m i) = Hecke.σ R _ _ m i := by
  rw [rev_apply, revHom, Hecke.lift_σ]; rfl

theorem rev_mul (x y : H q m) : rev q m (x * y) = rev q m y * rev q m x := by
  simp only [rev_apply, map_mul, MulOpposite.unop_mul]

theorem rev_algebraMap (r : R) : rev q m (algebraMap R _ r) = algebraMap R _ r := by
  rw [rev_apply, AlgHom.commutes]; rfl

/-- `rev` fixes the Jucys–Murphy elements. -/
theorem rev_jm : ∀ k, rev q m (jm (q : R) ((q⁻¹ : Rˣ) : R) m k) = jm (q : R) ((q⁻¹ : Rˣ) : R) m k
  | 0 => map_zero _
  | k + 1 => by
    by_cases hk : k < m
    · rw [jm, dif_pos hk, map_add, rev_mul, rev_mul, rev_σ, rev_jm k, mul_assoc]
    · rw [jm, dif_neg hk, rev_jm k]

variable {q m} (h : QIntUnits q (m + 1))

/-- The functions by which the elements of `H` act that are diagonal on all tableaux and fixed by
`rev`. Such elements commute, as `H` acts faithfully. -/
def revDiagAlg : Subalgebra R
    ((Σ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1)) → R) where
  carrier := {d | ∃ x, rev q m x = x ∧ ∀ lam f T, repAll h x lam f T = d ⟨lam, T⟩ * f T}
  mul_mem' := by
    rintro d e ⟨x, hx', hx⟩ ⟨y, hy', hy⟩
    have hxy : ∀ lam f T, repAll h (x * y) lam f T = (d * e) ⟨lam, T⟩ * f T := fun lam f T => by
      rw [map_mul, Pi.mul_apply, Module.End.mul_apply, hx, hy, Pi.mul_apply, mul_assoc]
    have hyx : ∀ lam f T, repAll h (y * x) lam f T = (d * e) ⟨lam, T⟩ * f T := fun lam f T => by
      rw [map_mul, Pi.mul_apply, Module.End.mul_apply, hy, hx, Pi.mul_apply]; ring
    refine ⟨x * y, ?_, hxy⟩
    rw [rev_mul, hx', hy']
    refine (repAll_bijective h).1 (funext fun lam => LinearMap.ext fun f => funext fun T => ?_)
    rw [hyx, hxy]
  add_mem' := by
    rintro d e ⟨x, hx', hx⟩ ⟨y, hy', hy⟩
    refine ⟨x + y, by rw [map_add, hx', hy'], fun lam f T => ?_⟩
    rw [map_add, Pi.add_apply, LinearMap.add_apply, Pi.add_apply, hx, hy, Pi.add_apply, add_mul]
  algebraMap_mem' := fun r => ⟨algebraMap R _ r, rev_algebraMap q m r, fun lam f T => by
    rw [AlgHom.commutes, Pi.algebraMap_apply, Module.algebraMap_end_apply, Pi.smul_apply]
    simp⟩

/-- **`rev` fixes the diagonal matrix units of all blocks.** -/
theorem rev_unit_diag (lam : Nat.Partition (m + 1))
    (T : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :
    rev q m (unit (splitting h) lam T T) = unit (splitting h) lam T T := by
  have hmem := single_mem_of_separating (revDiagAlg h) (fun U V hUV => ?_) ⟨lam, T⟩
  · obtain ⟨x, hx', hx⟩ := hmem
    have e : x = unit (splitting h) lam T T := by
      rw [unit, AlgEquiv.eq_symm_apply]
      refine funext fun nu => LinearMap.ext fun f => funext fun S => ?_
      refine (hx nu f S).trans ?_
      by_cases hn : nu = lam
      · subst hn
        rw [Pi.single_eq_same, elem_apply]
        by_cases hS : S = T
        · subst hS; simp
        · rw [Pi.single_eq_of_ne hS, Pi.single_eq_of_ne (fun he => hS (by simpa using he)),
            zero_mul]
      · rw [Pi.single_eq_of_ne hn, Pi.single_eq_of_ne (fun he => hn (congrArg Sigma.fst he)),
          zero_mul]
        rfl
    rw [← e, hx']
  · obtain ⟨k, hk⟩ := exists_isUnit_qz_sub h hUV
    refine ⟨fun W => (q : R) * qz q (cont (W.2.1 k).1),
      ⟨_, rev_jm q m k, fun lam f T => rep_jm h _ k k.isLt f T⟩, ?_⟩
    rw [← mul_sub]
    exact q.isUnit.mul hk

/-- The module `V_λ` of `H`: functions on the standard tableaux of shape `λ`, with the seminormal
action. -/
abbrev SeminormalModule (lam : Nat.Partition (m + 1)) : Type _ := BlockModule (splitting h) lam

theorem nonempty_syt (lam : Nat.Partition (m + 1)) :
    Nonempty (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :=
  (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau (partitionShape lam))).map
    (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam))

/-- **The balanced tensors of two `H`-modules** are `⨁_λ Hom_H (V_λ, X) ⊗ Hom_H (V_λ, Y)`. Each
`V_λ` has two bases `b`, `b'` such that `f ⊗ g ↦ ∑ᵢ f (b i) ⊗ g (b' i)` gives the isomorphism, for
all modules `X`, `Y`; so it is natural in `X` and `Y`. -/
theorem heckePairing : ∃ b b' : ∀ lam, Module.Basis
    (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) R (SeminormalModule h lam),
    ∀ (X : Type v) (Y : Type w) [AddCommGroup X] [Module R X] [Module (H q m) X]
      [IsScalarTower R (H q m) X] [AddCommGroup Y] [Module R Y] [Module (H q m) Y]
      [IsScalarTower R (H q m) Y],
    ∃ e : (∀ lam, (SeminormalModule h lam →ₗ[H q m] X) ⊗[R] (SeminormalModule h lam →ₗ[H q m] Y))
        ≃ₗ[R] balanced (rev q m) X Y,
      ∀ lam f g, (e (Pi.single lam (f ⊗ₜ g)) : X ⊗[R] Y) = ∑ i, f (b lam i) ⊗ₜ g (b' lam i) := by
  obtain ⟨E', b', h', hs⟩ := (matrixUnits (splitting h)).exists_dual_units (rev_mul q m)
    (rev_unit_diag h)
  choose o _ using fun lam => exists_true_iff_nonempty.2 (nonempty_syt (m := m) lam)
  exact ⟨blockBasis (splitting h), b', fun X Y => ⟨
    pairingEquiv (matrixUnits (splitting h)) h' hs o,
    pairingEquiv_single (matrixUnits (splitting h)) h' hs o⟩⟩

end Hecke

/-! ## The symmetric group -/

section Group

variable (R : Type*) [CommRing R] (m : ℕ)

/-- The symmetric group `S_{m+1}`. -/
abbrev G : Type := Equiv.Perm (Fin (m + 1))

theorem of_swap_mul_self (i : Fin m) :
    MonoidAlgebra.of R (G m) (Equiv.swap i.castSucc i.succ)
      * MonoidAlgebra.of R (G m) (Equiv.swap i.castSucc i.succ) = 1 := by
  rw [← map_mul, Equiv.swap_mul_self, map_one]

/-- `H_{m+1}(Q)` at a parameter `Q = 1` is the group algebra. -/
def iwahoriOneEquiv {Q : R} (hQ : Q = 1) :
    QOU.Hecke.IwahoriHecke R Q m ≃ₐ[R] MonoidAlgebra R (G m) := by
  subst hQ
  exact QOU.Hecke.ClassicalSpecialisation.specialiseEquiv R m

theorem iwahoriOneEquiv_σ {Q : R} (hQ : Q = 1) (i : Fin m) :
    iwahoriOneEquiv R m hQ (QOU.Hecke.IwahoriHecke.σ R Q m i)
      = MonoidAlgebra.of R (G m) (Equiv.swap i.castSucc i.succ) := by
  subst hQ
  refine (QOU.Hecke.ClassicalSpecialisation.specialiseEquiv_σ R m i).trans ?_
  exact congrArg _ (QOU.Hecke.SymmetricCoxeter.toPerm_simple m i)

/-- `H_{m+1}(1) ≅ R[S_{m+1}]`, with `σ_i ↦ (i i+1)`. -/
def groupEquiv : H (1 : Rˣ) m ≃ₐ[R] MonoidAlgebra R (G m) :=
  (toIwahoriEquiv m (1 : Rˣ)).trans (iwahoriOneEquiv R m (by simp))

theorem groupEquiv_σ (i : Fin m) : groupEquiv R m (Hecke.σ R _ _ m i)
    = MonoidAlgebra.of R (G m) (Equiv.swap i.castSucc i.succ) := by
  have h1 : toIwahoriEquiv m (1 : Rˣ) (Hecke.σ R _ _ m i)
      = (((1 : Rˣ)⁻¹ : Rˣ) : R) • QOU.Hecke.IwahoriHecke.σ R (((1 : Rˣ) : R) ^ 2) m i := by
    simp only [toIwahoriEquiv, carrierEquiv, AlgEquiv.ofAlgHom_apply, toIwahori]
    exact Hecke.lift_σ R _ _ m _ _ _ _ i
  rw [groupEquiv, AlgEquiv.trans_apply, h1, map_smul, iwahoriOneEquiv_σ, inv_one, Units.val_one,
    one_smul]

/-- The algebra map `R[G] → R[G]ᵐᵒᵖ` with `g ↦ g⁻¹`. -/
def invHom (Γ : Type*) [Group Γ] : MonoidAlgebra R Γ →ₐ[R] (MonoidAlgebra R Γ)ᵐᵒᵖ :=
  MonoidAlgebra.lift R _ Γ
    { toFun := fun g => MulOpposite.op (MonoidAlgebra.of R Γ g⁻¹)
      map_one' := by rw [inv_one, map_one, MulOpposite.op_one]
      map_mul' := fun g g' => by rw [mul_inv_rev, map_mul, MulOpposite.op_mul] }

/-- The anti-automorphism `g ↦ g⁻¹` of a group algebra. -/
def invRev (Γ : Type*) [Group Γ] : MonoidAlgebra R Γ →ₗ[R] MonoidAlgebra R Γ :=
  (MulOpposite.opLinearEquiv R).symm.toLinearMap ∘ₗ (invHom R Γ).toLinearMap

@[simp] theorem invRev_of (Γ : Type*) [Group Γ] (g : Γ) :
    invRev R Γ (MonoidAlgebra.of R Γ g) = MonoidAlgebra.of R Γ g⁻¹ := by
  show (invHom R Γ (MonoidAlgebra.of R Γ g)).unop = _
  rw [invHom, MonoidAlgebra.lift_of]; rfl

theorem invRev_mul (Γ : Type*) [Group Γ] (x y : MonoidAlgebra R Γ) :
    invRev R Γ (x * y) = invRev R Γ y * invRev R Γ x := by
  show (invHom R Γ (x * y)).unop = (invHom R Γ y).unop * (invHom R Γ x).unop
  rw [map_mul, MulOpposite.unop_mul]

theorem groupEquiv_rev (x : H (1 : Rˣ) m) :
    groupEquiv R m (rev 1 m x) = invRev R (G m) (groupEquiv R m x) := by
  have h : (AlgHom.op (groupEquiv R m).toAlgHom).comp (revHom (1 : Rˣ) m)
      = (invHom R (G m)).comp (groupEquiv R m).toAlgHom := by
    refine Hecke.hom_ext R _ _ m fun i => ?_
    show MulOpposite.op (groupEquiv R m (rev 1 m (Hecke.σ R _ _ m i)))
      = invHom R (G m) (groupEquiv R m (Hecke.σ R _ _ m i))
    rw [rev_σ, groupEquiv_σ, invHom, MonoidAlgebra.lift_of]
    simp only [MonoidHom.coe_mk, OneHom.coe_mk, Equiv.swap_inv]
  exact congrArg MulOpposite.unop (AlgHom.congr_fun h x)

variable {R m}

/-- **`R[S_n] ≅ ∏_λ End(V_λ)`**, `n = m + 1`, when `n!` is a unit of the commutative ring `R`. -/
def groupSplitting (h : IsUnit ((m + 1).factorial : R)) :
    MonoidAlgebra R (G m) ≃ₐ[R] Blocks R m :=
  (groupEquiv R m).symm.trans (splitting (qIntUnits_one_iff.2 h))

variable (h : IsUnit ((m + 1).factorial : R))

theorem invRev_unit_diag (lam : Nat.Partition (m + 1))
    (T : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :
    invRev R (G m) (unit (groupSplitting h) lam T T) = unit (groupSplitting h) lam T T := by
  have e : unit (groupSplitting h) lam T T
      = groupEquiv R m (unit (splitting (qIntUnits_one_iff.2 h)) lam T T) := rfl
  rw [e, ← groupEquiv_rev, rev_unit_diag]

/-- The module `V_λ` of `S_n`, with Young's seminormal action. -/
abbrev YoungModule (lam : Nat.Partition (m + 1)) : Type _ := BlockModule (groupSplitting h) lam

section Invariants

variable {Γ : Type*} [Group Γ] (X Y : Type*) [AddCommGroup X] [Module R X]
  [Module (MonoidAlgebra R Γ) X] [IsScalarTower R (MonoidAlgebra R Γ) X] [AddCommGroup Y]
  [Module R Y] [Module (MonoidAlgebra R Γ) Y] [IsScalarTower R (MonoidAlgebra R Γ) Y]

variable (R Γ) in
/-- The diagonal action of `g` on `X ⊗ Y`. -/
def diagAct (g : Γ) : X ⊗[R] Y →ₗ[R] X ⊗[R] Y :=
  TensorProduct.map (Algebra.lsmul R R X (MonoidAlgebra.of R Γ g))
    (Algebra.lsmul R R Y (MonoidAlgebra.of R Γ g))

variable (R Γ) in
/-- The invariants of the diagonal action of `Γ` on `X ⊗ Y`. -/
def invariants : Submodule R (X ⊗[R] Y) where
  carrier := {t | ∀ g, diagAct R Γ X Y g t = t}
  add_mem' ht hu g := by rw [map_add, ht g, hu g]
  zero_mem' g := map_zero _
  smul_mem' c t ht g := by rw [map_smul, ht g]

/-- The tensors balanced for `g ↦ g⁻¹` are the invariants. -/
theorem balanced_eq_invariants : balanced (invRev R Γ) X Y = invariants R Γ X Y := by
  have hc : ∀ (x y x' y' : MonoidAlgebra R Γ) (t : X ⊗[R] Y),
      TensorProduct.map (Algebra.lsmul R R X x) (Algebra.lsmul R R Y y)
        (TensorProduct.map (Algebra.lsmul R R X x') (Algebra.lsmul R R Y y') t)
      = TensorProduct.map (Algebra.lsmul R R X (x * x')) (Algebra.lsmul R R Y (y * y')) t := by
    intro x y x' y' t
    rw [map_mul, map_mul, Module.End.mul_eq_comp, Module.End.mul_eq_comp, TensorProduct.map_comp]
    rfl
  have hi : ∀ g : Γ, MonoidAlgebra.of R Γ g⁻¹ * MonoidAlgebra.of R Γ g = 1 := fun g => by
    rw [← map_mul, inv_mul_cancel, map_one]
  have hi' : ∀ g : Γ, MonoidAlgebra.of R Γ g * MonoidAlgebra.of R Γ g⁻¹ = 1 := fun g => by
    rw [← map_mul, mul_inv_cancel, map_one]
  have hl : ∀ (x : MonoidAlgebra R Γ) (t : X ⊗[R] Y), (Algebra.lsmul R R X x).rTensor Y t
      = TensorProduct.map (Algebra.lsmul R R X x) (Algebra.lsmul R R Y (1 : MonoidAlgebra R Γ)) t :=
    fun x t => by
    rw [map_one]; rfl
  have hr : ∀ (y : MonoidAlgebra R Γ) (t : X ⊗[R] Y), (Algebra.lsmul R R Y y).lTensor X t
      = TensorProduct.map (Algebra.lsmul R R X (1 : MonoidAlgebra R Γ))
        (Algebra.lsmul R R Y y) t := fun y t => by
    rw [map_one]; rfl
  ext t
  constructor
  · intro ht g
    have h1 := congrArg (TensorProduct.map (Algebra.lsmul R R X (1 : MonoidAlgebra R Γ))
      (Algebra.lsmul R R Y (MonoidAlgebra.of R Γ g))) (ht (MonoidAlgebra.of R Γ g))
    rw [hl, hr, hc, hc, invRev_of, hi', one_mul, one_mul, mul_one, map_one, map_one] at h1
    simpa [diagAct] using h1
  · intro ht a
    let φ : MonoidAlgebra R Γ →ₗ[R] X ⊗[R] Y :=
      (LinearMap.applyₗ t).comp ((LinearMap.rTensorHom Y).comp (Algebra.lsmul R R X).toLinearMap)
    let ψ : MonoidAlgebra R Γ →ₗ[R] X ⊗[R] Y :=
      ((LinearMap.applyₗ t).comp
        ((LinearMap.lTensorHom X).comp (Algebra.lsmul R R Y).toLinearMap)).comp (invRev R Γ)
    have key : φ = ψ := by
      refine MonoidAlgebra.lhom_ext' fun g => LinearMap.ext_ring ?_
      show (Algebra.lsmul R R X (MonoidAlgebra.of R Γ g)).rTensor Y t
        = (Algebra.lsmul R R Y (invRev R Γ (MonoidAlgebra.of R Γ g))).lTensor X t
      rw [invRev_of, hl, hr]
      conv_rhs => rw [← ht g, diagAct, hc, hi, one_mul]
    exact LinearMap.congr_fun key a

end Invariants

/-- **The invariants of `S_n` in a tensor product.** If `n!` is a unit of `R`, then
`(X ⊗ Y)^{S_n} ≅ ⨁_λ Hom (V_λ, X) ⊗ Hom (V_λ, Y)`, by `f ⊗ g ↦ ∑ᵢ f (b i) ⊗ g (b' i)` with two bases
`b`, `b'` of `V_λ` that do not depend on `X`, `Y`. -/
theorem invariantsPairing : ∃ b b' : ∀ lam, Module.Basis
    (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) R (YoungModule h lam),
    ∀ (X : Type v) (Y : Type w) [AddCommGroup X] [Module R X] [Module (MonoidAlgebra R (G m)) X]
      [IsScalarTower R (MonoidAlgebra R (G m)) X] [AddCommGroup Y] [Module R Y]
      [Module (MonoidAlgebra R (G m)) Y] [IsScalarTower R (MonoidAlgebra R (G m)) Y],
    ∃ e : (∀ lam, (YoungModule h lam →ₗ[MonoidAlgebra R (G m)] X)
        ⊗[R] (YoungModule h lam →ₗ[MonoidAlgebra R (G m)] Y)) ≃ₗ[R] invariants R (G m) X Y,
      ∀ lam f g, (e (Pi.single lam (f ⊗ₜ g)) : X ⊗[R] Y) = ∑ i, f (b lam i) ⊗ₜ g (b' lam i) := by
  obtain ⟨E', b', h', hs⟩ := (matrixUnits (groupSplitting h)).exists_dual_units
    (invRev_mul R (G m)) (invRev_unit_diag h)
  choose o _ using fun lam => exists_true_iff_nonempty.2 (nonempty_syt (m := m) lam)
  refine ⟨blockBasis (groupSplitting h), b', fun X Y => ⟨
    (pairingEquiv (matrixUnits (groupSplitting h)) h' hs o).trans
      (LinearEquiv.ofEq _ _ (balanced_eq_invariants X Y)), fun lam f g => ?_⟩⟩
  exact pairingEquiv_single (matrixUnits (groupSplitting h)) h' hs o lam f g

end Group

end

end QOU.SchurWeyl.CauchyPairing

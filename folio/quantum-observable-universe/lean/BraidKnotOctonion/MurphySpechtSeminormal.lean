import BraidKnotOctonion.MurphyBlockSum
import BraidKnotOctonion.MurphyCellularSimple
import BraidKnotOctonion.HeckeSimpleModules

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Murphy cell module `S^λ` is the seminormal module `S(λ')`

Brick 4 of the Hecke-core plan on issue #20185 (beans `qou-sfms`, `qou-img9`).

Over a field of characteristic zero, at a parameter `q` that is not a root of unity, the Murphy
cell module `S^λ` of `H = H_{n+1}(q⁻²)` is isomorphic to the seminormal module `S(λ')` of the
transposed shape, pulled back along `C = Hecke K q q⁻¹ n ≃ H` (`nonempty_cellModule_equiv`).

The transpose is the convention of the `σ`-presentation: `σ_i ↦ −q T_i`, so the Murphy
symmetriser `x_λ`, which `T_i` fixes up to `q⁻²` inside a row block, has the same-column
eigenvalue `−q⁻¹` of `σ_i`.

**Proof.**

* `Pulled lam` is `S(lam)` as an `H`-module through `C ≃ H`. It stays simple, because every
  `H`-submodule is `C`-stable (`isSimpleModule_pulled`).
* `H^{>λ}` kills `S(λ')`: it vanishes on every block whose transposed shape is not above `λ`,
  and the transposed shape of `λ'` is `λ` (`MurphyBlockSum.heckeProduct_eq_zero_of_mem`).
* `x_λ` does not kill `S(λ')` (`exists_xl_smul_ne_zero`). It kills every block `μ` with
  `λ >ₗ μ'` (`MurphyBlockCount`). If it also killed the block of `λ'`, it would kill every block
  whose transposed shape is not above `λ`, and so lie in `H^{>λ}` by brick 3
  (`MurphyBlockSum.mem_idealAboveC_iff`). Then the generator of `S^λ` would be zero, while `S^λ`
  has a basis indexed by the standard tableaux of `λ`.
* `MurphySimple.cellToModule` gives the map `S^λ → S(λ')`, `h x_λ ↦ h x_λ v`, for a `v` with
  `x_λ v ≠ 0`. It is onto because `S(λ')` is simple, and injective because both sides have
  dimension `f^λ = f^{λ'}`.
-/

namespace QOU.BraidKnot.MurphySpechtSeminormal

open QOU.SchurWeyl
open QOU.SchurWeyl.MatrixBlockModules (blockHom)
open QOU.SchurWeyl.HeckeSimpleModules (SeminormalModule isSimpleModule_seminormal nonempty_syt)
open QOU.Mathlib (partitionShape)
open QOU.BraidKnot.PartitionLex (partitionLexGt partitionLexGt_irrefl)
open QOU.BraidKnot.CentralIdempotentInvolution (conjPart partitionShape_conjPart)
open QOU.BraidKnot.MurphyCellular (cellModule idealAboveL cellBasis)
open QOU.BraidKnot.MurphySpanning (idealAbove)
open QOU.BraidKnot.MurphyBlockSum

variable {K : Type*} [Field K] [CharZero K] (q : K) (hq0 : q ≠ 0)
  (hq : GenericParameter.NotRootOfUnity q) (n : ℕ)

/-- `C ≃ H(q⁻²)`, `σ_i ↦ −q T_i`. -/
noncomputable abbrev toSq : Hecke K q q⁻¹ n ≃ₐ[K] QOU.Hecke.IwahoriHecke K (q⁻¹ ^ 2) n :=
  Sl3AltIwahori.toIwahoriSq K n (mul_inv_cancel₀ hq0)

/-! ### The seminormal module, pulled back to `H(q⁻²)` -/

/-- The seminormal module `S(lam)`, as a module over `H(q⁻²)` through `C ≃ H(q⁻²)`. -/
def Pulled (lam : Nat.Partition (n + 1)) : Type _ := SeminormalModule q hq0 hq n lam

noncomputable instance (lam : Nat.Partition (n + 1)) : AddCommGroup (Pulled q hq0 hq n lam) :=
  inferInstanceAs (AddCommGroup (SeminormalModule q hq0 hq n lam))

noncomputable instance (lam : Nat.Partition (n + 1)) : Module K (Pulled q hq0 hq n lam) :=
  inferInstanceAs (Module K (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → K))

noncomputable instance (lam : Nat.Partition (n + 1)) :
    Module (QOU.Hecke.IwahoriHecke K (q⁻¹ ^ 2) n) (Pulled q hq0 hq n lam) :=
  show Module _ (SeminormalModule q hq0 hq n lam) from
    Module.compHom (SeminormalModule q hq0 hq n lam) (toSq q hq0 n).symm.toRingHom

/-- The underlying seminormal vector. -/
def toSN {lam : Nat.Partition (n + 1)} (v : Pulled q hq0 hq n lam) :
    SeminormalModule q hq0 hq n lam := v

theorem toSN_smul {lam : Nat.Partition (n + 1)} (h : QOU.Hecke.IwahoriHecke K (q⁻¹ ^ 2) n)
    (v : Pulled q hq0 hq n lam) :
    toSN q hq0 hq n (h • v) = (toSq q hq0 n).symm h • toSN q hq0 hq n v := rfl

theorem toSN_injective {lam : Nat.Partition (n + 1)} :
    Function.Injective (toSN q hq0 hq n (lam := lam)) := fun _ _ h => h

theorem toSN_zero {lam : Nat.Partition (n + 1)} :
    toSN q hq0 hq n (0 : Pulled q hq0 hq n lam) = 0 := rfl

/-- An element acts by zero on `S(lam)` when its `lam`-block is zero. -/
theorem smul_eq_zero_of_heckeProduct {lam : Nat.Partition (n + 1)} (x : Hecke K q q⁻¹ n)
    (hx : heckeProduct q hq0 hq n x lam = 0) (v : SeminormalModule q hq0 hq n lam) :
    x • v = 0 := by
  change blockHom (heckeWedderburn q hq0 hq n) lam x v = 0
  simp [blockHom, heckeWedderburn, hx]

/-- An element that acts by zero on `S(lam)` has zero `lam`-block. -/
theorem heckeProduct_eq_zero_of_smul {lam : Nat.Partition (n + 1)} (x : Hecke K q q⁻¹ n)
    (h : ∀ v : SeminormalModule q hq0 hq n lam, x • v = 0) :
    heckeProduct q hq0 hq n x lam = 0 := by
  have hb : blockHom (heckeWedderburn q hq0 hq n) lam x = 0 := LinearMap.ext fun v => h v
  simpa [blockHom, heckeWedderburn] using hb

instance isSimpleModule_pulled (lam : Nat.Partition (n + 1)) :
    IsSimpleModule (QOU.Hecke.IwahoriHecke K (q⁻¹ ^ 2) n) (Pulled q hq0 hq n lam) := by
  haveI := isSimpleModule_seminormal q hq0 hq n lam
  haveI : Nontrivial (SeminormalModule q hq0 hq n lam) :=
    IsSimpleModule.nontrivial (Hecke K q q⁻¹ n) _
  haveI : Nontrivial (Pulled q hq0 hq n lam) := ‹Nontrivial (SeminormalModule q hq0 hq n lam)›
  refine { eq_bot_or_eq_top := fun N => ?_ }
  let N' : Submodule (Hecke K q q⁻¹ n) (SeminormalModule q hq0 hq n lam) :=
    { carrier := {v | (show Pulled q hq0 hq n lam from v) ∈ N}
      add_mem' := fun ha hb => N.add_mem ha hb
      zero_mem' := N.zero_mem
      smul_mem' := fun c v hv => by
        have h := N.smul_mem (toSq q hq0 n c) (show (show Pulled q hq0 hq n lam from v) ∈ N from hv)
        have e : toSN q hq0 hq n ((toSq q hq0 n c) • (show Pulled q hq0 hq n lam from v))
            = c • v := by
          rw [toSN_smul, AlgEquiv.symm_apply_apply]
          rfl
        exact e ▸ h }
  rcases IsSimpleOrder.eq_bot_or_eq_top N' with h | h
  · left
    exact (Submodule.eq_bot_iff N).2 fun v hv => (Submodule.eq_bot_iff N').1 h v hv
  · right
    exact Submodule.eq_top_iff'.2 fun v => Submodule.eq_top_iff'.1 h v

instance (lam : Nat.Partition (n + 1)) :
    IsScalarTower K (QOU.Hecke.IwahoriHecke K (q⁻¹ ^ 2) n) (Pulled q hq0 hq n lam) where
  smul_assoc k h v := by
    apply toSN_injective q hq0 hq n
    rw [toSN_smul, map_smul]
    change blockHom (heckeWedderburn q hq0 hq n) lam (k • (toSq q hq0 n).symm h) v
      = k • blockHom (heckeWedderburn q hq0 hq n) lam ((toSq q hq0 n).symm h) v
    simp [blockHom, map_smul]

theorem finrank_pulled (lam : Nat.Partition (n + 1)) :
    Module.finrank K (Pulled q hq0 hq n lam)
      = Nat.card (QOU.Mathlib.StandardYoungTableau (partitionShape lam)) := by
  change Module.finrank K (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → K) = _
  rw [Module.finrank_fintype_fun_eq_card, Nat.card_eq_fintype_card]

/-! ### `H^{>λ}` kills `S(λ')`, and `x_λ` does not -/

/-- **`H^{>λ}` kills `S(λ')`.** -/
theorem idealAbove_smul_eq_zero (p : Nat.Partition (n + 1)) [DecidableEq K]
    {y : QOU.Hecke.IwahoriHecke K (q⁻¹ ^ 2) n} (hy : y ∈ idealAbove K (q⁻¹ ^ 2) (MurphyCellular.shape p))
    (v : Pulled q hq0 hq n (conjPart n p)) : y • v = 0 := by
  apply toSN_injective q hq0 hq n
  rw [toSN_smul, toSN_zero]
  refine smul_eq_zero_of_heckeProduct q hq0 hq n _ ?_ _
  refine heckeProduct_eq_zero_of_mem q hq0 hq (MurphyCellular.shape p) ?_ (conjPart n p) ?_
  · show toSq q hq0 n ((toSq q hq0 n).symm y) ∈ idealAbove K (q⁻¹ ^ 2) (MurphyCellular.shape p)
    rw [AlgEquiv.apply_symm_apply]
    exact hy
  · show ¬ partitionLexGt (partitionShape (conjPart n p)).transpose (partitionShape p)
    rw [partitionShape_conjPart, YoungDiagram.transpose_transpose]
    exact partitionLexGt_irrefl _

/-- **`x_λ` does not kill `S(λ')`.** -/
theorem exists_xl_smul_ne_zero [DecidableEq K] [Invertible (q⁻¹ ^ 2)] (p : Nat.Partition (n + 1)) :
    ∃ v : Pulled q hq0 hq n (conjPart n p), MurphySandwich.xl K (q⁻¹ ^ 2) p • v ≠ 0 := by
  by_contra hall
  push_neg at hall
  have h1 : heckeProduct q hq0 hq n ((toSq q hq0 n).symm (MurphySandwich.xl K (q⁻¹ ^ 2) p))
      (conjPart n p) = 0 :=
    heckeProduct_eq_zero_of_smul q hq0 hq n _ fun v => by
      have := congrArg (toSN q hq0 hq n) (hall v)
      rwa [toSN_smul, toSN_zero] at this
  have hmem : (toSq q hq0 n).symm (MurphySandwich.xl K (q⁻¹ ^ 2) p) ∈ idealAboveC q hq0 (MurphyCellular.shape p) := by
    refine (mem_idealAboveC_iff q hq0 hq (MurphyCellular.shape p) _).2 fun p' hp' => ?_
    rcases partitionLexGt_trichotomy (partitionShape p').transpose (partitionShape p) with h | h | h
    · have hp'' : p' = conjPart n p := QOU.Mathlib.partitionShape_injective (by
        rw [partitionShape_conjPart, ← h, YoungDiagram.transpose_transpose])
      subst hp''
      exact h1
    · exact absurd h hp'
    · show heckeProductOf q q⁻¹ (mul_inv_cancel₀ hq0)
        (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq) n _ p' = 0
      rw [heckeProductOf_apply]
      exact QOU.BraidKnot.MurphyBlockCount.seminormalRepOf_xRow_eq_zero_of_lexGt
        (mul_inv_cancel₀ hq0) (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq)
        (partitionShape_card_succ p') (MurphyCellular.shape p).2 (cancel_of_notRootOfUnity q hq0 hq) h
  have hxl : MurphySandwich.xl K (q⁻¹ ^ 2) p ∈ idealAbove K (q⁻¹ ^ 2) (MurphyCellular.shape p) := by
    have h2 : toSq q hq0 n ((toSq q hq0 n).symm (MurphySandwich.xl K (q⁻¹ ^ 2) p))
        ∈ idealAbove K (q⁻¹ ^ 2) (MurphyCellular.shape p) := hmem
    rwa [AlgEquiv.apply_symm_apply] at h2
  have hz : (Submodule.Quotient.mk (MurphySandwich.xl K (q⁻¹ ^ 2) p) :
      QOU.Hecke.IwahoriHecke K (q⁻¹ ^ 2) n ⧸ idealAboveL K (q⁻¹ ^ 2) p) = 0 :=
    (Submodule.Quotient.mk_eq_zero _).2 hxl
  have hbot : cellModule K (q⁻¹ ^ 2) p = ⊥ := Submodule.span_singleton_eq_bot.2 hz
  obtain ⟨S⟩ := nonempty_syt (partitionShape p)
  apply (cellBasis K (q⁻¹ ^ 2) p).ne_zero S
  exact Subtype.ext ((Submodule.eq_bot_iff _).1 hbot _ (cellBasis K (q⁻¹ ^ 2) p S).2)

/-! ### The isomorphism -/

/-- **`S^λ ≅ S(λ')`** at a parameter that is not a root of unity: the Murphy cell module of `λ` is
the seminormal module of the transposed shape, pulled back along `C ≃ H(q⁻²)`. -/
theorem nonempty_cellModule_equiv [DecidableEq K] [Invertible (q⁻¹ ^ 2)]
    (p : Nat.Partition (n + 1)) :
    Nonempty (cellModule K (q⁻¹ ^ 2) p
      ≃ₗ[QOU.Hecke.IwahoriHecke K (q⁻¹ ^ 2) n] Pulled q hq0 hq n (conjPart n p)) := by
  obtain ⟨v, hv⟩ := exists_xl_smul_ne_zero q hq0 hq n p
  let f := MurphySimple.cellToModule K (q⁻¹ ^ 2) p v
    (fun y hy => idealAbove_smul_eq_zero q hq0 hq n p hy v)
  have hsurj : Function.Surjective f := by
    have hne : LinearMap.range f ≠ ⊥ := by
      intro h
      apply hv
      have hf : f (MurphySimple.cellGen K (q⁻¹ ^ 2) p) = MurphySandwich.xl K (q⁻¹ ^ 2) p • v :=
        MurphySimple.cellToModule_apply K (q⁻¹ ^ 2) p v _ _ rfl
      rw [← hf]
      have hr := LinearMap.mem_range_self f (MurphySimple.cellGen K (q⁻¹ ^ 2) p)
      rw [h, Submodule.mem_bot] at hr
      exact hr
    exact LinearMap.range_eq_top.1 ((IsSimpleOrder.eq_bot_or_eq_top _).resolve_left hne)
  haveI : FiniteDimensional K (Pulled q hq0 hq n (conjPart n p)) :=
    show FiniteDimensional K (QOU.Mathlib.StandardYoungTableau
      (partitionShape (conjPart n p)) → K) from inferInstance
  haveI : FiniteDimensional K (cellModule K (q⁻¹ ^ 2) p) :=
    Module.Finite.of_basis (cellBasis K (q⁻¹ ^ 2) p)
  have hfin : Module.finrank K (cellModule K (q⁻¹ ^ 2) p)
      = Module.finrank K (Pulled q hq0 hq n (conjPart n p)) := by
    rw [Module.finrank_eq_card_basis (cellBasis K (q⁻¹ ^ 2) p), finrank_pulled,
      card_syt_conjPart, Nat.card_eq_fintype_card]
  have hinj : Function.Injective f :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank (f := f.restrictScalars K) hfin).2
      hsurj
  exact ⟨LinearEquiv.ofBijective f ⟨hinj, hsurj⟩⟩

end QOU.BraidKnot.MurphySpechtSeminormal

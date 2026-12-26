import BraidKnotOctonion.HeckeLittlewoodRichardson
import MathlibExt.CommutingUnitFamilies

/-!
# The branched basis of a seminormal representation, for every split of the strands

Cut the `M + 1 = (m + 1) + (m' + 1)` strands of `H_{M+1}(q)` into a left block of `m + 1`
strands and a right block of `m' + 1` strands (`blockIncl` at offsets `0` and `m + 1`). For a
partition `ν ⊢ M + 1` let `V_ν` be its seminormal representation. The images in `End V_ν` of the
matrix units of the two factors (`heckeWedderburnF`) are two commuting families of matrix units,
so `MathlibExt/CommutingUnitFamilies` gives an isomorphism

`Φ : (Π μ μ', SYT μ → SYT μ' → M_{μμ'}) ≃ V_ν`     (`branchedEquiv`)

in which a braid `x` on the left block acts by `ρ_μ(x) ⊗ 1` (`branchedEquiv_left`) and a braid
`y` on the right block by `1 ⊗ ρ_{μ'}(y)` (`branchedEquiv_right`). Here `M_{μμ'}` is the range
of one diagonal matrix unit of `μ` times one of `μ'`, whose dimension is `lrMult`, the
Littlewood–Richardson coefficient `c^ν_{μμ'}` (`pairMult_eq_lrCoeff`). This is the restriction
rule `V_ν↓ ≅ ⊕ c^ν_{μμ'} V_μ ⊠ V_{μ'}` with its intertwiner, for every `m`, not only `m = 0`.

-- Ref: [geckpfeiffer2000] Geck–Pfeiffer, Ch. 9 (parabolic restriction in type A)
-- Ref: [ram1991] Ram, Invent. Math. 106 (1991)
-/

namespace QOU.SchurWeyl.HeckeBranched

open Finset Hecke QOU.Mathlib Module.SplitIsotypic Module.CommutingUnits
  QOU.SchurWeyl.HeckeParabolic SeminormalRep QOU.SchurWeyl.QuantumGL LittlewoodRichardson

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)

/-- The matrix units of `H_{m+1}(q)` carried into `End V` by an algebra map `φ`. -/
noncomputable def units {m : ℕ} {V : Type*} [AddCommGroup V] [Module K V]
    (φ : Hecke K q q⁻¹ m →ₐ[K] Module.End K V) (lam : Nat.Partition (m + 1))
    (k l : StandardYoungTableau (partitionShape lam)) : Module.End K V :=
  φ (unitA (AnyChar.heckeWedderburnF q hq hq2 m) lam k l)

theorem isUnitFamily_units {m : ℕ} {V : Type*} [AddCommGroup V] [Module K V]
    (φ : Hecke K q q⁻¹ m →ₐ[K] Module.End K V) : IsUnitFamily (units q hq hq2 φ) where
  same i k l n v := by
    simp only [units, ← Module.End.mul_apply, ← map_mul, unitA_mul_unitA_same]
  of_ne i k l l' n h v := by
    have e := unitA_mul_unitA_of_ne (AnyChar.heckeWedderburnF q hq hq2 m) i k l l' n h
    simp only [units, ← Module.End.mul_apply, ← map_mul, e, map_zero, LinearMap.zero_apply]
  of_ne_block h k l k' l' v := by
    simp only [units, ← Module.End.mul_apply, ← map_mul, unitA_mul_unitA_of_ne_block _ h,
      map_zero, LinearMap.zero_apply]
  sum_apply v := by
    have := congrArg (fun T : Module.End K V => T v)
      (congrArg φ (sum_unitA_diag (AnyChar.heckeWedderburnF q hq hq2 m)))
    simpa [units, map_sum, LinearMap.sum_apply] using this

/-- `φ x ∘ E_{μ, k', n} = ∑ k, ρ_μ(x)_{k k'} E_{μ, k, n}`. -/
theorem mul_units {m : ℕ} {V : Type*} [AddCommGroup V] [Module K V]
    (φ : Hecke K q q⁻¹ m →ₐ[K] Module.End K V) (x : Hecke K q q⁻¹ m)
    (lam : Nat.Partition (m + 1)) (k' n : StandardYoungTableau (partitionShape lam)) :
    φ x * units q hq hq2 φ lam k' n
      = ∑ k, seminormalRep q hq hq2 m (partitionShape_card_succ lam) x k k'
          • units q hq hq2 φ lam k n := by
  simp only [units, ← map_mul, mul_unitA, map_sum, map_smul]
  rfl

variable (m m' : ℕ) (nu : Nat.Partition (m + 1 + m' + 1))

/-- `V_ν = (SYT ν → K)` with `H_{M+1}(q)` acting through the seminormal representation. -/
noncomputable def rhoEnd :
    Hecke K q q⁻¹ (m + 1 + m') →ₐ[K]
      Module.End K (StandardYoungTableau (partitionShape nu) → K) :=
  LinearMap.toMatrixAlgEquiv'.symm.toAlgHom.comp
    (seminormalRep q hq hq2 (m + 1 + m') (partitionShape_card_succ nu))

/-- The left block: strands `0, …, m`. -/
noncomputable def leftRep :
    Hecke K q q⁻¹ m →ₐ[K] Module.End K (StandardYoungTableau (partitionShape nu) → K) :=
  (rhoEnd q hq hq2 m m' nu).comp (blockIncl q q⁻¹ 0 (by omega))

/-- The right block: strands `m + 1, …, m + m' + 1`. -/
noncomputable def rightRep :
    Hecke K q q⁻¹ m' →ₐ[K] Module.End K (StandardYoungTableau (partitionShape nu) → K) :=
  (rhoEnd q hq hq2 m m' nu).comp (blockIncl q q⁻¹ (m + 1) (by omega))

theorem commute_left_right (x : Hecke K q q⁻¹ m) (y : Hecke K q q⁻¹ m') :
    Commute (leftRep q hq hq2 m m' nu x) (rightRep q hq hq2 m m' nu y) :=
  (commute_blockIncl q q⁻¹ (m := m) (m' := m') (M := m + 1 + m') (o := 0) (o' := m + 1)
    (by omega) (by omega) (by omega) x y).map (rhoEnd q hq hq2 m m' nu)

variable (b : ∀ lam : Nat.Partition (m + 1), StandardYoungTableau (partitionShape lam))
  (c : ∀ lam : Nat.Partition (m' + 1), StandardYoungTableau (partitionShape lam))

/-- **The branched basis**, for every split `(m + 1) + (m' + 1)` of the strands:
`(Π μ μ', SYT μ → SYT μ' → M_{μμ'}) ≃ₗ[K] V_ν`. -/
noncomputable def branchedEquiv :
    (Π μ μ', StandardYoungTableau (partitionShape μ) → StandardYoungTableau (partitionShape μ')
      → M (units q hq hq2 (leftRep q hq hq2 m m' nu)) (units q hq hq2 (rightRep q hq hq2 m m' nu))
          b c μ μ') ≃ₗ[K] (StandardYoungTableau (partitionShape nu) → K) :=
  pairEquiv b c (isUnitFamily_units q hq hq2 _) (isUnitFamily_units q hq hq2 _)
    fun _ _ _ _ _ _ => commute_left_right q hq hq2 m m' nu _ _

/-- **The left block acts by `ρ_μ(x) ⊗ 1`.** -/
theorem branchedEquiv_left (x : Hecke K q q⁻¹ m) (f) :
    leftRep q hq hq2 m m' nu x (branchedEquiv q hq hq2 m m' nu b c f)
      = branchedEquiv q hq hq2 m m' nu b c (fun μ μ' k l =>
          ∑ k', seminormalRep q hq hq2 m (partitionShape_card_succ μ) x k k' • f μ μ' k' l) :=
  pairEquiv_left b c _ _ _ _ _ (fun μ k' n => mul_units q hq hq2 _ x μ k' n) f

/-- **The right block acts by `1 ⊗ ρ_{μ'}(y)`.** -/
theorem branchedEquiv_right (y : Hecke K q q⁻¹ m') (f) :
    rightRep q hq hq2 m m' nu y (branchedEquiv q hq hq2 m m' nu b c f)
      = branchedEquiv q hq hq2 m m' nu b c (fun μ μ' k l =>
          ∑ l', seminormalRep q hq hq2 m' (partitionShape_card_succ μ') y l l' • f μ μ' k l') :=
  pairEquiv_right b c _ _ _ _ _ (fun μ' l' n => mul_units q hq hq2 _ y μ' l' n)
    (fun _ _ _ => (commute_left_right q hq hq2 m m' nu _ y).symm) f

/-- The multiplicity space of `(μ, μ')` at the base tableaux is the image of lane `lrMult`'s
idempotent: the product of one diagonal matrix unit of each block. -/
theorem units_mul_units_eq_blockUnit (mu : Nat.Partition (m + 1)) (mu' : Nat.Partition (m' + 1)) :
    units q hq hq2 (leftRep q hq hq2 m m' nu) mu (baseTab m mu) (baseTab m mu)
        * units q hq hq2 (rightRep q hq hq2 m m' nu) mu' (baseTab m' mu') (baseTab m' mu')
      = (seminormalRep q hq hq2 (m + 1 + m') (partitionShape_card_succ nu)
          (blockUnit q hq hq2 (HeckeLR.gens m m') (HeckeLR.offs m) (m + 1 + m')
            (HeckeLR.offs_add_gens m m') (HeckeLR.pair m m' mu mu'))).mulVecLin := by
  simp only [units, leftRep, rightRep, AlgHom.comp_apply, ← map_mul]
  rw [blockUnit, blockProd, Module.SplitRestriction.prodMap_succ, Module.SplitRestriction.prodMap_succ]
  simp only [Module.SplitRestriction.prodMap, List.ofFn_zero, List.prod_nil, mul_one]
  rfl

/-- **The multiplicity of `V_μ ⊠ V_{μ'}` in `V_ν` is the Littlewood–Richardson coefficient**:
the multiplicity space of the branched basis has dimension `c^ν_{μμ'}`. -/
theorem finrank_M_eq_lrCoeff [CharZero K] (mu : Nat.Partition (m + 1))
    (mu' : Nat.Partition (m' + 1)) :
    Module.finrank K (Module.CommutingUnits.M (units q hq hq2 (leftRep q hq hq2 m m' nu))
        (units q hq hq2 (rightRep q hq hq2 m m' nu)) (fun μ => baseTab m μ)
        (fun μ' => baseTab m' μ') mu mu')
      = lrCoeff (partitionShape mu) (partitionShape mu') (partitionShape nu) := by
  rw [← HeckeLR.pairMult_eq_lrCoeff q hq hq2 m m' nu mu mu', HeckeLR.pairMult, lrMult, Module.CommutingUnits.M,
    units_mul_units_eq_blockUnit]

end QOU.SchurWeyl.HeckeBranched

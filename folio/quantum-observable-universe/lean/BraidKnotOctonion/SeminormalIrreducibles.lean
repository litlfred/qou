import BraidKnotOctonion.HeckeWedderburnGeneral
import BraidKnotOctonion.SeminormalRangeTop
import HeckeTemperleyLieb.SeminormalInequivalence

/-!
# The seminormal modules are the irreducible `H_n(q)`-modules (Ram 1997, Thm. 3.23)

Over a commutative ring `R` in which `q` is a unit with every `q^{2k} − 1` (`k ≠ 0`) a unit, and in
which the blocks are separated (for `λ ≠ λ'` some central Murphy power sum differs by a unit, the
hypothesis `hsep` of `heckeProductOf_bijective`), the seminormal representations
`ρ_λ : H_{n+1}(q) → End_R(R^{SYT(λ)})`, `λ ⊢ n + 1`, are

* **irreducible**, in the strong sense that each `ρ_λ` is onto `End_R(R^{SYT(λ)})`
  (`seminormalRepEndOf_surjective`);
* **pairwise non-isomorphic**: for `λ ≠ λ'` no linear isomorphism conjugates `ρ_λ` into `ρ_{λ'}`
  (`seminormalRepEndOf_not_equiv_of_ne`);
* **complete**: together they give an algebra isomorphism
  `H_{n+1}(q) ≅ ∏_{λ ⊢ n+1} End_R(R^{SYT(λ)})` (`heckeProductEndOf_bijective`), the Wedderburn
  decomposition.

`seminormal_irreducibles` states the three together.  Over a field of characteristic zero with `q`
nonzero and not a root of unity, `hsep` is `contentPowSum_separates`.  The ingredients are proved
in matrix form (`seminormalRepOf_range_eq_top`, `heckeProductOf_bijective`,
`seminormalRepOf_jmPowSum`); this file transports them along `LinearMap.toMatrixAlgEquiv'`.
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau partitionShape)
open SeminormalRep

variable {R : Type*} [CommRing R]

/-- **A scalar is an equivalence invariant on coordinate modules.**  If `x` acts by `c` on `R^ι`
and by `c'` on `R^κ` (`κ` nonempty), and the representations are equivalent, then `c' = c`.
No hypothesis on `R`: evaluating at a coordinate vector reads off the scalar. -/
theorem EndRepEquiv.scalar_eq_pi {A ι κ : Type*} [Semiring A] [Algebra R A] [Nonempty κ]
    [DecidableEq κ]
    {ρ : A →ₐ[R] Module.End R (ι → R)} {ρ' : A →ₐ[R] Module.End R (κ → R)}
    (h : EndRepEquiv ρ ρ') {x : A} {c c' : R}
    (hc : ρ x = c • 1) (hc' : ρ' x = c' • 1) : c' = c := by
  obtain ⟨e, he⟩ := h
  have key : c' • (1 : Module.End R (κ → R)) = c • 1 := by
    rw [← hc', he x, hc, map_smul]
    congr 1
    exact LinearEquiv.conj_id e
  obtain ⟨k⟩ := ‹Nonempty κ›
  have := congrFun (LinearMap.congr_fun key (Pi.single k 1)) k
  simpa using this

/-- **Each seminormal representation is onto the endomorphism algebra** (module form of
`seminormalRepOf_range_eq_top`), so `V_λ` is absolutely irreducible. -/
theorem seminormalRepEndOf_surjective {μ : YoungDiagram} (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1) :
    Function.Surjective (seminormalRepEndOf q qi hqi hq2 n hN) := by
  intro f
  have hmem : LinearMap.toMatrixAlgEquiv' f ∈ (seminormalRepOf q qi hqi hq2 n hN).range := by
    rw [seminormalRepOf_range_eq_top]; trivial
  obtain ⟨x, hx⟩ := hmem
  have hx' : seminormalRepOf q qi hqi hq2 n hN x = LinearMap.toMatrixAlgEquiv' f := hx
  refine ⟨x, ?_⟩
  change LinearMap.toMatrixAlgEquiv'.symm (seminormalRepOf q qi hqi hq2 n hN x) = f
  rw [hx', AlgEquiv.symm_apply_apply]

/-- **Central Murphy power sums act by scalars** (module form of `seminormalRepOf_jmPowSum`). -/
theorem seminormalRepEndOf_jmPowSum (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (lam : Partition (n + 1)) (m : ℕ) :
    seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam)
        (∑ k ∈ Finset.range (n + 1), (qJM R q qi n k) ^ m)
      = contentPowSumR q lam m • 1 := by
  change LinearMap.toMatrixAlgEquiv'.symm (seminormalRepOf q qi hqi hq2 n _ _) = _
  rw [seminormalRepOf_jmPowSum, map_smul, map_one]
  rfl

/-- **Separated blocks are inequivalent.**  If some central Murphy power sum takes values on `λ`
and `λ'` that differ by a unit, no linear isomorphism conjugates `ρ_λ` into `ρ_{λ'}`. -/
theorem seminormalRepEndOf_not_equiv_of_isUnit [Nontrivial R] (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) {lam lam' : Partition (n + 1)} {m : ℕ}
    (hu : IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    ¬ EndRepEquiv (seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam))
        (seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam')) := by
  intro h
  have := h.scalar_eq_pi (seminormalRepEndOf_jmPowSum q qi hqi hq2 n lam m)
    (seminormalRepEndOf_jmPowSum q qi hqi hq2 n lam' m)
  rw [this, sub_self] at hu
  exact not_isUnit_zero hu

/-- **The block product map in module form**: `Φ(x) = (ρ_λ(x))_{λ ⊢ n+1}`. -/
noncomputable def heckeProductEndOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) :
    Hecke R q qi n →ₐ[R] (∀ lam : Partition (n + 1),
      Module.End R (StandardYoungTableau (partitionShape lam) → R)) :=
  Pi.algHom R _ fun lam => seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam)

theorem heckeProductEndOf_apply (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (x : Hecke R q qi n)
    (lam : Partition (n + 1)) :
    heckeProductEndOf q qi hqi hq2 n x lam
      = LinearMap.toMatrixAlgEquiv'.symm (heckeProductOf q qi hqi hq2 n x lam) := rfl

/-- **Wedderburn decomposition of `H_{n+1}(q)`** (module form of `heckeProductOf_bijective`). -/
theorem heckeProductEndOf_bijective (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    Function.Bijective (heckeProductEndOf q qi hqi hq2 n) := by
  obtain ⟨hinj, hsurj⟩ := heckeProductOf_bijective q qi hqi hq2 n hsep
  refine ⟨fun x y hxy => hinj (funext fun lam => ?_), fun g => ?_⟩
  · have h := congrFun hxy lam
    rw [heckeProductEndOf_apply, heckeProductEndOf_apply] at h
    exact LinearMap.toMatrixAlgEquiv'.symm.injective h
  · obtain ⟨x, hx⟩ := hsurj fun lam => LinearMap.toMatrixAlgEquiv' (g lam)
    refine ⟨x, funext fun lam => ?_⟩
    rw [heckeProductEndOf_apply, hx, AlgEquiv.symm_apply_apply]

/-- **Ram (1997), Thm. 3.23.**  With `q` a unit, every `q^{2k} − 1` (`k ≠ 0`) a unit, and the
blocks separated by unit differences of the central Murphy power sums, the seminormal modules
`V_λ`, `λ ⊢ n + 1`, are irreducible (each `ρ_λ` is onto `End_R(V_λ)`), pairwise non-isomorphic,
and complete: `H_{n+1}(q) ≅ ∏_λ End_R(V_λ)` through them. -/
theorem seminormal_irreducibles [Nontrivial R] (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    (∀ lam : Partition (n + 1),
        Function.Surjective (seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam)))
      ∧ (∀ lam lam' : Partition (n + 1), lam ≠ lam' →
          ¬ EndRepEquiv (seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam))
              (seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam')))
      ∧ Function.Bijective (heckeProductEndOf q qi hqi hq2 n) := by
  refine ⟨fun _ => seminormalRepEndOf_surjective q qi hqi hq2 n _, fun lam lam' hne => ?_,
    heckeProductEndOf_bijective q qi hqi hq2 n hsep⟩
  obtain ⟨m, hm⟩ := hsep lam lam' hne
  exact seminormalRepEndOf_not_equiv_of_isUnit q qi hqi hq2 n hm

end QOU.SchurWeyl

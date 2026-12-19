import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Prod
import Mathlib.Algebra.BigOperators.Fin
import MathlibExt.CategoryTheory.OddDirac
import MathlibExt.Electrical.KahlerDiracLattice
import QOU.Core.CategoricalDiracOddPair
import QOU.Core.DiracHorizontalVerticalWeights
import QOU.Lichnerowicz.DolbeaultDiracSquare
import QOU.QuantumGroup.PodlesSpinorDirac

/-!
# Local Dirac operators restated through the corpus ones

Owner card 2026-12-19 ("D1 + D2", then "All"), audit
`docs/audits/2026-12-19-dirac-operator-usage-audit.md` §3.3. Several files define their own
odd or two-term Dirac operator. This file proves each one equal to an instance of the corpus
operator, so results about the corpus operator apply to them. No existing definition changes.

* **Odd pair.** `eq_oddDirac_of_offDiagonal`: an endomorphism of a biproduct whose diagonal
  blocks vanish is the odd Dirac operator (`MathlibExt.OddDirac.oddDirac`) of its off-diagonal
  blocks.
* **Dolbeault.** `DolbeaultDirac.oddDirac_prodBicone`: the operator `(x, y) ↦ (A' y, A x)` on
  `V₀ × V₁` is `oddDirac` of `(A, A')` on the product bicone in `ModuleCat R`;
  `grading_prodBicone` identifies the grading with `id × (−id)`.
* **Podleś.** `PodlesSpinorDirac.dirac_eq_dolbeault` and `oddDirac_podles`: the
  Dąbrowski–Sitarz-type operator is `oddDirac` of `(X₋, X₊)`, and its chirality is the odd
  Dirac grading (`chirality_eq_grading`). `corpusDirac_eq_twoTerm`: the corpus operator on
  spinors `q⁻¹ D + c L` is `QOU.DiracPowerExpansion.twoTerm`.
* **Cone.** `CategoricalDiracOperator.dirac_eq_cone_extensions`: when the connection term
  splits as `∇_H + ∇_V` with Reeb term `∇_V`, the categorical Dirac morphism is the radial
  restriction of both cone extensions `coneDiracH`, `coneDiracJ`.
* **Kähler–Dirac lattice.** `kd_eq_oddDirac`: on the even/odd grade split of the eight
  cochain components (`parityBicone`), the Kähler–Dirac operator `d + δ` is `oddDirac` of its
  off-diagonal blocks; `kd_anticomm_grade` is its oddness for the grade sign.

Not covered: the 3D Woronowicz spinor operators and `PodlesSpinorModule.corpusDirac`'s Reeb
lift `L`, which wait on the spinor-lift ruling (2026-12-07); `LagrangianKZ.dirac`, which
reweights a single linear map and carries no odd-pair or Frobenius–Hopf structure to tie.
Generic rings throughout (§7c); no measured value.

## References

- [connes1994] Noncommutative Geometry
- [leitner2026] dynamics-of-the-vacuum/odd-dirac-operator
-/

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits

namespace QOU.DiracBridges

section Generic
variable {D : Type*} [Category D] [Preadditive D]

/-- **An endomorphism with zero diagonal blocks is an odd Dirac operator.** If `b` is a
biproduct presentation (`fst ≫ inl + snd ≫ inr = 𝟙`) and `f` has no `V₀ → V₀` or `V₁ → V₁`
block, then `f` is the odd Dirac operator of its two off-diagonal blocks. -/
theorem eq_oddDirac_of_offDiagonal {V₀ V₁ : D} (b : BinaryBicone V₀ V₁)
    (htot : b.fst ≫ b.inl + b.snd ≫ b.inr = 𝟙 b.pt) (f : b.pt ⟶ b.pt)
    (h₀ : b.inl ≫ f ≫ b.fst = 0) (h₁ : b.inr ≫ f ≫ b.snd = 0) :
    f = MathlibExt.OddDirac.oddDirac b (b.inl ≫ f ≫ b.snd) (b.inr ≫ f ≫ b.fst) := by
  have hf : f = (b.fst ≫ b.inl + b.snd ≫ b.inr) ≫ f ≫ (b.fst ≫ b.inl + b.snd ≫ b.inr) := by
    rw [htot, Category.id_comp, Category.comp_id]
  have e₀ : ∀ {Z : D} (g : V₀ ⟶ Z), b.inl ≫ f ≫ b.fst ≫ g = 0 := fun g => by
    rw [← Category.assoc f, ← Category.assoc, h₀, zero_comp]
  have e₁ : ∀ {Z : D} (g : V₁ ⟶ Z), b.inr ≫ f ≫ b.snd ≫ g = 0 := fun g => by
    rw [← Category.assoc f, ← Category.assoc, h₁, zero_comp]
  conv_lhs => rw [hf]
  simp only [MathlibExt.OddDirac.oddDirac, Preadditive.add_comp, Preadditive.comp_add,
    Category.assoc, e₀, e₁, comp_zero, add_zero, zero_add]
  abel

end Generic

section Dolbeault
universe v
variable {R : Type v} [CommRing R] {V₀ V₁ : Type v} [AddCommGroup V₀] [Module R V₀]
  [AddCommGroup V₁] [Module R V₁]

/-- The product `V₀ × V₁` as a biproduct presentation in `ModuleCat R`. -/
def prodBicone : BinaryBicone (ModuleCat.of R V₀) (ModuleCat.of R V₁) where
  pt := ModuleCat.of R (V₀ × V₁)
  fst := ModuleCat.ofHom (LinearMap.fst R V₀ V₁)
  snd := ModuleCat.ofHom (LinearMap.snd R V₀ V₁)
  inl := ModuleCat.ofHom (LinearMap.inl R V₀ V₁)
  inr := ModuleCat.ofHom (LinearMap.inr R V₀ V₁)
  inl_fst := by ext; rfl
  inl_snd := by ext; rfl
  inr_fst := by ext; rfl
  inr_snd := by ext; rfl

/-- **The Dolbeault–Dirac copy is an odd Dirac operator.** -/
theorem DolbeaultDirac.oddDirac_prodBicone (A : V₀ →ₗ[R] V₁) (A' : V₁ →ₗ[R] V₀) :
    (MathlibExt.OddDirac.oddDirac prodBicone (ModuleCat.ofHom A) (ModuleCat.ofHom A')).hom =
      QOU.Lichnerowicz.DolbeaultDirac.dirac A A' := by
  ext v; simp [MathlibExt.OddDirac.oddDirac, prodBicone]

/-- The odd Dirac grading on the product bicone is `id × (−id)`. -/
theorem grading_prodBicone :
    (MathlibExt.OddDirac.grading (prodBicone (R := R) (V₀ := V₀) (V₁ := V₁))).hom =
      LinearMap.prodMap LinearMap.id (-LinearMap.id) := by
  ext v; simp [MathlibExt.OddDirac.grading, prodBicone]

end Dolbeault

section Podles
open QOU.QuantumGroup.PodlesSpinorDirac QOU.QuantumGroup.PodlesSpinorModule
universe v
variable {R : Type v} [CommRing R] (q : Rˣ)

/-- The Dąbrowski–Sitarz-type operator is the Dolbeault-shaped odd operator of `(X₋, X₊)`. -/
theorem PodlesSpinorDirac.dirac_eq_dolbeault :
    dirac q = QOU.Lichnerowicz.DolbeaultDirac.dirac (lower q) (raise q) := rfl

/-- **The Podleś spinor Dirac operator is the odd Dirac operator of `(X₋, X₊)`.** -/
theorem PodlesSpinorDirac.oddDirac_podles :
    (MathlibExt.OddDirac.oddDirac prodBicone (ModuleCat.ofHom (lower q))
      (ModuleCat.ofHom (raise q))).hom = dirac q := by
  rw [DolbeaultDirac.oddDirac_prodBicone]; rfl

/-- Its chirality is the odd Dirac grading. -/
theorem PodlesSpinorDirac.chirality_eq_grading :
    (MathlibExt.OddDirac.grading
      (prodBicone (R := R) (V₀ := QOU.AlgebraicSubstrate.OqSU2 R q)
        (V₁ := QOU.AlgebraicSubstrate.OqSU2 R q))).hom = chirality q := by
  rw [grading_prodBicone]; rfl

/-- The corpus operator on spinors is the two-term operator of `QOU.DiracPowerExpansion`. -/
theorem PodlesSpinorModule.corpusDirac_eq_twoTerm {E : Type*} [Ring E] [Algebra R E]
    (qinv c : R) (Dop L : E) :
    corpusDirac qinv c Dop L = QOU.DiracPowerExpansion.twoTerm qinv c Dop L := rfl

end Podles

section Cone
open QOU.Core.DiracHorizontalVerticalWeights
universe u v
variable {R : Type*} [CommRing R]
    {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] [Preadditive C] [Linear R C]

/-- **Both cone extensions restrict to the categorical Dirac morphism.** If the connection
term is `∇_H + ∇_V` and the Reeb term is `∇_V`, then in `End A` the categorical Dirac morphism
equals `coneDiracH q⁻¹ ∇_H ∇_V 0` and `coneDiracJ q⁻¹ ∇_H ∇_V 0`. -/
theorem CategoricalDiracOperator.dirac_eq_cone_extensions {fh : QOU.FrobeniusHopfData C}
    (D : QOU.CategoricalDiracOperator R C fh) (gH gV : End fh.obj)
    (hN : End.of D.nablaEndo = gH + gV) (hP : End.of D.reeb = gV) :
    End.of D.dirac = coneDiracH D.qinv gH gV 0 ∧ End.of D.dirac = coneDiracJ D.qinv gH gV 0 := by
  obtain ⟨h1, h2⟩ := cone_extensions_restrict D.qinv gH gV
  rw [h1, h2, ← hN, ← hP, D.dirac_formula]
  exact ⟨rfl, rfl⟩

end Cone

section Kahler
universe w
variable {A : Type w} [CommRing A] {M : Type w} [AddCommGroup M] [Module A M]

/-- `(-1)^{popcount t}`: the grade parity of the face type `t ⊆ {0,1,2}`. -/
def gsign : Fin 8 → ℤ := ![1, -1, -1, 1, -1, 1, 1, -1]
def evenIx : Fin 4 → Fin 8 := ![0, 3, 5, 6]
def oddIx : Fin 4 → Fin 8 := ![1, 2, 4, 7]
def slot : Fin 8 → Fin 4 := ![0, 0, 1, 1, 2, 2, 3, 3]

/-- Even/odd split of the eight cochain components as a biproduct presentation. -/
noncomputable def parityBicone :
    BinaryBicone (ModuleCat.of A (Fin 4 → M)) (ModuleCat.of A (Fin 4 → M)) where
  pt := ModuleCat.of A (Fin 8 → M)
  fst := ModuleCat.ofHom (LinearMap.funLeft A M evenIx)
  snd := ModuleCat.ofHom (LinearMap.funLeft A M oddIx)
  inl := ModuleCat.ofHom (LinearMap.pi fun t =>
    if gsign t = 1 then LinearMap.proj (slot t) else 0)
  inr := ModuleCat.ofHom (LinearMap.pi fun t =>
    if gsign t = 1 then 0 else LinearMap.proj (slot t))
  inl_fst := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
    fin_cases k <;> simp [gsign, slot, evenIx]
  inl_snd := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
    fin_cases k <;> simp [gsign, slot, oddIx] <;> rfl
  inr_fst := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
    fin_cases k <;> simp [gsign, slot, evenIx] <;> rfl
  inr_snd := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
    fin_cases k <;> simp [gsign, slot, oddIx]

theorem parityBicone_total :
    parityBicone.fst ≫ parityBicone.inl + parityBicone.snd ≫ parityBicone.inr =
      𝟙 (parityBicone (A := A) (M := M)).pt := by
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro c; funext t
  fin_cases t <;> simp [parityBicone, gsign, slot, evenIx, oddIx]

open MathlibExt.Electrical.KahlerDirac in
/-- The Kähler–Dirac operator `d + δ` as an `A`-linear map. -/
def kdLinear (a b : Fin 3 → A) : (Fin 8 → M) →ₗ[A] (Fin 8 → M) where
  toFun := kd a b
  map_add' c c' := by
    funext t
    simp only [kd, dOp, δOp, Pi.add_apply, smul_add, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs <;> abel
  map_smul' r c := by
    funext t
    simp only [kd, dOp, δOp, Pi.smul_apply, RingHom.id_apply, smul_add, Finset.smul_sum]
    congr 1 <;> refine Finset.sum_congr rfl fun i _ => ?_ <;> split_ifs <;>
      simp [smul_comm r]

open MathlibExt.Electrical.KahlerDirac in
theorem kd_even_even (a b : Fin 3 → A) :
    parityBicone.inl ≫ ModuleCat.ofHom (kdLinear (M := M) a b) ≫ parityBicone.fst = 0 := by
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
  fin_cases k <;>
    simp [parityBicone, kdLinear, kd, dOp, δOp, Fin.sum_univ_three, gsign, slot, evenIx,
      fl, σL] <;> rfl


open MathlibExt.Electrical.KahlerDirac in
theorem kd_odd_odd (a b : Fin 3 → A) :
    parityBicone.inr ≫ ModuleCat.ofHom (kdLinear (M := M) a b) ≫ parityBicone.snd = 0 := by
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
  fin_cases k <;>
    simp [parityBicone, kdLinear, kd, dOp, δOp, Fin.sum_univ_three, gsign, slot, oddIx,
      fl, σL] <;> rfl

/-- **The Kähler–Dirac operator is an odd Dirac operator** for the even/odd grade split:
`d + δ = oddDirac (even → odd block) (odd → even block)`. -/
theorem kd_eq_oddDirac (a b : Fin 3 → A) :
    ModuleCat.ofHom (kdLinear (M := M) a b) =
      MathlibExt.OddDirac.oddDirac parityBicone
        (parityBicone.inl ≫ ModuleCat.ofHom (kdLinear a b) ≫ parityBicone.snd)
        (parityBicone.inr ≫ ModuleCat.ofHom (kdLinear a b) ≫ parityBicone.fst) :=
  eq_oddDirac_of_offDiagonal parityBicone parityBicone_total _ (kd_even_even a b)
    (kd_odd_odd a b)

/-- Grade sign on cochains, `(-1)^{|S|}` on the component of face type `S`. -/
def gradeOp (c : Fin 8 → M) : Fin 8 → M := fun t => gsign t • c t

theorem gsign_fl (i : Fin 3) (t : Fin 8) :
    gsign (MathlibExt.Electrical.KahlerDirac.fl i t) = -gsign t := by
  revert i t; decide

open MathlibExt.Electrical.KahlerDirac in
/-- **Oddness.** The Kähler–Dirac operator anticommutes with the grade sign. -/
theorem kd_anticomm_grade (a b : Fin 3 → A) (c : Fin 8 → M) :
    kd a b (gradeOp c) = -gradeOp (kd a b c) := by
  funext t
  simp only [kd, dOp, δOp, gradeOp, gsign_fl, Pi.neg_apply, Finset.smul_sum, smul_add,
    neg_add, ← Finset.sum_neg_distrib]
  congr 1 <;> refine Finset.sum_congr rfl fun i _ => ?_ <;> split_ifs <;>
    simp [smul_comm (σL i (fl i t)) (gsign t), smul_comm (a i) (gsign t),
      smul_comm (b i) (gsign t), neg_smul, smul_neg]

end Kahler

end QOU.DiracBridges

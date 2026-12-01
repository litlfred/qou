/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.HeckeJucysMurphySymmetricCenter
import BraidKnotOctonion.YangBaxterBlowupTruncation
import BraidKnotOctonion.CentralIdempotentInvolution
import BraidKnotOctonion.StandardTableauSpectral
import HeckeTemperleyLieb.Generators
import HeckeTemperleyLieb.MarkovUniqueness
import HeckeTemperleyLieb.HeckeBraidedMonoidalCategory
import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
import HeckeTemperleyLieb.KazhdanLusztigBasis
import HeckeTemperleyLieb.Mathlib.StandardYoungTableau
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Prod.Lex
import Mathlib.Order.Fin.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Constructive `[CommRing R]` Inhabitants for the 7 Hecke, Markov, Tableau & KL Carriers

Constructive algebra discharge (`Refs: qou-dxbw, qou-c8sz, qou-w4la, qou-dk7p`; `0` `QOU.*` file
imports, `0` archimedean real/complex tokens, `0` axioms, `0` opaques, `0` unproven obligations)
supplying genuine non-vacuous `[CommRing R]` inhabitants and non-degeneracy witnesses across all 7
foundational braid / Hecke / Specht / Kazhdan–Lusztig carriers (`72` downstream consumers):

1. **`BraidMonoidGen` (`QOU.BraidKnot.HeckeSymmetricCenter.BraidMonoidGen`):**
   Infinite-strand Iwahori–Hecke inductive limit `HeckeInf R q qi` over any `[CommRing R]`,
   equipped with `heckeInfBraidMonoidGen` and symmetric-group separation `σ i ≠ σ j` (`i ≠ j`)
   over every `[Nontrivial R]`.
2. **`BraidRelation` (`QOU.BraidKnot.BraidRelation` & `QOU.Hecke.BraidRelation`):**
   `instance heckeInfBraidRelation` on `HeckeInf R q qi`, plus finite-strand `QOU.Hecke.BraidRelation`
   and `QOU.Hecke.FarCommutativity` on `QOU.SchurWeyl.Hecke R q qi (n - 1)`.
3. **`IsBar` & `BarInvolution` (`QOU.BraidKnot.CentralIdempotentInvolution.IsBar` & `QOU.Mathlib.KL.BarInvolution`):**
   Scalar-twisted `τ`-semilinear ring endomorphism `heckeBarRingHom` on `Hecke K q qi n` over
   any `[CommRing K]` (`q * qi = 1`, `τ q = qi`, `τ qi = q`), yielding `[CommRing R]`
   `heckeLaurentBarInvolution` (`T 1 ↦ T (-1)`) on `Hecke (LaurentPolynomial R) (T 1) (T (-1)) n`
   and `IsBar q n τ` for every `[Field K]` (`q ≠ 0`, `τ q = q⁻¹`), with concrete `ℚ` witness.
4. **`IsMarkov` (`QOU.Braiding.MarkovUniqueness.IsMarkov`):**
   `ocneanu_tower_is_markov` over any `[CommRing R]` (`q * qi = 1`, `1 ≤ d`,
   `qDimPoly q d * dinv = 1`) from `GeneralNOcneanuMarkovTraceTower.normalizedOcneanuTrace`,
   plus unconditional `d = 1` and Convention-D `d = 2` (`z_D = q³ · (1 + q²)⁻¹`) specializations.
5. **`JimboHom` (`HeckeTemperleyLieb.HeckeBraidedMonoidalCategory.JimboHom`):**
   Explicit `[CommRing R]` identity, general shuffle-braiding, and 2-strand Jimbo `R`-matrix
   morphisms `jimboRMatrixHom R q d : JimboHom R q d ⟨2⟩ ⟨2⟩` with `jimbo_rmatrix_hom_ne_zero`.
6. **`StandardTableau` (`QOU.BraidKnot.Keystone.StandardTableau`):**
   Row-superstandard and column-superstandard `[CommRing]`-free combinatorial inhabitants for
   every Young diagram `l` (`rowSuperstandardTableau ≠ colSuperstandardTableau` at `l = [2, 1]`),
   plus the two-sided equivalence `standardTableauEquivSYT` with `QOU.Mathlib.StandardYoungTableau`.
7. **`KLBasis` (`QOU.Mathlib.KL.KLBasis`):**
   Constructive unitriangular self-dual Kazhdan–Lusztig bases $C'_w$ on $H_2(v)$ (`Equiv.Perm (Fin 2)`)
   and $H_3(v)$ (`Equiv.Perm (Fin 3)`) over `LaurentPolynomial R` for every `[CommRing R]`.

-- Ref: [kazhdan-lusztig1979] D. Kazhdan, G. Lusztig, Invent. Math. 53 (1979), 165–184.
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986), 247–252.
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335–388.
-- Ref: [geckpfeiffer2000] M. Geck, G. Pfeiffer, Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras, Oxford (2000).
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge

open scoped BigOperators

universe u

/-! ## §1. Infinite-Strand Hecke Algebra `HeckeInf` — `BraidMonoidGen` & `BraidRelation` -/

/-- Defining relations of the infinite-strand Iwahori–Hecke algebra `H_∞(q)` over `[CommRing R]`. -/
inductive HeckeInfRel (R : Type u) [CommRing R] (q qi : R) :
    FreeAlgebra R ℕ → FreeAlgebra R ℕ → Prop where
  | quadratic (i : ℕ) :
      HeckeInfRel R q qi (FreeAlgebra.ι R i * FreeAlgebra.ι R i)
        ((q - qi) • FreeAlgebra.ι R i + (q * qi) • 1)
  | braid (i : ℕ) :
      HeckeInfRel R q qi
        (FreeAlgebra.ι R i * FreeAlgebra.ι R (i + 1) * FreeAlgebra.ι R i)
        (FreeAlgebra.ι R (i + 1) * FreeAlgebra.ι R i * FreeAlgebra.ι R (i + 1))
  | far (i j : ℕ) (h : i + 1 < j) :
      HeckeInfRel R q qi (FreeAlgebra.ι R i * FreeAlgebra.ι R j)
        (FreeAlgebra.ι R j * FreeAlgebra.ι R i)

/-- Infinite-strand `[CommRing R]` Iwahori–Hecke algebra `H_∞(q)`. -/
def HeckeInf (R : Type u) [CommRing R] (q qi : R) : Type u :=
  RingQuot (HeckeInfRel R q qi)

namespace HeckeInf

variable (R : Type u) [CommRing R] (q qi : R)

noncomputable instance : Ring (HeckeInf R q qi) :=
  inferInstanceAs (Ring (RingQuot (HeckeInfRel R q qi)))

noncomputable instance : Algebra R (HeckeInf R q qi) :=
  inferInstanceAs (Algebra R (RingQuot (HeckeInfRel R q qi)))

/-- Canonical quotient map `FreeAlgebra R ℕ →ₐ[R] HeckeInf R q qi`. -/
noncomputable def mk : FreeAlgebra R ℕ →ₐ[R] HeckeInf R q qi :=
  RingQuot.mkAlgHom R (HeckeInfRel R q qi)

/-- Generator `σ_i ∈ HeckeInf R q qi` (`i : ℕ`). -/
noncomputable def σ (i : ℕ) : HeckeInf R q qi :=
  mk R q qi (FreeAlgebra.ι R i)

theorem sigma_quadratic (i : ℕ) :
    σ R q qi i * σ R q qi i = (q - qi) • σ R q qi i + (q * qi) • 1 := by
  have h := RingQuot.mkAlgHom_rel (S := R) (HeckeInfRel.quadratic (q := q) (qi := qi) i)
  simpa only [σ, mk, map_mul, map_add, map_smul, map_one] using h

theorem sigma_braid (i : ℕ) :
    σ R q qi i * σ R q qi (i + 1) * σ R q qi i =
      σ R q qi (i + 1) * σ R q qi i * σ R q qi (i + 1) := by
  have h := RingQuot.mkAlgHom_rel (S := R) (HeckeInfRel.braid (q := q) (qi := qi) i)
  simpa only [σ, mk, map_mul] using h

theorem sigma_far (i j : ℕ) (h : i + 1 < j) :
    σ R q qi i * σ R q qi j = σ R q qi j * σ R q qi i := by
  have hr := RingQuot.mkAlgHom_rel (S := R) (HeckeInfRel.far (q := q) (qi := qi) i j h)
  simpa only [σ, mk, map_mul] using hr

/-- Universal property of `HeckeInf R q qi`. -/
noncomputable def lift {A : Type*} [Ring A] [Algebra R A] (g : ℕ → A)
    (hquad : ∀ i, g i * g i = (q - qi) • g i + (q * qi) • 1)
    (hbraid : ∀ i, g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1))
    (hfar : ∀ i j, i + 1 < j → g i * g j = g j * g i) :
    HeckeInf R q qi →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R g, by
    intro x y hrel
    induction hrel with
    | quadratic i =>
        simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
        exact hquad i
    | braid i =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        exact hbraid i
    | far i j hij =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        exact hfar i j hij⟩

@[simp]
theorem lift_sigma {A : Type*} [Ring A] [Algebra R A] (g : ℕ → A)
    (hquad : ∀ i, g i * g i = (q - qi) • g i + (q * qi) • 1)
    (hbraid : ∀ i, g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1))
    (hfar : ∀ i j, i + 1 < j → g i * g j = g j * g i) (i : ℕ) :
    lift R q qi g hquad hbraid hfar (σ R q qi i) = g i :=
  (RingQuot.liftAlgHom_mkAlgHom_apply R (FreeAlgebra.lift R g) _ (FreeAlgebra.ι R i)).trans
    (FreeAlgebra.lift_ι_apply g i)

end HeckeInf

/-- **Carrier 1 (`BraidMonoidGen`):** `[CommRing R]` Artin braid-monoid generator package on
`HeckeInf R q qi`. -/
noncomputable def heckeInfBraidMonoidGen (R : Type u) [CommRing R] (q qi : R) :
    QOU.BraidKnot.HeckeSymmetricCenter.BraidMonoidGen (HeckeInf R q qi) where
  σ := HeckeInf.σ R q qi
  braid := HeckeInf.sigma_braid R q qi
  far i j h := HeckeInf.sigma_far R q qi i j h

/-- **Carrier 2a (`QOU.BraidKnot.BraidRelation`):** typeclass instance on `HeckeInf R q qi`. -/
instance heckeInfBraidRelation (R : Type u) [CommRing R] (q qi : R) :
    QOU.BraidKnot.BraidRelation (HeckeInf R q qi) (HeckeInf.σ R q qi) where
  yang_baxter := HeckeInf.sigma_braid R q qi
  far_commute i j h := HeckeInf.sigma_far R q qi i j (by omega)

/-- Canonical `R`-algebra embedding of finite-strand `Hecke R q qi n` into `HeckeInf R q qi`. -/
noncomputable def heckeToInf (R : Type u) [CommRing R] (q qi : R) (n : ℕ) :
    QOU.SchurWeyl.Hecke R q qi n →ₐ[R] HeckeInf R q qi :=
  QOU.SchurWeyl.Hecke.lift R q qi n (fun i => HeckeInf.σ R q qi i.1)
    (fun i => HeckeInf.sigma_quadratic R q qi i.1)
    (fun i _ => HeckeInf.sigma_braid R q qi i.1)
    (fun i j hij => (HeckeInf.sigma_far R q qi j.1 i.1 (by omega)).symm)

theorem swap_nat_adj_braid (i : ℕ) :
    Equiv.swap i (i + 1) * Equiv.swap (i + 1) (i + 1 + 1) * Equiv.swap i (i + 1) =
      Equiv.swap (i + 1) (i + 1 + 1) * Equiv.swap i (i + 1) * Equiv.swap (i + 1) (i + 1 + 1) := by
  ext k
  simp only [Equiv.Perm.mul_apply]
  have s0_0 : (Equiv.swap i (i + 1)) i = i + 1 := Equiv.swap_apply_left i (i + 1)
  have s0_1 : (Equiv.swap i (i + 1)) (i + 1) = i := Equiv.swap_apply_right i (i + 1)
  have s0_2 : (Equiv.swap i (i + 1)) (i + 1 + 1) = i + 1 + 1 :=
    Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)
  have s1_0 : (Equiv.swap (i + 1) (i + 1 + 1)) i = i :=
    Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)
  have s1_1 : (Equiv.swap (i + 1) (i + 1 + 1)) (i + 1) = i + 1 + 1 :=
    Equiv.swap_apply_left (i + 1) (i + 1 + 1)
  have s1_2 : (Equiv.swap (i + 1) (i + 1 + 1)) (i + 1 + 1) = i + 1 :=
    Equiv.swap_apply_right (i + 1) (i + 1 + 1)
  rcases eq_or_ne k i with rfl | hk0
  · simp only [s0_0, s1_1, s0_2, s1_0]
  rcases eq_or_ne k (i + 1) with rfl | hk1
  · simp only [s0_1, s1_0, s0_0, s1_1, s0_2, s1_2]
  rcases eq_or_ne k (i + 1 + 1) with rfl | hk2
  · simp only [s0_2, s1_2, s0_1, s1_0]
  · have h0 : (Equiv.swap i (i + 1)) k = k := Equiv.swap_apply_of_ne_of_ne hk0 hk1
    have h1 : (Equiv.swap (i + 1) (i + 1 + 1)) k = k := Equiv.swap_apply_of_ne_of_ne hk1 hk2
    simp only [h0, h1]

theorem swap_nat_adj_far (i j : ℕ) (hij : i + 1 < j) :
    Equiv.swap i (i + 1) * Equiv.swap j (j + 1) =
      Equiv.swap j (j + 1) * Equiv.swap i (i + 1) := by
  ext k
  simp only [Equiv.Perm.mul_apply]
  have si_i : (Equiv.swap i (i + 1)) i = i + 1 := Equiv.swap_apply_left i (i + 1)
  have si_i1 : (Equiv.swap i (i + 1)) (i + 1) = i := Equiv.swap_apply_right i (i + 1)
  have si_j : (Equiv.swap i (i + 1)) j = j := Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)
  have si_j1 : (Equiv.swap i (i + 1)) (j + 1) = j + 1 :=
    Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)
  have sj_i : (Equiv.swap j (j + 1)) i = i := Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)
  have sj_i1 : (Equiv.swap j (j + 1)) (i + 1) = i + 1 :=
    Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)
  have sj_j : (Equiv.swap j (j + 1)) j = j + 1 := Equiv.swap_apply_left j (j + 1)
  have sj_j1 : (Equiv.swap j (j + 1)) (j + 1) = j := Equiv.swap_apply_right j (j + 1)
  rcases eq_or_ne k i with rfl | hk0
  · simp only [sj_i, si_i, sj_i1]
  rcases eq_or_ne k (i + 1) with rfl | hk1
  · simp only [sj_i1, si_i1, sj_i]
  rcases eq_or_ne k j with rfl | hk2
  · simp only [sj_j, si_j1, si_j]
  rcases eq_or_ne k (j + 1) with rfl | hk3
  · simp only [sj_j1, si_j, si_j1]
  · have hi : (Equiv.swap i (i + 1)) k = k := Equiv.swap_apply_of_ne_of_ne hk0 hk1
    have hj : (Equiv.swap j (j + 1)) k = k := Equiv.swap_apply_of_ne_of_ne hk2 hk3
    simp only [hi, hj]

/-- Symmetric-group specialization `HeckeInf R 1 1 →ₐ[R] MonoidAlgebra R (Equiv.Perm ℕ)`
witnessing non-vacuity (`σ i ≠ σ j` for `i ≠ j`). -/
noncomputable def heckeInfToPermAlg (R : Type u) [CommRing R] :
    HeckeInf R 1 1 →ₐ[R] MonoidAlgebra R (Equiv.Perm ℕ) :=
  HeckeInf.lift R 1 1 (fun i => MonoidAlgebra.single (Equiv.swap i (i + 1)) 1)
    (fun i => by
      rw [sub_self, zero_smul, zero_add, mul_one, one_smul, MonoidAlgebra.single_mul_single,
        mul_one]
      have hsq : Equiv.swap i (i + 1) * Equiv.swap i (i + 1) = 1 := by ext k; simp
      rw [hsq]; rfl)
    (fun i => by
      simp only [MonoidAlgebra.single_mul_single, mul_one]
      exact congrArg (fun p => MonoidAlgebra.single p 1) (swap_nat_adj_braid i))
    (fun i j hij => by
      simp only [MonoidAlgebra.single_mul_single, mul_one]
      exact congrArg (fun p => MonoidAlgebra.single p 1) (swap_nat_adj_far i j hij))

theorem hecke_inf_sigma_injective (R : Type u) [CommRing R] [Nontrivial R] :
    Function.Injective (HeckeInf.σ R 1 1) := by
  classical
  intro i j hij
  by_contra hne
  have himg := congrArg (heckeInfToPermAlg R) hij
  simp only [heckeInfToPermAlg, HeckeInf.lift_sigma] at himg
  have hswap : Equiv.swap i (i + 1) ≠ Equiv.swap j (j + 1) := by
    intro hs
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : (Equiv.swap i (i + 1)) i = (Equiv.swap j (j + 1)) i :=
        congrArg (fun p : Equiv.Perm ℕ => p i) hs
      rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)] at h1
      omega
    · have h1 : (Equiv.swap i (i + 1)) j = (Equiv.swap j (j + 1)) j :=
        congrArg (fun p : Equiv.Perm ℕ => p j) hs
      rw [Equiv.swap_apply_of_ne_of_ne (by omega) (by omega), Equiv.swap_apply_left] at h1
      omega
  have hcoeff :
      (MonoidAlgebra.single (Equiv.swap i (i + 1)) (1 : R)) (Equiv.swap i (i + 1)) =
        (MonoidAlgebra.single (Equiv.swap j (j + 1)) (1 : R)) (Equiv.swap i (i + 1)) :=
    congrArg (fun f : MonoidAlgebra R (Equiv.Perm ℕ) => f (Equiv.swap i (i + 1))) himg
  have hL : (MonoidAlgebra.single (Equiv.swap i (i + 1)) (1 : R)) (Equiv.swap i (i + 1)) = 1 :=
    Finsupp.single_eq_same
  have hR : (MonoidAlgebra.single (Equiv.swap j (j + 1)) (1 : R)) (Equiv.swap i (i + 1)) = 0 := by
    change (Finsupp.single (Equiv.swap j (j + 1)) (1 : R)) (Equiv.swap i (i + 1)) = 0
    rw [Finsupp.single_apply, if_neg hswap.symm]
  rw [hL, hR] at hcoeff
  exact (one_ne_zero : (1 : R) ≠ 0) hcoeff

/-- **Carrier 2b (`QOU.Hecke.BraidRelation` & `FarCommutativity`):** finite-strand generator
embedding into `QOU.SchurWeyl.Hecke R q qi (n - 1)`. -/
noncomputable def heckeGenEmbed (R : Type u) [CommRing R] (q qi : R) (n : ℕ)
    (g : QOU.Hecke.Generator n) : QOU.SchurWeyl.Hecke R q qi (n - 1) :=
  QOU.SchurWeyl.Hecke.σ R q qi (n - 1) g.idx

theorem hecke_gen_braid_relation (R : Type u) [CommRing R] (q qi : R) (n : ℕ) :
    QOU.Hecke.BraidRelation (heckeGenEmbed R q qi n) := by
  rintro ⟨i⟩ ⟨j⟩ hadj
  dsimp only [QOU.Hecke.Generator.adjacent] at hadj
  rcases hadj with h | h
  · have hjlt : j.1 < n - 1 := j.isLt
    have hi : i.1 + 1 < n - 1 := by omega
    have hj : j = ⟨i.1 + 1, hi⟩ := Fin.ext h.symm
    subst hj
    exact QOU.SchurWeyl.Hecke.σ_braid R q qi (n - 1) i hi
  · have hilt : i.1 < n - 1 := i.isLt
    have hj : j.1 + 1 < n - 1 := by omega
    have hi : i = ⟨j.1 + 1, hj⟩ := Fin.ext h.symm
    subst hi
    exact (QOU.SchurWeyl.Hecke.σ_braid R q qi (n - 1) j hj).symm

theorem hecke_gen_far_commutativity (R : Type u) [CommRing R] (q qi : R) (n : ℕ) :
    QOU.Hecke.FarCommutativity (heckeGenEmbed R q qi n) := by
  rintro ⟨i⟩ ⟨j⟩ ⟨hne, hnotadj⟩
  have hij_ne : i.1 ≠ j.1 := fun h => hne (congrArg QOU.Hecke.Generator.mk (Fin.ext h))
  have h1 : i.1 + 1 ≠ j.1 := fun h => hnotadj (Or.inl h)
  have h2 : j.1 + 1 ≠ i.1 := fun h => hnotadj (Or.inr h)
  rcases lt_or_gt_of_ne hij_ne with hlt | hgt
  · exact (QOU.SchurWeyl.Hecke.σ_commute R q qi (n - 1) j i (by omega)).symm
  · exact QOU.SchurWeyl.Hecke.σ_commute R q qi (n - 1) i j (by omega)

/-! ## §2. Semilinear Hecke Bar Endomorphism — `BarInvolution` (`[CommRing R]`) & `IsBar` -/

/-- Scalar-twist wrapper equipping a `K`-algebra `A` with the pullback `K`-algebra structure
along a ring endomorphism `τ : K →+* K`. -/
@[ext]
structure TwistAlg {K : Type*} [CommRing K] (τ : K →+* K) (A : Type*) where
  ofUntwist ::
  untwist : A

namespace TwistAlg

section RingPart

variable {K : Type*} [CommRing K] (τ : K →+* K) {A : Type*} [Ring A]

instance : Ring (TwistAlg τ A) where
  add x y := ⟨x.untwist + y.untwist⟩
  add_assoc x y z := TwistAlg.ext (add_assoc _ _ _)
  zero := ⟨0⟩
  zero_add x := TwistAlg.ext (zero_add _)
  add_zero x := TwistAlg.ext (add_zero _)
  nsmul n x := ⟨n • x.untwist⟩
  nsmul_zero x := TwistAlg.ext (zero_nsmul _)
  nsmul_succ n x := TwistAlg.ext (succ_nsmul _ _)
  neg x := ⟨-x.untwist⟩
  sub x y := ⟨x.untwist - y.untwist⟩
  sub_eq_add_neg x y := TwistAlg.ext (sub_eq_add_neg _ _)
  zsmul n x := ⟨n • x.untwist⟩
  zsmul_zero' x := TwistAlg.ext (zero_zsmul _)
  zsmul_succ' n x := TwistAlg.ext (SubNegMonoid.zsmul_succ' n _)
  zsmul_neg' n x := TwistAlg.ext (SubNegMonoid.zsmul_neg' n _)
  neg_add_cancel x := TwistAlg.ext (neg_add_cancel _)
  add_comm x y := TwistAlg.ext (add_comm _ _)
  mul x y := ⟨x.untwist * y.untwist⟩
  left_distrib x y z := TwistAlg.ext (mul_add _ _ _)
  right_distrib x y z := TwistAlg.ext (add_mul _ _ _)
  zero_mul x := TwistAlg.ext (zero_mul _)
  mul_zero x := TwistAlg.ext (mul_zero _)
  mul_assoc x y z := TwistAlg.ext (mul_assoc _ _ _)
  one := ⟨1⟩
  one_mul x := TwistAlg.ext (one_mul _)
  mul_one x := TwistAlg.ext (mul_one _)

@[simp] theorem untwist_add (x y : TwistAlg τ A) : (x + y).untwist = x.untwist + y.untwist := rfl
@[simp] theorem untwist_mul (x y : TwistAlg τ A) : (x * y).untwist = x.untwist * y.untwist := rfl
@[simp] theorem untwist_one : (1 : TwistAlg τ A).untwist = 1 := rfl
@[simp] theorem untwist_zero : (0 : TwistAlg τ A).untwist = 0 := rfl

end RingPart

section AlgPart

variable {K : Type*} [CommRing K] (τ : K →+* K) {A : Type*} [Ring A] [Algebra K A]

instance : Algebra K (TwistAlg τ A) where
  algebraMap :=
    { toFun := fun r => ⟨algebraMap K A (τ r)⟩
      map_one' := TwistAlg.ext (by simp)
      map_mul' := fun r s => TwistAlg.ext (by simp)
      map_zero' := TwistAlg.ext (by simp)
      map_add' := fun r s => TwistAlg.ext (by simp) }
  commutes' r x := TwistAlg.ext (Algebra.commutes (τ r) x.untwist)
  smul := fun r x => ⟨τ r • x.untwist⟩
  smul_def' r x := TwistAlg.ext (Algebra.smul_def (τ r) x.untwist)

@[simp] theorem untwist_smul (r : K) (x : TwistAlg τ A) :
    (r • x).untwist = τ r • x.untwist := rfl

end AlgPart

end TwistAlg

/-- Inverse generators `σInv_i` satisfy the inverse quadratic relation
`σInv_i² = (qi - q) • σInv_i + 1` whenever `q * qi = 1`. -/
theorem sigma_inv_quadratic {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (n : ℕ) (i : Fin n) :
    QOU.SchurWeyl.Hecke.σInv K q qi n i * QOU.SchurWeyl.Hecke.σInv K q qi n i =
      (qi - q) • QOU.SchurWeyl.Hecke.σInv K q qi n i + 1 := by
  have hq := QOU.SchurWeyl.Hecke.σ_quadratic_qou K q qi n hqi i
  calc QOU.SchurWeyl.Hecke.σInv K q qi n i * QOU.SchurWeyl.Hecke.σInv K q qi n i
      = QOU.SchurWeyl.Hecke.σ K q qi n i * QOU.SchurWeyl.Hecke.σ K q qi n i -
          (q - qi) • QOU.SchurWeyl.Hecke.σ K q qi n i -
          (q - qi) • QOU.SchurWeyl.Hecke.σ K q qi n i +
          ((q - qi) * (q - qi)) • 1 := by
        unfold QOU.SchurWeyl.Hecke.σInv
        simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, smul_sub,
          smul_smul]
        abel
    _ = ((q - qi) • QOU.SchurWeyl.Hecke.σ K q qi n i + 1) -
          (q - qi) • QOU.SchurWeyl.Hecke.σ K q qi n i -
          (q - qi) • QOU.SchurWeyl.Hecke.σ K q qi n i +
          ((q - qi) * (q - qi)) • 1 := by rw [hq]
    _ = -((q - qi) • QOU.SchurWeyl.Hecke.σ K q qi n i) +
          ((q - qi) * (q - qi)) • 1 + 1 := by abel
    _ = (qi - q) • QOU.SchurWeyl.Hecke.σInv K q qi n i + 1 := by
        unfold QOU.SchurWeyl.Hecke.σInv
        rw [smul_sub, smul_smul]
        have h1 : qi - q = -(q - qi) := by ring
        have h2 : (qi - q) * (q - qi) = -((q - qi) * (q - qi)) := by ring
        rw [h2, h1, neg_smul, neg_smul, sub_neg_eq_add]

/-- Inverse generators `σInv_i` satisfy the braid relation whenever `q * qi = 1`. -/
theorem sigma_inv_braid {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (n : ℕ) (i : Fin n) (hi : i.1 + 1 < n) :
    QOU.SchurWeyl.Hecke.σInv K q qi n i *
        QOU.SchurWeyl.Hecke.σInv K q qi n ⟨i.1 + 1, hi⟩ *
        QOU.SchurWeyl.Hecke.σInv K q qi n i =
      QOU.SchurWeyl.Hecke.σInv K q qi n ⟨i.1 + 1, hi⟩ *
        QOU.SchurWeyl.Hecke.σInv K q qi n i *
        QOU.SchurWeyl.Hecke.σInv K q qi n ⟨i.1 + 1, hi⟩ := by
  let u := QOU.SchurWeyl.Hecke.σUnit K q qi n hqi i
  let v := QOU.SchurWeyl.Hecke.σUnit K q qi n hqi ⟨i.1 + 1, hi⟩
  have hb : u * v * u = v * u * v :=
    Units.ext (QOU.SchurWeyl.Hecke.σ_braid K q qi n i hi)
  have hbi : (u * v * u)⁻¹ = (v * u * v)⁻¹ := congrArg Inv.inv hb
  simpa only [mul_inv_rev, mul_assoc, Units.val_mul] using congrArg Units.val hbi

/-- Inverse generators `σInv_i` far-commute whenever `q * qi = 1`. -/
theorem sigma_inv_commute {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (n : ℕ) (i j : Fin n) (hij : j.1 + 2 ≤ i.1) :
    QOU.SchurWeyl.Hecke.σInv K q qi n i * QOU.SchurWeyl.Hecke.σInv K q qi n j =
      QOU.SchurWeyl.Hecke.σInv K q qi n j * QOU.SchurWeyl.Hecke.σInv K q qi n i := by
  let u := QOU.SchurWeyl.Hecke.σUnit K q qi n hqi i
  let v := QOU.SchurWeyl.Hecke.σUnit K q qi n hqi j
  have hc : u * v = v * u := Units.ext (QOU.SchurWeyl.Hecke.σ_commute K q qi n i j hij)
  have hci : (v * u)⁻¹ = (u * v)⁻¹ := congrArg Inv.inv hc.symm
  simpa only [mul_inv_rev, Units.val_mul] using congrArg Units.val hci

/-- Lifted `K`-algebra map `Hecke K q qi n →ₐ[K] TwistAlg τ (Hecke K q qi n)` underlying the
`τ`-semilinear bar endomorphism. -/
noncomputable def heckeBarTwistAlgHom {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (τ : K →+* K) (hτq : τ q = qi) (hτqi : τ qi = q) (n : ℕ) :
    QOU.SchurWeyl.Hecke K q qi n →ₐ[K] TwistAlg τ (QOU.SchurWeyl.Hecke K q qi n) :=
  QOU.SchurWeyl.Hecke.lift K q qi n
    (fun i : Fin n =>
      (⟨QOU.SchurWeyl.Hecke.σInv K q qi n i⟩ : TwistAlg τ (QOU.SchurWeyl.Hecke K q qi n)))
    (fun i => TwistAlg.ext <| by
      simp only [TwistAlg.untwist_mul, TwistAlg.untwist_add, TwistAlg.untwist_smul,
        TwistAlg.untwist_one, map_sub, map_mul, hτq, hτqi]
      rw [mul_comm qi q, hqi, one_smul]
      exact sigma_inv_quadratic hqi n i)
    (fun i hi => TwistAlg.ext <| by
      simp only [TwistAlg.untwist_mul]
      exact sigma_inv_braid hqi n i hi)
    (fun i j hij => TwistAlg.ext <| by
      simp only [TwistAlg.untwist_mul]
      exact sigma_inv_commute hqi n i j hij)

/-- Constructive `τ`-semilinear bar ring endomorphism on `Hecke K q qi n` over any `[CommRing K]`
with `q * qi = 1`, `τ q = qi`, `τ qi = q`. -/
noncomputable def heckeBarRingHom {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (τ : K →+* K) (hτq : τ q = qi) (hτqi : τ qi = q) (n : ℕ) :
    QOU.SchurWeyl.Hecke K q qi n →+* QOU.SchurWeyl.Hecke K q qi n where
  toFun x := (heckeBarTwistAlgHom hqi τ hτq hτqi n x).untwist
  map_one' := congrArg TwistAlg.untwist (heckeBarTwistAlgHom hqi τ hτq hτqi n).map_one
  map_mul' x y := congrArg TwistAlg.untwist ((heckeBarTwistAlgHom hqi τ hτq hτqi n).map_mul x y)
  map_zero' := congrArg TwistAlg.untwist (heckeBarTwistAlgHom hqi τ hτq hτqi n).map_zero
  map_add' x y := congrArg TwistAlg.untwist ((heckeBarTwistAlgHom hqi τ hτq hτqi n).map_add x y)

theorem hecke_bar_ring_hom_scalar {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (τ : K →+* K) (hτq : τ q = qi) (hτqi : τ qi = q) (n : ℕ) (a : K) :
    heckeBarRingHom hqi τ hτq hτqi n (algebraMap K _ a) = algebraMap K _ (τ a) :=
  congrArg TwistAlg.untwist ((heckeBarTwistAlgHom hqi τ hτq hτqi n).commutes a)

@[simp]
theorem hecke_bar_ring_hom_sigma {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (τ : K →+* K) (hτq : τ q = qi) (hτqi : τ qi = q) (n : ℕ) (i : Fin n) :
    heckeBarRingHom hqi τ hτq hτqi n (QOU.SchurWeyl.Hecke.σ K q qi n i) =
      QOU.SchurWeyl.Hecke.σInv K q qi n i :=
  congrArg TwistAlg.untwist (QOU.SchurWeyl.Hecke.lift_σ K q qi n _ _ _ _ i)

theorem hecke_bar_ring_hom_smul {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (τ : K →+* K) (hτq : τ q = qi) (hτqi : τ qi = q) (n : ℕ)
    (a : K) (x : QOU.SchurWeyl.Hecke K q qi n) :
    heckeBarRingHom hqi τ hτq hτqi n (a • x) =
      τ a • heckeBarRingHom hqi τ hτq hτqi n x := by
  rw [Algebra.smul_def, map_mul, hecke_bar_ring_hom_scalar, ← Algebra.smul_def]

theorem hecke_bar_ring_hom_involutive {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (τ : K →+* K) (hτ : Function.Involutive τ) (hτq : τ q = qi) (hτqi : τ qi = q) (n : ℕ) :
    Function.Involutive (heckeBarRingHom hqi τ hτq hτqi n) := by
  set φ := heckeBarRingHom hqi τ hτq hτqi n
  let sqAlg : QOU.SchurWeyl.Hecke K q qi n →ₐ[K] QOU.SchurWeyl.Hecke K q qi n :=
    { toRingHom := φ.comp φ
      commutes' := fun r => by
        change φ (φ (algebraMap K _ r)) = algebraMap K _ r
        rw [hecke_bar_ring_hom_scalar, hecke_bar_ring_hom_scalar, hτ r] }
  have hsq : sqAlg = AlgHom.id K (QOU.SchurWeyl.Hecke K q qi n) := by
    apply QOU.SchurWeyl.Hecke.hom_ext
    intro i
    change φ (φ (QOU.SchurWeyl.Hecke.σ K q qi n i)) = QOU.SchurWeyl.Hecke.σ K q qi n i
    rw [hecke_bar_ring_hom_sigma]
    unfold QOU.SchurWeyl.Hecke.σInv
    rw [map_sub, hecke_bar_ring_hom_sigma, hecke_bar_ring_hom_smul, map_one, map_sub, hτq, hτqi]
    unfold QOU.SchurWeyl.Hecke.σInv
    have hneg : (qi - q) = -(q - qi) := by ring
    rw [hneg, neg_smul]
    abel
  intro x
  exact AlgHom.congr_fun hsq x

/-- **Carrier 3a (`BarInvolution` over `[CommRing R]`):** genuine Kazhdan–Lusztig bar involution
on `Hecke (LaurentPolynomial R) (T 1) (T (-1)) n` (`T 1 ↦ T (-1)`). -/
noncomputable def heckeLaurentBarInvolution (R : Type u) [CommRing R] (n : ℕ) :
    QOU.Mathlib.KL.BarInvolution (LaurentPolynomial R)
      (QOU.SchurWeyl.Hecke (LaurentPolynomial R) (LaurentPolynomial.T 1)
        (LaurentPolynomial.T (-1)) n) :=
  let hqi : (LaurentPolynomial.T 1 : LaurentPolynomial R) * LaurentPolynomial.T (-1) = 1 := by
    rw [← LaurentPolynomial.T_add]; simp
  let τ : LaurentPolynomial R →+* LaurentPolynomial R :=
    (LaurentPolynomial.invert (R := R)).toRingHom
  have hτq : τ (LaurentPolynomial.T 1 : LaurentPolynomial R) = LaurentPolynomial.T (-1) :=
    LaurentPolynomial.invert_T 1
  have hτqi : τ (LaurentPolynomial.T (-1) : LaurentPolynomial R) = LaurentPolynomial.T 1 := by
    change LaurentPolynomial.invert (LaurentPolynomial.T (-1) : LaurentPolynomial R) =
      LaurentPolynomial.T 1
    rw [LaurentPolynomial.invert_T, neg_neg]
  { barR := τ
    barR_invol := LaurentPolynomial.involutive_invert
    barM := (heckeBarRingHom hqi τ hτq hτqi n).toAddMonoidHom
    barM_invol := hecke_bar_ring_hom_involutive hqi τ LaurentPolynomial.involutive_invert
      hτq hτqi n
    barM_smul := hecke_bar_ring_hom_smul hqi τ hτq hτqi n }

/-- **Carrier 3b (`IsBar`):** constructive `IsBar q n τ` discharge for every `[Field K]`,
`q : K` (`q ≠ 0`), and ring endomorphism `τ : K →+* K` with `τ q = q⁻¹`. -/
noncomputable def heckeFieldBarEndo (K : Type u) [Field K] (q : K) (hq0 : q ≠ 0)
    (τ : K →+* K) (hτ : τ q = q⁻¹) (n : ℕ) :
    QOU.SchurWeyl.Hecke K q q⁻¹ n →+* QOU.SchurWeyl.Hecke K q q⁻¹ n :=
  heckeBarRingHom (mul_inv_cancel₀ hq0) τ hτ (by rw [map_inv₀, hτ, inv_inv]) n

theorem hecke_field_is_bar (K : Type u) [Field K] (q : K) (hq0 : q ≠ 0)
    (τ : K →+* K) (hτ : τ q = q⁻¹) (n : ℕ) :
    QOU.BraidKnot.CentralIdempotentInvolution.IsBar q n τ
      (heckeFieldBarEndo K q hq0 τ hτ n) where
  tau_q := hτ
  map_scalar := hecke_bar_ring_hom_scalar (mul_inv_cancel₀ hq0) τ hτ
    (by rw [map_inv₀, hτ, inv_inv]) n
  map_sigma := hecke_bar_ring_hom_sigma (mul_inv_cancel₀ hq0) τ hτ
    (by rw [map_inv₀, hτ, inv_inv]) n

/-- Concrete unconditional `ℚ` inhabitant of `IsBar` at `q = -1` (`n : ℕ`). -/
theorem hecke_rat_neg_one_is_bar (n : ℕ) :
    QOU.BraidKnot.CentralIdempotentInvolution.IsBar (-1 : ℚ) n (RingHom.id ℚ)
      (heckeFieldBarEndo ℚ (-1) (by norm_num) (RingHom.id ℚ) (by norm_num) n) :=
  hecke_field_is_bar ℚ (-1) (by norm_num) (RingHom.id ℚ) (by norm_num) n

/-! ## §3. General-`n` Ocneanu Markov Trace — `IsMarkov` (`[CommRing R]`) -/

section MarkovCarrier

open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

/-- **Carrier 4 (`IsMarkov`):** every `[CommRing R]` normalized `d`-color Ocneanu trace tower
(`q * qi = 1`, `1 ≤ d`, `qDimPoly q d * dinv = 1`) inhabits `QOU.Braiding.MarkovUniqueness.IsMarkov`
with Markov parameter `z = q ^ (2 * d - 1) * dinv`. -/
theorem ocneanu_tower_is_markov (R : Type u) [CommRing R] {q qi : R} (hqi : q * qi = 1)
    {d : ℕ} (hd : 1 ≤ d) {dinv : R} (hdinv : qDimPoly q d * dinv = 1) (n : ℕ) :
    QOU.Braiding.MarkovUniqueness.IsMarkov
      (Set.range (heckeEmbed R q qi n))
      (QOU.SchurWeyl.Hecke.σ R q qi (n + 1) (Fin.last n))
      (q ^ (2 * d - 1) * dinv)
      (normalizedOcneanuTrace R hqi d dinv (n + 1)) where
  tr_comm a b := (normalizedOcneanuTrace_axioms R hqi hd hdinv (n + 1) a b).2.1
  markov := by
    rintro _ ⟨x, rfl⟩
    rw [(normalizedOcneanuTrace_axioms R hqi hd hdinv n x 1).2.2.2.1,
      (normalizedOcneanuTrace_axioms R hqi hd hdinv n x 1).2.2.1]

/-- Unconditional `d = 1` (`dinv = 1`) specialization of `IsMarkov` over any `[CommRing R]`
with `q * qi = 1` (requiring no quantum-dimension localization). -/
theorem ocneanu_d1_is_markov (R : Type u) [CommRing R] {q qi : R} (hqi : q * qi = 1) (n : ℕ) :
    QOU.Braiding.MarkovUniqueness.IsMarkov
      (Set.range (heckeEmbed R q qi n))
      (QOU.SchurWeyl.Hecke.σ R q qi (n + 1) (Fin.last n))
      q
      (normalizedOcneanuTrace R hqi 1 1 (n + 1)) := by
  have hd1 : qDimPoly q 1 * (1 : R) = 1 := by
    unfold qDimPoly strandWeight
    simp
  simpa using ocneanu_tower_is_markov R hqi (by decide : 1 ≤ 1) hd1 n

end MarkovCarrier

/-! ## §4. Concrete Jimbo Schur–Weyl Morphisms — `JimboHom` (`[CommRing R]`) -/

section JimboCarrier

open CategoryTheory MonoidalCategory
open HeckeTemperleyLieb.HeckeBraidedMonoidalCategory

/-- **Carrier 5a (`JimboHom`):** identity morphism in `JimboHom R q d ⟨n⟩ ⟨n⟩`. -/
noncomputable def jimboIdHom (R : Type u) [CommRing R] (q : Rˣ) (d n : ℕ) :
    JimboHom R q d ⟨n⟩ ⟨n⟩ :=
  𝟙 (⟨n⟩ : JimboSchurWeylCat R q d)

/-- **Carrier 5b (`JimboHom`):** `(m, n)`-strand Jimbo `R`-matrix shuffle braiding morphism. -/
noncomputable def jimboBraidingHom (R : Type u) [CommRing R] (q : Rˣ) (d m n : ℕ) :
    JimboHom R q d ⟨m + n⟩ ⟨n + m⟩ :=
  (jimboBraidingIso R q d ⟨m⟩ ⟨n⟩).hom

/-- **Carrier 5c (`JimboHom`):** concrete 2-strand Jimbo `R`-matrix morphism on `(R^d)^{⊗ 2}`. -/
noncomputable def jimboRMatrixHom (R : Type u) [CommRing R] (q : Rˣ) (d : ℕ) :
    JimboHom R q d ⟨2⟩ ⟨2⟩ :=
  (tauJimboFunctor R q d).map (β_ (⟨1⟩ : HeckeCat R q) ⟨1⟩).hom

theorem jimbo_rmatrix_hom_to_end (R : Type u) [CommRing R] (q : Rˣ) (d : ℕ) :
    JimboHom.toEnd (jimboRMatrixHom R q d) = jimboAdj R q d 2 ⟨0, by decide⟩ :=
  tauJimbo_map_braiding_one_one R q d

/-- Non-vanishing of `jimboRMatrixHom` whenever `[Nontrivial R]` and `1 ≤ d`. -/
theorem jimbo_rmatrix_hom_ne_zero (R : Type u) [CommRing R] [Nontrivial R]
    (q : Rˣ) {d : ℕ} (hd : 1 ≤ d) :
    jimboRMatrixHom R q d ≠ 0 := by
  intro hzero
  have hiso := (jimboBraidingIso R q d ⟨1⟩ ⟨1⟩).hom_inv_id
  change jimboRMatrixHom R q d ≫ (jimboBraidingIso R q d ⟨1⟩ ⟨1⟩).inv = 𝟙 _ at hiso
  rw [hzero, Limits.zero_comp] at hiso
  have hop : (JimboHom.toFun (0 : JimboHom R q d ⟨2⟩ ⟨2⟩) rfl).val =
      (JimboHom.toFun (𝟙 (⟨2⟩ : JimboSchurWeylCat R q d)) rfl).val :=
    congrArg (fun f : JimboHom R q d ⟨2⟩ ⟨2⟩ => (JimboHom.toFun f rfl).val) hiso
  have hzero_op : (JimboHom.toFun (0 : JimboHom R q d ⟨2⟩ ⟨2⟩) rfl).val = 0 := rfl
  have hone_op : (JimboHom.toFun (𝟙 (⟨2⟩ : JimboSchurWeylCat R q d)) rfl).val = 1 := rfl
  rw [hzero_op, hone_op] at hop
  have hat := congrFun (LinearMap.congr_fun hop (fun _ => (1 : R))) (fun _ => ⟨0, hd⟩)
  exact zero_ne_one hat

end JimboCarrier

/-! ## §5. Superstandard Tableaux & `StandardYoungTableau` Bijection — `StandardTableau` -/

section TableauCarrier

open QOU.MathlibExt.QPartitionCombinatorics
open QOU.BraidKnot.Keystone

/-- Row-major lexicographic embedding `(r, c) ↦ toLex (r, c)` on `ℕ × ℕ`. -/
def rowLexEmb : (ℕ × ℕ) ↪ (ℕ ×ₗ ℕ) :=
  ⟨toLex, toLex.injective⟩

/-- Column-major lexicographic embedding `(r, c) ↦ toLex (c, r)` on `ℕ × ℕ`. -/
def colLexEmb : (ℕ × ℕ) ↪ (ℕ ×ₗ ℕ) :=
  ⟨fun p => toLex p.swap, fun _ _ h => Prod.swap_injective (toLex.injective h)⟩

/-- **Carrier 6a (`StandardTableau`):** row-superstandard Young tableau for **every** `l : Partition`
(filling rows left-to-right from top row to bottom row). -/
noncomputable def rowSuperstandardTableau (l : Partition) :
    StandardTableau l (cells l).card :=
  let s : Finset (ℕ ×ₗ ℕ) := (cells l).map rowLexEmb
  have hs : s.card = (cells l).card := Finset.card_map _
  let oiso : Fin (cells l).card ≃o {x // x ∈ s} := s.orderIsoOfFin hs
  let back : {x // x ∈ s} ≃ {c // c ∈ cells l} :=
    { toFun := fun x => ⟨ofLex x.1, by
        rcases Finset.mem_map.mp x.2 with ⟨c, hc, hceq⟩
        have : c = ofLex x.1 := by simpa [rowLexEmb] using congrArg ofLex hceq
        rwa [← this]⟩
      invFun := fun c => ⟨rowLexEmb c.1, Finset.mem_map.mpr ⟨c.1, c.2, rfl⟩⟩
      left_inv := fun x => Subtype.ext (by simp [rowLexEmb])
      right_inv := fun c => Subtype.ext (by simp [rowLexEmb]) }
  { toEquiv := oiso.toEquiv.trans back
    row_incr := fun i j hrow hcol => by
      rw [← oiso.lt_iff_lt, Subtype.mk_lt_mk]
      exact Prod.Lex.lt_iff.mpr (Or.inr ⟨hrow, hcol⟩)
    col_incr := fun i j _ hrow => by
      rw [← oiso.lt_iff_lt, Subtype.mk_lt_mk]
      exact Prod.Lex.lt_iff.mpr (Or.inl hrow) }

/-- **Carrier 6b (`StandardTableau`):** column-superstandard Young tableau for **every** `l : Partition`
(filling columns top-to-bottom from leftmost column to rightmost column). -/
noncomputable def colSuperstandardTableau (l : Partition) :
    StandardTableau l (cells l).card :=
  let s : Finset (ℕ ×ₗ ℕ) := (cells l).map colLexEmb
  have hs : s.card = (cells l).card := Finset.card_map _
  let oiso : Fin (cells l).card ≃o {x // x ∈ s} := s.orderIsoOfFin hs
  let back : {x // x ∈ s} ≃ {c // c ∈ cells l} :=
    { toFun := fun x => ⟨(ofLex x.1).swap, by
        rcases Finset.mem_map.mp x.2 with ⟨c, hc, hceq⟩
        have : c = (ofLex x.1).swap := by
          simpa [colLexEmb] using congrArg (Prod.swap ∘ ofLex) hceq
        rwa [← this]⟩
      invFun := fun c => ⟨colLexEmb c.1, Finset.mem_map.mpr ⟨c.1, c.2, rfl⟩⟩
      left_inv := fun x => Subtype.ext (by simp [colLexEmb])
      right_inv := fun c => Subtype.ext (by simp [colLexEmb]) }
  { toEquiv := oiso.toEquiv.trans back
    row_incr := fun i j _ hcol => by
      rw [← oiso.lt_iff_lt, Subtype.mk_lt_mk]
      exact Prod.Lex.lt_iff.mpr (Or.inl hcol)
    col_incr := fun i j hcol hrow => by
      rw [← oiso.lt_iff_lt, Subtype.mk_lt_mk]
      exact Prod.Lex.lt_iff.mpr (Or.inr ⟨hcol, hrow⟩) }

/-- Non-uniqueness / non-vacuity on hook partition `[2, 1]`: row-superstandard and
column-superstandard tableaux are distinct inhabitants of `StandardTableau [2, 1] 3`. -/
theorem row_ne_col_superstandard_two_one :
    rowSuperstandardTableau [2, 1] ≠ colSuperstandardTableau [2, 1] := by
  intro heq
  have hc01 : ((0, 1) : ℕ × ℕ) ∈ cells [2, 1] := by decide
  have hc10 : ((1, 0) : ℕ × ℕ) ∈ cells [2, 1] := by decide
  set TR := rowSuperstandardTableau [2, 1]
  set TC := colSuperstandardTableau [2, 1]
  have hR : TR.toEquiv.symm ⟨(0, 1), hc01⟩ < TR.toEquiv.symm ⟨(1, 0), hc10⟩ := by
    set a := TR.toEquiv.symm ⟨(0, 1), hc01⟩
    set b := TR.toEquiv.symm ⟨(1, 0), hc10⟩
    by_contra hnot
    rcases eq_or_lt_of_le (not_lt.mp hnot) with hab | hlt
    · have := congrArg TR.toEquiv hab
      simp only [a, b, Equiv.apply_symm_apply, Subtype.mk.injEq, Prod.mk.injEq] at this
      omega
    · let sR : Finset (ℕ ×ₗ ℕ) := (cells [2, 1]).map rowLexEmb
      let oR := sR.orderIsoOfFin (Finset.card_map rowLexEmb)
      have ha : oR a = ⟨rowLexEmb (0, 1), Finset.mem_map.mpr ⟨(0, 1), hc01, rfl⟩⟩ := by
        have hTRa : TR.toEquiv a = ⟨(0, 1), hc01⟩ := TR.toEquiv.apply_symm_apply _
        exact Subtype.ext (congrArg (rowLexEmb ∘ Subtype.val) hTRa)
      have hb : oR b = ⟨rowLexEmb (1, 0), Finset.mem_map.mpr ⟨(1, 0), hc10, rfl⟩⟩ := by
        have hTRb : TR.toEquiv b = ⟨(1, 0), hc10⟩ := TR.toEquiv.apply_symm_apply _
        exact Subtype.ext (congrArg (rowLexEmb ∘ Subtype.val) hTRb)
      have ho := oR.lt_iff_lt.mpr hlt
      rw [hb, ha, Subtype.mk_lt_mk] at ho
      rcases Prod.Lex.lt_iff.mp ho with h1 | ⟨h1, _⟩ <;> simp [rowLexEmb] at h1
  have hC : TC.toEquiv.symm ⟨(1, 0), hc10⟩ < TC.toEquiv.symm ⟨(0, 1), hc01⟩ := by
    set a := TC.toEquiv.symm ⟨(1, 0), hc10⟩
    set b := TC.toEquiv.symm ⟨(0, 1), hc01⟩
    by_contra hnot
    rcases eq_or_lt_of_le (not_lt.mp hnot) with hab | hlt
    · have := congrArg TC.toEquiv hab
      simp only [a, b, Equiv.apply_symm_apply, Subtype.mk.injEq, Prod.mk.injEq] at this
      omega
    · let sC : Finset (ℕ ×ₗ ℕ) := (cells [2, 1]).map colLexEmb
      let oC := sC.orderIsoOfFin (Finset.card_map colLexEmb)
      have ha : oC a = ⟨colLexEmb (1, 0), Finset.mem_map.mpr ⟨(1, 0), hc10, rfl⟩⟩ := by
        have hTCa : TC.toEquiv a = ⟨(1, 0), hc10⟩ := TC.toEquiv.apply_symm_apply _
        exact Subtype.ext (congrArg (colLexEmb ∘ Subtype.val) hTCa)
      have hb : oC b = ⟨colLexEmb (0, 1), Finset.mem_map.mpr ⟨(0, 1), hc01, rfl⟩⟩ := by
        have hTCb : TC.toEquiv b = ⟨(0, 1), hc01⟩ := TC.toEquiv.apply_symm_apply _
        exact Subtype.ext (congrArg (colLexEmb ∘ Subtype.val) hTCb)
      have ho := oC.lt_iff_lt.mpr hlt
      rw [hb, ha, Subtype.mk_lt_mk] at ho
      rcases Prod.Lex.lt_iff.mp ho with h1 | ⟨h1, _⟩ <;> simp [colLexEmb] at h1
  have hTR_eq_TC : TR = TC := heq
  rw [hTR_eq_TC] at hR
  exact lt_asymm hR hC

/-- **Carrier 6c (`StandardTableau ≃ StandardYoungTableau`):** explicit two-sided bijection
between `QOU.BraidKnot.Keystone.StandardTableau l μ.cells.card` (`0`-indexed `Fin n`) and
`QOU.Mathlib.StandardYoungTableau μ` (`1`-indexed `SemistandardYoungTableau`) whenever
`cells l = μ.cells`. -/
noncomputable def standardTableauEquivSYT {l : Partition} {μ : YoungDiagram}
    (hcells : cells l = μ.cells) :
    StandardTableau l μ.cells.card ≃ QOU.Mathlib.StandardYoungTableau μ where
  toFun T :=
    { toSsyt :=
        { entry := fun i j =>
            if h : (i, j) ∈ cells l then (T.toEquiv.symm ⟨(i, j), h⟩).1 + 1 else 0
          row_weak' := fun {i j1 j2} hlt hmem2 => by
            have hmem1 : (i, j1) ∈ μ := μ.up_left_mem (le_refl i) hlt.le hmem2
            have hc1 : (i, j1) ∈ cells l := hcells.symm ▸ (YoungDiagram.mem_cells _).mpr hmem1
            have hc2 : (i, j2) ∈ cells l := hcells.symm ▸ (YoungDiagram.mem_cells _).mpr hmem2
            simp only [hc1, hc2, ↓reduceDIte]
            have hidx := T.row_incr (T.toEquiv.symm ⟨(i, j1), hc1⟩)
              (T.toEquiv.symm ⟨(i, j2), hc2⟩)
              (by simp) (by simp [hlt])
            exact Nat.succ_le_succ hidx.le
          col_strict' := fun {i1 i2 j} hlt hmem2 => by
            have hmem1 : (i1, j) ∈ μ := μ.up_left_mem hlt.le (le_refl j) hmem2
            have hc1 : (i1, j) ∈ cells l := hcells.symm ▸ (YoungDiagram.mem_cells _).mpr hmem1
            have hc2 : (i2, j) ∈ cells l := hcells.symm ▸ (YoungDiagram.mem_cells _).mpr hmem2
            simp only [hc1, hc2, ↓reduceDIte]
            have hidx := T.col_incr (T.toEquiv.symm ⟨(i1, j), hc1⟩)
              (T.toEquiv.symm ⟨(i2, j), hc2⟩)
              (by simp) (by simp [hlt])
            exact Nat.succ_lt_succ hidx
          zeros' := fun {i j} hnot => by
            have hc : (i, j) ∉ cells l := by
              rw [hcells, YoungDiagram.mem_cells]
              exact hnot
            simp [hc] }
      bijOn := by
        refine ⟨?_, ?_, ?_⟩
        · intro c hc
          have hcl : c ∈ cells l := hcells.symm ▸ hc
          simp only [hcl, ↓reduceDIte, Set.mem_Icc]
          have hlt := (T.toEquiv.symm ⟨c, hcl⟩).2
          omega
        · intro c₁ hc₁ c₂ hc₂ heq
          have hcl₁ : c₁ ∈ cells l := hcells.symm ▸ hc₁
          have hcl₂ : c₂ ∈ cells l := hcells.symm ▸ hc₂
          simp only [hcl₁, hcl₂, ↓reduceDIte] at heq
          have hfin : T.toEquiv.symm ⟨c₁, hcl₁⟩ = T.toEquiv.symm ⟨c₂, hcl₂⟩ :=
            Fin.ext (Nat.succ.inj heq)
          exact congrArg Subtype.val (T.toEquiv.symm.injective hfin)
        · intro m hm
          rcases Set.mem_Icc.mp hm with ⟨hm1, hmn⟩
          let idx : Fin μ.cells.card := ⟨m - 1, by omega⟩
          let cell := T.toEquiv idx
          refine ⟨cell.1, ?_, ?_⟩
          · rw [Finset.mem_coe, ← hcells]
            exact cell.2
          · simp only [cell.2, ↓reduceDIte]
            have hsymm : T.toEquiv.symm cell = idx := T.toEquiv.symm_apply_apply idx
            rw [hsymm]
            dsimp [idx]
            omega }
  invFun S :=
    let eBij : {c // c ∈ (μ.cells : Set (ℕ × ℕ))} ≃ {m // m ∈ Set.Icc 1 μ.cells.card} :=
      S.bijOn.equiv
    let eFin : {m // m ∈ Set.Icc 1 μ.cells.card} ≃ Fin μ.cells.card :=
      { toFun := fun m => ⟨m.1 - 1, by have := m.2.1; have := m.2.2; omega⟩
        invFun := fun k => ⟨k.1 + 1, ⟨by omega, by omega⟩⟩
        left_inv := fun m => Subtype.ext (by have := m.2.1; dsimp; omega)
        right_inv := fun k => Fin.ext (by simp) }
    let eCells : {c // c ∈ cells l} ≃ {c // c ∈ (μ.cells : Set (ℕ × ℕ))} :=
      { toFun := fun c => ⟨c.1, Finset.mem_coe.mpr (hcells ▸ c.2)⟩
        invFun := fun c => ⟨c.1, hcells.symm ▸ Finset.mem_coe.mp c.2⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    let invEq : {c // c ∈ cells l} ≃ Fin μ.cells.card := (eCells.trans eBij).trans eFin
    { toEquiv := invEq.symm
      row_incr := fun i j hrow hcol => by
        set ci := invEq.symm i
        set cj := invEq.symm j
        have hcj_mu : (cj.1.1, cj.1.2) ∈ μ :=
          (YoungDiagram.mem_cells _).mp (hcells ▸ cj.2)
        have hcj_eq : (ci.1.1, cj.1.2) ∈ μ := hrow ▸ hcj_mu
        have hstrict := S.row_strict hcol hcj_eq
        have hi_entry : S.entry ci.1.1 ci.1.2 = i.1 + 1 := by
          have h := invEq.apply_symm_apply i
          have h1 : (eBij (eCells ci)).1 - 1 = i.1 := congrArg Fin.val h
          have hge : 1 ≤ (eBij (eCells ci)).1 := (eBij (eCells ci)).2.1
          change (eBij (eCells ci)).1 = i.1 + 1
          omega
        have hj_entry : S.entry cj.1.1 cj.1.2 = j.1 + 1 := by
          have h := invEq.apply_symm_apply j
          have h1 : (eBij (eCells cj)).1 - 1 = j.1 := congrArg Fin.val h
          have hge : 1 ≤ (eBij (eCells cj)).1 := (eBij (eCells cj)).2.1
          change (eBij (eCells cj)).1 = j.1 + 1
          omega
        rw [← hrow] at hj_entry
        rw [hi_entry, hj_entry] at hstrict
        exact Fin.lt_def.mpr (by omega)
      col_incr := fun i j hcol hrow => by
        set ci := invEq.symm i
        set cj := invEq.symm j
        have hcj_mu : (cj.1.1, cj.1.2) ∈ μ :=
          (YoungDiagram.mem_cells _).mp (hcells ▸ cj.2)
        have hcj_eq : (cj.1.1, ci.1.2) ∈ μ := hcol ▸ hcj_mu
        have hstrict : S.entry ci.1.1 ci.1.2 < S.entry cj.1.1 ci.1.2 :=
          S.toSsyt.col_strict hrow hcj_eq
        have hi_entry : S.entry ci.1.1 ci.1.2 = i.1 + 1 := by
          have h := invEq.apply_symm_apply i
          have h1 : (eBij (eCells ci)).1 - 1 = i.1 := congrArg Fin.val h
          have hge : 1 ≤ (eBij (eCells ci)).1 := (eBij (eCells ci)).2.1
          change (eBij (eCells ci)).1 = i.1 + 1
          omega
        have hj_entry : S.entry cj.1.1 cj.1.2 = j.1 + 1 := by
          have h := invEq.apply_symm_apply j
          have h1 : (eBij (eCells cj)).1 - 1 = j.1 := congrArg Fin.val h
          have hge : 1 ≤ (eBij (eCells cj)).1 := (eBij (eCells cj)).2.1
          change (eBij (eCells cj)).1 = j.1 + 1
          omega
        rw [← hcol] at hj_entry
        rw [hi_entry, hj_entry] at hstrict
        exact Fin.lt_def.mpr (by omega) }
  left_inv T := by
    cases T with | mk e hr hc =>
    dsimp only
    congr 1
    apply Equiv.symm_bijective.injective
    ext c
    simp [Set.BijOn.equiv]
  right_inv S := by
    apply QOU.Mathlib.StandardYoungTableau.encode_injective
    ext ⟨c, hc⟩
    have hcl : c ∈ cells l := hcells.symm ▸ hc
    simp only [QOU.Mathlib.StandardYoungTableau.encode, QOU.Mathlib.StandardYoungTableau.entry,
      hcl, ↓reduceDIte, Equiv.symm_symm]
    have hge : 1 ≤ S.toSsyt.entry c.1 c.2 :=
      (S.mapsTo_cells (Finset.mem_coe.mpr hc)).1
    change (S.toSsyt.entry c.1 c.2 - 1) + 1 = S.toSsyt.entry c.1 c.2
    omega

end TableauCarrier

/-! ## §6. Constructive Kazhdan–Lusztig Bases $C'_w$ on $H_2(v)$ & $H_3(v)$ — `KLBasis` -/

section KLBasisCarrier

open QOU.Mathlib.KL

/-! ### §6A. Rank-2 Kazhdan–Lusztig Basis on $H_2(v)$ (`W = Equiv.Perm (Fin 2)`) -/

/-- Free rank-2 `LaurentPolynomial R`-module underlying $H_2(v)$ indexed by `Equiv.Perm (Fin 2)`. -/
abbrev H2KLModule (R : Type) [CommRing R] : Type :=
  Equiv.Perm (Fin 2) → LaurentPolynomial R

/-- Simple transposition `s₁ = swap 0 1 ∈ S₂`. -/
def perm2S1 : Equiv.Perm (Fin 2) := Equiv.swap 0 1

theorem perm2_cases (w : Equiv.Perm (Fin 2)) : w = 1 ∨ w = perm2S1 := by
  fin_cases w <;> decide

/-- Exact Hecke bar involution on `H2KLModule R`:
`v ↦ v⁻¹`, `H_1 ↦ H_1`, `H_{s₁} ↦ H_{s₁} - (v - v⁻¹) H_1`. -/
noncomputable def h2BarMap (R : Type) [CommRing R] :
    H2KLModule R →+ H2KLModule R where
  toFun f w :=
    let bar := LaurentPolynomial.invert (R := R)
    let δ : LaurentPolynomial R := LaurentPolynomial.T 1 - LaurentPolynomial.T (-1)
    if w = 1 then
      bar (f 1) - δ * bar (f perm2S1)
    else
      bar (f perm2S1)
  map_zero' := by
    funext w
    simp only [Pi.zero_apply, map_zero, mul_zero, sub_zero, ite_self]
  map_add' f g := by
    funext w
    simp only [Pi.add_apply]
    by_cases hw : w = 1
    · simp only [hw, ↓reduceIte, map_add]; ring
    · simp only [hw, ↓reduceIte, map_add]

theorem h2_bar_map_involutive (R : Type) [CommRing R] :
    Function.Involutive (h2BarMap R) := by
  intro f
  funext w
  have hs1 : perm2S1 ≠ (1 : Equiv.Perm (Fin 2)) := by decide
  have hbar := LaurentPolynomial.involutive_invert (R := R)
  rcases perm2_cases w with rfl | rfl
  · simp only [h2BarMap, AddMonoidHom.coe_mk, ZeroHom.coe_mk, ↓reduceIte, hs1,
      map_sub, map_mul, LaurentPolynomial.invert_T, hbar (f 1), hbar (f perm2S1)]
    ring
  · simp only [h2BarMap, AddMonoidHom.coe_mk, ZeroHom.coe_mk, hs1, ↓reduceIte,
      hbar (f perm2S1)]

/-- `BarInvolution` structure on `H2KLModule R` over `LaurentPolynomial R`. -/
noncomputable def h2KLBarInvolution (R : Type) [CommRing R] :
    BarInvolution (LaurentPolynomial R) (H2KLModule R) where
  barR := (LaurentPolynomial.invert (R := R)).toRingHom
  barR_invol := LaurentPolynomial.involutive_invert
  barM := h2BarMap R
  barM_invol := h2_bar_map_involutive R
  barM_smul r f := by
    funext w
    have hs1 : perm2S1 ≠ (1 : Equiv.Perm (Fin 2)) := by decide
    rcases perm2_cases w with rfl | rfl
    · simp only [h2BarMap, AddMonoidHom.coe_mk, ZeroHom.coe_mk, ↓reduceIte,
        Pi.smul_apply, smul_eq_mul, map_mul]
      change LaurentPolynomial.invert r * LaurentPolynomial.invert (f 1) -
          (LaurentPolynomial.T 1 - LaurentPolynomial.T (-1)) *
            (LaurentPolynomial.invert r * LaurentPolynomial.invert (f perm2S1)) =
        LaurentPolynomial.invert r *
          (LaurentPolynomial.invert (f 1) -
            (LaurentPolynomial.T 1 - LaurentPolynomial.T (-1)) *
              LaurentPolynomial.invert (f perm2S1))
      ring
    · simp only [h2BarMap, AddMonoidHom.coe_mk, ZeroHom.coe_mk, hs1, ↓reduceIte,
        Pi.smul_apply, smul_eq_mul, map_mul]
      rfl

/-- Unitriangular coordinate equivalence mapping `H2KLModule R` (`H_w` coordinates) to
Kazhdan–Lusztig `C'_w` coordinates (`C'_1 = H_1`, `C'_{s₁} = H_{s₁} + v⁻¹ H_1`). -/
noncomputable def h2KLCoordEquiv (R : Type) [CommRing R] :
    H2KLModule R ≃ₗ[LaurentPolynomial R] (Equiv.Perm (Fin 2) → LaurentPolynomial R) where
  toFun f w :=
    if w = 1 then f 1 - LaurentPolynomial.T (-1) * f perm2S1 else f perm2S1
  map_add' f g := by
    funext w
    simp only [Pi.add_apply]
    split_ifs <;> ring
  map_smul' r f := by
    funext w
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring
  invFun c w :=
    if w = 1 then c 1 + LaurentPolynomial.T (-1) * c perm2S1 else c perm2S1
  left_inv f := by
    funext w
    have hs1 : perm2S1 ≠ (1 : Equiv.Perm (Fin 2)) := by decide
    rcases perm2_cases w with rfl | rfl <;> simp [hs1]
  right_inv c := by
    funext w
    have hs1 : perm2S1 ≠ (1 : Equiv.Perm (Fin 2)) := by decide
    rcases perm2_cases w with rfl | rfl <;> simp [hs1]

/-- **Carrier 7a (`KLBasis` on $H_2(v)$):** constructive `[CommRing R]` Kazhdan–Lusztig basis
`{C'_1 = H_1, C'_{s₁} = H_{s₁} + v⁻¹ H_1}` on `H2KLModule R`. -/
noncomputable def h2KLBasis (R : Type) [CommRing R] :
    KLBasis (Equiv.Perm (Fin 2)) (LaurentPolynomial R) (H2KLModule R)
      (h2KLBarInvolution R) where
  basis := Module.Basis.ofEquivFun (h2KLCoordEquiv R)
  bar_invariant w := by
    have hb : (Module.Basis.ofEquivFun (h2KLCoordEquiv R)) w =
        (h2KLCoordEquiv R).symm (Pi.single w 1) :=
      congrFun (Module.Basis.coe_ofEquivFun (h2KLCoordEquiv R)) w
    rw [hb]
    have hs1 : perm2S1 ≠ (1 : Equiv.Perm (Fin 2)) := by decide
    funext u
    rcases perm2_cases w with rfl | rfl <;> rcases perm2_cases u with rfl | rfl <;>
      simp only [h2KLBarInvolution, h2BarMap, h2KLCoordEquiv, LinearEquiv.coe_symm_mk,
        AddMonoidHom.coe_mk, ZeroHom.coe_mk, ↓reduceIte, hs1,
        Pi.single_eq_same, Pi.single_eq_of_ne hs1, Pi.single_eq_of_ne hs1.symm,
        map_add, map_mul, map_one, map_zero, LaurentPolynomial.invert_T] <;>
      ring

/-! ### §6B. Rank-6 Kazhdan–Lusztig Basis on $H_3(v)$ (`W = Equiv.Perm (Fin 3)`) -/

/-- Free rank-6 `LaurentPolynomial R`-module underlying $H_3(v)$ indexed by `Equiv.Perm (Fin 3)`. -/
abbrev H3KLModule (R : Type) [CommRing R] : Type :=
  Equiv.Perm (Fin 3) → LaurentPolynomial R

/-- The 6 elements of `S₃ = Equiv.Perm (Fin 3)` by Coxeter reduced expressions. -/
def perm3Id : Equiv.Perm (Fin 3) := 1
def perm3S1 : Equiv.Perm (Fin 3) := Equiv.swap 0 1
def perm3S2 : Equiv.Perm (Fin 3) := Equiv.swap 1 2
def perm3S12 : Equiv.Perm (Fin 3) := perm3S1 * perm3S2
def perm3S21 : Equiv.Perm (Fin 3) := perm3S2 * perm3S1
def perm3W0 : Equiv.Perm (Fin 3) := perm3S1 * perm3S2 * perm3S1

/-- Exhaustive 6-element index tag `Equiv.Perm (Fin 3) ≃ Fin 6`. -/
def perm3Tag (w : Equiv.Perm (Fin 3)) : Fin 6 :=
  if w = perm3Id then 0
  else if w = perm3S1 then 1
  else if w = perm3S2 then 2
  else if w = perm3S12 then 3
  else if w = perm3S21 then 4
  else 5

def perm3OfTag : Fin 6 → Equiv.Perm (Fin 3)
  | 0 => perm3Id
  | 1 => perm3S1
  | 2 => perm3S2
  | 3 => perm3S12
  | 4 => perm3S21
  | 5 => perm3W0

theorem perm3_tag_left_inv (w : Equiv.Perm (Fin 3)) :
    perm3OfTag (perm3Tag w) = w := by
  fin_cases w <;> decide

theorem perm3_tag_right_inv (k : Fin 6) :
    perm3Tag (perm3OfTag k) = k := by
  fin_cases k <;> decide

/-- Eliminator on `Fin 6` producing literal `0, 1, 2, 3, 4, 5 : Fin 6` goals (rather than `Fin.mk`). -/
theorem fin6_cases (P : Fin 6 → Prop)
    (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) (h4 : P 4) (h5 : P 5) :
    ∀ k : Fin 6, P k := by
  intro k
  fin_cases k
  · exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4
  · exact h5

/-- Coordinate-level bar formula indexed by `k : Fin 6` (decoupled from `perm3Tag` so `fin_cases`
never unfolds `Perm (Fin 3)` equality). -/
noncomputable def h3BarByTag (R : Type) [CommRing R] (f : H3KLModule R) :
    Fin 6 → LaurentPolynomial R :=
  let bar := LaurentPolynomial.invert (R := R)
  let δ : LaurentPolynomial R := LaurentPolynomial.T 1 - LaurentPolynomial.T (-1)
  let b0 := bar (f perm3Id)
  let b1 := bar (f perm3S1)
  let b2 := bar (f perm3S2)
  let b12 := bar (f perm3S12)
  let b21 := bar (f perm3S21)
  let b3 := bar (f perm3W0)
  fun k =>
    match k with
    | 0 => b0 - δ * (b1 + b2) + δ ^ 2 * (b12 + b21) - (δ + δ ^ 3) * b3
    | 1 => b1 - δ * (b12 + b21) + δ ^ 2 * b3
    | 2 => b2 - δ * (b12 + b21) + δ ^ 2 * b3
    | 3 => b12 - δ * b3
    | 4 => b21 - δ * b3
    | 5 => b3

/-- Exact Hecke bar involution on `H3KLModule R` in the `H_w` basis (`H_w ↦ H_{w⁻¹}⁻¹`). -/
noncomputable def h3BarMap (R : Type) [CommRing R] :
    H3KLModule R →+ H3KLModule R where
  toFun f w := h3BarByTag R f (perm3Tag w)
  map_zero' := by
    funext w
    suffices ∀ k : Fin 6, h3BarByTag R 0 k = 0 from this (perm3Tag w)
    intro k
    fin_cases k <;> simp [h3BarByTag]
  map_add' f g := by
    funext w
    suffices ∀ k : Fin 6, h3BarByTag R (f + g) k = h3BarByTag R f k + h3BarByTag R g k from
      this (perm3Tag w)
    intro k
    fin_cases k <;> simp only [h3BarByTag, Pi.add_apply, map_add] <;> ring

theorem h3_bar_map_involutive (R : Type) [CommRing R] :
    Function.Involutive (h3BarMap R) := by
  intro f
  funext w
  rw [← perm3_tag_left_inv w]
  suffices ∀ k : Fin 6, h3BarMap R (h3BarMap R f) (perm3OfTag k) = f (perm3OfTag k) from
    this (perm3Tag w)
  have hbar := LaurentPolynomial.involutive_invert (R := R)
  have ht0 : perm3Tag perm3Id = 0 := perm3_tag_right_inv 0
  have ht1 : perm3Tag perm3S1 = 1 := perm3_tag_right_inv 1
  have ht2 : perm3Tag perm3S2 = 2 := perm3_tag_right_inv 2
  have ht3 : perm3Tag perm3S12 = 3 := perm3_tag_right_inv 3
  have ht4 : perm3Tag perm3S21 = 4 := perm3_tag_right_inv 4
  have ht5 : perm3Tag perm3W0 = 5 := perm3_tag_right_inv 5
  intro k
  change h3BarByTag R (fun u => h3BarByTag R f (perm3Tag u)) (perm3Tag (perm3OfTag k)) =
    f (perm3OfTag k)
  rw [perm3_tag_right_inv k]
  fin_cases k <;>
    simp only [perm3OfTag, h3BarByTag, ht0, ht1, ht2, ht3, ht4, ht5,
      map_sub, map_add, map_mul, map_pow, LaurentPolynomial.invert_T,
      hbar (f perm3Id), hbar (f perm3S1), hbar (f perm3S2),
      hbar (f perm3S12), hbar (f perm3S21), hbar (f perm3W0)] <;>
    ring

/-- `BarInvolution` structure on `H3KLModule R` over `LaurentPolynomial R`. -/
noncomputable def h3KLBarInvolution (R : Type) [CommRing R] :
    BarInvolution (LaurentPolynomial R) (H3KLModule R) where
  barR := (LaurentPolynomial.invert (R := R)).toRingHom
  barR_invol := LaurentPolynomial.involutive_invert
  barM := h3BarMap R
  barM_invol := h3_bar_map_involutive R
  barM_smul r f := by
    funext w
    suffices ∀ k : Fin 6,
        h3BarByTag R (r • f) k = LaurentPolynomial.invert r * h3BarByTag R f k from
      this (perm3Tag w)
    intro k
    fin_cases k <;>
      simp only [h3BarByTag, Pi.smul_apply, smul_eq_mul, map_mul] <;>
      ring

/-- Forward Eulerian Möbius transition `H_w ↦ C'_w` indexed by `Fin 6`. -/
noncomputable def h3ToKLByTag (R : Type) [CommRing R] (f : H3KLModule R) :
    Fin 6 → LaurentPolynomial R :=
  let vi : LaurentPolynomial R := LaurentPolynomial.T (-1)
  let f0 := f perm3Id
  let f1 := f perm3S1
  let f2 := f perm3S2
  let f12 := f perm3S12
  let f21 := f perm3S21
  let f3 := f perm3W0
  fun k =>
    match k with
    | 0 => f0 - vi * (f1 + f2) + vi ^ 2 * (f12 + f21) - vi ^ 3 * f3
    | 1 => f1 - vi * (f12 + f21) + vi ^ 2 * f3
    | 2 => f2 - vi * (f12 + f21) + vi ^ 2 * f3
    | 3 => f12 - vi * f3
    | 4 => f21 - vi * f3
    | 5 => f3

/-- Inverse transition `C'_w ↦ H_w` (`C'_w = ∑_{y ≤ w} v^{ℓ(y) - ℓ(w)} H_y`) on `Fin 6` coordinates. -/
noncomputable def h3FromKLFin (R : Type) [CommRing R]
    (c : Fin 6 → LaurentPolynomial R) : Fin 6 → LaurentPolynomial R :=
  let vi : LaurentPolynomial R := LaurentPolynomial.T (-1)
  fun k =>
    match k with
    | 0 => c 0 + vi * (c 1 + c 2) + vi ^ 2 * (c 3 + c 4) + vi ^ 3 * c 5
    | 1 => c 1 + vi * (c 3 + c 4) + vi ^ 2 * c 5
    | 2 => c 2 + vi * (c 3 + c 4) + vi ^ 2 * c 5
    | 3 => c 3 + vi * c 5
    | 4 => c 4 + vi * c 5
    | 5 => c 5

/-- Equivalence `Equiv.Perm (Fin 3) ≃ Fin 6`. -/
def perm3EquivFin6 : Equiv.Perm (Fin 3) ≃ Fin 6 where
  toFun := perm3Tag
  invFun := perm3OfTag
  left_inv := perm3_tag_left_inv
  right_inv := perm3_tag_right_inv

/-- Unitriangular Eulerian Möbius equivalence between `H3KLModule R` and `Fin 6 → LaurentPolynomial R`
Kazhdan–Lusztig `C'` coordinates. -/
noncomputable def h3TagCoordEquiv (R : Type) [CommRing R] :
    H3KLModule R ≃ₗ[LaurentPolynomial R] (Fin 6 → LaurentPolynomial R) where
  toFun f := h3ToKLByTag R f
  map_add' f g := by
    funext k
    fin_cases k <;> simp only [h3ToKLByTag, Pi.add_apply] <;> ring
  map_smul' r f := by
    funext k
    fin_cases k <;> simp only [h3ToKLByTag, Pi.smul_apply, smul_eq_mul, RingHom.id_apply] <;> ring
  invFun c w := h3FromKLFin R c (perm3Tag w)
  left_inv f := by
    funext w
    rw [← perm3_tag_left_inv w]
    suffices ∀ k : Fin 6, h3FromKLFin R (h3ToKLByTag R f) k = f (perm3OfTag k) by
      simpa only [perm3_tag_right_inv] using this (perm3Tag w)
    intro k
    fin_cases k <;> simp only [h3FromKLFin, h3ToKLByTag, perm3OfTag] <;> ring
  right_inv c := by
    have ht0 : perm3Tag perm3Id = 0 := perm3_tag_right_inv 0
    have ht1 : perm3Tag perm3S1 = 1 := perm3_tag_right_inv 1
    have ht2 : perm3Tag perm3S2 = 2 := perm3_tag_right_inv 2
    have ht3 : perm3Tag perm3S12 = 3 := perm3_tag_right_inv 3
    have ht4 : perm3Tag perm3S21 = 4 := perm3_tag_right_inv 4
    have ht5 : perm3Tag perm3W0 = 5 := perm3_tag_right_inv 5
    funext k
    revert k
    refine fin6_cases _ ?_ ?_ ?_ ?_ ?_ ?_ <;>
      simp only [h3ToKLByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5] <;>
      ring

/-- Helper cancelling `(T 1 * T (-1))` in `LaurentPolynomial R`. -/
theorem laurent_t1_mul_tneg1 (R : Type) [CommRing R] :
    (LaurentPolynomial.T 1 : LaurentPolynomial R) * LaurentPolynomial.T (-1) = 1 := by
  rw [← LaurentPolynomial.T_add]; simp

theorem laurent_eq_of_sub_factor {R : Type} [CommRing R]
    {x y c : LaurentPolynomial R}
    (h : x - y = c * ((LaurentPolynomial.T 1 : LaurentPolynomial R) *
      LaurentPolynomial.T (-1) - 1)) :
    x = y := by
  rw [laurent_t1_mul_tneg1 R, sub_self, mul_zero] at h
  exact sub_eq_zero.mp h

set_option linter.unusedSimpArgs false in
theorem h3_kl_bar_invariant_tag (R : Type) [CommRing R] :
    ∀ kw ku : Fin 6,
      h3BarByTag R (fun z => h3FromKLFin R (Pi.single kw 1) (perm3Tag z)) ku =
        h3FromKLFin R (Pi.single kw 1) ku := by
  have ht0 : perm3Tag perm3Id = 0 := perm3_tag_right_inv 0
  have ht1 : perm3Tag perm3S1 = 1 := perm3_tag_right_inv 1
  have ht2 : perm3Tag perm3S2 = 2 := perm3_tag_right_inv 2
  have ht3 : perm3Tag perm3S12 = 3 := perm3_tag_right_inv 3
  have ht4 : perm3Tag perm3S21 = 4 := perm3_tag_right_inv 4
  have ht5 : perm3Tag perm3W0 = 5 := perm3_tag_right_inv 5
  refine fin6_cases _ ?_ ?_ ?_ ?_ ?_ ?_
  · refine fin6_cases _ ?_ ?_ ?_ ?_ ?_ ?_ <;>
      (simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring)
  · refine fin6_cases _ ?_ ?_ ?_ ?_ ?_ ?_ <;>
      (simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring)
  · refine fin6_cases _ ?_ ?_ ?_ ?_ ?_ ?_ <;>
      (simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring)
  · refine fin6_cases _ ?_ ?_ ?_ ?_ ?_ ?_ <;>
      (simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring)
  · refine fin6_cases _ ?_ ?_ ?_ ?_ ?_ ?_ <;>
      (simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring)
  · refine fin6_cases _ ?_ ?_ ?_ ?_ ?_ ?_
    · simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]
      exact laurent_eq_of_sub_factor
        (c := LaurentPolynomial.T 1 - LaurentPolynomial.T (-1)) (by ring)
    · simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring
    · simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring
    · simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring
    · simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring
    · simp only [h3BarByTag, h3FromKLFin, ht0, ht1, ht2, ht3, ht4, ht5,
        Pi.single_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        map_add, map_mul, map_pow, map_one, map_zero, LaurentPolynomial.invert_T]; try ring

/-- **Carrier 7b (`KLBasis` on $H_3(v)$):** constructive `[CommRing R]` rank-6 Kazhdan–Lusztig
canonical basis `{C'_w : w ∈ S₃}` on `H3KLModule R`, proving exact bar self-duality
`\overline{C'_w} = C'_w` across all 6 elements (including `C'_{w₀} = ∑_{y ∈ S₃} v^{ℓ(y) - 3} H_y`). -/
noncomputable def h3KLBasis (R : Type) [CommRing R] :
    KLBasis (Equiv.Perm (Fin 3)) (LaurentPolynomial R) (H3KLModule R)
      (h3KLBarInvolution R) where
  basis := (Module.Basis.ofEquivFun (h3TagCoordEquiv R)).reindex perm3EquivFin6.symm
  bar_invariant w := by
    rw [Module.Basis.reindex_apply]
    have hsymm : perm3EquivFin6.symm.symm w = perm3Tag w := rfl
    rw [hsymm]
    have hb : (Module.Basis.ofEquivFun (h3TagCoordEquiv R)) (perm3Tag w) =
        (h3TagCoordEquiv R).symm (Pi.single (perm3Tag w) 1) :=
      congrFun (Module.Basis.coe_ofEquivFun (h3TagCoordEquiv R)) (perm3Tag w)
    rw [hb]
    funext u
    exact h3_kl_bar_invariant_tag R (perm3Tag w) (perm3Tag u)

end KLBasisCarrier

end HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.Ideal.Operations

/-!
# Mal'cev–Quillen Augmentation-Filtration Tangent Algebra, R2 Braid Writhe, and Jucys–Murphy `H_n(q)` Deformation

Division-free `[CommRing R]` formalization of the two algebraic pillars connecting the group-ring
augmentation filtration of braid groups (`R2` writhe tangent isomorphism) and the multiplicative-to-additive
Jucys–Murphy deformation in the Iwahori–Hecke algebra `H_{n+1}(q)` (`0 sorry`, `0` custom axioms,
`0 [Field]`, `0 Real.*`, `Refs: qou-oaex, qou-ltwg`):

1. **§1 — Mal'cev–Quillen Augmentation-Filtration Logarithm & Commutator–Lie Identity (`[CommRing R]`, `[Group G]`):**
   - Defines `aug : MonoidAlgebra R G →ₐ[R] R` and `augIdeal R G := RingHom.ker (aug R G).toRingHom`,
     proving both `(augIdeal R G).restrictScalars R = Submodule.span R {of g - 1 | g : G}` and
     `augIdeal R G = Ideal.span {of g - 1 | g : G}` (`augIdeal_eq_span`).
   - Proves the degree-1 Mal'cev–Quillen logarithm defect
     `(of (g * h) - 1) - ((of g - 1) + (of h - 1)) = (of g - 1) * (of h - 1) ∈ I²`, constructs the
     quotient `R`-module `AugModSq R G = I / I²`, builds the group homomorphism
     `malcevLog1 : G →* Multiplicative (AugModSq R G)` with **zero `1/n` denominators**, and factors
     it canonically through `Abelianization G` (`malcevLog1Ab`).
   - Proves Quillen's (1968) exact degree-2 group-commutator = Lie-bracket congruence modulo `I³`
     (`quillen_commutator_mod_cube`):
     `(of (g * h * g⁻¹ * h⁻¹) - 1) - ((of g - 1) * (of h - 1) - (of h - 1) * (of g - 1)) ∈ I³`.

2. **§2 — Fox Weight Derivation & R2 Braid Writhe Isomorphism (`B_{n+2}` and `B₃ = BraidGroup 2`):**
   - Constructs the Fox weight `R`-linear functional `weightLinear R w : MonoidAlgebra R G →ₗ[R] R`
     for any `w : G →* Multiplicative ℤ`, proves the Fox Leibniz identity
     `D_w(x * y) = D_w(x) * aug(y) + aug(x) * D_w(y)`, shows `I²` annihilates `D_w`, and descends
     `D_w` to `augModSqWeightHom R w : AugModSq R G →ₗ[R] R`.
   - Instantiates `HeckeTemperleyLieb.BraidGroup` (`BraidGroup (n + 1)` on `n + 2` strands, so
     `BraidGroup 2` is the 3-strand braid group `B₃`), proving:
     - `braid_malcevLog1_sigma_eq_zero` and `braid3_sigma0_sub_sigma1_mem_augSq`: the Artin braid
       relation `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}` forces `σ_i - 1 ≡ σ_0 - 1 (mod I²)`;
     - `braid_malcevLog1_eq_writhe_smul` and `braid3_of_sub_one_mod_augSq`: for every braid `β`,
       `log₁(β) = writhe(β) • log₁(σ_0)`;
     - `braidAugModSqLinearEquiv` and `braid3AugModSqLinearEquiv`: the exact `R`-linear isomorphism
       `AugModSq R (BraidGroup 2) ≃ₗ[R] R` (`I / I² ≅_R R` via writhe, valid over `ℤ` and `ℤ/mℤ`!).

3. **§3 — Multiplicative `J_k` ↔ Additive `L_k` Jucys–Murphy Deformation in `H₃(q)` and `H_{n+1}(q)`:**
   - In `H₃(q) = Hecke R q qi 2` (`T₁ = σ 0`, `T₂ = σ 1`, `h = q - qi`, `q * qi = 1`):
     - proves unconditional commutativity `J₂ * J₃ = J₃ * J₂` (`jucysMurphy_H3_commute`), full-twist
       factorization `J₂ * J₃ = (T₁ * T₂ * T₁)²` (`jmH3_prod_eq_fullTwist`), and full algebra
       centrality of both `J₂ * J₃` (`jmH3_prod_central`) and `J₁ + J₂ + J₃` (`jmH3_sum_central`);
     - proves the exact `h`-polynomial expansions in the `(1, T₁, T₂, T₁T₂, T₂T₁, T₁T₂T₁)` basis:
       `J₂ - 1 = h • T₁`, `J₃ - 1 = h • (T₂ + T₁ * T₂ * T₁)`,
       `J₁ + J₂ + J₃ = 3 + h • (T₁ + T₂ + T₁ * T₂ * T₁)`, and
       `J₂ * J₃ = 1 + h • (T₁ + T₂ + T₁T₂T₁) + h² • (T₁T₂ + T₂T₁) + h³ • (T₁T₂T₁)`.
   - For **general `n` and `k ≤ n`** in `Hecke R q qi n`:
     - proves `heckeJM_sub_one_eq_sum_reflections`: `J_k - 1 = (q - qi) • ∑_{i < k} heckeReflection i k`;
     - constructs the `q = 1` specialization algebra map
       `heckeToSymmGroupAlg : Hecke R 1 1 n →ₐ[R] MonoidAlgebra R (Equiv.Perm (Fin (n + 1)))`
       sending `∑_{i < k} heckeReflection i k` identically to the classical additive Jucys–Murphy
       element `L_k = ∑_{i < k} (i k)` (`heckeToSymmGroupAlg_sum_reflections`).

Historical note: §1–§2 formalize the group-ring augmentation-filtration tangent Lie algebra of
Mal'cev (1949) and D. G. Quillen, *On the associated graded ring of a group ring*, J. Algebra 10
(1968), 411–418; §3 connects the multiplicative Hecke Murphy operators to the additive KZ / symmetric-group
Jucys–Murphy family (cf. Isaev–Ogievetsky).

-- Ref: [kassel1995] C. Kassel, Quantum Groups, Springer GTM 155 (1995), Ch. XII.
-- Ref: [murphy1992] G. E. Murphy, On the representation theory of the symmetric groups and associated Hecke algebras, J. Algebra 152 (1992), 492–513.
-- Ref: [murphy1981] G. E. Murphy, A new construction of Young's seminormal representation of the symmetric groups, J. Algebra 69 (1981), 287–297.
-- Ref: [jucys1974] A.-A. A. Jucys, Symmetric polynomials and the center of the symmetric group ring, Rep. Math. Phys. 5 (1974), 107–112.
-- Ref: [ram1997] A. Ram, Seminormal representations of Weyl groups and Iwahori–Hecke algebras, Proc. LMS 75 (1997), 99–133.
-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke Algebras and Schur Algebras of the Symmetric Group, AMS (1999).
-- Ref: [vershik-kerov1977] A. M. Vershik and S. V. Kerov, Asymptotics of the Plancherel measure of the symmetric group, Soviet Math. Dokl. 18 (1977).
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy

open scoped BigOperators
open QOU.MathlibExt
open QOU.SchurWeyl

/-! ## §1. Mal'cev–Quillen Augmentation Filtration, `log₁`, and Quillen's `I³` Commutator Theorem -/

section MalcevQuillen

variable (R : Type*) [CommRing R] (G : Type*) [Group G]

/-- Augmentation `R`-algebra homomorphism `ε : R[G] →ₐ[R] R` sending every `g ∈ G` to `1`. -/
noncomputable def aug : MonoidAlgebra R G →ₐ[R] R :=
  MonoidAlgebra.liftNCAlgHom (AlgHom.id R R) (1 : G →* R) (fun r _ => Commute.one_right r)

/-- Evaluation of `aug` on `MonoidAlgebra.single g r`. -/
@[simp]
theorem aug_single (g : G) (r : R) : aug R G (MonoidAlgebra.single g r) = r := by
  simp [aug, MonoidAlgebra.liftNCAlgHom]

/-- Evaluation of `aug` on group basis elements `MonoidAlgebra.of R G g`. -/
@[simp]
theorem aug_of (g : G) : aug R G (MonoidAlgebra.of R G g) = 1 := by
  simp [MonoidAlgebra.of_apply]

/-- Two-sided augmentation ideal `I = ker(aug : R[G] →+* R)` of the group algebra `R[G]`. -/
noncomputable def augIdeal : Ideal (MonoidAlgebra R G) :=
  RingHom.ker (aug R G).toRingHom

/-- Membership in `augIdeal R G` is vanishing of the augmentation `aug R G x = 0`. -/
theorem mem_augIdeal {x : MonoidAlgebra R G} :
    x ∈ augIdeal R G ↔ aug R G x = 0 :=
  RingHom.mem_ker

/-- Generating set `{of g - 1 | g : G}` of the augmentation ideal `augIdeal R G`. -/
def augGenSet : Set (MonoidAlgebra R G) :=
  {u : MonoidAlgebra R G | ∃ g : G, MonoidAlgebra.of R G g - 1 = u}

/-- Every fundamental difference `of g - 1` lies in `augIdeal R G`. -/
theorem of_sub_one_mem_augIdeal (g : G) :
    MonoidAlgebra.of R G g - 1 ∈ augIdeal R G := by
  rw [mem_augIdeal, map_sub, aug_of, map_one, sub_self]

/-- For every `x ∈ R[G]`, `x - aug(x) • 1` is an `R`-linear combination of `{of g - 1 | g : G}`. -/
theorem sub_aug_smul_mem_span (x : MonoidAlgebra R G) :
    x - (aug R G x) • (1 : MonoidAlgebra R G) ∈ Submodule.span R (augGenSet R G) := by
  refine MonoidAlgebra.induction_on
    (motive := fun y => y - (aug R G y) • (1 : MonoidAlgebra R G) ∈ Submodule.span R (augGenSet R G)) x
    (fun g => ?_)
    (fun a b ha hb => ?_)
    (fun r a ha => ?_)
  · (try dsimp only)
    rw [aug_of, one_smul]
    exact Submodule.subset_span ⟨g, rfl⟩
  · (try dsimp only at ha hb ⊢)
    have hsplit :
        (a + b) - (aug R G (a + b)) • (1 : MonoidAlgebra R G) =
          (a - (aug R G a) • 1) + (b - (aug R G b) • 1) := by
      rw [map_add, add_smul]
      abel
    rw [hsplit]
    exact add_mem ha hb
  · (try dsimp only at ha ⊢)
    have hscale :
        r • a - (aug R G (r • a)) • (1 : MonoidAlgebra R G) =
          r • (a - (aug R G a) • 1) := by
      rw [map_smul, smul_sub, smul_smul, smul_eq_mul]
    rw [hscale]
    exact Submodule.smul_mem _ r ha

/-- As an `R`-submodule of `R[G]`, `augIdeal R G` is spanned over `R` by `{of g - 1 | g : G}`. -/
theorem augIdeal_restrictScalars_eq_span :
    (augIdeal R G).restrictScalars R = Submodule.span R (augGenSet R G) := by
  apply le_antisymm
  · intro x hx
    have h0 : aug R G x = 0 := (mem_augIdeal R G).mp hx
    have hmem := sub_aug_smul_mem_span R G x
    rwa [h0, zero_smul, sub_zero] at hmem
  · rw [Submodule.span_le]
    rintro u ⟨g, rfl⟩
    exact of_sub_one_mem_augIdeal R G g

/-- As an ideal of `R[G]`, `augIdeal R G` equals `Ideal.span {of g - 1 | g : G}`. -/
theorem augIdeal_eq_span :
    augIdeal R G = Ideal.span (augGenSet R G) := by
  apply le_antisymm
  · intro x hx
    have hxR : x ∈ Submodule.span R (augGenSet R G) := by
      rw [← augIdeal_restrictScalars_eq_span R G]
      exact hx
    refine Submodule.span_induction (fun u hu => Ideal.subset_span hu) (zero_mem _)
      (fun _ _ _ _ ha hb => add_mem ha hb) (fun r a _ ha => ?_) hxR
    rw [Algebra.smul_def]
    exact (Ideal.span (augGenSet R G)).smul_mem (algebraMap R (MonoidAlgebra R G) r) ha
  · rw [Ideal.span_le]
    rintro u ⟨g, rfl⟩
    exact of_sub_one_mem_augIdeal R G g

/-- `(augIdeal R G) ^ 2 = augIdeal R G * augIdeal R G`. -/
theorem augIdeal_sq_eq_mul :
    (augIdeal R G) ^ 2 = augIdeal R G * augIdeal R G := by
  rw [show (2 : ℕ) = 1 + 1 from rfl, Submodule.pow_succ, Submodule.pow_one]

/-- Products of two augmentation-ideal elements lie in `(augIdeal R G) ^ 2`. -/
theorem mul_mem_augIdeal_sq {u v : MonoidAlgebra R G}
    (hu : u ∈ augIdeal R G) (hv : v ∈ augIdeal R G) :
    u * v ∈ (augIdeal R G) ^ 2 := by
  rw [augIdeal_sq_eq_mul]
  exact Submodule.mul_mem_mul hu hv

/-- `(augIdeal R G) ^ 2` is contained in `augIdeal R G`. -/
theorem augIdeal_sq_le : (augIdeal R G) ^ 2 ≤ augIdeal R G := by
  rw [augIdeal_sq_eq_mul, Submodule.mul_le]
  intro u _ v hv
  exact (augIdeal R G).smul_mem u hv

/-- Products of an element of `I²` with an element of `I` lie in `I³`. -/
theorem mul_mem_augIdeal_cube {w z : MonoidAlgebra R G}
    (hw : w ∈ (augIdeal R G) ^ 2) (hz : z ∈ augIdeal R G) :
    w * z ∈ (augIdeal R G) ^ 3 := by
  rw [show (3 : ℕ) = 2 + 1 from rfl, Submodule.pow_succ]
  exact Submodule.mul_mem_mul hw hz

/-- **Mal'cev–Quillen Degree-1 Logarithm Defect (`malcev_log1_defect`):**
In `R[G]`, `(of (g * h) - 1) - ((of g - 1) + (of h - 1)) = (of g - 1) * (of h - 1)`. -/
theorem malcev_log1_defect (g h : G) :
    (MonoidAlgebra.of R G (g * h) - 1) -
        ((MonoidAlgebra.of R G g - 1) + (MonoidAlgebra.of R G h - 1)) =
      (MonoidAlgebra.of R G g - 1) * (MonoidAlgebra.of R G h - 1) := by
  rw [map_mul]
  simp only [mul_sub, sub_mul, mul_one, one_mul]
  abel

/-- The degree-1 logarithm defect lies in `(augIdeal R G) ^ 2`, making `g ↦ of g - 1 (mod I²)`
an exact homomorphism with zero division over every `[CommRing R]`. -/
theorem malcev_log1_sub_mem_sq (g h : G) :
    (MonoidAlgebra.of R G (g * h) - 1) -
        ((MonoidAlgebra.of R G g - 1) + (MonoidAlgebra.of R G h - 1)) ∈
      (augIdeal R G) ^ 2 := by
  rw [malcev_log1_defect]
  exact mul_mem_augIdeal_sq R G (of_sub_one_mem_augIdeal R G g) (of_sub_one_mem_augIdeal R G h)

/-- Inverse-linearity modulo `I²`: `(of g - 1) + (of g⁻¹ - 1) ∈ (augIdeal R G) ^ 2`. -/
theorem of_inv_sub_one_add_mem_sq (g : G) :
    (MonoidAlgebra.of R G g - 1) + (MonoidAlgebra.of R G g⁻¹ - 1) ∈ (augIdeal R G) ^ 2 := by
  have h := malcev_log1_sub_mem_sq R G g g⁻¹
  rw [mul_inv_cancel, map_one, sub_self, zero_sub] at h
  simpa using neg_mem h

/-- Submodule `I² ⊆ I` inside the `R`-module `(augIdeal R G).restrictScalars R`. -/
noncomputable def augSqSubmodule : Submodule R ↥((augIdeal R G).restrictScalars R) :=
  Submodule.comap ((augIdeal R G).restrictScalars R).subtype (((augIdeal R G) ^ 2).restrictScalars R)

/-- Degree-1 Mal'cev–Quillen tangent `R`-module `AugModSq R G = I / I²`. -/
abbrev AugModSq : Type _ :=
  ↥((augIdeal R G).restrictScalars R) ⧸ augSqSubmodule R G

/-- Canonical `R`-quotient projection of `x ∈ augIdeal R G` into `AugModSq R G = I / I²`. -/
noncomputable def mkAugModSq {x : MonoidAlgebra R G} (hx : x ∈ augIdeal R G) : AugModSq R G :=
  Submodule.Quotient.mk ⟨x, hx⟩

/-- `mkAugModSq hx = 0` in `I / I²` iff `x ∈ I²`. -/
theorem mkAugModSq_eq_zero_iff {x : MonoidAlgebra R G} (hx : x ∈ augIdeal R G) :
    mkAugModSq R G hx = 0 ↔ x ∈ (augIdeal R G) ^ 2 := by
  unfold mkAugModSq
  rw [Submodule.Quotient.mk_eq_zero]
  rfl

/-- Equality in `AugModSq R G = I / I²` is congruence modulo `(augIdeal R G) ^ 2`. -/
theorem mkAugModSq_eq_iff {x y : MonoidAlgebra R G}
    (hx : x ∈ augIdeal R G) (hy : y ∈ augIdeal R G) :
    mkAugModSq R G hx = mkAugModSq R G hy ↔ x - y ∈ (augIdeal R G) ^ 2 := by
  unfold mkAugModSq
  rw [Submodule.Quotient.eq]
  rfl

/-- **Mal'cev–Quillen Degree-1 Group-Like Logarithm (`malcevLog1`):**
Division-free group homomorphism `G →* Multiplicative (I / I²)` sending `g ↦ [of g - 1 mod I²]`. -/
noncomputable def malcevLog1 : G →* Multiplicative (AugModSq R G) where
  toFun g := Multiplicative.ofAdd (mkAugModSq R G (of_sub_one_mem_augIdeal R G g))
  map_one' := by
    change Multiplicative.ofAdd (mkAugModSq R G _) = Multiplicative.ofAdd 0
    congr 1
    rw [mkAugModSq_eq_zero_iff, map_one, sub_self]
    exact zero_mem _
  map_mul' g h := by
    rw [← ofAdd_add]
    congr 1
    change mkAugModSq R G (of_sub_one_mem_augIdeal R G (g * h)) =
      mkAugModSq R G
        (add_mem (of_sub_one_mem_augIdeal R G g) (of_sub_one_mem_augIdeal R G h))
    rw [mkAugModSq_eq_iff]
    exact malcev_log1_sub_mem_sq R G g h

/-- Integer powers become `ℤ`-scalar multiples under `malcevLog1`. -/
theorem malcevLog1_zpow (g : G) (k : ℤ) :
    Multiplicative.toAdd (malcevLog1 R G (g ^ k)) =
      k • Multiplicative.toAdd (malcevLog1 R G g) := by
  rw [map_zpow]
  rfl

/-- Canonical factorization of `malcevLog1` through the abelianization `Gᵃᵇ = Abelianization G`. -/
noncomputable def malcevLog1Ab : Abelianization G →* Multiplicative (AugModSq R G) :=
  Abelianization.lift (malcevLog1 R G)

/-- `malcevLog1Ab` agrees with `malcevLog1` on every `Abelianization.of g`. -/
@[simp]
theorem malcevLog1Ab_of (g : G) :
    malcevLog1Ab R G (Abelianization.of g) = malcevLog1 R G g :=
  Abelianization.lift_apply_of (malcevLog1 R G) g

/-- **Exact Quillen Commutator Identity in `MonoidAlgebra R G` (`quillen_commutator_defect_eq`):**
For all `g, h ∈ G`, the difference between `of (g h g⁻¹ h⁻¹) - 1` and the associative Lie bracket
`[of g - 1, of h - 1]` factors identically as `[of g - 1, of h - 1] * (of (g⁻¹ h⁻¹) - 1)`. -/
theorem quillen_commutator_defect_eq (g h : G) :
    (MonoidAlgebra.of R G (g * h * g⁻¹ * h⁻¹) - 1) -
        ((MonoidAlgebra.of R G g - 1) * (MonoidAlgebra.of R G h - 1) -
          (MonoidAlgebra.of R G h - 1) * (MonoidAlgebra.of R G g - 1)) =
      ((MonoidAlgebra.of R G g - 1) * (MonoidAlgebra.of R G h - 1) -
          (MonoidAlgebra.of R G h - 1) * (MonoidAlgebra.of R G g - 1)) *
        (MonoidAlgebra.of R G (g⁻¹ * h⁻¹) - 1) := by
  set G₁ := MonoidAlgebra.of R G g
  set H₁ := MonoidAlgebra.of R G h
  set G₂ := MonoidAlgebra.of R G g⁻¹
  set H₂ := MonoidAlgebra.of R G h⁻¹
  have hG : G₁ * G₂ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  have hH : H₁ * H₂ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  have hcomm_of : MonoidAlgebra.of R G (g * h * g⁻¹ * h⁻¹) = G₁ * H₁ * G₂ * H₂ := by
    simp only [G₁, H₁, G₂, H₂, map_mul, mul_assoc]
  have hinv_of : MonoidAlgebra.of R G (g⁻¹ * h⁻¹) = G₂ * H₂ := by
    simp only [G₂, H₂, map_mul]
  have hbracket : (G₁ - 1) * (H₁ - 1) - (H₁ - 1) * (G₁ - 1) = G₁ * H₁ - H₁ * G₁ := by
    simp only [mul_sub, sub_mul, mul_one, one_mul]
    abel
  have hcanc : (H₁ * G₁) * (G₂ * H₂) = 1 := by
    calc (H₁ * G₁) * (G₂ * H₂)
        = H₁ * (G₁ * G₂) * H₂ := by simp only [mul_assoc]
      _ = H₁ * 1 * H₂ := by rw [hG]
      _ = H₁ * H₂ := by rw [mul_one]
      _ = 1 := hH
  rw [hcomm_of, hinv_of, hbracket]
  calc (G₁ * H₁ * G₂ * H₂ - 1) - (G₁ * H₁ - H₁ * G₁)
      = (G₁ * H₁) * (G₂ * H₂) - (H₁ * G₁) * (G₂ * H₂) - (G₁ * H₁ - H₁ * G₁) := by
          rw [hcanc]
          simp only [mul_assoc]
    _ = (G₁ * H₁ - H₁ * G₁) * (G₂ * H₂ - 1) := by
          simp only [mul_sub, sub_mul, mul_one]

/-- **Quillen's Group-Commutator = Lie-Bracket Theorem Modulo `I³` (`quillen_commutator_mod_cube`):**
Over **every** commutative ring `R` (zero `1/2` or `1/6` denominators) and for **every** group `G`
and `g, h ∈ G`, `of (g h g⁻¹ h⁻¹) - 1 ≡ [of g - 1, of h - 1] (mod I³)`. -/
theorem quillen_commutator_mod_cube (g h : G) :
    (MonoidAlgebra.of R G (g * h * g⁻¹ * h⁻¹) - 1) -
        ((MonoidAlgebra.of R G g - 1) * (MonoidAlgebra.of R G h - 1) -
          (MonoidAlgebra.of R G h - 1) * (MonoidAlgebra.of R G g - 1)) ∈
      (augIdeal R G) ^ 3 := by
  rw [quillen_commutator_defect_eq]
  refine mul_mem_augIdeal_cube R G ?_ (of_sub_one_mem_augIdeal R G (g⁻¹ * h⁻¹))
  exact sub_mem
    (mul_mem_augIdeal_sq R G (of_sub_one_mem_augIdeal R G g) (of_sub_one_mem_augIdeal R G h))
    (mul_mem_augIdeal_sq R G (of_sub_one_mem_augIdeal R G h) (of_sub_one_mem_augIdeal R G g))

end MalcevQuillen

/-! ## §2. Fox Weight Derivation & R2 Braid Writhe Isomorphism (`B_{n+2}` & `B₃ = BraidGroup 2`) -/

section BraidWritheIsomorphism

variable (R : Type*) [CommRing R]

/-- Fox additive weight `R`-linear map `D_w : R[G] →ₗ[R] R` attached to `w : G →* Multiplicative ℤ`,
sending `of g ↦ (w(g).toAdd : R)`. -/
noncomputable def weightLinear {G : Type*} [Group G] (w : G →* Multiplicative ℤ) :
    MonoidAlgebra R G →ₗ[R] R :=
  Finsupp.lsum R (fun g => LinearMap.toSpanSingleton R R ((Multiplicative.toAdd (w g) : ℤ) : R)) ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv R (S := R) (M := G)).toLinearMap

/-- Evaluation of `weightLinear` on `MonoidAlgebra.of R G g`. -/
@[simp]
theorem weightLinear_of {G : Type*} [Group G] (w : G →* Multiplicative ℤ) (g : G) :
    weightLinear R w (MonoidAlgebra.of R G g) = ((Multiplicative.toAdd (w g) : ℤ) : R) := by
  simp only [weightLinear, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply,
    MonoidAlgebra.coeffLinearEquiv_apply, MonoidAlgebra.of_apply, MonoidAlgebra.coeff_single]
  rw [Finsupp.lsum_single, LinearMap.toSpanSingleton_apply, one_smul]

/-- `weightLinear R w 1 = 0` since `w(1) = 1`. -/
@[simp]
theorem weightLinear_one {G : Type*} [Group G] (w : G →* Multiplicative ℤ) :
    weightLinear R w 1 = 0 := by
  have h1 : (1 : MonoidAlgebra R G) = MonoidAlgebra.of R G 1 := rfl
  rw [h1, weightLinear_of, map_one, toAdd_one, Int.cast_zero]

/-- **Fox Leibniz Derivation Rule (`weightLinear_mul`):**
`D_w(x * y) = D_w(x) * aug(y) + aug(x) * D_w(y)` for all `x, y ∈ MonoidAlgebra R G`. -/
theorem weightLinear_mul {G : Type*} [Group G] (w : G →* Multiplicative ℤ)
    (x y : MonoidAlgebra R G) :
    weightLinear R w (x * y) =
      weightLinear R w x * aug R G y + aug R G x * weightLinear R w y := by
  refine MonoidAlgebra.induction_on
    (motive := fun u =>
      weightLinear R w (u * y) =
        weightLinear R w u * aug R G y + aug R G u * weightLinear R w y) x
    (fun g => ?_)
    (fun x₁ x₂ hx₁ hx₂ => ?_)
    (fun r x₁ hx₁ => ?_)
  · refine MonoidAlgebra.induction_on
      (motive := fun v =>
        weightLinear R w (MonoidAlgebra.of R G g * v) =
          weightLinear R w (MonoidAlgebra.of R G g) * aug R G v +
            aug R G (MonoidAlgebra.of R G g) * weightLinear R w v) y
      (fun h => ?_)
      (fun y₁ y₂ hy₁ hy₂ => ?_)
      (fun s y₁ hy₁ => ?_)
    · (try dsimp only)
      rw [← map_mul, weightLinear_of, weightLinear_of, weightLinear_of, aug_of, aug_of,
        map_mul, toAdd_mul]
      push_cast
      ring
    · (try dsimp only at hy₁ hy₂ ⊢)
      rw [mul_add, map_add, map_add, map_add, hy₁, hy₂]
      ring
    · (try dsimp only at hy₁ ⊢)
      rw [mul_smul_comm, map_smul, map_smul, map_smul, smul_eq_mul, smul_eq_mul, smul_eq_mul, hy₁]
      ring
  · (try dsimp only at hx₁ hx₂ ⊢)
    rw [add_mul, map_add, map_add, map_add, hx₁, hx₂]
    ring
  · (try dsimp only at hx₁ ⊢)
    rw [smul_mul_assoc, map_smul, map_smul, map_smul, smul_eq_mul, smul_eq_mul, smul_eq_mul, hx₁]
    ring

/-- Left ideal `{m ∈ I | D_w(m) = 0}` used to establish `(augIdeal R G) ^ 2 ≤ ker D_w`. -/
noncomputable def augWeightZeroIdeal {G : Type*} [Group G] (w : G →* Multiplicative ℤ) :
    Ideal (MonoidAlgebra R G) where
  carrier := {m : MonoidAlgebra R G | aug R G m = 0 ∧ weightLinear R w m = 0}
  zero_mem' := ⟨map_zero _, map_zero _⟩
  add_mem' ha hb := ⟨by rw [map_add, ha.1, hb.1, add_zero], by rw [map_add, ha.2, hb.2, add_zero]⟩
  smul_mem' a m hm := by
    refine ⟨?_, ?_⟩
    · change aug R G (a * m) = 0
      rw [map_mul, hm.1, mul_zero]
    · change weightLinear R w (a * m) = 0
      rw [weightLinear_mul, hm.1, hm.2, mul_zero, mul_zero, add_zero]

/-- Every element of `(augIdeal R G) ^ 2` lies in the kernel of `weightLinear R w`. -/
theorem weightLinear_eq_zero_of_mem_augSq {G : Type*} [Group G] (w : G →* Multiplicative ℤ)
    {x : MonoidAlgebra R G} (hx : x ∈ (augIdeal R G) ^ 2) :
    weightLinear R w x = 0 := by
  have hle : (augIdeal R G) ^ 2 ≤ augWeightZeroIdeal R w := by
    rw [augIdeal_sq_eq_mul, Submodule.mul_le]
    intro u hu v hv
    have hu0 : aug R G u = 0 := (mem_augIdeal R G).mp hu
    have hv0 : aug R G v = 0 := (mem_augIdeal R G).mp hv
    refine ⟨?_, ?_⟩
    · change aug R G (u * v) = 0
      rw [map_mul, hu0, zero_mul]
    · change weightLinear R w (u * v) = 0
      rw [weightLinear_mul, hu0, hv0, mul_zero, zero_mul, add_zero]
  exact (hle hx).2

/-- Induced `R`-linear functional `AugModSq R G →ₗ[R] R` descending `weightLinear R w` to `I / I²`. -/
noncomputable def augModSqWeightHom {G : Type*} [Group G] (w : G →* Multiplicative ℤ) :
    AugModSq R G →ₗ[R] R :=
  Submodule.liftQ (augSqSubmodule R G)
    ((weightLinear R w).comp ((augIdeal R G).restrictScalars R).subtype)
    (fun _ hu => weightLinear_eq_zero_of_mem_augSq R w hu)

set_option backward.isDefEq.respectTransparency false in
/-- `augModSqWeightHom R w` evaluates `malcevLog1 R G g` to `(w(g).toAdd : R)`. -/
@[simp]
theorem augModSqWeightHom_log1 {G : Type*} [Group G] (w : G →* Multiplicative ℤ) (g : G) :
    augModSqWeightHom R w (Multiplicative.toAdd (malcevLog1 R G g)) =
      ((Multiplicative.toAdd (w g) : ℤ) : R) := by
  let elem : ↥((augIdeal R G).restrictScalars R) :=
    ⟨MonoidAlgebra.of R G g - 1, of_sub_one_mem_augIdeal R G g⟩
  change augModSqWeightHom R w (Submodule.Quotient.mk elem) = _
  unfold augModSqWeightHom
  rw [Submodule.liftQ_apply]
  change weightLinear R w (MonoidAlgebra.of R G g - 1) = _
  rw [map_sub, weightLinear_of, weightLinear_one, sub_zero]

/-- Artin braid relation `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}` in `Braid.BraidGroup m`. -/
theorem braid_sigma_rel {m : ℕ} (i : Fin m) (hi : (i : ℕ) + 1 < m) :
    Braid.σ i * Braid.σ ⟨(i : ℕ) + 1, hi⟩ * Braid.σ i =
      Braid.σ ⟨(i : ℕ) + 1, hi⟩ * Braid.σ i * Braid.σ ⟨(i : ℕ) + 1, hi⟩ := by
  let r : FreeGroup (Fin m) :=
    FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, hi⟩ * FreeGroup.of i *
      (FreeGroup.of ⟨(i : ℕ) + 1, hi⟩ * FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, hi⟩)⁻¹
  have hr : r ∈ Braid.braidRelators m := Or.inr ⟨i, hi, rfl⟩
  have h1 := PresentedGroup.one_of_mem hr
  simp only [r, map_mul, map_inv] at h1
  exact mul_inv_eq_one.mp h1

/-- Two homomorphisms out of `PresentedGroup rels` agreeing on all `PresentedGroup.of a` are equal. -/
theorem presentedGroup_hom_ext {α G' : Type*} [Group G'] {rels : Set (FreeGroup α)}
    {φ ψ : PresentedGroup rels →* G'}
    (h : ∀ a : α, φ (PresentedGroup.of a) = ψ (PresentedGroup.of a)) :
    φ = ψ :=
  PresentedGroup.ext h

/-- Adjacent braid generators have identical degree-1 Mal'cev–Quillen logarithm `log₁(σ_i) = log₁(σ_{i+1})`. -/
theorem braid_malcevLog1_sigma_adj {m : ℕ} (i : Fin m) (hi : (i : ℕ) + 1 < m) :
    malcevLog1 R (Braid.BraidGroup m) (Braid.σ i) =
      malcevLog1 R (Braid.BraidGroup m) (Braid.σ ⟨(i : ℕ) + 1, hi⟩) := by
  apply Multiplicative.toAdd.injective
  set a := Multiplicative.toAdd (malcevLog1 R (Braid.BraidGroup m) (Braid.σ i))
  set b := Multiplicative.toAdd (malcevLog1 R (Braid.BraidGroup m) (Braid.σ ⟨(i : ℕ) + 1, hi⟩))
  have hrel := congrArg (fun x => Multiplicative.toAdd (malcevLog1 R (Braid.BraidGroup m) x))
    (braid_sigma_rel i hi)
  simp only [map_mul, toAdd_mul] at hrel
  change a + b + a = b + a + b at hrel
  calc a = (a + b + a) - (b + a) := by abel
    _ = (b + a + b) - (b + a) := by rw [hrel]
    _ = b := by abel

/-- Every Artin generator `σ_i ∈ B_{n+2}` has the same `malcevLog1` image as `σ_0`. -/
theorem braid_malcevLog1_sigma_eq_zero (n : ℕ) (i : Fin (n + 1)) :
    malcevLog1 R (Braid.BraidGroup (n + 1)) (Braid.σ i) =
      malcevLog1 R (Braid.BraidGroup (n + 1)) (Braid.σ 0) := by
  obtain ⟨k, hk⟩ := i
  induction k with
  | zero => rfl
  | succ k ih =>
    have hk0 : k < n + 1 := Nat.lt_of_succ_lt hk
    rw [← braid_malcevLog1_sigma_adj R ⟨k, hk0⟩ hk]
    exact ih hk0

/-- **R2 `B₃` Generator Collapse Modulo `I²` (`braid3_sigma0_sub_sigma1_mem_augSq`):**
In `R[B₃]` (`B₃ = Braid.BraidGroup 2`), `(of σ₀ - 1) - (of σ₁ - 1) ∈ (augIdeal R B₃) ^ 2`. -/
theorem braid3_sigma0_sub_sigma1_mem_augSq :
    (MonoidAlgebra.of R (Braid.BraidGroup 2) (Braid.σ 0) - 1) -
        (MonoidAlgebra.of R (Braid.BraidGroup 2) (Braid.σ 1) - 1) ∈
      (augIdeal R (Braid.BraidGroup 2)) ^ 2 := by
  have heq := (braid_malcevLog1_sigma_eq_zero R 1 1).symm
  have hmk : mkAugModSq R (Braid.BraidGroup 2) (of_sub_one_mem_augIdeal _ _ (Braid.σ 0)) =
      mkAugModSq R (Braid.BraidGroup 2) (of_sub_one_mem_augIdeal _ _ (Braid.σ 1)) :=
    congrArg Multiplicative.toAdd heq
  exact (mkAugModSq_eq_iff R (Braid.BraidGroup 2) _ _).mp hmk

/-- **R2 Braid Writhe Logarithm Theorem (`braid_malcevLog1_eq_writhe_smul`):**
For every `n : ℕ` and every `β ∈ B_{n+2}` (`Braid.BraidGroup (n + 1)`),
`log₁(β) = writhe(β) • log₁(σ₀)` with zero denominators over any `[CommRing R]`. -/
theorem braid_malcevLog1_eq_writhe_smul (n : ℕ) (β : Braid.BraidGroup (n + 1)) :
    Multiplicative.toAdd (malcevLog1 R (Braid.BraidGroup (n + 1)) β) =
      Multiplicative.toAdd (Braid.exponentSum (n + 1) β) •
        Multiplicative.toAdd (malcevLog1 R (Braid.BraidGroup (n + 1)) (Braid.σ 0)) := by
  let s0 := malcevLog1 R (Braid.BraidGroup (n + 1)) (Braid.σ 0)
  let ψ : Braid.BraidGroup (n + 1) →* Multiplicative (AugModSq R (Braid.BraidGroup (n + 1))) :=
    { toFun := fun γ => s0 ^ Multiplicative.toAdd (Braid.exponentSum (n + 1) γ)
      map_one' := by simp
      map_mul' := fun γ₁ γ₂ => by
        rw [map_mul, toAdd_mul, zpow_add] }
  have hhom : malcevLog1 R (Braid.BraidGroup (n + 1)) = ψ := by
    apply presentedGroup_hom_ext
    intro i
    change malcevLog1 R (Braid.BraidGroup (n + 1)) (Braid.σ i) =
      s0 ^ Multiplicative.toAdd (Braid.exponentSum (n + 1) (Braid.σ i))
    rw [braid_malcevLog1_sigma_eq_zero R n i, Braid.exponentSum_σ, toAdd_ofAdd, zpow_one]
  exact congrArg Multiplicative.toAdd (DFunLike.congr_fun hhom β)

/-- **`B₃` Writhe Congruence Modulo `I²` (`braid3_of_sub_one_mod_augSq`):**
For every 3-strand braid `β ∈ B₃ = Braid.BraidGroup 2`,
`(of β - 1) - writhe(β) • (of σ₀ - 1) ∈ (augIdeal R B₃) ^ 2`. -/
theorem braid3_of_sub_one_mod_augSq (β : Braid.BraidGroup 2) :
    (MonoidAlgebra.of R (Braid.BraidGroup 2) β - 1) -
        Multiplicative.toAdd (Braid.exponentSum 2 β) •
          (MonoidAlgebra.of R (Braid.BraidGroup 2) (Braid.σ 0) - 1) ∈
      (augIdeal R (Braid.BraidGroup 2)) ^ 2 := by
  have hlog := braid_malcevLog1_eq_writhe_smul R 1 β
  let w := Multiplicative.toAdd (Braid.exponentSum 2 β)
  have hw_mem :
      w • (MonoidAlgebra.of R (Braid.BraidGroup 2) (Braid.σ 0) - 1) ∈
        augIdeal R (Braid.BraidGroup 2) :=
    zsmul_mem (of_sub_one_mem_augIdeal _ _ (Braid.σ 0)) w
  exact (mkAugModSq_eq_iff R (Braid.BraidGroup 2)
    (of_sub_one_mem_augIdeal _ _ β) hw_mem).mp hlog

/-- **Exact `R`-Linear Isomorphism `I / I² ≃ₗ[R] R` for `B_{n+2}` (`braidAugModSqLinearEquiv`):**
Over **every** commutative ring `R`, the Fox writhe functional induces an `R`-linear isomorphism
`AugModSq R (Braid.BraidGroup (n + 1)) ≃ₗ[R] R` with inverse `r ↦ r • log₁(σ₀)`. -/
noncomputable def braidAugModSqLinearEquiv (n : ℕ) :
    AugModSq R (Braid.BraidGroup (n + 1)) ≃ₗ[R] R := by
  let G := Braid.BraidGroup (n + 1)
  let e₀ : AugModSq R G := Multiplicative.toAdd (malcevLog1 R G (Braid.σ 0))
  let fwd : AugModSq R G →ₗ[R] R := augModSqWeightHom R (Braid.exponentSum (n + 1))
  let bwd : R →ₗ[R] AugModSq R G := LinearMap.toSpanSingleton R (AugModSq R G) e₀
  refine LinearEquiv.ofLinear fwd bwd ?_ ?_
  · ext1
    change fwd (bwd 1) = 1
    simp only [bwd, LinearMap.toSpanSingleton_apply, one_smul, fwd, e₀]
    rw [augModSqWeightHom_log1, Braid.exponentSum_σ, toAdd_ofAdd, Int.cast_one]
  · ext ⟨x, hx⟩
    change bwd (fwd (Submodule.Quotient.mk ⟨x, hx⟩)) = Submodule.Quotient.mk ⟨x, hx⟩
    have hxR : x ∈ Submodule.span R (augGenSet R G) := by
      rw [← augIdeal_restrictScalars_eq_span R G]
      exact hx
    have hmemI : ∀ {z : MonoidAlgebra R G}, z ∈ Submodule.span R (augGenSet R G) → z ∈ augIdeal R G := by
      intro z hz
      change z ∈ (augIdeal R G).restrictScalars R
      rw [augIdeal_restrictScalars_eq_span R G]
      exact hz
    refine Submodule.span_induction
      (p := fun y hy => bwd (fwd (mkAugModSq R G (hmemI hy))) = mkAugModSq R G (hmemI hy))
      ?_ ?_ ?_ ?_ hxR
    · rintro y ⟨β, rfl⟩
      have hfg : fwd (Multiplicative.toAdd (malcevLog1 R G β)) =
          ((Multiplicative.toAdd (Braid.exponentSum (n + 1) β) : ℤ) : R) :=
        augModSqWeightHom_log1 R (Braid.exponentSum (n + 1)) β
      change bwd (fwd (Multiplicative.toAdd (malcevLog1 R G β))) =
        Multiplicative.toAdd (malcevLog1 R G β)
      rw [hfg]
      simp only [bwd, LinearMap.toSpanSingleton_apply, Int.cast_smul_eq_zsmul, e₀]
      exact (braid_malcevLog1_eq_writhe_smul R n β).symm
    · change bwd (fwd 0) = 0
      rw [map_zero, map_zero]
    · intro a b ha hb iha ihb
      have hmk : mkAugModSq R G (add_mem (hmemI ha) (hmemI hb)) =
          mkAugModSq R G (hmemI ha) + mkAugModSq R G (hmemI hb) := rfl
      rw [hmk, map_add, map_add, iha, ihb]
    · intro r a ha iha
      have hmk : mkAugModSq R G (((augIdeal R G).restrictScalars R).smul_mem r (hmemI ha)) =
          r • mkAugModSq R G (hmemI ha) := rfl
      rw [hmk, map_smul, map_smul, iha]

/-- **R2 `B₃` Tangent Isomorphism (`braid3AugModSqLinearEquiv`):**
Specialization `AugModSq R B₃ ≃ₗ[R] R` (`B₃ = Braid.BraidGroup 2`). -/
noncomputable def braid3AugModSqLinearEquiv :
    AugModSq R (Braid.BraidGroup 2) ≃ₗ[R] R :=
  braidAugModSqLinearEquiv R 1

/-- Exact writhe criterion for `of β - 1 ∈ I²` in `R[B₃]`:
`of β - 1 ∈ (augIdeal R B₃) ^ 2` iff `(writhe(β) : R) = 0`. -/
theorem braid3_of_sub_one_mem_augSq_iff (β : Braid.BraidGroup 2) :
    MonoidAlgebra.of R (Braid.BraidGroup 2) β - 1 ∈ (augIdeal R (Braid.BraidGroup 2)) ^ 2 ↔
      ((Multiplicative.toAdd (Braid.exponentSum 2 β) : ℤ) : R) = 0 := by
  rw [← mkAugModSq_eq_zero_iff R (Braid.BraidGroup 2) (of_sub_one_mem_augIdeal _ _ β)]
  rw [← (braid3AugModSqLinearEquiv R).map_eq_zero_iff]
  change augModSqWeightHom R (Braid.exponentSum 2)
      (Multiplicative.toAdd (malcevLog1 R (Braid.BraidGroup 2) β)) = 0 ↔ _
  rw [augModSqWeightHom_log1]

end BraidWritheIsomorphism

/-! ## §3. Jucys–Murphy Multiplicative `J_k` ↔ Additive `L_k` Deformation in `H₃(q)` and `H_{n+1}(q)` -/

section HeckeJucysMurphyDeformation

variable (R : Type*) [CommRing R]

/-- Centrality criterion for `Hecke R q qi n`: any element commuting with every generator `σ_i`
lies in the center of the entire algebra `Hecke R q qi n`. -/
theorem hecke_central_of_commute_generators (q qi : R) (n : ℕ) (z : Hecke R q qi n)
    (hz : ∀ i : Fin n, z * Hecke.σ R q qi n i = Hecke.σ R q qi n i * z)
    (x : Hecke R q qi n) :
    Commute z x := by
  obtain ⟨w, rfl⟩ := RingQuot.mkAlgHom_surjective R (HeckeRel R q qi n) x
  refine FreeAlgebra.induction R (Fin n)
    (motive := fun w => Commute z (Hecke.mk R q qi n w))
    (fun r => ?_) (fun i => hz i) (fun a b ha hb => ?_) (fun a b ha hb => ?_) w
  · (try dsimp only)
    rw [AlgHom.commutes]
    exact (Algebra.commutes r z).symm
  · (try dsimp only at ha hb ⊢)
    rw [map_mul]
    exact ha.mul_right hb
  · (try dsimp only at ha hb ⊢)
    rw [map_add]
    exact ha.add_right hb

/-! ### §3A. Three-Strand Hecke Algebra `H₃(q) = Hecke R q qi 2` (`J₁, J₂, J₃`, Centrality, `h`-Expansions) -/

/-- First generator `T₁ = σ₀` of `H₃(q) = Hecke R q qi 2`. -/
noncomputable def hecke3T1 (q qi : R) : Hecke R q qi 2 := Hecke.σ R q qi 2 0

/-- Second generator `T₂ = σ₁` of `H₃(q) = Hecke R q qi 2`. -/
noncomputable def hecke3T2 (q qi : R) : Hecke R q qi 2 := Hecke.σ R q qi 2 1

/-- Garside half-twist `Δ₃ = T₁ * T₂ * T₁` (`= T₂ * T₁ * T₂`, corresponding to `(0 2) ∈ S₃`) in `H₃(q)`. -/
noncomputable def hecke3HalfTwist (q qi : R) : Hecke R q qi 2 :=
  hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi

/-- First multiplicative Jucys–Murphy element `J₁ = 1` in `H₃(q)`. -/
noncomputable def jmH3_1 (q qi : R) : Hecke R q qi 2 := 1

/-- Second multiplicative Jucys–Murphy element `J₂ = T₁²` in `H₃(q)`. -/
noncomputable def jmH3_2 (q qi : R) : Hecke R q qi 2 :=
  hecke3T1 R q qi * hecke3T1 R q qi

/-- Third multiplicative Jucys–Murphy element `J₃ = T₂ * T₁² * T₂` in `H₃(q)`. -/
noncomputable def jmH3_3 (q qi : R) : Hecke R q qi 2 :=
  hecke3T2 R q qi * jmH3_2 R q qi * hecke3T2 R q qi

/-- Braid relation `T₁ * T₂ * T₁ = T₂ * T₁ * T₂` in `H₃(q)`. -/
theorem hecke3_braid (q qi : R) :
    hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi =
      hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi :=
  Hecke.σ_braid R q qi 2 0 (by decide)

/-- Garside intertwining identities `T₁ * Δ₃ = Δ₃ * T₂` and `T₂ * Δ₃ = Δ₃ * T₁` in `H₃(q)`. -/
theorem hecke3HalfTwist_intertwine (q qi : R) :
    hecke3T1 R q qi * hecke3HalfTwist R q qi = hecke3HalfTwist R q qi * hecke3T2 R q qi ∧
      hecke3T2 R q qi * hecke3HalfTwist R q qi = hecke3HalfTwist R q qi * hecke3T1 R q qi := by
  unfold hecke3HalfTwist
  refine ⟨?_, ?_⟩
  · calc hecke3T1 R q qi * (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi)
        = hecke3T1 R q qi * (hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi) := by
            rw [hecke3_braid]
      _ = (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) * hecke3T2 R q qi := by
            simp only [mul_assoc]
  · calc hecke3T2 R q qi * (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi)
        = (hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi) * hecke3T1 R q qi := by
            simp only [mul_assoc]
      _ = (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) * hecke3T1 R q qi := by
            rw [← hecke3_braid]

/-- **Full-Twist Factorization (`jmH3_prod_eq_fullTwist`):**
Unconditionally in `H₃(q)` (even before imposing `q * qi = 1`), both `J₂ * J₃` and `J₃ * J₂`
equal the full twist `Δ₃² = (T₁ * T₂ * T₁)²`. -/
theorem jmH3_prod_eq_fullTwist (q qi : R) :
    jmH3_2 R q qi * jmH3_3 R q qi = hecke3HalfTwist R q qi ^ 2 ∧
      jmH3_3 R q qi * jmH3_2 R q qi = hecke3HalfTwist R q qi ^ 2 := by
  unfold jmH3_2 jmH3_3 hecke3HalfTwist
  rw [sq]
  refine ⟨?_, ?_⟩
  · calc (hecke3T1 R q qi * hecke3T1 R q qi) *
          (hecke3T2 R q qi * (hecke3T1 R q qi * hecke3T1 R q qi) * hecke3T2 R q qi)
        = hecke3T1 R q qi * (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) *
            hecke3T1 R q qi * hecke3T2 R q qi := by simp only [mul_assoc]
      _ = hecke3T1 R q qi * (hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi) *
            hecke3T1 R q qi * hecke3T2 R q qi := by rw [hecke3_braid]
      _ = (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) *
            (hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi) := by simp only [mul_assoc]
      _ = (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) *
            (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) := by rw [← hecke3_braid]
  · calc (hecke3T2 R q qi * (hecke3T1 R q qi * hecke3T1 R q qi) * hecke3T2 R q qi) *
          (hecke3T1 R q qi * hecke3T1 R q qi)
        = hecke3T2 R q qi * hecke3T1 R q qi *
            (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) * hecke3T1 R q qi := by
            simp only [mul_assoc]
      _ = hecke3T2 R q qi * hecke3T1 R q qi *
            (hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi) * hecke3T1 R q qi := by
            rw [hecke3_braid]
      _ = (hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi) *
            (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) := by simp only [mul_assoc]
      _ = (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) *
            (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) := by rw [← hecke3_braid]

/-- **Exact `H₃(q)` Jucys–Murphy Commutativity (`jucysMurphy_H3_commute`):**
`J₂ * J₃ = J₃ * J₂` over every `[CommRing R]`. -/
theorem jucysMurphy_H3_commute (q qi : R) :
    jmH3_2 R q qi * jmH3_3 R q qi = jmH3_3 R q qi * jmH3_2 R q qi := by
  obtain ⟨h1, h2⟩ := jmH3_prod_eq_fullTwist R q qi
  exact h1.trans h2.symm

/-- **Full Algebra Centrality of `J₂ * J₃` (`jmH3_prod_central`):**
`J₂ * J₃ = Δ₃²` commutes with **every** element `x : Hecke R q qi 2`. -/
theorem jmH3_prod_central (q qi : R) (x : Hecke R q qi 2) :
    Commute (jmH3_2 R q qi * jmH3_3 R q qi) x := by
  rw [(jmH3_prod_eq_fullTwist R q qi).1, sq]
  obtain ⟨hi1, hi2⟩ := hecke3HalfTwist_intertwine R q qi
  refine hecke_central_of_commute_generators R q qi 2 _ (fun i => ?_) x
  fin_cases i
  · change (hecke3HalfTwist R q qi * hecke3HalfTwist R q qi) * hecke3T1 R q qi =
      hecke3T1 R q qi * (hecke3HalfTwist R q qi * hecke3HalfTwist R q qi)
    calc (hecke3HalfTwist R q qi * hecke3HalfTwist R q qi) * hecke3T1 R q qi
        = hecke3HalfTwist R q qi * (hecke3HalfTwist R q qi * hecke3T1 R q qi) := by
            simp only [mul_assoc]
      _ = hecke3HalfTwist R q qi * (hecke3T2 R q qi * hecke3HalfTwist R q qi) := by rw [← hi2]
      _ = (hecke3HalfTwist R q qi * hecke3T2 R q qi) * hecke3HalfTwist R q qi := by
            simp only [mul_assoc]
      _ = (hecke3T1 R q qi * hecke3HalfTwist R q qi) * hecke3HalfTwist R q qi := by rw [← hi1]
      _ = hecke3T1 R q qi * (hecke3HalfTwist R q qi * hecke3HalfTwist R q qi) := by
            simp only [mul_assoc]
  · change (hecke3HalfTwist R q qi * hecke3HalfTwist R q qi) * hecke3T2 R q qi =
      hecke3T2 R q qi * (hecke3HalfTwist R q qi * hecke3HalfTwist R q qi)
    calc (hecke3HalfTwist R q qi * hecke3HalfTwist R q qi) * hecke3T2 R q qi
        = hecke3HalfTwist R q qi * (hecke3HalfTwist R q qi * hecke3T2 R q qi) := by
            simp only [mul_assoc]
      _ = hecke3HalfTwist R q qi * (hecke3T1 R q qi * hecke3HalfTwist R q qi) := by rw [← hi1]
      _ = (hecke3HalfTwist R q qi * hecke3T1 R q qi) * hecke3HalfTwist R q qi := by
            simp only [mul_assoc]
      _ = (hecke3T2 R q qi * hecke3HalfTwist R q qi) * hecke3HalfTwist R q qi := by rw [← hi2]
      _ = hecke3T2 R q qi * (hecke3HalfTwist R q qi * hecke3HalfTwist R q qi) := by
            simp only [mul_assoc]

/-- **Exact `h`-Expansion of `J₂ - 1` (`jmH3_2_sub_one`):**
When `q * qi = 1`, `J₂ - 1 = (q - qi) • T₁` with zero higher-order error. -/
theorem jmH3_2_sub_one {q qi : R} (hqi : q * qi = 1) :
    jmH3_2 R q qi - 1 = (q - qi) • hecke3T1 R q qi := by
  unfold jmH3_2 hecke3T1
  rw [Hecke.σ_quadratic_qou R q qi 2 hqi 0, add_sub_cancel_right]

/-- **Exact `h`-Expansion of `J₃ - 1` (`jmH3_3_sub_one`):**
When `q * qi = 1`, `J₃ - 1 = (q - qi) • (T₂ + T₁ * T₂ * T₁)` in the standard basis of `H₃(q)`. -/
theorem jmH3_3_sub_one {q qi : R} (hqi : q * qi = 1) :
    jmH3_3 R q qi - 1 = (q - qi) • (hecke3T2 R q qi + hecke3HalfTwist R q qi) := by
  have hT1 : jmH3_2 R q qi = (q - qi) • hecke3T1 R q qi + 1 := by
    rw [← jmH3_2_sub_one R hqi, sub_add_cancel]
  have hT2 : hecke3T2 R q qi * hecke3T2 R q qi = (q - qi) • hecke3T2 R q qi + 1 :=
    Hecke.σ_quadratic_qou R q qi 2 hqi 1
  unfold jmH3_3 hecke3HalfTwist
  rw [hT1]
  calc hecke3T2 R q qi * ((q - qi) • hecke3T1 R q qi + 1) * hecke3T2 R q qi - 1
      = (q - qi) • (hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi) +
          hecke3T2 R q qi * hecke3T2 R q qi - 1 := by
          simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
    _ = (q - qi) • (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) +
          ((q - qi) • hecke3T2 R q qi + 1) - 1 := by
          rw [← hecke3_braid, hT2]
    _ = (q - qi) • (hecke3T2 R q qi + hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) := by
          rw [smul_add]
          abel

/-- **Exact `h`-Expansion of `J₁ + J₂ + J₃` (`jmH3_sum_expand`):**
`J₁ + J₂ + J₃ = 3 + (q - qi) • (T₁ + T₂ + T₁ * T₂ * T₁)`. -/
theorem jmH3_sum_expand {q qi : R} (hqi : q * qi = 1) :
    jmH3_1 R q qi + jmH3_2 R q qi + jmH3_3 R q qi =
      (3 : Hecke R q qi 2) +
        (q - qi) • (hecke3T1 R q qi + hecke3T2 R q qi + hecke3HalfTwist R q qi) := by
  have h2 : jmH3_2 R q qi = (q - qi) • hecke3T1 R q qi + 1 := by
    rw [← jmH3_2_sub_one R hqi, sub_add_cancel]
  have h3 : jmH3_3 R q qi = (q - qi) • (hecke3T2 R q qi + hecke3HalfTwist R q qi) + 1 := by
    rw [← jmH3_3_sub_one R hqi, sub_add_cancel]
  unfold jmH3_1
  rw [h2, h3]
  simp only [smul_add]
  have hthree : (3 : Hecke R q qi 2) = 1 + 1 + 1 := by norm_num
  rw [hthree]
  abel

/-- Basis reduction of `Δ₃ * T₂` and `Δ₃ * T₁` in `H₃(q)` when `q * qi = 1`. -/
theorem hecke3HalfTwist_mul_gens {q qi : R} (hqi : q * qi = 1) :
    hecke3HalfTwist R q qi * hecke3T2 R q qi =
        (q - qi) • hecke3HalfTwist R q qi + hecke3T2 R q qi * hecke3T1 R q qi ∧
      hecke3HalfTwist R q qi * hecke3T1 R q qi =
        (q - qi) • hecke3HalfTwist R q qi + hecke3T1 R q qi * hecke3T2 R q qi := by
  have hq1 : hecke3T1 R q qi * hecke3T1 R q qi = (q - qi) • hecke3T1 R q qi + 1 :=
    Hecke.σ_quadratic_qou R q qi 2 hqi 0
  have hq2 : hecke3T2 R q qi * hecke3T2 R q qi = (q - qi) • hecke3T2 R q qi + 1 :=
    Hecke.σ_quadratic_qou R q qi 2 hqi 1
  unfold hecke3HalfTwist
  refine ⟨?_, ?_⟩
  · calc (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) * hecke3T2 R q qi
        = (hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi) * hecke3T2 R q qi := by
            rw [hecke3_braid]
      _ = hecke3T2 R q qi * hecke3T1 R q qi * (hecke3T2 R q qi * hecke3T2 R q qi) := by
            simp only [mul_assoc]
      _ = hecke3T2 R q qi * hecke3T1 R q qi * ((q - qi) • hecke3T2 R q qi + 1) := by rw [hq2]
      _ = (q - qi) • (hecke3T2 R q qi * hecke3T1 R q qi * hecke3T2 R q qi) +
            hecke3T2 R q qi * hecke3T1 R q qi := by
            simp only [mul_add, mul_smul_comm, mul_one, mul_assoc]
      _ = (q - qi) • (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) +
            hecke3T2 R q qi * hecke3T1 R q qi := by rw [← hecke3_braid]
  · calc (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) * hecke3T1 R q qi
        = hecke3T1 R q qi * hecke3T2 R q qi * (hecke3T1 R q qi * hecke3T1 R q qi) := by
            simp only [mul_assoc]
      _ = hecke3T1 R q qi * hecke3T2 R q qi * ((q - qi) • hecke3T1 R q qi + 1) := by rw [hq1]
      _ = (q - qi) • (hecke3T1 R q qi * hecke3T2 R q qi * hecke3T1 R q qi) +
            hecke3T1 R q qi * hecke3T2 R q qi := by
            simp only [mul_add, mul_smul_comm, mul_one, mul_assoc]

/-- **Full Algebra Centrality of `J₁ + J₂ + J₃` (`jmH3_sum_central`):**
When `q * qi = 1`, `J₁ + J₂ + J₃` commutes with **every** element `x : Hecke R q qi 2`. -/
theorem jmH3_sum_central {q qi : R} (hqi : q * qi = 1) (x : Hecke R q qi 2) :
    Commute (jmH3_1 R q qi + jmH3_2 R q qi + jmH3_3 R q qi) x := by
  rw [jmH3_sum_expand R hqi]
  obtain ⟨hi1, hi2⟩ := hecke3HalfTwist_intertwine R q qi
  obtain ⟨hm2, hm1⟩ := hecke3HalfTwist_mul_gens R hqi
  have h3c : Commute (3 : Hecke R q qi 2) x := by
    first | exact Commute.ofNat_left 3 x | simpa using (Algebra.commutes (3 : R) x)
  refine Commute.add_left h3c ?_
  refine (hecke_central_of_commute_generators R q qi 2
    (hecke3T1 R q qi + hecke3T2 R q qi + hecke3HalfTwist R q qi) (fun i => ?_) x).smul_left (q - qi)
  fin_cases i
  · change (hecke3T1 R q qi + hecke3T2 R q qi + hecke3HalfTwist R q qi) * hecke3T1 R q qi =
      hecke3T1 R q qi * (hecke3T1 R q qi + hecke3T2 R q qi + hecke3HalfTwist R q qi)
    simp only [add_mul, mul_add, hi1, hm2, hm1]
    abel
  · change (hecke3T1 R q qi + hecke3T2 R q qi + hecke3HalfTwist R q qi) * hecke3T2 R q qi =
      hecke3T2 R q qi * (hecke3T1 R q qi + hecke3T2 R q qi + hecke3HalfTwist R q qi)
    simp only [add_mul, mul_add, hi2, hm2, hm1]
    abel

/-- **Exact Cubic `h`-Expansion of `J₂ * J₃` in the 6-Element `H₃(q)` Basis (`jmH3_prod_expand`):**
When `q * qi = 1` and `h = q - qi`,
`J₂ * J₃ = 1 + h • (T₁ + T₂ + Δ₃) + h² • (T₁T₂ + T₂T₁) + h³ • Δ₃`. -/
theorem jmH3_prod_expand {q qi : R} (hqi : q * qi = 1) :
    jmH3_2 R q qi * jmH3_3 R q qi =
      1 + (q - qi) • (hecke3T1 R q qi + hecke3T2 R q qi + hecke3HalfTwist R q qi) +
        ((q - qi) ^ 2) •
          (hecke3T1 R q qi * hecke3T2 R q qi + hecke3T2 R q qi * hecke3T1 R q qi) +
        ((q - qi) ^ 3) • hecke3HalfTwist R q qi := by
  set Y := hecke3T2 R q qi + hecke3HalfTwist R q qi with hY
  have h2 : jmH3_2 R q qi = 1 + (q - qi) • hecke3T1 R q qi := by
    rw [← jmH3_2_sub_one R hqi]; abel
  have h3 : jmH3_3 R q qi = 1 + (q - qi) • Y := by
    rw [hY, ← jmH3_3_sub_one R hqi]; abel
  have hprod :
      hecke3T1 R q qi * Y =
        (hecke3T1 R q qi * hecke3T2 R q qi + hecke3T2 R q qi * hecke3T1 R q qi) +
          (q - qi) • hecke3HalfTwist R q qi := by
    rw [hY, mul_add, (hecke3HalfTwist_intertwine R q qi).1, (hecke3HalfTwist_mul_gens R hqi).1]
    abel
  calc jmH3_2 R q qi * jmH3_3 R q qi
      = (1 + (q - qi) • hecke3T1 R q qi) * (1 + (q - qi) • Y) := by rw [h2, h3]
    _ = 1 + (q - qi) • hecke3T1 R q qi + (q - qi) • Y +
          ((q - qi) * (q - qi)) • (hecke3T1 R q qi * Y) := by
          rw [mul_add, add_mul, add_mul, mul_one, mul_one, one_mul,
            smul_mul_assoc, mul_smul_comm, smul_smul]
          abel
    _ = 1 + (q - qi) • (hecke3T1 R q qi + hecke3T2 R q qi + hecke3HalfTwist R q qi) +
          ((q - qi) ^ 2) •
            (hecke3T1 R q qi * hecke3T2 R q qi + hecke3T2 R q qi * hecke3T1 R q qi) +
          ((q - qi) ^ 3) • hecke3HalfTwist R q qi := by
          rw [hprod, hY]
          simp only [smul_add, smul_smul, ← sq]
          rw [show (q - qi) ^ 2 * (q - qi) = (q - qi) ^ 3 by ring]
          abel

/-! ### §3B. General-`n` Multiplicative `J_k` ↔ Reflection Sum & `q = 1` Specialization to `R[S_{n+1}]` -/

/-- Recursive `q`-Jucys–Murphy family `heckeJM R q qi n k` in `Hecke R q qi n` (`H_{n+1}(q)`):
`J_0 = 1` and `J_{k+1} = σ_k * J_k * σ_k` for `k < n`. -/
noncomputable def heckeJM (q qi : R) (n : ℕ) : ℕ → Hecke R q qi n
  | 0 => 1
  | k + 1 =>
    if hk : k < n then
      Hecke.σ R q qi n ⟨k, hk⟩ * heckeJM q qi n k * Hecke.σ R q qi n ⟨k, hk⟩
    else heckeJM q qi n k

/-- Palindromic Hecke reflection element `heckeReflection R q qi n i k` (`0 ≤ i < k ≤ n`)
representing `σ_{k-1} ⋯ σ_{i+1} σ_i σ_{i+1} ⋯ σ_{k-1} ∈ Hecke R q qi n`. -/
noncomputable def heckeReflection (q qi : R) (n i : ℕ) : ℕ → Hecke R q qi n
  | 0 => 0
  | k + 1 =>
    if hk : k < n then
      if i = k then Hecke.σ R q qi n ⟨k, hk⟩
      else if i < k then
        Hecke.σ R q qi n ⟨k, hk⟩ * heckeReflection q qi n i k * Hecke.σ R q qi n ⟨k, hk⟩
      else 0
    else 0

/-- **General-`n` Reflection Expansion of `J_k - 1` (`heckeJM_sub_one_eq_sum_reflections`):**
For every `n : ℕ` and every `k ≤ n`, when `q * qi = 1`,
`heckeJM R q qi n k - 1 = (q - qi) • ∑ i ∈ Finset.range k, heckeReflection R q qi n i k`. -/
theorem heckeJM_sub_one_eq_sum_reflections {q qi : R} (hqi : q * qi = 1) (n : ℕ) :
    ∀ k : ℕ, k ≤ n →
      heckeJM R q qi n k - 1 =
        (q - qi) • ∑ i ∈ Finset.range k, heckeReflection R q qi n i k
  | 0, _ => by simp [heckeJM]
  | k + 1, hk1 => by
    have hk : k < n := hk1
    have ih := heckeJM_sub_one_eq_sum_reflections hqi n k (Nat.le_of_lt hk)
    have hJk : heckeJM R q qi n k =
        1 + (q - qi) • ∑ i ∈ Finset.range k, heckeReflection R q qi n i k := by
      rw [← ih]; abel
    have hstep : heckeJM R q qi n (k + 1) =
        Hecke.σ R q qi n ⟨k, hk⟩ * heckeJM R q qi n k * Hecke.σ R q qi n ⟨k, hk⟩ :=
      dif_pos hk
    have hquad := Hecke.σ_quadratic_qou R q qi n hqi ⟨k, hk⟩
    have hdiag : heckeReflection R q qi n k (k + 1) = Hecke.σ R q qi n ⟨k, hk⟩ := by
      simp [heckeReflection, hk]
    have hconj :
        ∀ i ∈ Finset.range k,
          Hecke.σ R q qi n ⟨k, hk⟩ * heckeReflection R q qi n i k * Hecke.σ R q qi n ⟨k, hk⟩ =
            heckeReflection R q qi n i (k + 1) := by
      intro i hi
      have hik : i < k := Finset.mem_range.mp hi
      have hne : i ≠ k := Nat.ne_of_lt hik
      simp [heckeReflection, hk, hne, hik]
    rw [hstep, hJk, Finset.sum_range_succ, hdiag]
    simp only [mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc, hquad,
      Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_congr rfl hconj, smul_add]
    abel

/-- Adjacent transposition `(i, i + 1) ∈ Equiv.Perm (Fin (n + 1))` for `i : Fin n`. -/
def adjTransposition {n : ℕ} (i : Fin n) : Equiv.Perm (Fin (n + 1)) :=
  Equiv.swap ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩

/-- Classical additive Young–Jucys–Murphy element `L_k = ∑_{i < k} (i k)` in `R[S_{n+1}]`. -/
noncomputable def symmAdditiveJM (n k : ℕ) (hk : k ≤ n) :
    MonoidAlgebra R (Equiv.Perm (Fin (n + 1))) :=
  ∑ i ∈ (Finset.range k).attach,
    MonoidAlgebra.of R (Equiv.Perm (Fin (n + 1)))
      (Equiv.swap ⟨i.1, Nat.lt_succ_of_lt (lt_of_lt_of_le (Finset.mem_range.mp i.2) hk)⟩
        ⟨k, Nat.lt_succ_of_le hk⟩)

/-- **`q = 1` Specialization Algebra Homomorphism (`heckeToSymmGroupAlg`):**
Maps `Hecke R 1 1 n` (`H_{n+1}(1)`) to `MonoidAlgebra R (Equiv.Perm (Fin (n + 1)))` via
`σ_i ↦ (i, i + 1)`. -/
noncomputable def heckeToSymmGroupAlg (n : ℕ) :
    Hecke R 1 1 n →ₐ[R] MonoidAlgebra R (Equiv.Perm (Fin (n + 1))) :=
  Hecke.lift R 1 1 n
    (fun i => MonoidAlgebra.of R (Equiv.Perm (Fin (n + 1))) (adjTransposition i))
    (fun i => by
      rw [← map_mul, adjTransposition, Equiv.swap_mul_self, map_one, sub_self, zero_smul,
        mul_one, one_smul, zero_add])
    (fun i hi => by
      simp only [← map_mul]
      congr 1
      ext x
      unfold adjTransposition
      simp only [Equiv.Perm.mul_apply, Equiv.swap_apply_def]
      have h01 : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (n + 1)) ≠
          ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩ := Fin.ne_of_val_ne (by simp)
      have h12 : (⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩ : Fin (n + 1)) ≠
          ⟨i.val + 1 + 1, Nat.succ_lt_succ hi⟩ := Fin.ne_of_val_ne (by simp)
      have h02 : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (n + 1)) ≠
          ⟨i.val + 1 + 1, Nat.succ_lt_succ hi⟩ := Fin.ne_of_val_ne (by simp; omega)
      have eq1 : (⟨(⟨i.val + 1, hi⟩ : Fin n).val,
          Nat.lt_succ_of_lt (⟨i.val + 1, hi⟩ : Fin n).isLt⟩ : Fin (n + 1)) =
          ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩ := rfl
      rw [eq1]
      by_cases hx0 : x = ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ <;>
        by_cases hx1 : x = ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩ <;>
        by_cases hx2 : x = ⟨i.val + 1 + 1, Nat.succ_lt_succ hi⟩ <;>
        subst_vars <;> split_ifs <;> tauto)
    (fun i j hij => by
      simp only [← map_mul]
      congr 1
      have hdisj : Equiv.Perm.Disjoint (adjTransposition i) (adjTransposition j) := by
        intro x
        unfold adjTransposition
        have h1 : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (n + 1)) ≠
            ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ := Fin.ne_of_val_ne (by simp; omega)
        have h2 : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (n + 1)) ≠
            ⟨j.val + 1, Nat.succ_lt_succ j.isLt⟩ := Fin.ne_of_val_ne (by simp; omega)
        have h3 : (⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩ : Fin (n + 1)) ≠
            ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ := Fin.ne_of_val_ne (by simp; omega)
        have h4 : (⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩ : Fin (n + 1)) ≠
            ⟨j.val + 1, Nat.succ_lt_succ j.isLt⟩ := Fin.ne_of_val_ne (by simp; omega)
        by_cases hx1 : x = ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
        · subst hx1; right; exact Equiv.swap_apply_of_ne_of_ne h1 h2
        by_cases hx2 : x = ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩
        · subst hx2; right; exact Equiv.swap_apply_of_ne_of_ne h3 h4
        left; exact Equiv.swap_apply_of_ne_of_ne hx1 hx2
      exact hdisj.commute)

/-- At `q = 1`, `heckeToSymmGroupAlg` maps every Hecke reflection `heckeReflection R 1 1 n i k`
(`i < k ≤ n`) to the transposition `(i k) ∈ R[S_{n+1}]`. -/
theorem heckeToSymmGroupAlg_reflection (n : ℕ) :
    ∀ (k : ℕ) (hk : k ≤ n) (i : ℕ) (hik : i < k),
      heckeToSymmGroupAlg R n (heckeReflection R 1 1 n i k) =
        MonoidAlgebra.of R (Equiv.Perm (Fin (n + 1)))
          (Equiv.swap ⟨i, Nat.lt_succ_of_lt (lt_of_lt_of_le hik hk)⟩
            ⟨k, Nat.lt_succ_of_le hk⟩)
  | 0, _, _, hik => absurd hik (Nat.not_lt_zero _)
  | k + 1, hk1, i, hik1 => by
    have hk : k < n := hk1
    rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hik1) with rfl | hik
    · have hdiag : heckeReflection R 1 1 n i (i + 1) = Hecke.σ R 1 1 n ⟨i, hk⟩ := by
        simp [heckeReflection, hk]
      rw [hdiag]
      unfold heckeToSymmGroupAlg
      rw [Hecke.lift_σ]
      rfl
    · have hne : i ≠ k := Nat.ne_of_lt hik
      have hrec : heckeReflection R 1 1 n i (k + 1) =
          Hecke.σ R 1 1 n ⟨k, hk⟩ * heckeReflection R 1 1 n i k * Hecke.σ R 1 1 n ⟨k, hk⟩ := by
        simp [heckeReflection, hk, hne, hik]
      rw [hrec, map_mul, map_mul, heckeToSymmGroupAlg_reflection n k (Nat.le_of_lt hk) i hik]
      have hσ : heckeToSymmGroupAlg R n (Hecke.σ R 1 1 n ⟨k, hk⟩) =
          MonoidAlgebra.of R (Equiv.Perm (Fin (n + 1))) (adjTransposition ⟨k, hk⟩) := by
        unfold heckeToSymmGroupAlg; rw [Hecke.lift_σ]
      rw [hσ, ← map_mul, ← map_mul]
      congr 1
      unfold adjTransposition
      set a : Fin (n + 1) := ⟨i, Nat.lt_succ_of_lt (lt_of_lt_of_le hik (Nat.le_of_lt hk))⟩
      set b : Fin (n + 1) := ⟨k, Nat.lt_succ_of_lt hk⟩
      set c : Fin (n + 1) := ⟨k + 1, Nat.succ_lt_succ hk⟩
      have hab : a ≠ b := Fin.ne_of_val_ne (by dsimp [a, b]; omega)
      have hac : a ≠ c := Fin.ne_of_val_ne (by dsimp [a, c]; omega)
      have hconj := Equiv.swap_apply_apply (Equiv.swap b c) a b
      rw [Equiv.swap_inv, Equiv.swap_apply_of_ne_of_ne hab hac, Equiv.swap_apply_left] at hconj
      exact hconj.symm

/-- **Additive-to-Multiplicative Jucys–Murphy Specialization Bridge (`heckeToSymmGroupAlg_sum_reflections`):**
Combining `heckeJM_sub_one_eq_sum_reflections` (`J_k - 1 = (q - qi) • ∑_{i < k} R_{i,k}`) with the
`q = 1` specialization shows that the coefficient of `(q - q⁻¹)` in `J_k - 1` specializes at `q = 1`
identically to the classical additive Jucys–Murphy element `L_k = ∑_{i < k} (i k) ∈ R[S_{n+1}]`. -/
theorem heckeToSymmGroupAlg_sum_reflections (n k : ℕ) (hk : k ≤ n) :
    heckeToSymmGroupAlg R n (∑ i ∈ Finset.range k, heckeReflection R 1 1 n i k) =
      symmAdditiveJM R n k hk := by
  rw [map_sum, ← Finset.sum_attach (Finset.range k)]
  unfold symmAdditiveJM
  refine Finset.sum_congr rfl fun i _ => ?_
  exact heckeToSymmGroupAlg_reflection R n k hk i.1 (Finset.mem_range.mp i.2)

end HeckeJucysMurphyDeformation

end HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy

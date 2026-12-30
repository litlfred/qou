import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Divided-Power and `q`-Exponential Tangent Dictionary (`rem:divided-power-and-q-exponential-tangent-dictionary`)

Self-contained `[CommRing R]` formal anchor for the unified six-pillar tangent-to-operator
dictionary in Chapter 5 (`braids-and-knots`):

1. **Hasse–Schmidt derivations over arbitrary `[CommRing R]` (Pillars 1 & 4):**
   `HasseSchmidtDerivation R A` packages an indexed family `D : ℕ → (A →ₗ[R] A)` satisfying
   `D 0 = id`, the higher Leibniz rule `D n (a * b) = ∑ i ∈ Finset.range (n + 1), D i a * D (n - i) b`,
   and iterative Vandermonde-binomial composition
   `D i (D j a) = Nat.choose (i + j) i • D (i + j) a` without requiring `1 / n!` denominators.
   Proved declarations:
   - `hasseSchmidt_one_leibniz` & `hasseSchmidt_map_one_succ`: `D 1` is an ordinary `R`-linear
     derivation (`D 1 (a * b) = D 1 a * b + a * D 1 b`, `D (n + 1) 1 = 0` for all `n`);
   - `hasseSchmidt_iter_one_eq_factorial`: iterating the tangent derivation `D 1` `n` times
     satisfies `(D 1)^[n] a = n! • D n a` over any `[CommRing R]`, exhibiting `D n` as the
     characteristic-free divided-power replacement for `(1 / n!) (D 1)^n`.

2. **Quillen augmentation-filtration commutator linearisation (Pillar 5):**
   Over any associative (not necessarily commutative) `[Ring B]`, for units `g, h : Bˣ` with
   augmentation increments `δ_g = g - 1` and `δ_h = h - 1`, proved declarations:
   - `augmentation_mul_sub_one`: `(g * h - 1) - ((g - 1) + (h - 1)) = (g - 1) * (h - 1)`
     (degree-1 abelianized writhe homomorphism modulo `I²`);
   - `quillen_group_commutator_factor`:
     `(g * h * g⁻¹ * h⁻¹ - 1) * (h * g) = (g - 1) * (h - 1) - (h - 1) * (g - 1)`, and
     `quillen_group_commutator_mod_cube`:
     `(g * h * g⁻¹ * h⁻¹ - 1) - ((g - 1) * (h - 1) - (h - 1) * (g - 1)) =
       ((g - 1) * (h - 1) - (h - 1) * (g - 1)) * (g⁻¹ * h⁻¹ - 1)`,
     placing `([g, h] - 1) - [g - 1, h - 1]` inside `I³`.

3. **`H_3(q)` multiplicative Jucys–Murphy tangent expansion, commutativity, and noncommutative
   inhabitation (Pillars 2, 3 & 6):**
   For any `R`-algebra `H` carrying `HeckeH3Data R H q qi` (`T₁² = (q - qi) • T₁ + 1`,
   `T₂² = (q - qi) • T₂ + 1`, `T₁ * T₂ * T₁ = T₂ * T₁ * T₂`), the multiplicative Jucys–Murphy
   elements `J₂ = T₁²` and `J₃ = T₂ * T₁² * T₂` satisfy:
   - `jucysMurphy_J2_sub_one`: `J₂ - 1 = (q - qi) • T₁`;
   - `jucysMurphy_J3_sub_one`: `J₃ - 1 = (q - qi) • (T₂ + T₁ * T₂ * T₁)`;
   - `jucysMurphy_J2_J3_comm`: `J₂ * J₃ = J₃ * J₂`;
   - `noncommHeckeH3Matrix` & `noncommHeckeH3Matrix_noncomm`: explicit `2 × 2` integer matrix
     model with `T₁ * T₂ ≠ T₂ * T₁`, witnessing non-vacuous noncommutative inhabitation.

-- Ref: [magnus1954] Magnus, On the exponential solution of differential equations for a linear operator (1954)
-- Ref: [chen1977] Chen, Iterated path integrals, Bull. Amer. Math. Soc. 83 (1977), 831-879
-- Ref: [drinfeld1990] Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990), 1419-1457
-- Ref: [barnatan1995] Bar-Natan, On the Vassiliev knot invariants, Topology 34 (1995), 423-472
-- Ref: [kirillov-reshetikhin1990] Kirillov & Reshetikhin, q-Weyl group and universal R-matrices (1990)
-- Ref: [faddeev_kashaev1994] Faddeev & Kashaev, Quantum dilogarithm, Mod. Phys. Lett. A 9 (1994), 427-434
-- Ref: [hasse-schmidt1937] Hasse & Schmidt, Noch eine Begrundung der Theorie der hoheren Differentialquotienten (1937)
-- Ref: [vojta2007] Vojta, Jets via Hasse-Schmidt derivations, Diophantine Geometry (2007), 335-361
-- Ref: [narvaez-macarro2009] Narvaez Macarro, Hasse-Schmidt derivations, divided powers and differential smoothness (2009)
-- Ref: [quillen1968] Quillen, On the associated graded ring of a group ring, J. Algebra 10 (1968), 411-418
-- Ref: [papadima-suciu2004] Papadima & Suciu, Chen Lie algebras, IMRN 2004(21), 1057-1086
-- Ref: [okounkov-vershik1996] Okounkov & Vershik, A new approach to representation theory of symmetric groups (1996)
-- Ref: [vershik-okounkov2005] Vershik & Okounkov, Representation theory of the symmetric groups II (2005)
-- Ref: [isaev-ogievetsky2005] Isaev & Ogievetsky, On representations of Hecke algebras, Czech. J. Phys. 55 (2005)
-- Ref: [isaev-ogievetsky2008] Isaev & Ogievetsky, On the idempotents of Hecke algebras, Lett. Math. Phys. 85 (2008)
-- Ref: [isaev-ogievetsky2009] Isaev & Ogievetsky, Representations of A-type Hecke algebras, arXiv:0912.3701 (2009)
-- Ref: [ram1997] Ram, Seminormal representations of Weyl groups and Iwahori-Hecke algebras (1997)
-/

namespace QOU.BraidKnot.DividedPowerTangentDictionary

open scoped BigOperators

/-! ## 1. Hasse–Schmidt Derivations over `[CommRing R]` -/

section HasseSchmidt

/-- An iterative **Hasse–Schmidt derivation** on an `R`-algebra `A`: a sequence of `R`-linear
    maps `D n : A →ₗ[R] A` with `D 0 = id`, satisfying the higher Leibniz rule and the
    Vandermonde-binomial iteration identity `D i (D j a) = C(i + j, i) • D (i + j) a`. -/
-- Ref: [hasse-schmidt1937] Hasse & Schmidt, J. Reine Angew. Math. 177 (1937), 215-237
-- Ref: [vojta2007] Vojta, Jets via Hasse-Schmidt derivations (2007), §1
-- Ref: [narvaez-macarro2009] Narvaez Macarro, Ann. Inst. Fourier 59 (2009), §1
structure HasseSchmidtDerivation (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] where
  toFun : ℕ → (A →ₗ[R] A)
  zero_eq : ∀ a : A, toFun 0 a = a
  leibniz : ∀ (n : ℕ) (a b : A),
    toFun n (a * b) = ∑ i ∈ Finset.range (n + 1), toFun i a * toFun (n - i) b
  iter_choose : ∀ (i j : ℕ) (a : A),
    toFun i (toFun j a) = Nat.choose (i + j) i • toFun (i + j) a

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- The degree-1 component `D 1` of any Hasse–Schmidt derivation satisfies the classical
    Leibniz rule `D 1 (a * b) = D 1 a * b + a * D 1 b`. -/
-- Ref: [hasse-schmidt1937] Hasse & Schmidt (1937), §1
theorem hasseSchmidt_one_leibniz (D : HasseSchmidtDerivation R A) (a b : A) :
    D.toFun 1 (a * b) = D.toFun 1 a * b + a * D.toFun 1 b := by
  rw [D.leibniz 1 a b, Finset.sum_range_succ, Finset.sum_range_one]
  simp only [Nat.sub_zero, Nat.sub_self, D.zero_eq]
  ring

/-- Every positive-degree component `D (n + 1)` vanishes on `1 : A`. -/
-- Ref: [vojta2007] Vojta, Jets via Hasse-Schmidt derivations (2007), Remark (b) after Definition 1.1
theorem hasseSchmidt_map_one_succ (D : HasseSchmidtDerivation R A) :
    ∀ n : ℕ, D.toFun (n + 1) 1 = 0 := by
  intro n
  refine Nat.strongRecOn n (fun m ihm => ?_)
  rcases m with _ | k
  · have h := hasseSchmidt_one_leibniz D 1 1
    simp only [one_mul, mul_one] at h
    calc D.toFun 1 1 = (D.toFun 1 1 + D.toFun 1 1) - D.toFun 1 1 := by ring
      _ = D.toFun 1 1 - D.toFun 1 1 := by rw [← h]
      _ = 0 := sub_self _
  · have hmul := D.leibniz (k + 2) 1 1
    rw [one_mul, Finset.sum_range_succ, Finset.sum_range_succ'] at hmul
    have hmid : ∑ i ∈ Finset.range (k + 1), D.toFun (i + 1) 1 * D.toFun (k + 2 - (i + 1)) 1 = 0 := by
      refine Finset.sum_eq_zero (fun i hi => ?_)
      rw [ihm i (Finset.mem_range.mp hi), zero_mul]
    rw [hmid] at hmul
    simp only [Nat.sub_zero, Nat.sub_self, D.zero_eq, one_mul, mul_one, zero_add] at hmul
    calc D.toFun (k + 2) 1 = (D.toFun (k + 2) 1 + D.toFun (k + 2) 1) - D.toFun (k + 2) 1 := by ring
      _ = D.toFun (k + 2) 1 - D.toFun (k + 2) 1 := by rw [← hmul]
      _ = 0 := sub_self _

/-- **Divided-power factorial identity**: iterating the tangent derivation `D 1` `n` times
    equals `n! • D n` unconditionally over any `[CommRing R]`. -/
-- Ref: [hasse-schmidt1937] Hasse & Schmidt (1937), §2
-- Ref: [narvaez-macarro2009] Narvaez Macarro (2009), §1.2
theorem hasseSchmidt_iter_one_eq_factorial (D : HasseSchmidtDerivation R A) (n : ℕ) (a : A) :
    (D.toFun 1)^[n] a = Nat.factorial n • D.toFun n a := by
  induction n with
  | zero =>
    simp [D.zero_eq]
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, map_nsmul, D.iter_choose 1 k a, smul_smul]
    have hchoose : Nat.factorial k * Nat.choose (1 + k) 1 = Nat.factorial (k + 1) := by
      rw [Nat.add_comm 1 k, Nat.choose_one_right, Nat.factorial_succ]
      ring
    rw [hchoose, Nat.add_comm 1 k]

end HasseSchmidt

/-! ## 2. Quillen Augmentation-Filtration Commutator Linearisation -/

section QuillenAugmentation

/-- Degree-1 augmentation-ideal identity in any associative ring `B`:
    `(g * h - 1) - ((g - 1) + (h - 1)) = (g - 1) * (h - 1)`, so `g ↦ g - 1 mod I²` is
    additive (recovering the abelianized writhe homomorphism on `B₃`). -/
-- Ref: [quillen1968] Quillen, On the associated graded ring of a group ring, J. Algebra 10 (1968)
theorem augmentation_mul_sub_one {B : Type*} [Ring B] (g h : B) :
    (g * h - 1) - ((g - 1) + (h - 1)) = (g - 1) * (h - 1) := by
  noncomm_ring

/-- Exact noncommutative group-commutator identity in any associative ring `B`: for units
    `g, h : Bˣ`, right-multiplying `[g, h] - 1` by `h * g` produces the exact Lie commutator
    of the tangent increments `g - 1` and `h - 1`. -/
-- Ref: [quillen1968] Quillen, J. Algebra 10 (1968), §2
-- Ref: [papadima-suciu2004] Papadima & Suciu, Chen Lie algebras, IMRN 2004(21), §2
theorem quillen_group_commutator_factor {B : Type*} [Ring B] (g h : Bˣ) :
    ((g : B) * (h : B) * ↑(g⁻¹) * ↑(h⁻¹) - 1) * ((h : B) * (g : B)) =
      ((g : B) - 1) * ((h : B) - 1) - ((h : B) - 1) * ((g : B) - 1) := by
  have hg : ↑(g⁻¹) * (g : B) = 1 := Units.inv_mul g
  have hh : ↑(h⁻¹) * (h : B) = 1 := Units.inv_mul h
  calc ((g : B) * (h : B) * ↑(g⁻¹) * ↑(h⁻¹) - 1) * ((h : B) * (g : B))
      = (g : B) * (h : B) * ↑(g⁻¹) * (↑(h⁻¹) * (h : B)) * (g : B) - (h : B) * (g : B) := by
          noncomm_ring
    _ = (g : B) * (h : B) * (↑(g⁻¹) * (g : B)) - (h : B) * (g : B) := by
          rw [hh, mul_one]; noncomm_ring
    _ = (g : B) * (h : B) - (h : B) * (g : B) := by
          rw [hg, mul_one]
    _ = ((g : B) - 1) * ((h : B) - 1) - ((h : B) - 1) * ((g : B) - 1) := by
          noncomm_ring

/-- Modulo `I³`, `[g, h] - 1` equals the Lie bracket `[g - 1, h - 1]`: their difference
    factors explicitly as `[g - 1, h - 1] * (g⁻¹ * h⁻¹ - 1) ∈ I² · I = I³`. -/
-- Ref: [quillen1968] Quillen, J. Algebra 10 (1968), Theorem 1
theorem quillen_group_commutator_mod_cube {B : Type*} [Ring B] (g h : Bˣ) :
    ((g : B) * (h : B) * ↑(g⁻¹) * ↑(h⁻¹) - 1) -
      (((g : B) - 1) * ((h : B) - 1) - ((h : B) - 1) * ((g : B) - 1)) =
      (((g : B) - 1) * ((h : B) - 1) - ((h : B) - 1) * ((g : B) - 1)) *
        (↑(g⁻¹) * ↑(h⁻¹) - 1) := by
  have hfac := quillen_group_commutator_factor g h
  have hinv : ((h : B) * (g : B)) * (↑(g⁻¹) * ↑(h⁻¹)) = 1 := by
    calc ((h : B) * (g : B)) * (↑(g⁻¹) * ↑(h⁻¹))
        = (h : B) * ((g : B) * ↑(g⁻¹)) * ↑(h⁻¹) := by noncomm_ring
      _ = (h : B) * 1 * ↑(h⁻¹) := by rw [Units.mul_inv g]
      _ = 1 := by rw [mul_one, Units.mul_inv h]
  have hcomm : (g : B) * (h : B) * ↑(g⁻¹) * ↑(h⁻¹) - 1 =
      (((g : B) - 1) * ((h : B) - 1) - ((h : B) - 1) * ((g : B) - 1)) *
        (↑(g⁻¹) * ↑(h⁻¹)) := by
    calc (g : B) * (h : B) * ↑(g⁻¹) * ↑(h⁻¹) - 1
        = ((g : B) * (h : B) * ↑(g⁻¹) * ↑(h⁻¹) - 1) * 1 := (mul_one _).symm
      _ = ((g : B) * (h : B) * ↑(g⁻¹) * ↑(h⁻¹) - 1) * (((h : B) * (g : B)) * (↑(g⁻¹) * ↑(h⁻¹))) := by
          rw [hinv]
      _ = (((g : B) * (h : B) * ↑(g⁻¹) * ↑(h⁻¹) - 1) * ((h : B) * (g : B))) * (↑(g⁻¹) * ↑(h⁻¹)) := by
          noncomm_ring
      _ = (((g : B) - 1) * ((h : B) - 1) - ((h : B) - 1) * ((g : B) - 1)) * (↑(g⁻¹) * ↑(h⁻¹)) := by
          rw [hfac]
  rw [hcomm]
  noncomm_ring

end QuillenAugmentation

/-! ## 3. Three-Strand Iwahori–Hecke Jucys–Murphy Tangent Expansion & Commutativity -/

section HeckeJucysMurphy

/-- Presentation data for the three-strand Iwahori–Hecke algebra `H₃(q)` over `[CommRing R]`
    with quadratic law `Tₖ² = (q - qi) • Tₖ + 1` (`(Tₖ - q)(Tₖ + q⁻¹) = 0` when `q * qi = 1`)
    and Artin braid relation `T₁ * T₂ * T₁ = T₂ * T₁ * T₂`. -/
-- Ref: [ram1997] Ram, Seminormal representations of Weyl groups and Iwahori-Hecke algebras (1997)
-- Ref: [isaev-ogievetsky2009] Isaev & Ogievetsky, Representations of A-type Hecke algebras (2009), §2
structure HeckeH3Data (R H : Type*) [CommRing R] [Ring H] [Algebra R H] (q qi : R) where
  T1 : H
  T2 : H
  T1_sq : T1 * T1 = (q - qi) • T1 + 1
  T2_sq : T2 * T2 = (q - qi) • T2 + 1
  braid : T1 * T2 * T1 = T2 * T1 * T2

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H] {q qi : R}

/-- Second multiplicative Jucys–Murphy element `J₂ = T₁²` in `H₃(q)`. -/
def HeckeH3Data.J2 (h : HeckeH3Data R H q qi) : H :=
  h.T1 * h.T1

/-- Third multiplicative Jucys–Murphy element `J₃ = T₂ * T₁² * T₂` in `H₃(q)`. -/
def HeckeH3Data.J3 (h : HeckeH3Data R H q qi) : H :=
  h.T2 * h.T1 * h.T1 * h.T2

/-- Finite-difference tangent expansion of `J₂`: `J₂ - 1 = (q - qi) • T₁`. -/
-- Ref: [isaev-ogievetsky2005] Isaev & Ogievetsky, Czech. J. Phys. 55 (2005), 1433-1441
theorem jucysMurphy_J2_sub_one (h : HeckeH3Data R H q qi) :
    h.J2 - 1 = (q - qi) • h.T1 := by
  unfold HeckeH3Data.J2
  rw [h.T1_sq]
  abel

/-- Finite-difference tangent expansion of `J₃`:
    `J₃ - 1 = (q - qi) • (T₂ + T₁ * T₂ * T₁)`, recovering the transposition sum
    `L₃ = (2, 3) + (1, 3)` upon dividing by `q - q⁻¹` and specializing `q → 1`. -/
-- Ref: [isaev-ogievetsky2008] Isaev & Ogievetsky, Lett. Math. Phys. 85 (2008), 79-90
-- Ref: [isaev-ogievetsky2009] Isaev & Ogievetsky, arXiv:0912.3701 (2009), equation (2.3)
theorem jucysMurphy_J3_sub_one (h : HeckeH3Data R H q qi) :
    h.J3 - 1 = (q - qi) • (h.T2 + h.T1 * h.T2 * h.T1) := by
  have hmid : h.T2 * (h.T1 * h.T1) * h.T2 =
      (q - qi) • (h.T2 * h.T1 * h.T2) + h.T2 * h.T2 := by
    calc h.T2 * (h.T1 * h.T1) * h.T2
        = (h.T2 * ((q - qi) • h.T1 + 1)) * h.T2 := by rw [h.T1_sq]
      _ = (h.T2 * ((q - qi) • h.T1)) * h.T2 + (h.T2 * 1) * h.T2 := by rw [mul_add, add_mul]
      _ = (q - qi) • (h.T2 * h.T1 * h.T2) + h.T2 * h.T2 := by
          rw [mul_one, Algebra.mul_smul_comm, Algebra.smul_mul_assoc, mul_assoc]
  unfold HeckeH3Data.J3
  calc h.T2 * h.T1 * h.T1 * h.T2 - 1
      = h.T2 * (h.T1 * h.T1) * h.T2 - 1 := by noncomm_ring
    _ = (q - qi) • (h.T2 * h.T1 * h.T2) + h.T2 * h.T2 - 1 := by rw [hmid]
    _ = (q - qi) • (h.T1 * h.T2 * h.T1) + ((q - qi) • h.T2 + 1) - 1 := by
          rw [← h.braid, h.T2_sq]
    _ = (q - qi) • (h.T2 + h.T1 * h.T2 * h.T1) := by
          rw [smul_add]; abel

/-- Helper: whenever `a * b = b * a` in an `R`-algebra `H`, their scalar-shifted units
    `δ • a + 1` and `δ • b + 1` also commute. -/
private theorem smul_add_one_comm (δ : R) {a b : H} (hab : a * b = b * a) :
    (δ • a + 1) * (δ • b + 1) = (δ • b + 1) * (δ • a + 1) := by
  have h1 : (δ • a) * (δ • b) = (δ * δ) • (a * b) := by
    rw [Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul]
  have h2 : (δ • b) * (δ • a) = (δ * δ) • (a * b) := by
    rw [Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul, hab]
  calc (δ • a + 1) * (δ • b + 1)
      = ((δ • a) * (δ • b) + (δ • a) * 1) + (1 * (δ • b) + (1 : H) * 1) := by
          rw [add_mul, mul_add, mul_add]
    _ = (δ • a) * (δ • b) + δ • a + δ • b + 1 := by
          rw [mul_one, one_mul, mul_one]; abel
    _ = (δ • b) * (δ • a) + δ • b + δ • a + 1 := by rw [h1, h2]; abel
    _ = ((δ • b) * (δ • a) + (δ • b) * 1) + (1 * (δ • a) + (1 : H) * 1) := by
          rw [mul_one, one_mul, mul_one]; abel
    _ = (δ • b + 1) * (δ • a + 1) := by
          rw [← mul_add, ← mul_add, ← add_mul]

/-- **Commutativity of the multiplicative Jucys–Murphy subalgebra in `H₃(q)`**:
    `J₂ * J₃ = J₃ * J₂` over any `[CommRing R]`. -/
-- Ref: [okounkov-vershik1996] Okounkov & Vershik, Selecta Math. (N.S.) 2 (1996), 581-605
-- Ref: [vershik-okounkov2005] Vershik & Okounkov, J. Math. Sci. 131 (2005), 5471-5494
-- Ref: [ram1997] Ram, Proc. London Math. Soc. 75 (1997), 99-133
theorem jucysMurphy_J2_J3_comm (h : HeckeH3Data R H q qi) :
    h.J2 * h.J3 = h.J3 * h.J2 := by
  let δ : R := q - qi
  have hcomm_core : h.T1 * (h.T2 + h.T1 * h.T2 * h.T1) =
      (h.T2 + h.T1 * h.T2 * h.T1) * h.T1 := by
    have hL : h.T1 * (h.T1 * h.T2 * h.T1) = δ • (h.T1 * h.T2 * h.T1) + h.T2 * h.T1 := by
      calc h.T1 * (h.T1 * h.T2 * h.T1)
          = (h.T1 * h.T1) * (h.T2 * h.T1) := by noncomm_ring
        _ = (δ • h.T1 + 1) * (h.T2 * h.T1) := by rw [h.T1_sq]
        _ = δ • (h.T1 * h.T2 * h.T1) + h.T2 * h.T1 := by
            rw [add_mul, one_mul, Algebra.smul_mul_assoc, mul_assoc]
    have hR : (h.T1 * h.T2 * h.T1) * h.T1 = δ • (h.T1 * h.T2 * h.T1) + h.T1 * h.T2 := by
      calc (h.T1 * h.T2 * h.T1) * h.T1
          = (h.T2 * h.T1 * h.T2) * h.T1 := by rw [h.braid]
        _ = h.T2 * (h.T1 * h.T2 * h.T1) := by noncomm_ring
        _ = h.T2 * (h.T2 * h.T1 * h.T2) := by rw [h.braid]
        _ = (h.T2 * h.T2) * (h.T1 * h.T2) := by noncomm_ring
        _ = (δ • h.T2 + 1) * (h.T1 * h.T2) := by rw [h.T2_sq]
        _ = δ • (h.T2 * h.T1 * h.T2) + h.T1 * h.T2 := by
            rw [add_mul, one_mul, Algebra.smul_mul_assoc, mul_assoc]
        _ = δ • (h.T1 * h.T2 * h.T1) + h.T1 * h.T2 := by rw [← h.braid]
    rw [mul_add, add_mul, hL, hR]
    abel
  have hJ2 : h.J2 = δ • h.T1 + 1 := by
    calc h.J2 = (h.J2 - 1) + 1 := by abel
      _ = δ • h.T1 + 1 := by rw [jucysMurphy_J2_sub_one]
  have hJ3 : h.J3 = δ • (h.T2 + h.T1 * h.T2 * h.T1) + 1 := by
    calc h.J3 = (h.J3 - 1) + 1 := by abel
      _ = δ • (h.T2 + h.T1 * h.T2 * h.T1) + 1 := by rw [jucysMurphy_J3_sub_one]
  rw [hJ2, hJ3]
  exact smul_add_one_comm δ hcomm_core

/-- Explicit noncommutative `2 × 2` integer matrix model of `HeckeH3Data` at `q = qi = 1`
    (the two-dimensional irreducible reflection representation of `S₃`), witnessing that
    `HeckeH3Data` is inhabited by a genuinely noncommutative algebra (`T₁ * T₂ ≠ T₂ * T₁`). -/
def noncommHeckeH3Matrix : HeckeH3Data ℤ (Matrix (Fin 2) (Fin 2) ℤ) 1 1 where
  T1 := Matrix.of fun i j : Fin 2 =>
    if i = 0 then (if j = 0 then -1 else 1) else (if j = 0 then 0 else 1)
  T2 := Matrix.of fun i j : Fin 2 =>
    if i = 0 then (if j = 0 then 1 else 0) else (if j = 0 then 1 else -1)
  T1_sq := by
    ext i j; fin_cases i <;> fin_cases j <;> decide
  T2_sq := by
    ext i j; fin_cases i <;> fin_cases j <;> decide
  braid := by
    ext i j; fin_cases i <;> fin_cases j <;> decide

/-- Verification that `noncommHeckeH3Matrix` is genuinely noncommutative (`T₁ * T₂ ≠ T₂ * T₁`). -/
theorem noncommHeckeH3Matrix_noncomm :
    noncommHeckeH3Matrix.T1 * noncommHeckeH3Matrix.T2 ≠
      noncommHeckeH3Matrix.T2 * noncommHeckeH3Matrix.T1 := by
  intro h
  have h00 : (noncommHeckeH3Matrix.T1 * noncommHeckeH3Matrix.T2) 0 0 =
      (noncommHeckeH3Matrix.T2 * noncommHeckeH3Matrix.T1) 0 0 :=
    congr_fun (congr_fun h 0) 0
  revert h00
  decide

end HeckeJucysMurphy

end QOU.BraidKnot.DividedPowerTangentDictionary

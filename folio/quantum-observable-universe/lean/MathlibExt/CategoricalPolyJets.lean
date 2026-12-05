/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Group.Abs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Data.Nat.Prime.Infinite
import Mathlib.Data.Rat.Lemmas
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Categorical Poly-Jets, Eisenstein Prime Obstructions, Kubert–Kummer Twists, Pentagon Pole Signatures, and Decay-Filtered Bombieri–Siegel Transfer

This Tier-A staging module (`0 sorry`, standard axioms only, zero `[Field]` / `field_simp` binders,
zero analytic imports) develops the categorical and arithmetic theory of formal power-series jets
over commutative rings and `ℚ`:

1. **Part 1 — Categorical Poly-Jet Framework (`PolyJetCat R`, Frobenius–Euler Morphisms, and
   Algebraic/Transcendental Subcategories):**
   - Defines `PolyJetCat R` over any `[CommRing R]` equipped with a `CategoryTheory.Category`
     instance whose morphisms `(N, P) : f ⟶ g` represent Frobenius–Euler differential-decimation
     operators `g = kummerDecimateR N (evalEulerPoly P f)` (`1 ≤ N`, `P ∈ R[θ]`), composing via
     the exact semi-direct intertwining law `kummerDecimateR N (eulerThetaR f) = N • eulerThetaR (kummerDecimateR N f)`.
   - Defines the full subcategory predicates `IsRationalFormalJet`, `IsAlgebraicFormalJet`, and
     `IsTranscendentalFormalJet` on `PowerSeries ℚ`, together with the denominator-cleared
     subalgebra preorder `JetAlgLe` and equivalence relation `JetAlgEquiv`.

2. **Part 2 — `IsEisensteinJet` & Simultaneous Prime Obstruction (`not_isEisensteinJet`):**
   - Proves algebraic-integer jets (`geomSeries`, `centralBinomSeries = ∑ C(2n, n) X^n`) satisfy
     `IsEisensteinJet`, while `not_isEisensteinJet` simultaneously proves via Euclid's
     `Nat.exists_infinite_primes` that `expSeries`, `logSeries`, `arctanSeries`, and
     `polylogSeries w` (for all `w ≥ 1`) are non-Eisenstein.

3. **Part 3 — Iterated Quadratic / Kubert–Kummer Decimation & Linear Independence:**
   - Proves `quadDecimate^[r] (polylogSeries w) = ((2 : ℚ) ^ (r * w))⁻¹ • polylogSeries w`,
     strict weight separation, `LinearIndependent ℚ polylogSeries`, `quadDecimate arctanSeries = 0`,
     and `expSeries_not_quadDecimate_eigenjet`.

4. **Part 4 — Differential-Galois Tower, Pentagon Pole-Signature Functor, & All-Degree Transcendence:**
   - Proves `(1 - 4X) * centralBinomSeries ^ 2 = 1` (`centralBinomSeries_isAlgebraicFormalJet`),
     `eulerTheta (polylogSeries (w + 1)) = polylogSeries w`, `formalDx expSeries = expSeries`,
     `ostrowski_unipotent_transcendence_step`, `no_powerSeries_eulerTheta_const_primitive`,
     `logSeries_transcendental`, and the 15-line semisimple degree-descent `expSeries_transcendental`.
   - Defines the **Pentagon Pole-Signature** `pentagonPoleSignature N x` extracting the `(1 - y)^(-N)`
     boundary residue `(1 / N^2) * (x^N - 1) * (1 - x)^N` of the stage-`N` polylogarithm truncation,
     proving injectivity across all stages `N ≥ 1`.

5. **Part 5 — Decay-Filtered Archimedean Evaluation Transfer (`bombieri_siegel_remainder_nonvanishing`):**
   - Proves over `ℚ` that for any integer polynomial/linear form evaluated on rational jet
     truncations `S_M(p/q)` with cleared denominator `D_M * q^(d * M)`, whenever the cleared
     integer approximant is non-zero and `D_M * q^(d * M) * ε_total < 1`, the exact value is
     strictly non-zero (`L_exact ≠ 0`), together with constructive integrality of cleared jet powers.

-- Ref: [kontsevich-zagier2001] Kontsevich & Zagier, Periods, Mathematics Unlimited (2001) 771-808
-- Ref: [zagier-dilogarithm] Zagier, The Dilogarithm Function, Springer (2007) 3-65
-- Ref: [washington1997] Washington, Introduction to Cyclotomic Fields, 2nd ed., Springer (1997)
-- Ref: [beukers1979] Beukers, Bull. London Math. Soc. 11 (1979) 268-272
-- Ref: [nesterenko1996] Nesterenko, Sb. Math. 187 (1996) 1319-1348
-/

set_option autoImplicit false

namespace MathlibExt
namespace CategoricalPolyJets

open scoped BigOperators
open CategoryTheory

/-! ## Part 1: Categorical Poly-Jet Framework (`PolyJetCat R`) & Subcategory Predicates -/

section PolyJetCategory

/-- Formal Euler derivation `θ = X d/dX` over an arbitrary `[CommRing R]`. -/
noncomputable def eulerThetaR {R : Type*} [CommRing R] :
    PowerSeries R →ₗ[R] PowerSeries R where
  toFun f := PowerSeries.mk fun n => (n : R) * PowerSeries.coeff n f
  map_add' f g := by
    ext n
    simp [PowerSeries.coeff_mk, mul_add]
  map_smul' c f := by
    ext n
    simp [PowerSeries.coeff_mk]
    ring

@[simp] theorem coeff_eulerThetaR {R : Type*} [CommRing R] (f : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff n (eulerThetaR f) = (n : R) * PowerSeries.coeff n f := by
  change PowerSeries.coeff n (PowerSeries.mk fun k => (k : R) * PowerSeries.coeff k f) = _
  exact PowerSeries.coeff_mk n _

/-- Level-`N` Kubert–Kummer decimation operator `coeff n = coeff (N * n)` over `[CommRing R]`. -/
noncomputable def kummerDecimateR {R : Type*} [CommRing R] (N : ℕ) :
    PowerSeries R →ₗ[R] PowerSeries R where
  toFun f := PowerSeries.mk fun n => PowerSeries.coeff (N * n) f
  map_add' f g := by
    ext n
    simp [PowerSeries.coeff_mk]
  map_smul' c f := by
    ext n
    simp [PowerSeries.coeff_mk]

@[simp] theorem coeff_kummerDecimateR {R : Type*} [CommRing R] (N : ℕ)
    (f : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff n (kummerDecimateR N f) = PowerSeries.coeff (N * n) f := by
  change PowerSeries.coeff n (PowerSeries.mk fun k => PowerSeries.coeff (N * k) f) = _
  exact PowerSeries.coeff_mk n _

theorem kummerDecimateR_comp {R : Type*} [CommRing R] (M N : ℕ) (f : PowerSeries R) :
    kummerDecimateR M (kummerDecimateR N f) = kummerDecimateR (N * M) f := by
  ext n
  simp [coeff_kummerDecimateR, mul_assoc]

/-- Polynomial differential action `P(θ) f` on `PowerSeries R`: the `n`-th coefficient is
multiplied by `P.eval (n : R)`. -/
noncomputable def evalEulerPoly {R : Type*} [CommRing R] (P : Polynomial R)
    (f : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n => P.eval (n : R) * PowerSeries.coeff n f

@[simp] theorem coeff_evalEulerPoly {R : Type*} [CommRing R] (P : Polynomial R)
    (f : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff n (evalEulerPoly P f) = P.eval (n : R) * PowerSeries.coeff n f :=
  PowerSeries.coeff_mk n _

theorem evalEulerPoly_one {R : Type*} [CommRing R] (f : PowerSeries R) :
    evalEulerPoly 1 f = f := by
  ext n
  simp [coeff_evalEulerPoly]

theorem evalEulerPoly_X {R : Type*} [CommRing R] (f : PowerSeries R) :
    evalEulerPoly Polynomial.X f = eulerThetaR f := by
  ext n
  simp [coeff_evalEulerPoly]

theorem evalEulerPoly_mul {R : Type*} [CommRing R] (Q P : Polynomial R) (f : PowerSeries R) :
    evalEulerPoly Q (evalEulerPoly P f) = evalEulerPoly (Q * P) f := by
  ext n
  simp [coeff_evalEulerPoly, Polynomial.eval_mul, mul_assoc]

/-- **Frobenius–Euler Semi-Direct Intertwining Law:**
`kummerDecimateR N (P(θ) f) = P(N * θ) (kummerDecimateR N f)`. -/
theorem kummerDecimateR_evalEulerPoly {R : Type*} [CommRing R] (N : ℕ)
    (P : Polynomial R) (f : PowerSeries R) :
    kummerDecimateR N (evalEulerPoly P f) =
      evalEulerPoly (P.comp (Polynomial.C (N : R) * Polynomial.X)) (kummerDecimateR N f) := by
  ext n
  simp [coeff_kummerDecimateR, coeff_evalEulerPoly, Polynomial.eval_comp]

/-- Objects of the category `PolyJetCat R` of formal power-series jets over `[CommRing R]`. -/
structure PolyJetCat (R : Type*) [CommRing R] where
  /-- Underlying formal power series `f ∈ R[[X]]`. -/
  jet : PowerSeries R

/-- Morphisms `f ⟶ g` in `PolyJetCat R`: Frobenius–Euler differential-scale operators `(N, P)`
(`1 ≤ N`, `P ∈ R[T]`) witnessing `g.jet = evalEulerPoly diffPoly (kummerDecimateR scale f.jet)`. -/
structure PolyJetHom {R : Type*} [CommRing R] (f g : PolyJetCat R) where
  /-- Positive Kubert–Kummer decimation index `N ≥ 1`. -/
  scale : ℕ
  scale_pos : 1 ≤ scale
  /-- Differential polynomial `P(θ) ∈ R[θ]`. -/
  diffPoly : Polynomial R
  map_jet : g.jet = evalEulerPoly diffPoly (kummerDecimateR scale f.jet)

@[ext] theorem PolyJetHom.ext {R : Type*} [CommRing R] {f g : PolyJetCat R}
    {φ ψ : PolyJetHom f g} (hs : φ.scale = ψ.scale) (hp : φ.diffPoly = ψ.diffPoly) :
    φ = ψ := by
  cases φ
  cases ψ
  cases hs
  cases hp
  rfl

/-- `PolyJetCat R` forms a genuine `CategoryTheory.Category` under Frobenius–Euler semi-direct
operator composition `(N, P) ≫ (M, Q) = (N * M, Q(T) * P(M * T))`. -/
noncomputable instance polyJetCategory {R : Type*} [CommRing R] :
    Category (PolyJetCat R) where
  Hom f g := PolyJetHom f g
  id f :=
    { scale := 1
      scale_pos := le_rfl
      diffPoly := 1
      map_jet := by
        ext n
        simp [coeff_kummerDecimateR, coeff_evalEulerPoly] }
  comp {f g h} φ ψ :=
    { scale := φ.scale * ψ.scale
      scale_pos := Nat.mul_pos φ.scale_pos ψ.scale_pos
      diffPoly := ψ.diffPoly * φ.diffPoly.comp (Polynomial.C (ψ.scale : R) * Polynomial.X)
      map_jet := by
        rw [ψ.map_jet, φ.map_jet, kummerDecimateR_evalEulerPoly, kummerDecimateR_comp,
          evalEulerPoly_mul] }
  id_comp {f g} φ := by
    apply PolyJetHom.ext
    · exact Nat.one_mul φ.scale
    · dsimp only
      simp
  comp_id {f g} φ := by
    apply PolyJetHom.ext
    · exact Nat.mul_one φ.scale
    · dsimp only
      simp
  assoc {f g h k} φ ψ χ := by
    apply PolyJetHom.ext
    · exact Nat.mul_assoc φ.scale ψ.scale χ.scale
    · dsimp only
      rw [Polynomial.mul_comp, Polynomial.comp_assoc]
      have hscale : (Polynomial.C (ψ.scale : R) * Polynomial.X : Polynomial R).comp
          (Polynomial.C (χ.scale : R) * Polynomial.X) =
          Polynomial.C ((ψ.scale * χ.scale : ℕ) : R) * Polynomial.X := by
        rw [Polynomial.mul_comp, Polynomial.C_comp, Polynomial.X_comp, Nat.cast_mul,
          Polynomial.C_mul]
        ring
      rw [hscale, mul_assoc]

end PolyJetCategory

noncomputable section FormalJetSubcategoriesAndEquivalence

/-- Evaluation ring homomorphism `(ℚ[X])[Y] →+* PowerSeries ℚ` sending `Y ↦ f`. -/
def evalJet (f : PowerSeries ℚ) : Polynomial (Polynomial ℚ) →+* PowerSeries ℚ :=
  Polynomial.eval₂RingHom (Polynomial.coeToPowerSeries.ringHom (R := ℚ)) f

@[simp] theorem evalJet_C (f : PowerSeries ℚ) (P : Polynomial ℚ) :
    evalJet f (Polynomial.C P) = (P : PowerSeries ℚ) := by
  simp [evalJet]

@[simp] theorem evalJet_X (f : PowerSeries ℚ) :
    evalJet f Polynomial.X = f := by
  simp [evalJet]

theorem coe_polynomial_injective {P Q : Polynomial ℚ}
    (h : (P : PowerSeries ℚ) = (Q : PowerSeries ℚ)) : P = Q := by
  ext n
  have hn := congr_arg (PowerSeries.coeff n) h
  simpa [Polynomial.coeff_coe] using hn

/-- Full subcategory predicate of **algebraic formal jets** over `ℚ[X]`:
`∃ P ∈ (ℚ[X])[Y] \ {0}, P(X, f(X)) = 0`. -/
def IsAlgebraicFormalJet (f : PowerSeries ℚ) : Prop :=
  ∃ P : Polynomial (Polynomial ℚ), P ≠ 0 ∧ evalJet f P = 0

/-- Complementary class of **transcendental formal jets** over `ℚ[X]`. -/
def IsTranscendentalFormalJet (f : PowerSeries ℚ) : Prop :=
  ¬ IsAlgebraicFormalJet f

/-- Full subcategory predicate of **rational formal jets** (`Q(X) * f = P(X)`, `Q ≠ 0`). -/
def IsRationalFormalJet (f : PowerSeries ℚ) : Prop :=
  ∃ Q P : Polynomial ℚ, Q ≠ 0 ∧ (Q : PowerSeries ℚ) * f = (P : PowerSeries ℚ)

theorem coe_polynomial_isRationalFormalJet (P : Polynomial ℚ) :
    IsRationalFormalJet (P : PowerSeries ℚ) :=
  ⟨1, P, one_ne_zero, by simp⟩

theorem isAlgebraicFormalJet_of_isRationalFormalJet {f : PowerSeries ℚ}
    (hf : IsRationalFormalJet f) : IsAlgebraicFormalJet f := by
  rcases hf with ⟨Q, P, hQ, heq⟩
  refine ⟨Polynomial.C Q * Polynomial.X - Polynomial.C P, ?_, ?_⟩
  · intro h0
    have hc1 := congr_arg (fun T => T.coeff 1) h0
    exact hQ (by simpa using hc1)
  · simp [map_sub, map_mul, heq]

theorem not_isRationalFormalJet_of_transcendental {f : PowerSeries ℚ}
    (hf : IsTranscendentalFormalJet f) : ¬ IsRationalFormalJet f :=
  fun hr => hf (isAlgebraicFormalJet_of_isRationalFormalJet hr)

/-- Denominator-cleared `ℚ(X)`-subalgebra preorder (`f ∈ ℚ(X)[g]`). -/
def JetAlgLe (f g : PowerSeries ℚ) : Prop :=
  ∃ (Q : Polynomial ℚ) (Φ : Polynomial (Polynomial ℚ)),
    Q ≠ 0 ∧ (Q : PowerSeries ℚ) * f = evalJet g Φ

/-- `ℚ(X)`-algebraic jet equivalence (`ℚ(X)[f] = ℚ(X)[g]`). -/
def JetAlgEquiv (f g : PowerSeries ℚ) : Prop :=
  JetAlgLe f g ∧ JetAlgLe g f

theorem jetAlgLe_refl (f : PowerSeries ℚ) : JetAlgLe f f :=
  ⟨1, Polynomial.X, one_ne_zero, by simp⟩

theorem jetAlgLe_trans {f g h : PowerSeries ℚ}
    (hfg : JetAlgLe f g) (hgh : JetAlgLe g h) : JetAlgLe f h := by
  rcases hfg with ⟨Q₁, Φ₁, hQ₁, heq₁⟩
  rcases hgh with ⟨Q₂, Φ₂, hQ₂, heq₂⟩
  set d := Φ₁.natDegree
  let Ψ : Polynomial (Polynomial ℚ) :=
    ∑ i ∈ Finset.range (d + 1),
      Polynomial.C (Φ₁.coeff i * Q₂ ^ (d - i)) * Φ₂ ^ i
  refine ⟨Q₁ * Q₂ ^ d, Ψ, mul_ne_zero hQ₁ (pow_ne_zero d hQ₂), ?_⟩
  have hΦ₁_sum : evalJet g Φ₁ =
      ∑ i ∈ Finset.range (d + 1), ((Φ₁.coeff i : Polynomial ℚ) : PowerSeries ℚ) * g ^ i := by
    unfold evalJet
    rw [Polynomial.coe_eval₂RingHom, Polynomial.eval₂_eq_sum_range' _ (Nat.lt_succ_self d)]
    rfl
  have hΨ_eval : evalJet h Ψ =
      ∑ i ∈ Finset.range (d + 1),
        ((Φ₁.coeff i : Polynomial ℚ) : PowerSeries ℚ) *
          (Q₂ : PowerSeries ℚ) ^ (d - i) * (evalJet h Φ₂) ^ i := by
    simp only [Ψ, map_sum, map_mul, map_pow, evalJet_C]
  calc ((Q₁ * Q₂ ^ d : Polynomial ℚ) : PowerSeries ℚ) * f
      = (Q₂ : PowerSeries ℚ) ^ d * ((Q₁ : PowerSeries ℚ) * f) := by
          simp only [Polynomial.coe_mul, Polynomial.coe_pow]
          ring
    _ = (Q₂ : PowerSeries ℚ) ^ d * evalJet g Φ₁ := by rw [heq₁]
    _ = ∑ i ∈ Finset.range (d + 1),
          ((Φ₁.coeff i : Polynomial ℚ) : PowerSeries ℚ) *
            (Q₂ : PowerSeries ℚ) ^ (d - i) * ((Q₂ : PowerSeries ℚ) * g) ^ i := by
          rw [hΦ₁_sum, Finset.mul_sum]
          refine Finset.sum_congr rfl fun i hi => ?_
          have hid : i ≤ d := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
          have hpow : (Q₂ : PowerSeries ℚ) ^ d =
              (Q₂ : PowerSeries ℚ) ^ (d - i) * (Q₂ : PowerSeries ℚ) ^ i := by
            rw [← pow_add, Nat.sub_add_cancel hid]
          rw [hpow, mul_pow]
          ring
    _ = evalJet h Ψ := by
          rw [hΨ_eval]
          refine Finset.sum_congr rfl fun i _ => by rw [heq₂]

theorem jetAlgEquiv_equivalence : Equivalence JetAlgEquiv :=
  ⟨fun f => ⟨jetAlgLe_refl f, jetAlgLe_refl f⟩,
    fun h => ⟨h.2, h.1⟩,
    fun hfg hgh => ⟨jetAlgLe_trans hfg.1 hgh.1, jetAlgLe_trans hgh.2 hfg.2⟩⟩

theorem jetAlgLe_zero_iff_isRationalFormalJet (f : PowerSeries ℚ) :
    JetAlgLe f 0 ↔ IsRationalFormalJet f := by
  constructor
  · rintro ⟨Q, Φ, hQ, heq⟩
    refine ⟨Q, Φ.coeff 0, hQ, ?_⟩
    have h0 : evalJet 0 Φ = ((Φ.coeff 0 : Polynomial ℚ) : PowerSeries ℚ) := by
      unfold evalJet
      rw [Polynomial.coe_eval₂RingHom,
        Polynomial.eval₂_eq_sum_range' _ (Nat.lt_succ_self Φ.natDegree), Finset.sum_range_succ']
      simp [zero_pow]
    exact heq.trans h0
  · rintro ⟨Q, P, hQ, heq⟩
    exact ⟨Q, Polynomial.C P, hQ, by simpa using heq⟩

theorem isRationalFormalJet_of_jetAlgLe {f g : PowerSeries ℚ}
    (hfg : JetAlgLe f g) (hg : IsRationalFormalJet g) : IsRationalFormalJet f :=
  (jetAlgLe_zero_iff_isRationalFormalJet f).mp
    (jetAlgLe_trans hfg ((jetAlgLe_zero_iff_isRationalFormalJet g).mpr hg))

end FormalJetSubcategoriesAndEquivalence

/-! ## Part 2: Canonical Poly-Jets & Simultaneous Eisenstein Prime Obstruction -/

noncomputable section EisensteinObstruction

/-- Rung 0 geometric rational series `∑_{n ≥ 1} X^n = X / (1 - X)`. -/
def geomSeries : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n = 0 then 0 else 1

/-- Rung 0 algebraic-integer dyadic central-binomial series `∑_{n ≥ 0} C(2n, n) X^n = (1 - 4X)^(-1/2)`. -/
def centralBinomSeries : PowerSeries ℚ :=
  PowerSeries.mk fun n => (n.centralBinom : ℚ)

/-- Rung 1 logarithmic series `-ln(1 - X) = ∑_{n ≥ 1} X^n / n`. -/
def logSeries : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n = 0 then 0 else 1 / (n : ℚ)

/-- Rung 1 inverse-tangent series `arctan(X) = ∑_{k ≥ 0} (-1)^k X^(2k+1) / (2k+1)`. -/
def arctanSeries : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n % 2 = 1 then (-1 : ℚ) ^ (n / 2) / (n : ℚ) else 0

/-- Weight-`w` polylogarithm series `Li_w(X) = ∑_{n ≥ 1} X^n / n^w`. -/
def polylogSeries (w : ℕ) : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n = 0 then 0 else 1 / (n : ℚ) ^ w

/-- Exponential Siegel `E`-series `exp(X) = ∑_{n ≥ 0} X^n / n!`. -/
def expSeries : PowerSeries ℚ :=
  PowerSeries.mk fun n => 1 / (n.factorial : ℚ)

theorem polylogSeries_zero : polylogSeries 0 = geomSeries := by
  ext n
  simp [polylogSeries, geomSeries, PowerSeries.coeff_mk]

theorem polylogSeries_one : polylogSeries 1 = logSeries := by
  ext n
  simp [polylogSeries, logSeries, PowerSeries.coeff_mk]

theorem one_sub_X_mul_geomSeries :
    (1 - PowerSeries.X : PowerSeries ℚ) * geomSeries = PowerSeries.X := by
  ext n
  rw [sub_mul, one_mul, map_sub]
  cases n with
  | zero =>
    rw [PowerSeries.coeff_zero_X_mul]
    simp [geomSeries, PowerSeries.coeff_mk, PowerSeries.coeff_X]
  | succ k =>
    rw [PowerSeries.coeff_succ_X_mul]
    cases k <;> simp [geomSeries, PowerSeries.coeff_mk, PowerSeries.coeff_X]

theorem geomSeries_isRationalFormalJet : IsRationalFormalJet geomSeries := by
  refine ⟨1 - Polynomial.X, Polynomial.X, ?_, ?_⟩
  · intro h0
    have hev := congr_arg (Polynomial.eval 0) h0
    norm_num at hev
  · simpa [Polynomial.coe_sub, Polynomial.coe_one, Polynomial.coe_X] using one_sub_X_mul_geomSeries

theorem geomSeries_isAlgebraicFormalJet : IsAlgebraicFormalJet geomSeries :=
  isAlgebraicFormalJet_of_isRationalFormalJet geomSeries_isRationalFormalJet

/-- **Eisenstein Bounded-Denominator Jet Predicate (`IsEisensteinJet`):**
`∃ A ≥ 1, B ≥ 1, ∀ n ≥ 1, A * B^n * coeff_n(f) ∈ ℤ`. -/
def IsEisensteinJet (f : PowerSeries ℚ) : Prop :=
  ∃ A B : ℕ, 1 ≤ A ∧ 1 ≤ B ∧
    ∀ n : ℕ, 1 ≤ n → ∃ m : ℤ, (A : ℚ) * (B : ℚ) ^ n * PowerSeries.coeff n f = (m : ℚ)

theorem isEisensteinJet_of_int_coeffs {f : PowerSeries ℚ}
    (hint : ∀ n : ℕ, 1 ≤ n → ∃ m : ℤ, PowerSeries.coeff n f = (m : ℚ)) :
    IsEisensteinJet f := by
  refine ⟨1, 1, le_rfl, le_rfl, fun n hn => ?_⟩
  rcases hint n hn with ⟨m, hm⟩
  exact ⟨m, by simp [hm]⟩

theorem geomSeries_isEisensteinJet : IsEisensteinJet geomSeries := by
  refine isEisensteinJet_of_int_coeffs fun n hn => ⟨1, ?_⟩
  have hn0 : n ≠ 0 := by omega
  simp [geomSeries, PowerSeries.coeff_mk, hn0]

theorem centralBinomSeries_isEisensteinJet : IsEisensteinJet centralBinomSeries := by
  refine isEisensteinJet_of_int_coeffs fun n _ => ⟨(n.centralBinom : ℤ), ?_⟩
  simp [centralBinomSeries, PowerSeries.coeff_mk]

theorem isEisensteinJet_add {f g : PowerSeries ℚ}
    (hf : IsEisensteinJet f) (hg : IsEisensteinJet g) :
    IsEisensteinJet (f + g) := by
  rcases hf with ⟨A₁, B₁, hA₁, hB₁, hf_bd⟩
  rcases hg with ⟨A₂, B₂, hA₂, hB₂, hg_bd⟩
  refine ⟨A₁ * A₂, B₁ * B₂, Nat.mul_pos hA₁ hA₂, Nat.mul_pos hB₁ hB₂, fun n hn => ?_⟩
  rcases hf_bd n hn with ⟨m₁, hm₁⟩
  rcases hg_bd n hn with ⟨m₂, hm₂⟩
  refine ⟨m₁ * (A₂ : ℤ) * (B₂ : ℤ) ^ n + m₂ * (A₁ : ℤ) * (B₁ : ℤ) ^ n, ?_⟩
  rw [map_add]
  push_cast
  calc (A₁ : ℚ) * (A₂ : ℚ) * ((B₁ : ℚ) * (B₂ : ℚ)) ^ n *
        (PowerSeries.coeff n f + PowerSeries.coeff n g)
      = ((A₁ : ℚ) * (B₁ : ℚ) ^ n * PowerSeries.coeff n f) * (A₂ : ℚ) * (B₂ : ℚ) ^ n +
          ((A₂ : ℚ) * (B₂ : ℚ) ^ n * PowerSeries.coeff n g) * (A₁ : ℚ) * (B₁ : ℚ) ^ n := by ring
    _ = (m₁ : ℚ) * (A₂ : ℚ) * (B₂ : ℚ) ^ n + (m₂ : ℚ) * (A₁ : ℚ) * (B₁ : ℚ) ^ n := by
          rw [hm₁, hm₂]

/-- **Unified Prime-Denominator Obstruction Engine (`not_isEisensteinJet_of_prime_unit_div`):**
Any jet whose coefficient at infinitely many primes `p ≥ p₀` has the form `ε / D` (`ε² = 1`,
`D > 0`, `p ∣ D`) fails `IsEisensteinJet` via `Nat.exists_infinite_primes`. -/
theorem not_isEisensteinJet_of_prime_unit_div {f : PowerSeries ℚ} (p₀ : ℕ)
    (hprime : ∀ p : ℕ, Nat.Prime p → max 3 p₀ ≤ p →
      ∃ (ε : ℤ) (D : ℕ), ε * ε = 1 ∧ D ≠ 0 ∧ p ∣ D ∧
        PowerSeries.coeff p f = (ε : ℚ) / (D : ℚ)) :
    ¬ IsEisensteinJet f := by
  rintro ⟨A, B, hA, hB, hbound⟩
  rcases Nat.exists_infinite_primes (max (max A B) p₀ + 3) with ⟨p, hp_ge, hp⟩
  have hp_min : max 3 p₀ ≤ p := by omega
  have hAp : A < p := lt_of_le_of_lt (le_trans (le_max_left A B) (le_max_left _ p₀)) (by omega)
  have hBp : B < p := lt_of_le_of_lt (le_trans (le_max_right A B) (le_max_left _ p₀)) (by omega)
  have hnot_pA : ¬ (p ∣ A) := Nat.not_dvd_of_pos_of_lt hA hAp
  have hnot_pB : ¬ (p ∣ B) := Nat.not_dvd_of_pos_of_lt hB hBp
  have hnot_pAB : ¬ (p ∣ A * B ^ p) := by
    intro hdvd
    rcases hp.dvd_mul.mp hdvd with h | h
    · exact hnot_pA h
    · exact hnot_pB (hp.dvd_of_dvd_pow h)
  rcases hprime p hp hp_min with ⟨ε, D, hε2, hD0, hpD, hcoeff⟩
  rcases hbound p (by omega) with ⟨m, hm⟩
  rw [hcoeff] at hm
  have hDq0 : (D : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hD0
  have hclear_q : (A : ℚ) * (B : ℚ) ^ p * (ε : ℚ) = (m : ℚ) * (D : ℚ) := by
    have hmul := congr_arg (fun x : ℚ => x * (D : ℚ)) hm
    dsimp only at hmul
    have hlhs : (A : ℚ) * (B : ℚ) ^ p * ((ε : ℚ) / (D : ℚ)) * (D : ℚ) =
        (A : ℚ) * (B : ℚ) ^ p * (((ε : ℚ) / (D : ℚ)) * (D : ℚ)) := by ring
    rw [hlhs, div_mul_cancel₀ _ hDq0] at hmul
    exact hmul
  have hclear_z : ((A * B ^ p : ℕ) : ℤ) * ε = m * (D : ℤ) := by
    exact_mod_cast hclear_q
  have hunit_z : ((A * B ^ p : ℕ) : ℤ) = m * ε * (D : ℤ) := by
    calc ((A * B ^ p : ℕ) : ℤ)
        = ((A * B ^ p : ℕ) : ℤ) * (ε * ε) := by rw [hε2, mul_one]
      _ = (((A * B ^ p : ℕ) : ℤ) * ε) * ε := by ring
      _ = (m * (D : ℤ)) * ε := by rw [hclear_z]
      _ = m * ε * (D : ℤ) := by ring
  rcases hpD with ⟨k, rfl⟩
  have hdvd_z : (p : ℤ) ∣ ((A * B ^ p : ℕ) : ℤ) := by
    refine ⟨m * ε * (k : ℤ), ?_⟩
    push_cast at hunit_z ⊢
    linarith
  exact hnot_pAB (Int.natCast_dvd_natCast.mp hdvd_z)

theorem expSeries_not_isEisensteinJet : ¬ IsEisensteinJet expSeries := by
  refine not_isEisensteinJet_of_prime_unit_div 3 fun p hp _ => ?_
  refine ⟨1, p.factorial, by norm_num, Nat.factorial_ne_zero p, hp.dvd_factorial.mpr le_rfl, ?_⟩
  simp [expSeries, PowerSeries.coeff_mk]

theorem logSeries_not_isEisensteinJet : ¬ IsEisensteinJet logSeries := by
  refine not_isEisensteinJet_of_prime_unit_div 3 fun p _ hp_min => ?_
  have hp0 : p ≠ 0 := by omega
  refine ⟨1, p, by norm_num, hp0, dvd_rfl, ?_⟩
  simp [logSeries, PowerSeries.coeff_mk, hp0]

theorem arctanSeries_not_isEisensteinJet : ¬ IsEisensteinJet arctanSeries := by
  refine not_isEisensteinJet_of_prime_unit_div 3 fun p hp hp_min => ?_
  have hp3 : 3 ≤ p := le_trans (le_max_left 3 3) hp_min
  have hp_odd : p % 2 = 1 := by
    by_contra hmod
    have hmod0 : p % 2 = 0 := by omega
    have hdvd2 : 2 ∣ p := Nat.dvd_of_mod_eq_zero hmod0
    have heq := (hp.dvd_iff_eq (by decide : 2 ≠ 1)).mp hdvd2
    omega
  have hp0 : p ≠ 0 := by omega
  refine ⟨(-1 : ℤ) ^ (p / 2), p, ?_, hp0, dvd_rfl, ?_⟩
  · rw [← mul_pow]
    norm_num
  · simp [arctanSeries, PowerSeries.coeff_mk, hp_odd]

theorem polylogSeries_not_isEisensteinJet {w : ℕ} (hw : 1 ≤ w) :
    ¬ IsEisensteinJet (polylogSeries w) := by
  refine not_isEisensteinJet_of_prime_unit_div 3 fun p _ hp_min => ?_
  have hp0 : p ≠ 0 := by omega
  have hpw0 : p ^ w ≠ 0 := pow_ne_zero w hp0
  refine ⟨1, p ^ w, by norm_num, hpw0, dvd_pow_self p (by omega), ?_⟩
  simp [polylogSeries, PowerSeries.coeff_mk, hp0]

/-- **Simultaneous Non-Eisenstein Obstruction (`not_isEisensteinJet`):**
`expSeries`, `logSeries`, `arctanSeries`, and `polylogSeries w` (`∀ w ≥ 1`) all fail
`IsEisensteinJet`. -/
theorem not_isEisensteinJet :
    ¬ IsEisensteinJet expSeries ∧
      ¬ IsEisensteinJet logSeries ∧
      ¬ IsEisensteinJet arctanSeries ∧
      ∀ w : ℕ, 1 ≤ w → ¬ IsEisensteinJet (polylogSeries w) :=
  ⟨expSeries_not_isEisensteinJet, logSeries_not_isEisensteinJet,
    arctanSeries_not_isEisensteinJet, fun _ hw => polylogSeries_not_isEisensteinJet hw⟩

end EisensteinObstruction

/-! ## Part 3: Iterated Quadratic / Kubert–Kummer Decimation & Twist Eigenvalue Filtration -/

noncomputable section KubertKummerTwists

/-- Level-`N` Kubert–Kummer decimation on `PowerSeries ℚ`. -/
abbrev kummerDecimate (N : ℕ) : PowerSeries ℚ →ₗ[ℚ] PowerSeries ℚ :=
  kummerDecimateR N

/-- Quadratic twist / even-decimation operator `coeff n (quadDecimate f) = coeff (2 * n) f`. -/
def quadDecimate : PowerSeries ℚ →ₗ[ℚ] PowerSeries ℚ :=
  kummerDecimateR 2

@[simp] theorem coeff_quadDecimate (f : PowerSeries ℚ) (n : ℕ) :
    PowerSeries.coeff n (quadDecimate f) = PowerSeries.coeff (2 * n) f :=
  coeff_kummerDecimateR 2 f n

theorem kummerDecimate_polylogSeries {N : ℕ} (hN : 1 ≤ N) (w : ℕ) :
    kummerDecimate N (polylogSeries w) = ((N : ℚ) ^ w)⁻¹ • polylogSeries w := by
  have hN0 : N ≠ 0 := by omega
  ext n
  rw [coeff_kummerDecimateR, map_smul, smul_eq_mul]
  by_cases hn : n = 0
  · simp [polylogSeries, PowerSeries.coeff_mk, hn]
  · have hNn : N * n ≠ 0 := mul_ne_zero hN0 hn
    simp only [polylogSeries, PowerSeries.coeff_mk, hn, hNn, ↓reduceIte, Nat.cast_mul, mul_pow,
      one_div, mul_inv_rev, mul_comm]

/-- Quadratic sign-twist involution `f(X) ↦ f(-X)` (`Gal(ℚ(√d)/ℚ) ≃ ℤ/2ℤ` model). -/
def quadSignTwist : PowerSeries ℚ →+* PowerSeries ℚ where
  toFun f := PowerSeries.mk fun n => (-1 : ℚ) ^ n * PowerSeries.coeff n f
  map_one' := by
    ext n
    cases n <;> simp [PowerSeries.coeff_mk, PowerSeries.coeff_one]
  map_mul' f g := by
    ext n
    simp only [PowerSeries.coeff_mk, PowerSeries.coeff_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun p hp => ?_
    have hsum : n = p.1 + p.2 := (Finset.mem_antidiagonal.mp hp).symm
    rw [hsum, pow_add]
    ring
  map_zero' := by
    ext n
    simp [PowerSeries.coeff_mk]
  map_add' f g := by
    ext n
    simp [PowerSeries.coeff_mk, mul_add]

@[simp] theorem coeff_quadSignTwist (f : PowerSeries ℚ) (n : ℕ) :
    PowerSeries.coeff n (quadSignTwist f) = (-1 : ℚ) ^ n * PowerSeries.coeff n f := by
  change PowerSeries.coeff n (PowerSeries.mk fun k => (-1 : ℚ) ^ k * PowerSeries.coeff k f) = _
  exact PowerSeries.coeff_mk n _

theorem quadSignTwist_involutive (f : PowerSeries ℚ) :
    quadSignTwist (quadSignTwist f) = f := by
  ext n
  rw [coeff_quadSignTwist, coeff_quadSignTwist, ← mul_assoc, ← mul_pow]
  norm_num

theorem coeff_evenAverage_eq_quadDecimate (f : PowerSeries ℚ) (n : ℕ) :
    (2 : ℚ)⁻¹ * PowerSeries.coeff (2 * n) (f + quadSignTwist f) =
      PowerSeries.coeff n (quadDecimate f) ∧
      PowerSeries.coeff (2 * n + 1) (f + quadSignTwist f) = 0 := by
  have heven : (-1 : ℚ) ^ (2 * n) = 1 := by
    rw [pow_mul]
    norm_num
  have hodd : (-1 : ℚ) ^ (2 * n + 1) = -1 := by
    rw [pow_succ, heven]
    norm_num
  refine ⟨?_, ?_⟩
  · rw [map_add, coeff_quadSignTwist, heven, coeff_quadDecimate]
    ring
  · rw [map_add, coeff_quadSignTwist, hodd]
    ring

theorem quadDecimate_arctanSeries : quadDecimate arctanSeries = 0 := by
  ext n
  have hmod : (2 * n) % 2 = 0 := by omega
  simp [coeff_quadDecimate, arctanSeries, PowerSeries.coeff_mk, hmod]

/-- **All-Depth Iterated Quadratic Twist Eigenvalue Theorem (`quadDecimate_iter_polylogSeries`):**
`quadDecimate^[r] (polylogSeries w) = 2^(-r * w) • polylogSeries w`. -/
theorem quadDecimate_iter_polylogSeries (w r : ℕ) :
    (quadDecimate^[r]) (polylogSeries w) = ((2 : ℚ) ^ (r * w))⁻¹ • polylogSeries w := by
  induction r with
  | zero =>
    simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, map_smul, quadDecimate,
      kummerDecimate_polylogSeries (by decide : 1 ≤ 2) w, smul_smul, ← mul_inv]
    congr 2
    push_cast
    rw [← pow_add]
    congr 1
    ring

theorem quadDecimate_eigenvalue_eq_iff {r : ℕ} (hr : 1 ≤ r) (w₁ w₂ : ℕ) :
    ((2 : ℚ) ^ (r * w₁))⁻¹ = ((2 : ℚ) ^ (r * w₂))⁻¹ ↔ w₁ = w₂ := by
  constructor
  · intro heq
    have hpow_eq : (2 : ℚ) ^ (r * w₁) = (2 : ℚ) ^ (r * w₂) := inv_injective heq
    have hrw_eq : r * w₁ = r * w₂ := by
      rcases lt_trichotomy (r * w₁) (r * w₂) with hlt | h | hgt
      · exfalso
        have hlt_pow : (2 : ℚ) ^ (r * w₁) < (2 : ℚ) ^ (r * w₂) :=
          pow_lt_pow_right₀ (by norm_num) hlt
        linarith
      · exact h
      · exfalso
        have hgt_pow : (2 : ℚ) ^ (r * w₂) < (2 : ℚ) ^ (r * w₁) :=
          pow_lt_pow_right₀ (by norm_num) hgt
        linarith
    exact Nat.eq_of_mul_eq_mul_left (by omega) hrw_eq
  · rintro rfl
    rfl

theorem coeff_one_polylogSeries (w : ℕ) : PowerSeries.coeff 1 (polylogSeries w) = 1 := by
  simp [polylogSeries, PowerSeries.coeff_mk]

theorem polylogSeries_finset_sum_eq_zero (s : Finset ℕ) :
    ∀ c : ℕ → ℚ, ∑ w ∈ s, c w • polylogSeries w = 0 → ∀ w ∈ s, c w = 0 := by
  induction s using Finset.induction_on with
  | empty =>
    intro _ _ w hw
    exact False.elim (Finset.notMem_empty w hw)
  | @insert w₀ s hw₀ ih =>
    intro c hsum
    have hquad : quadDecimate (∑ w ∈ insert w₀ s, c w • polylogSeries w) = 0 := by
      rw [hsum, map_zero]
    have hscale : ((2 : ℚ) ^ w₀)⁻¹ • (∑ w ∈ insert w₀ s, c w • polylogSeries w) = 0 := by
      rw [hsum, smul_zero]
    have hdiff : quadDecimate (∑ w ∈ insert w₀ s, c w • polylogSeries w) -
        ((2 : ℚ) ^ w₀)⁻¹ • (∑ w ∈ insert w₀ s, c w • polylogSeries w) = 0 := by
      rw [hquad, hscale, sub_self]
    rw [Finset.sum_insert hw₀, map_add, smul_add, map_smul, quadDecimate,
      kummerDecimate_polylogSeries (by decide : 1 ≤ 2) w₀, smul_comm (c w₀)] at hdiff
    have hcancel_w0 : ((2 : ℚ) ^ w₀)⁻¹ • (c w₀ • polylogSeries w₀) +
        (kummerDecimateR 2) (∑ w ∈ s, c w • polylogSeries w) -
        (((2 : ℚ) ^ w₀)⁻¹ • (c w₀ • polylogSeries w₀) +
          ((2 : ℚ) ^ w₀)⁻¹ • ∑ w ∈ s, c w • polylogSeries w) =
        ∑ w ∈ s, ((((2 : ℚ) ^ w)⁻¹ - ((2 : ℚ) ^ w₀)⁻¹) * c w) • polylogSeries w := by
      rw [add_sub_add_left_eq_sub, map_sum, Finset.smul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun w _ => ?_
      rw [map_smul, kummerDecimate_polylogSeries (by decide : 1 ≤ 2) w, smul_smul, smul_smul,
        ← sub_smul]
      push_cast
      ring_nf
    have hs_zero : ∑ w ∈ s, ((((2 : ℚ) ^ w)⁻¹ - ((2 : ℚ) ^ w₀)⁻¹) * c w) • polylogSeries w = 0 :=
      hcancel_w0.symm.trans hdiff
    have hc_s : ∀ w ∈ s, c w = 0 := by
      intro w hw
      have hprod := ih _ hs_zero w hw
      have hne_w : w ≠ w₀ := fun heq => hw₀ (heq ▸ hw)
      have heig_ne : ((2 : ℚ) ^ w)⁻¹ - ((2 : ℚ) ^ w₀)⁻¹ ≠ 0 := by
        intro hsub
        have heq := sub_eq_zero.mp hsub
        have hw_eq := (quadDecimate_eigenvalue_eq_iff (r := 1) le_rfl w w₀).mp
          (by simpa using heq)
        exact hne_w hw_eq
      exact (mul_eq_zero.mp hprod).resolve_left heig_ne
    have hsum_rest : ∑ w ∈ s, c w • polylogSeries w = 0 :=
      Finset.sum_eq_zero fun w hw => by simp [hc_s w hw]
    rw [Finset.sum_insert hw₀, hsum_rest, add_zero] at hsum
    have hcw₀ : c w₀ = 0 := by
      have hc1 := congr_arg (PowerSeries.coeff 1) hsum
      simpa [coeff_one_polylogSeries] using hc1
    intro w hw
    rcases Finset.mem_insert.mp hw with rfl | hws
    · exact hcw₀
    · exact hc_s w hws

/-- **`ℚ`-Linear Independence of `{polylogSeries w}_{w ∈ ℕ}` (`polylogSeries_linearIndependent`):**
Proved unconditionally from distinct quadratic-twist eigenvalues `2^(-w)`. -/
theorem polylogSeries_linearIndependent : LinearIndependent ℚ polylogSeries := by
  rw [linearIndependent_iff']
  exact polylogSeries_finset_sum_eq_zero

theorem coeff_quadDecimate_expSeries (n : ℕ) :
    PowerSeries.coeff n (quadDecimate expSeries) = 1 / ((2 * n).factorial : ℚ) := by
  simp [coeff_quadDecimate, expSeries, PowerSeries.coeff_mk]

/-- Denominator-free form of `expSeries`: `n! · [Xⁿ] exp = 1`. In the
divided-power (Hurwitz) basis `X^{[n]} = Xⁿ / n!` the exponential has every
coefficient equal to `1` (`expDP` in `DividedPowerHurwitzRing`), so the `ℚ`
form here is a comparison bridge, not the definition (bean qou-dk7p). -/
theorem coeff_expSeries_mul_factorial (n : ℕ) :
    PowerSeries.coeff n expSeries * (n.factorial : ℚ) = 1 := by
  have hne : (n.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr n.factorial_ne_zero
  simp only [expSeries, PowerSeries.coeff_mk, one_div]
  exact inv_mul_cancel₀ hne

/-- Denominator-free form of the decimated exponential:
`(2n)! · [Xⁿ] quadDecimate exp = 1`. -/
theorem coeff_quadDecimate_expSeries_mul_factorial (n : ℕ) :
    PowerSeries.coeff n (quadDecimate expSeries) * ((2 * n).factorial : ℚ) = 1 := by
  have hne : ((2 * n).factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (2 * n).factorial_ne_zero
  rw [coeff_quadDecimate_expSeries, one_div, inv_mul_cancel₀ hne]

theorem expSeries_not_quadDecimate_eigenjet :
    ¬ ∃ μ : ℚ, quadDecimate expSeries = μ • expSeries := by
  rintro ⟨μ, hμ⟩
  have h0 := congr_arg (PowerSeries.coeff 0) hμ
  have h1 := congr_arg (PowerSeries.coeff 1) hμ
  simp [expSeries, PowerSeries.coeff_mk] at h0 h1
  linarith

end KubertKummerTwists

/-! ## Part 4: Differential-Galois Tower, Pentagon Pole-Signature Functor, & Transcendence -/

noncomputable section DifferentialTowerAndPentagonSignature

/-- Formal differentiation `d/dX` on `PowerSeries ℚ`. -/
def formalDx : PowerSeries ℚ →ₗ[ℚ] PowerSeries ℚ where
  toFun f := PowerSeries.mk fun n => ((n + 1 : ℕ) : ℚ) * PowerSeries.coeff (n + 1) f
  map_add' f g := by
    ext n
    simp [PowerSeries.coeff_mk, mul_add]
  map_smul' c f := by
    ext n
    simp [PowerSeries.coeff_mk]
    ring

@[simp] theorem coeff_formalDx (f : PowerSeries ℚ) (n : ℕ) :
    PowerSeries.coeff n (formalDx f) = ((n + 1 : ℕ) : ℚ) * PowerSeries.coeff (n + 1) f := by
  change PowerSeries.coeff n
    (PowerSeries.mk fun k => ((k + 1 : ℕ) : ℚ) * PowerSeries.coeff (k + 1) f) = _
  exact PowerSeries.coeff_mk n _

/-- Formal Euler operator `θ = X d/dX` specialized to `PowerSeries ℚ`. -/
abbrev eulerTheta : PowerSeries ℚ →ₗ[ℚ] PowerSeries ℚ :=
  eulerThetaR

theorem eulerTheta_eq_X_mul_formalDx (f : PowerSeries ℚ) :
    eulerTheta f = PowerSeries.X * formalDx f := by
  ext n
  cases n with
  | zero =>
    rw [PowerSeries.coeff_zero_X_mul]
    simp
  | succ k =>
    rw [PowerSeries.coeff_succ_X_mul, coeff_eulerThetaR, coeff_formalDx]

theorem eulerTheta_mul (f g : PowerSeries ℚ) :
    eulerTheta (f * g) = eulerTheta f * g + f * eulerTheta g := by
  ext n
  simp only [coeff_eulerThetaR, map_add, PowerSeries.coeff_mul, Finset.mul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p hp => ?_
  have hsum : (n : ℚ) = (p.1 : ℚ) + (p.2 : ℚ) := by
    exact_mod_cast (Finset.mem_antidiagonal.mp hp).symm
  rw [hsum]
  ring

theorem formalDx_mul (f g : PowerSeries ℚ) :
    formalDx (f * g) = formalDx f * g + f * formalDx g := by
  have hX_ne : (PowerSeries.X : PowerSeries ℚ) ≠ 0 := by
    intro h0
    have h1 := congr_arg (PowerSeries.coeff 1) h0
    simp [PowerSeries.coeff_X] at h1
  apply mul_left_cancel₀ hX_ne
  calc PowerSeries.X * formalDx (f * g)
      = eulerTheta (f * g) := (eulerTheta_eq_X_mul_formalDx (f * g)).symm
    _ = eulerTheta f * g + f * eulerTheta g := eulerTheta_mul f g
    _ = PowerSeries.X * (formalDx f * g + f * formalDx g) := by
        rw [eulerTheta_eq_X_mul_formalDx f, eulerTheta_eq_X_mul_formalDx g]
        ring

theorem formalDx_pow (f : PowerSeries ℚ) (m : ℕ) :
    formalDx (f ^ m) = (m : ℚ) • (f ^ (m - 1) * formalDx f) := by
  induction m with
  | zero =>
    ext n
    simp [coeff_formalDx]
  | succ k ih =>
    rw [pow_succ, formalDx_mul, ih]
    cases k with
    | zero =>
      simp [one_smul]
    | succ j =>
      simp only [Nat.add_sub_cancel, Algebra.smul_def, map_natCast]
      push_cast
      ring

theorem formalDx_coe_polynomial (P : Polynomial ℚ) :
    formalDx (P : PowerSeries ℚ) = (P.derivative : PowerSeries ℚ) := by
  ext n
  rw [coeff_formalDx, Polynomial.coeff_coe, Polynomial.coeff_coe, Polynomial.coeff_derivative]
  push_cast
  ring

theorem eulerTheta_coe_polynomial (P : Polynomial ℚ) :
    eulerTheta (P : PowerSeries ℚ) =
      ((Polynomial.X * P.derivative : Polynomial ℚ) : PowerSeries ℚ) := by
  rw [eulerTheta_eq_X_mul_formalDx, formalDx_coe_polynomial, Polynomial.coe_mul, Polynomial.coe_X]

theorem eq_C_of_formalDx_eq_zero {f : PowerSeries ℚ} (hf : formalDx f = 0) :
    f = algebraMap ℚ (PowerSeries ℚ) (PowerSeries.coeff 0 f) := by
  ext n
  cases n with
  | zero =>
    simp
  | succ k =>
    have hk := congr_arg (PowerSeries.coeff k) hf
    simp only [coeff_formalDx, map_zero] at hk
    have hk1_ne : ((k + 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero k)
    have hc0 : PowerSeries.coeff (k + 1) f = 0 := (mul_eq_zero.mp hk).resolve_left hk1_ne
    rw [hc0, ← PowerSeries.C_eq_algebraMap, PowerSeries.coeff_C]
    simp

/-- Rung 0 ODE `(1 - 4X) * formalDx centralBinomSeries = 2 • centralBinomSeries`. -/
theorem centralBinomSeries_fuchsian_ode :
    (1 - 4 * PowerSeries.X : PowerSeries ℚ) * formalDx centralBinomSeries =
      (2 : ℚ) • centralBinomSeries := by
  ext n
  have h4x : (4 * PowerSeries.X : PowerSeries ℚ) * formalDx centralBinomSeries =
      (4 : ℚ) • (PowerSeries.X * formalDx centralBinomSeries) := by
    rw [Algebra.smul_def, map_ofNat]
    ring
  rw [sub_mul, one_mul, h4x, map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  have hrec : ((n + 1 : ℕ) : ℚ) * ((n + 1).centralBinom : ℚ) =
      2 * (2 * (n : ℚ) + 1) * (n.centralBinom : ℚ) := by
    exact_mod_cast Nat.succ_mul_centralBinom_succ n
  cases n with
  | zero =>
    rw [PowerSeries.coeff_zero_X_mul, coeff_formalDx]
    have hc1 : Nat.centralBinom 1 = 2 := by decide
    have hc0 : Nat.centralBinom 0 = 1 := by decide
    simp only [centralBinomSeries, PowerSeries.coeff_mk, Nat.zero_add, mul_zero, sub_zero, hc1, hc0]
    norm_num
  | succ k =>
    rw [PowerSeries.coeff_succ_X_mul, coeff_formalDx, coeff_formalDx]
    simp only [centralBinomSeries, PowerSeries.coeff_mk]
    push_cast at hrec ⊢
    linarith

/-- Exact quadratic algebraic relation `(1 - 4X) * centralBinomSeries^2 = 1`. -/
theorem centralBinomSeries_sq_eq :
    (1 - 4 * PowerSeries.X : PowerSeries ℚ) * centralBinomSeries ^ 2 = 1 := by
  set H := (1 - 4 * PowerSeries.X : PowerSeries ℚ) * centralBinomSeries ^ 2
  have hdx_14x : formalDx (1 - 4 * PowerSeries.X : PowerSeries ℚ) = -4 := by
    let p14 : Polynomial ℚ := 1 - Polynomial.C 4 * Polynomial.X
    have hp_coe : (p14 : PowerSeries ℚ) = 1 - 4 * PowerSeries.X := by
      dsimp [p14]
      rw [Polynomial.coe_sub, Polynomial.coe_one, Polynomial.coe_mul, Polynomial.coe_C,
        Polynomial.coe_X, PowerSeries.C_eq_algebraMap, map_ofNat]
    have hp_deriv : p14.derivative = -Polynomial.C 4 := by
      dsimp [p14]
      rw [Polynomial.derivative_sub, Polynomial.derivative_one, Polynomial.derivative_C_mul,
        Polynomial.derivative_X, mul_one, zero_sub]
    rw [← hp_coe, formalDx_coe_polynomial, hp_deriv, Polynomial.coe_neg, Polynomial.coe_C,
      PowerSeries.C_eq_algebraMap, map_ofNat]
  have hdx_H : formalDx H = 0 := by
    dsimp [H]
    rw [formalDx_mul, hdx_14x, formalDx_pow]
    have h2 : ((2 : ℕ) : ℚ) • (centralBinomSeries ^ (2 - 1) * formalDx centralBinomSeries) =
        2 * centralBinomSeries * formalDx centralBinomSeries := by
      have hp1 : centralBinomSeries ^ (2 - 1) = centralBinomSeries := by norm_num
      rw [hp1, Algebra.smul_def, Nat.cast_ofNat, map_ofNat]
      ring
    rw [h2]
    have hode : (1 - 4 * PowerSeries.X : PowerSeries ℚ) * formalDx centralBinomSeries =
        2 * centralBinomSeries := by
      have h := centralBinomSeries_fuchsian_ode
      rwa [Algebra.smul_def, map_ofNat] at h
    calc (-4 : PowerSeries ℚ) * centralBinomSeries ^ 2 +
          (1 - 4 * PowerSeries.X) * (2 * centralBinomSeries * formalDx centralBinomSeries)
        = (-4 : PowerSeries ℚ) * centralBinomSeries ^ 2 +
            2 * centralBinomSeries * ((1 - 4 * PowerSeries.X) * formalDx centralBinomSeries) := by ring
      _ = (-4 : PowerSeries ℚ) * centralBinomSeries ^ 2 +
            2 * centralBinomSeries * (2 * centralBinomSeries) := by rw [hode]
      _ = 0 := by ring
  have hH_const := eq_C_of_formalDx_eq_zero hdx_H
  have hH0 : PowerSeries.coeff 0 H = 1 := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff]
    dsimp [H]
    rw [map_mul, map_sub, map_one, map_mul, map_pow, PowerSeries.constantCoeff_X]
    have hc0 : PowerSeries.constantCoeff centralBinomSeries = 1 := by
      rw [← PowerSeries.coeff_zero_eq_constantCoeff]
      have hcb0 : Nat.centralBinom 0 = 1 := by decide
      simp [centralBinomSeries, PowerSeries.coeff_mk, hcb0]
    rw [hc0]
    norm_num
  rw [hH0, map_one] at hH_const
  exact hH_const

theorem centralBinomSeries_isAlgebraicFormalJet : IsAlgebraicFormalJet centralBinomSeries := by
  let qPoly : Polynomial ℚ := 1 - Polynomial.C 4 * Polynomial.X
  let P : Polynomial (Polynomial ℚ) := Polynomial.C qPoly * Polynomial.X ^ 2 - 1
  refine ⟨P, ?_, ?_⟩
  · intro h0
    have hc2 := congr_arg (fun T => T.coeff 2) h0
    have hq0 : qPoly = 0 := by
      simpa [P, Polynomial.coeff_one] using hc2
    have hval := congr_arg (fun Q => Q.coeff 0) hq0
    simp [qPoly] at hval
  · have hq_coe : (qPoly : PowerSeries ℚ) = 1 - 4 * PowerSeries.X := by
      dsimp [qPoly]
      rw [Polynomial.coe_sub, Polynomial.coe_one, Polynomial.coe_mul, Polynomial.coe_C,
        Polynomial.coe_X, PowerSeries.C_eq_algebraMap, map_ofNat]
    simp only [P, map_sub, map_mul, map_pow, map_one, evalJet_C, evalJet_X, hq_coe]
    rw [centralBinomSeries_sq_eq, sub_self]

/-- Logarithmic descent `θ(polylogSeries (w + 1)) = polylogSeries w` for all `w ∈ ℕ`. -/
theorem eulerTheta_polylogSeries_succ (w : ℕ) :
    eulerTheta (polylogSeries (w + 1)) = polylogSeries w := by
  ext n
  simp only [coeff_eulerThetaR, polylogSeries, PowerSeries.coeff_mk]
  split_ifs with hn
  · simp [hn]
  · have hn0 : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hn
    rw [pow_succ', one_div, mul_inv, ← mul_assoc, mul_inv_cancel₀ hn0, one_mul, one_div]

/-- Categorical morphism `⟨polylogSeries (w + 1)⟩ ⟶ ⟨polylogSeries w⟩` in `PolyJetCat ℚ`. -/
def polylogEulerDescentHom (w : ℕ) :
    (PolyJetCat.mk (polylogSeries (w + 1))) ⟶ (PolyJetCat.mk (polylogSeries w)) where
  scale := 1
  scale_pos := le_rfl
  diffPoly := Polynomial.X
  map_jet := by
    have hk1 : kummerDecimateR 1 (polylogSeries (w + 1)) = polylogSeries (w + 1) := by
      ext n
      simp [coeff_kummerDecimateR]
    rw [hk1, evalEulerPoly_X, eulerTheta_polylogSeries_succ]

theorem eulerTheta_logSeries : eulerTheta logSeries = geomSeries := by
  rw [← polylogSeries_one, ← polylogSeries_zero]
  exact eulerTheta_polylogSeries_succ 0

theorem eulerTheta_iter_polylogSeries (k w : ℕ) :
    (eulerTheta^[k]) (polylogSeries (w + k)) = polylogSeries w := by
  induction k with
  | zero => simp
  | succ m ih =>
    have hadd : w + (m + 1) = (w + m) + 1 := by omega
    rw [hadd, Function.iterate_succ_apply, eulerTheta_polylogSeries_succ, ih]

theorem polylogSeries_unipotent_fuchsian_eq {w : ℕ} (_hw : 1 ≤ w) :
    (1 - PowerSeries.X : PowerSeries ℚ) * (eulerTheta^[w]) (polylogSeries w) = PowerSeries.X := by
  have heq : (eulerTheta^[w]) (polylogSeries w) = geomSeries := by
    have h0 := eulerTheta_iter_polylogSeries w 0
    simpa [polylogSeries_zero] using h0
  rw [heq, one_sub_X_mul_geomSeries]

theorem one_add_X_sq_mul_formalDx_arctanSeries :
    (1 + PowerSeries.X ^ 2 : PowerSeries ℚ) * formalDx arctanSeries = 1 := by
  have hcoeff_dx : ∀ m : ℕ,
      PowerSeries.coeff m (formalDx arctanSeries) =
        if m % 2 = 0 then (-1 : ℚ) ^ (m / 2) else 0 := by
    intro m
    rw [coeff_formalDx]
    simp only [arctanSeries, PowerSeries.coeff_mk]
    by_cases hm : m % 2 = 0
    · have hm1 : (m + 1) % 2 = 1 := by omega
      have hdiv : (m + 1) / 2 = m / 2 := by omega
      have hm1_ne : ((m + 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero m)
      simp only [hm, hm1, ↓reduceIte, hdiv]
      exact mul_div_cancel₀ _ hm1_ne
    · have hm1 : (m + 1) % 2 ≠ 1 := by omega
      simp [hm, hm1]
  ext n
  rw [add_mul, one_mul, sq, mul_assoc, map_add]
  cases n with
  | zero =>
    rw [PowerSeries.coeff_zero_X_mul, hcoeff_dx 0]
    simp
  | succ k =>
    cases k with
    | zero =>
      rw [PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_zero_X_mul, hcoeff_dx 1]
      simp
    | succ j =>
      rw [PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_succ_X_mul, hcoeff_dx (j + 2), hcoeff_dx j]
      have hmod : (j + 2) % 2 = j % 2 := by omega
      have hdiv : (j + 2) / 2 = j / 2 + 1 := by omega
      rw [hmod, hdiv]
      split_ifs with hj
      · rw [pow_succ]
        simp [PowerSeries.coeff_one]
      · simp [PowerSeries.coeff_one]

theorem formalDx_expSeries : formalDx expSeries = expSeries := by
  ext n
  rw [coeff_formalDx]
  simp only [expSeries, PowerSeries.coeff_mk, Nat.factorial_succ, Nat.cast_mul]
  have hn1 : ((n + 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n)
  rw [one_div, mul_inv, ← mul_assoc, mul_inv_cancel₀ hn1, one_mul, one_div]

/-- **Pentagon Pole-Signature Functor (`clearedPentagonDefect` & `pentagonPoleSignature`):**
Denominator-cleared 5-term defect over `[CommRing R]` isolating the top-degree pole residue
`P.coeff N * (x^N - 1) * (1 - x)^N` at `y = 1`. -/
def clearedPentagonDefect {R : Type*} [CommRing R] (P : Polynomial R) (N : ℕ) (x y : R) : R :=
  ∑ k ∈ Finset.range (N + 1), P.coeff k *
    (x ^ N * (1 - y) ^ N * x ^ k
      - x ^ N * (1 - y) ^ N * y ^ k
      + x ^ (N - k) * (1 - y) ^ N * y ^ k
      - x ^ (N - k) * (1 - y) ^ (N - k) * y ^ k * (1 - x) ^ k
      + x ^ N * (1 - y) ^ (N - k) * (1 - x) ^ k)

theorem clearedPentagonDefect_eval_one {R : Type*} [CommRing R] (P : Polynomial R)
    {N : ℕ} (hN : 1 ≤ N) (x : R) :
    clearedPentagonDefect P N x 1 = P.coeff N * (x ^ N - 1) * (1 - x) ^ N := by
  unfold clearedPentagonDefect
  rw [Finset.sum_range_succ]
  have hN0 : N ≠ 0 := Nat.one_le_iff_ne_zero.mp hN
  have hlow : ∑ k ∈ Finset.range N, P.coeff k *
      (x ^ N * (1 - (1 : R)) ^ N * x ^ k
        - x ^ N * (1 - (1 : R)) ^ N * (1 : R) ^ k
        + x ^ (N - k) * (1 - (1 : R)) ^ N * (1 : R) ^ k
        - x ^ (N - k) * (1 - (1 : R)) ^ (N - k) * (1 : R) ^ k * (1 - x) ^ k
        + x ^ N * (1 - (1 : R)) ^ (N - k) * (1 - x) ^ k) = 0 := by
    refine Finset.sum_eq_zero fun k hk => ?_
    have hkN : N - k ≠ 0 := Nat.sub_ne_zero_of_lt (Finset.mem_range.mp hk)
    simp [sub_self, zero_pow hN0, zero_pow hkN]
  rw [hlow, zero_add]
  simp only [sub_self, zero_pow hN0, Nat.sub_self, pow_zero, one_pow]
  ring

/-- Degree-`N` polynomial truncation `∑_{k=1}^N X^k / k^2` of `polylogSeries 2`. -/
def dilogTruncPoly (N : ℕ) : Polynomial ℚ :=
  ∑ k ∈ Finset.Icc 1 N, Polynomial.C (1 / (k : ℚ) ^ 2) * Polynomial.X ^ k

/-- Boundary `(1 - y)^(-N)` pole signature of the stage-`N` weight-2 truncation jet. -/
def pentagonPoleSignature (N : ℕ) (x : ℚ) : ℚ :=
  clearedPentagonDefect (dilogTruncPoly N) N x 1

/-- Exact closed form of the stage-`N` pentagon pole residue:
`pentagonPoleSignature N x = (1 / N^2) * (x^N - 1) * (1 - x)^N` (`N ≥ 1`). -/
theorem pentagonPoleSignature_eq {N : ℕ} (hN : 1 ≤ N) (x : ℚ) :
    pentagonPoleSignature N x = (1 / (N : ℚ) ^ 2) * (x ^ N - 1) * (1 - x) ^ N := by
  unfold pentagonPoleSignature
  rw [clearedPentagonDefect_eval_one _ hN]
  have hcoeff : (dilogTruncPoly N).coeff N = 1 / (N : ℚ) ^ 2 := by
    unfold dilogTruncPoly
    rw [Polynomial.finset_sum_coeff]
    rw [Finset.sum_eq_single N]
    · simp
    · intro k _ hkN
      rw [Polynomial.coeff_C_mul_X_pow]
      exact if_neg hkN.symm
    · intro habs
      exact False.elim (habs (Finset.mem_Icc.mpr ⟨hN, le_rfl⟩))
  rw [hcoeff]

/-- **Algebraic Stage Separation (`pentagonPoleSignature_injective`):**
`pentagonPoleSignature N₁ = pentagonPoleSignature N₂` implies `N₁ = N₂` for all `N₁, N₂ ≥ 1`. -/
theorem pentagonPoleSignature_injective {N₁ N₂ : ℕ} (h₁ : 1 ≤ N₁) (h₂ : 1 ≤ N₂)
    (heq : pentagonPoleSignature N₁ = pentagonPoleSignature N₂) : N₁ = N₂ := by
  have hev0 := congr_fun heq 0
  rw [pentagonPoleSignature_eq h₁ 0, pentagonPoleSignature_eq h₂ 0,
    zero_pow (by omega), zero_pow (by omega)] at hev0
  simp only [sub_zero, one_pow, mul_one, zero_sub, mul_neg, one_div] at hev0
  have hsq : (N₁ : ℚ) ^ 2 = (N₂ : ℚ) ^ 2 := inv_injective (neg_injective hev0)
  have hnat_sq : N₁ * N₁ = N₂ * N₂ := by
    have hq : ((N₁ * N₁ : ℕ) : ℚ) = ((N₂ * N₂ : ℕ) : ℚ) := by
      push_cast
      linarith
    exact Nat.cast_injective hq
  rcases lt_trichotomy N₁ N₂ with hlt | h | hgt
  · exfalso
    have : N₁ * N₁ < N₂ * N₂ := Nat.mul_lt_mul'' hlt hlt
    omega
  · exact h
  · exfalso
    have : N₂ * N₂ < N₁ * N₁ := Nat.mul_lt_mul'' hgt hgt
    omega

private lemma natDegree_finset_sum_le {S : Type*} [Semiring S] {ι : Type*}
    (s : Finset ι) (f : ι → Polynomial S) (d : ℕ)
    (hf : ∀ i ∈ s, (f i).natDegree ≤ d) :
    (∑ i ∈ s, f i).natDegree ≤ d := by
  refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun m hm => ?_
  rw [Polynomial.finset_sum_coeff]
  refine Finset.sum_eq_zero fun i hi => ?_
  exact Polynomial.coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt (hf i hi) hm)

/-- **Division-Free Ostrowski–Kolchin Transcendence-Degree `+1` Engine
(`ostrowski_unipotent_transcendence_step`):**
Adjoining `y ∈ S` (`DS y = ι r₀`) to an integral domain `R` produces an injective polynomial
evaluation `Polynomial.eval₂RingHom ι y : Polynomial R →+* S` whenever `-m r₀` has no
division-free rational `D`-primitive in `R`. -/
theorem ostrowski_unipotent_transcendence_step
    {R S : Type*} [CommRing R] [IsDomain R] [CommRing S]
    (D : R →+ R)
    (ι : R →+* S) (hι : Function.Injective ι)
    (DS : S →+ S) (hDS_mul : ∀ u v : S, DS (u * v) = DS u * v + u * DS v)
    (hintertwine : ∀ r : R, DS (ι r) = ι (D r))
    (r₀ : R) (y : S) (hy : DS y = ι r₀)
    (hno_prim : ∀ {m : ℕ}, 1 ≤ m → ∀ q p : R, q ≠ 0 →
      q * D p - D q * p + (m : R) * r₀ * q ^ 2 ≠ 0) :
    ∀ Φ : Polynomial R, Polynomial.eval₂RingHom ι y Φ = 0 → Φ = 0 := by
  have hDS_pow : ∀ i : ℕ, DS (y ^ i) = ι ((i : R) * r₀) * y ^ (i - 1) := by
    intro i
    induction i with
    | zero =>
      have h1 : DS 1 = 0 := by
        have h := hDS_mul 1 1
        rw [mul_one, mul_one, one_mul] at h
        exact left_eq_add.mp h
      simp [h1]
    | succ j ih =>
      rw [pow_succ, hDS_mul, ih, hy]
      cases j with
      | zero =>
        simp
      | succ l =>
        simp only [Nat.add_sub_cancel, Nat.cast_succ, map_add, map_mul, map_one]
        ring
  suffices ∀ (m : ℕ) (Φ : Polynomial R),
      Φ.natDegree = m → Polynomial.eval₂RingHom ι y Φ = 0 → Φ = 0 by
    intro Φ hΦ
    exact this Φ.natDegree Φ rfl hΦ
  intro m
  induction m using Nat.strong_induction_on with
  | h m ih =>
    intro Φ hm hΦ
    by_contra hne
    cases m with
    | zero =>
      have hconst : Φ = Polynomial.C (Φ.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero hm
      rw [hconst] at hΦ hne
      have hc0 : ι (Φ.coeff 0) = ι 0 := by simpa using hΦ
      exact hne (by simp [hι hc0])
    | succ k =>
      set qm := Φ.coeff (k + 1)
      have hqm : qm ≠ 0 := by
        have hlead : Φ.leadingCoeff ≠ 0 := Polynomial.leadingCoeff_ne_zero.mpr hne
        rwa [Polynomial.leadingCoeff, hm] at hlead
      have hlt_deg : Φ.natDegree < k + 2 := by omega
      have hsum : Polynomial.eval₂RingHom ι y Φ =
          ∑ i ∈ Finset.range (k + 2), ι (Φ.coeff i) * y ^ i := by
        rw [Polynomial.coe_eval₂RingHom, Polynomial.eval₂_eq_sum_range' _ hlt_deg]
      have hDS_eval0 : DS (Polynomial.eval₂RingHom ι y Φ) = 0 := by rw [hΦ, map_zero]
      let coeffPsi : ℕ → R := fun i =>
        qm * D (Φ.coeff i) - D qm * Φ.coeff i + ((i + 1 : ℕ) : R) * r₀ * qm * Φ.coeff (i + 1)
      let Ψ : Polynomial R :=
        ∑ i ∈ Finset.range (k + 1), Polynomial.C (coeffPsi i) * Polynomial.X ^ i
      have hΨ_eval : Polynomial.eval₂RingHom ι y Ψ =
          ι qm * DS (Polynomial.eval₂RingHom ι y Φ) -
            ι (D qm) * Polynomial.eval₂RingHom ι y Φ := by
        have hDS_sum : DS (Polynomial.eval₂RingHom ι y Φ) =
            ∑ i ∈ Finset.range (k + 2),
              (ι (D (Φ.coeff i)) * y ^ i + ι (Φ.coeff i * ((i : R) * r₀)) * y ^ (i - 1)) := by
          rw [hsum, map_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [hDS_mul, hintertwine, hDS_pow]
          simp only [map_mul]
          ring
        have hΨ_sum : Polynomial.eval₂RingHom ι y Ψ =
            ∑ i ∈ Finset.range (k + 1), ι (coeffPsi i) * y ^ i := by
          simp only [Ψ, map_sum, map_mul, map_pow]
          refine Finset.sum_congr rfl fun i _ => ?_
          have hc : Polynomial.eval₂RingHom ι y (Polynomial.C (coeffPsi i)) = ι (coeffPsi i) := by
            simp
          have hx : Polynomial.eval₂RingHom ι y Polynomial.X = y := by
            simp
          rw [hc, hx]
        rw [hΨ_sum, hDS_sum, hsum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
        have hsplit1 : (∑ i ∈ Finset.range (k + 2),
              (ι qm * (ι (D (Φ.coeff i)) * y ^ i) - ι (D qm) * (ι (Φ.coeff i) * y ^ i))) =
            ∑ i ∈ Finset.range (k + 1),
              ι (qm * D (Φ.coeff i) - D qm * Φ.coeff i) * y ^ i := by
          rw [Finset.sum_range_succ]
          have htop : ι qm * (ι (D qm) * y ^ (k + 1)) -
              ι (D qm) * (ι qm * y ^ (k + 1)) = 0 := by ring
          rw [htop, add_zero]
          refine Finset.sum_congr rfl fun i _ => ?_
          simp only [map_sub, map_mul]
          ring
        have hsplit2 : (∑ i ∈ Finset.range (k + 2),
              ι qm * (ι (Φ.coeff i * ((i : R) * r₀)) * y ^ (i - 1))) =
            ∑ i ∈ Finset.range (k + 1),
              ι (((i + 1 : ℕ) : R) * r₀ * qm * Φ.coeff (i + 1)) * y ^ i := by
          rw [Finset.sum_range_succ']
          simp only [Nat.cast_zero, zero_mul, mul_zero, map_zero, add_zero, Nat.add_sub_cancel]
          refine Finset.sum_congr rfl fun i _ => ?_
          simp only [map_mul]
          ring
        have hrhs : (∑ i ∈ Finset.range (k + 2),
              (ι qm * (ι (D (Φ.coeff i)) * y ^ i + ι (Φ.coeff i * ((i : R) * r₀)) * y ^ (i - 1)) -
                ι (D qm) * (ι (Φ.coeff i) * y ^ i))) =
            (∑ i ∈ Finset.range (k + 2),
              (ι qm * (ι (D (Φ.coeff i)) * y ^ i) - ι (D qm) * (ι (Φ.coeff i) * y ^ i))) +
            (∑ i ∈ Finset.range (k + 2),
              ι qm * (ι (Φ.coeff i * ((i : R) * r₀)) * y ^ (i - 1))) := by
          rw [← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun i _ => by ring
        rw [hrhs, hsplit1, hsplit2, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun i _ => ?_
        simp only [coeffPsi, map_add]
        ring
      have hΨ0 : Polynomial.eval₂RingHom ι y Ψ = 0 := by
        rw [hΨ_eval, hDS_eval0, hΦ, mul_zero, mul_zero, sub_self]
      have hΨ_deg : Ψ.natDegree ≤ k := by
        refine natDegree_finset_sum_le _ _ k fun i hi => ?_
        have hik : i ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
        exact le_trans (Polynomial.natDegree_C_mul_X_pow_le (coeffPsi i) i) hik
      have hΨ_zero : Ψ = 0 := ih Ψ.natDegree (by omega) Ψ rfl hΨ0
      have hcoeff_k : Ψ.coeff k = 0 := by simp [hΨ_zero]
      have hcoeff_k_eq : Ψ.coeff k = coeffPsi k := by
        unfold Ψ
        simp only [Polynomial.finset_sum_coeff, Polynomial.coeff_C_mul_X_pow]
        rw [Finset.sum_eq_single k]
        · simp
        · intro i _ hik
          exact if_neg hik.symm
        · intro hk_abs
          exact False.elim (hk_abs (Finset.mem_range.mpr (Nat.lt_succ_self k)))
      rw [hcoeff_k_eq] at hcoeff_k
      have hwron : qm * D (Φ.coeff k) - D qm * Φ.coeff k +
          ((k + 1 : ℕ) : R) * r₀ * qm ^ 2 = 0 := by
        calc qm * D (Φ.coeff k) - D qm * Φ.coeff k + ((k + 1 : ℕ) : R) * r₀ * qm ^ 2
            = coeffPsi k := by
              dsimp [coeffPsi, qm]
              ring
          _ = 0 := hcoeff_k
      exact hno_prim (by omega) qm (Φ.coeff k) hqm hwron

/-- `$X = 0$` logarithmic-residue obstruction in `PowerSeries ℚ`: no ratio of formal power series
has constant non-zero Euler derivative `θ(P / Q) = c`. -/
theorem no_powerSeries_eulerTheta_const_primitive {c : ℚ} (hc : c ≠ 0) :
    ∀ Q P : PowerSeries ℚ, Q ≠ 0 →
      Q * eulerTheta P - eulerTheta Q * P ≠ c • Q ^ 2 := by
  have hex_shift : ∀ f : PowerSeries ℚ, f ≠ 0 →
      ∃ (k : ℕ) (U : PowerSeries ℚ), f = PowerSeries.X ^ k * U ∧ PowerSeries.coeff 0 U ≠ 0 := by
    intro f hf
    have hex_n : ∃ n : ℕ, PowerSeries.coeff n f ≠ 0 := by
      by_contra hall
      push_neg at hall
      exact hf (PowerSeries.ext hall)
    classical
    let k := Nat.find hex_n
    have hk_ne : PowerSeries.coeff k f ≠ 0 := Nat.find_spec hex_n
    have hk_min : ∀ j < k, PowerSeries.coeff j f = 0 := fun j hj => by
      by_contra hj_ne
      exact Nat.find_min hex_n hj hj_ne
    let U : PowerSeries ℚ := PowerSeries.mk fun m => PowerSeries.coeff (k + m) f
    refine ⟨k, U, ?_, ?_⟩
    · ext n
      by_cases hnk : n < k
      · have hrhs : PowerSeries.coeff n (PowerSeries.X ^ k * U) = 0 := by
          rw [PowerSeries.coeff_mul]
          refine Finset.sum_eq_zero fun p hp => ?_
          have hp1 : p.1 < k := lt_of_le_of_lt (Nat.le.intro (Finset.mem_antidiagonal.mp hp)) hnk
          have hxk : PowerSeries.coeff p.1 (PowerSeries.X ^ k : PowerSeries ℚ) = 0 := by
            rw [PowerSeries.coeff_X_pow]
            exact if_neg (ne_of_lt hp1)
          rw [hxk, zero_mul]
        rw [hk_min n hnk, hrhs]
      · have hle : k ≤ n := le_of_not_gt hnk
        rw [PowerSeries.coeff_mul]
        rw [Finset.sum_eq_single (k, n - k)]
        · rw [PowerSeries.coeff_X_pow, if_pos rfl, one_mul]
          simp [U, PowerSeries.coeff_mk, Nat.add_sub_of_le hle]
        · intro p _ hp_ne
          by_cases hp1 : p.1 = k
          · exfalso
            apply hp_ne
            have hsum := Finset.mem_antidiagonal.mp ‹p ∈ Finset.antidiagonal n›
            ext
            · exact hp1
            · omega
          · rw [PowerSeries.coeff_X_pow, if_neg hp1, zero_mul]
        · intro habs
          exact False.elim (habs (Finset.mem_antidiagonal.mpr (Nat.add_sub_of_le hle)))
    · simpa [U, PowerSeries.coeff_mk] using hk_ne
  have htheta_Xpow : ∀ k : ℕ,
      eulerTheta (PowerSeries.X ^ k : PowerSeries ℚ) = (k : ℚ) • PowerSeries.X ^ k := by
    intro k
    ext n
    rw [coeff_eulerThetaR, map_smul, smul_eq_mul, PowerSeries.coeff_X_pow]
    split_ifs with hnk
    · subst hnk
      ring
    · ring
  suffices ∀ (k : ℕ) (Q U P : PowerSeries ℚ),
      Q = PowerSeries.X ^ k * U → PowerSeries.coeff 0 U ≠ 0 →
        Q * eulerTheta P - eulerTheta Q * P = c • Q ^ 2 → False by
    intro Q P hQ heq
    rcases hex_shift Q hQ with ⟨k, U, hQ_fac, hU0⟩
    exact this k Q U P hQ_fac hU0 heq
  intro k
  induction k with
  | zero =>
    intro Q U P hQ_fac hU0 heq
    rw [pow_zero, one_mul] at hQ_fac
    rw [hQ_fac] at heq
    have hc0 := congr_arg PowerSeries.constantCoeff heq
    rw [map_sub, Algebra.smul_def, map_mul, map_mul, map_mul, map_pow] at hc0
    have htp : PowerSeries.constantCoeff (eulerTheta P) = 0 := by
      rw [← PowerSeries.coeff_zero_eq_constantCoeff]
      simp [coeff_eulerThetaR]
    have htu : PowerSeries.constantCoeff (eulerTheta U) = 0 := by
      rw [← PowerSeries.coeff_zero_eq_constantCoeff]
      simp [coeff_eulerThetaR]
    have hU0_cc : PowerSeries.constantCoeff U ≠ 0 := by
      rwa [← PowerSeries.coeff_zero_eq_constantCoeff]
    have hc_cc : PowerSeries.constantCoeff ((algebraMap ℚ (PowerSeries ℚ)) c) = c := by simp
    rw [htp, htu, hc_cc, mul_zero, zero_mul, sub_self] at hc0
    exact mul_ne_zero hc (pow_ne_zero 2 hU0_cc) hc0.symm
  | succ m ih =>
    intro Q U P hQ_fac hU0 heq
    have hX_ne : (PowerSeries.X : PowerSeries ℚ) ≠ 0 := by
      intro hx0
      have h1 := congr_arg (PowerSeries.coeff 1) hx0
      simp [PowerSeries.coeff_X] at h1
    have hQ_theta : eulerTheta Q =
        PowerSeries.X ^ (m + 1) * (((m + 1 : ℕ) : ℚ) • U + eulerTheta U) := by
      rw [hQ_fac, eulerTheta_mul, htheta_Xpow (m + 1), Algebra.smul_def, Algebra.smul_def]
      ring
    have hfac_eq : PowerSeries.X ^ (m + 1) *
        (U * eulerTheta P - (((m + 1 : ℕ) : ℚ) • U + eulerTheta U) * P -
          c • (PowerSeries.X ^ (m + 1) * U ^ 2)) = 0 := by
      have hlhs : Q * eulerTheta P - eulerTheta Q * P - c • Q ^ 2 =
          PowerSeries.X ^ (m + 1) *
            (U * eulerTheta P - (((m + 1 : ℕ) : ℚ) • U + eulerTheta U) * P -
              c • (PowerSeries.X ^ (m + 1) * U ^ 2)) := by
        rw [hQ_theta, hQ_fac, Algebra.smul_def, Algebra.smul_def, Algebra.smul_def]
        ring
      rw [← hlhs, sub_eq_zero.mpr heq]
    have hcof := (mul_eq_zero.mp hfac_eq).resolve_left (pow_ne_zero (m + 1) hX_ne)
    have hP0 : PowerSeries.coeff 0 P = 0 := by
      have htp : PowerSeries.coeff 0 (eulerTheta P) = 0 := by simp [coeff_eulerThetaR]
      have htu : PowerSeries.coeff 0 (eulerTheta U) = 0 := by simp [coeff_eulerThetaR]
      have hxm : PowerSeries.coeff 0 (PowerSeries.X ^ (m + 1) * U ^ 2 : PowerSeries ℚ) = 0 := by
        rw [pow_succ', mul_assoc, PowerSeries.coeff_zero_X_mul]
      have hmul0 : PowerSeries.coeff 0 (U * eulerTheta P) -
          PowerSeries.coeff 0 ((((m + 1 : ℕ) : ℚ) • U + eulerTheta U) * P) = 0 := by
        have hc0' := congr_arg (PowerSeries.coeff 0) hcof
        rw [map_sub, map_sub, map_smul, hxm, smul_zero, sub_zero] at hc0'
        exact hc0'
      rw [PowerSeries.coeff_mul, PowerSeries.coeff_mul, Finset.Nat.antidiagonal_zero] at hmul0
      simp only [Finset.sum_singleton, htp, mul_zero, zero_sub, map_add, map_smul,
        smul_eq_mul, htu, add_zero, neg_eq_zero] at hmul0
      have hm1_ne : ((m + 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero m)
      exact (mul_eq_zero.mp hmul0).resolve_left (mul_ne_zero hm1_ne hU0)
    let P₁ : PowerSeries ℚ := PowerSeries.mk fun r => PowerSeries.coeff (r + 1) P
    have hP_fac : P = PowerSeries.X * P₁ := by
      ext r
      cases r with
      | zero =>
        rw [PowerSeries.coeff_zero_X_mul, hP0]
      | succ s =>
        rw [PowerSeries.coeff_succ_X_mul]
        simp [P₁, PowerSeries.coeff_mk]
    let Q₁ : PowerSeries ℚ := PowerSeries.X ^ m * U
    have hQ_Q₁ : Q = PowerSeries.X * Q₁ := by
      rw [hQ_fac]
      dsimp [Q₁]
      rw [pow_succ']
      ring
    have htx : eulerTheta (PowerSeries.X : PowerSeries ℚ) = PowerSeries.X := by
      simpa using htheta_Xpow 1
    have hwron : Q * eulerTheta P - eulerTheta Q * P =
        PowerSeries.X ^ 2 * (Q₁ * eulerTheta P₁ - eulerTheta Q₁ * P₁) := by
      rw [hQ_Q₁, hP_fac, eulerTheta_mul, eulerTheta_mul, htx]
      ring
    have heq₁_mul : PowerSeries.X ^ 2 *
        (Q₁ * eulerTheta P₁ - eulerTheta Q₁ * P₁ - c • Q₁ ^ 2) = 0 := by
      have hlhs : PowerSeries.X ^ 2 *
          (Q₁ * eulerTheta P₁ - eulerTheta Q₁ * P₁ - c • Q₁ ^ 2) =
          Q * eulerTheta P - eulerTheta Q * P - c • Q ^ 2 := by
        rw [hwron, hQ_Q₁, Algebra.smul_def, Algebra.smul_def]
        ring
      rw [hlhs, sub_eq_zero.mpr heq]
    have heq₁ := sub_eq_zero.mp ((mul_eq_zero.mp heq₁_mul).resolve_left (pow_ne_zero 2 hX_ne))
    exact ih Q₁ U P₁ rfl hU0 heq₁

private lemma exists_pow_X_sub_C_mul {R : Type*} [CommRing R] [IsDomain R] (a : R) :
    ∀ Q : Polynomial R, Q ≠ 0 →
      ∃ (k : ℕ) (U : Polynomial R), Q = (Polynomial.X - Polynomial.C a) ^ k * U ∧ U.eval a ≠ 0 := by
  suffices ∀ (n : ℕ) (Q : Polynomial R), Q.natDegree = n → Q ≠ 0 →
      ∃ (k : ℕ) (U : Polynomial R), Q = (Polynomial.X - Polynomial.C a) ^ k * U ∧ U.eval a ≠ 0 by
    intro Q hQ
    exact this Q.natDegree Q rfl hQ
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro Q hdeg hQ
    by_cases ha : Q.eval a = 0
    · rcases Polynomial.dvd_iff_isRoot.mpr ha with ⟨Q₁, hQ₁_eq⟩
      have hX0 : (Polynomial.X - Polynomial.C a : Polynomial R) ≠ 0 :=
        Polynomial.X_sub_C_ne_zero a
      have hQ₁0 : Q₁ ≠ 0 := fun h0 => hQ (by simp [hQ₁_eq, h0])
      have hdeg_lt : Q₁.natDegree < n := by
        rw [← hdeg, hQ₁_eq, Polynomial.natDegree_mul hX0 hQ₁0, Polynomial.natDegree_X_sub_C]
        omega
      rcases ih Q₁.natDegree hdeg_lt Q₁ rfl hQ₁0 with ⟨k, U, hU_eq, hU_eval⟩
      refine ⟨k + 1, U, ?_, hU_eval⟩
      rw [hQ₁_eq, hU_eq, pow_succ']
      ring
    · exact ⟨0, Q, by simp, ha⟩

/-- **All-Degree Formal Transcendence of `logSeries` (`logSeries_transcendental`):**
Proved via `ostrowski_unipotent_transcendence_step` and `(X - 1)`-multiplicity Wronskian descent. -/
theorem logSeries_transcendental : IsTranscendentalFormalJet logSeries := by
  let D : Polynomial ℚ →+ Polynomial ℚ :=
    { toFun := fun P => Polynomial.X * (1 - Polynomial.X) * P.derivative
      map_zero' := by simp
      map_add' := fun P Q => by
        rw [Polynomial.derivative_add]
        ring }
  let DS : PowerSeries ℚ →+ PowerSeries ℚ :=
    { toFun := fun f => (1 - PowerSeries.X) * eulerTheta f
      map_zero' := by simp
      map_add' := fun f g => by
        rw [map_add, mul_add] }
  have hDS_mul : ∀ u v : PowerSeries ℚ, DS (u * v) = DS u * v + u * DS v := fun u v => by
    dsimp [DS]
    rw [eulerTheta_mul]
    ring
  have hintertwine : ∀ r : Polynomial ℚ,
      DS ((Polynomial.coeToPowerSeries.ringHom (R := ℚ)) r) =
        (Polynomial.coeToPowerSeries.ringHom (R := ℚ)) (D r) := fun r => by
    dsimp [DS, D]
    rw [eulerTheta_coe_polynomial]
    simp only [Polynomial.coe_mul, Polynomial.coe_sub, Polynomial.coe_one, Polynomial.coe_X]
    ring
  have hy : DS logSeries = (Polynomial.coeToPowerSeries.ringHom (R := ℚ)) Polynomial.X := by
    dsimp [DS]
    rw [eulerTheta_logSeries, one_sub_X_mul_geomSeries]
    simp [Polynomial.coe_X]
  have hno_wron : ∀ {m : ℕ}, 1 ≤ m → ∀ Q P : Polynomial ℚ, Q ≠ 0 →
      Q * D P - D Q * P + (m : Polynomial ℚ) * Polynomial.X * Q ^ 2 ≠ 0 := by
    intro m hm Q P hQ heq
    have hwron_core :
        Polynomial.X *
          ((1 - Polynomial.X) * (Q * P.derivative - Q.derivative * P) +
            Polynomial.C (m : ℚ) * Q ^ 2) = 0 := by
      calc Polynomial.X *
            ((1 - Polynomial.X) * (Q * P.derivative - Q.derivative * P) +
              Polynomial.C (m : ℚ) * Q ^ 2)
          = Q * D P - D Q * P + (m : Polynomial ℚ) * Polynomial.X * Q ^ 2 := by
              dsimp [D]
              simp only [Polynomial.C_eq_natCast]
              ring
        _ = 0 := heq
    have hw0 := (mul_eq_zero.mp hwron_core).resolve_left Polynomial.X_ne_zero
    have hm_ne : (m : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    suffices ∀ (d : ℕ) (Q₀ P₀ : Polynomial ℚ), Q₀.natDegree = d →
        (1 - Polynomial.X) * (Q₀ * P₀.derivative - Q₀.derivative * P₀) +
          Polynomial.C (m : ℚ) * Q₀ ^ 2 = 0 → Q₀ = 0 by
      exact hQ (this Q.natDegree Q P rfl hw0)
    intro d
    induction d using Nat.strong_induction_on with
    | h d ih =>
      intro Q₀ P₀ hd heq₀
      by_contra hQ₀
      rcases exists_pow_X_sub_C_mul (1 : ℚ) Q₀ hQ₀ with ⟨k, U, hQ_fac_raw, hU1⟩
      have hQ_fac : Q₀ = (Polynomial.X - 1) ^ k * U := by simpa using hQ_fac_raw
      have hQ1 : Q₀.eval 1 = 0 := by
        have hev := congr_arg (Polynomial.eval 1) heq₀
        simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_sub,
          Polynomial.eval_one, Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_pow,
          Polynomial.eval_zero, sub_self, zero_mul, zero_add] at hev
        exact pow_eq_zero ((mul_eq_zero.mp hev).resolve_left hm_ne)
      have hk_pos : 1 ≤ k := by
        cases k with
        | zero =>
          simp only [pow_zero, one_mul] at hQ_fac
          exact False.elim (hU1 (hQ_fac ▸ hQ1))
        | succ _ => omega
      have hX1_ne : (Polynomial.X - 1 : Polynomial ℚ) ≠ 0 := by
        simpa using Polynomial.X_sub_C_ne_zero (1 : ℚ)
      have hQ_deriv : Q₀.derivative =
          Polynomial.C (k : ℚ) * (Polynomial.X - 1) ^ (k - 1) * U +
            (Polynomial.X - 1) ^ k * U.derivative := by
        rw [hQ_fac, Polynomial.derivative_mul]
        have hd_pow : ((Polynomial.X - 1 : Polynomial ℚ) ^ k).derivative =
            Polynomial.C (k : ℚ) * (Polynomial.X - 1) ^ (k - 1) := by
          rw [Polynomial.derivative_pow, Polynomial.derivative_sub,
            Polynomial.derivative_X, Polynomial.derivative_one, sub_zero, mul_one]
        rw [hd_pow]
      have h1sub : (1 - Polynomial.X : Polynomial ℚ) * (Polynomial.X - 1) ^ (k - 1) =
          -(Polynomial.X - 1) ^ k := by
        have hk_split : (Polynomial.X - 1 : Polynomial ℚ) ^ k =
            (Polynomial.X - 1) * (Polynomial.X - 1) ^ (k - 1) := by
          conv_lhs => rw [← Nat.sub_add_cancel hk_pos, pow_succ']
        rw [hk_split]
        ring
      have hfactor : (Polynomial.X - 1) ^ k *
          (-(Polynomial.X - 1) * (U * P₀.derivative - U.derivative * P₀) +
            Polynomial.C (k : ℚ) * U * P₀ +
            Polynomial.C (m : ℚ) * (Polynomial.X - 1) ^ k * U ^ 2) = 0 := by
        have hlhs : (1 - Polynomial.X) * (Q₀ * P₀.derivative - Q₀.derivative * P₀) +
            Polynomial.C (m : ℚ) * Q₀ ^ 2 =
            (Polynomial.X - 1) ^ k *
              (-(Polynomial.X - 1) * (U * P₀.derivative - U.derivative * P₀) +
                Polynomial.C (k : ℚ) * U * P₀ +
                Polynomial.C (m : ℚ) * (Polynomial.X - 1) ^ k * U ^ 2) := by
          rw [hQ_deriv, hQ_fac]
          calc (1 - Polynomial.X) *
                ((Polynomial.X - 1) ^ k * U * P₀.derivative -
                  (Polynomial.C (k : ℚ) * (Polynomial.X - 1) ^ (k - 1) * U +
                    (Polynomial.X - 1) ^ k * U.derivative) * P₀) +
                Polynomial.C (m : ℚ) * ((Polynomial.X - 1) ^ k * U) ^ 2
              = (1 - Polynomial.X) * (Polynomial.X - 1) ^ k *
                  (U * P₀.derivative - U.derivative * P₀) -
                Polynomial.C (k : ℚ) * ((1 - Polynomial.X) * (Polynomial.X - 1) ^ (k - 1)) * U * P₀ +
                Polynomial.C (m : ℚ) * (Polynomial.X - 1) ^ k * (Polynomial.X - 1) ^ k * U ^ 2 := by ring
            _ = _ := by
                rw [h1sub]
                ring
        exact hlhs.symm.trans heq₀
      have hcof := (mul_eq_zero.mp hfactor).resolve_left (pow_ne_zero k hX1_ne)
      have hP1 : P₀.eval 1 = 0 := by
        have hev := congr_arg (Polynomial.eval 1) hcof
        have hk0 : k ≠ 0 := by omega
        simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_neg,
          Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_C,
          Polynomial.eval_pow, Polynomial.eval_zero, sub_self, neg_zero, zero_mul,
          zero_pow hk0, mul_zero, add_zero, zero_add] at hev
        have hk_q : (k : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hk0
        exact (mul_eq_zero.mp hev).resolve_left (mul_ne_zero hk_q hU1)
      rcases Polynomial.dvd_iff_isRoot.mpr hQ1 with ⟨Q₁, hQ₁_raw⟩
      rcases Polynomial.dvd_iff_isRoot.mpr hP1 with ⟨P₁, hP₁_raw⟩
      have hQ₁ : Q₀ = (Polynomial.X - 1) * Q₁ := by simpa using hQ₁_raw
      have hP₁ : P₀ = (Polynomial.X - 1) * P₁ := by simpa using hP₁_raw
      have hQ₁_ne : Q₁ ≠ 0 := fun h0 => hQ₀ (by simp [hQ₁, h0])
      have hwron₁ : Q₀ * P₀.derivative - Q₀.derivative * P₀ =
          (Polynomial.X - 1) ^ 2 * (Q₁ * P₁.derivative - Q₁.derivative * P₁) := by
        rw [hQ₁, hP₁, Polynomial.derivative_mul, Polynomial.derivative_mul,
          Polynomial.derivative_sub, Polynomial.derivative_X, Polynomial.derivative_one,
          sub_zero, one_mul]
        ring
      have heq₁_mul : (Polynomial.X - 1) ^ 2 *
          ((1 - Polynomial.X) * (Q₁ * P₁.derivative - Q₁.derivative * P₁) +
            Polynomial.C (m : ℚ) * Q₁ ^ 2) = 0 := by
        calc (Polynomial.X - 1) ^ 2 *
              ((1 - Polynomial.X) * (Q₁ * P₁.derivative - Q₁.derivative * P₁) +
                Polynomial.C (m : ℚ) * Q₁ ^ 2)
            = (1 - Polynomial.X) * ((Polynomial.X - 1) ^ 2 *
                (Q₁ * P₁.derivative - Q₁.derivative * P₁)) +
              Polynomial.C (m : ℚ) * ((Polynomial.X - 1) * Q₁) ^ 2 := by ring
          _ = (1 - Polynomial.X) * (Q₀ * P₀.derivative - Q₀.derivative * P₀) +
                Polynomial.C (m : ℚ) * Q₀ ^ 2 := by rw [← hwron₁, ← hQ₁]
          _ = 0 := heq₀
      have heq₁ := (mul_eq_zero.mp heq₁_mul).resolve_left (pow_ne_zero 2 hX1_ne)
      have hdeg_lt : Q₁.natDegree < d := by
        rw [← hd, hQ₁, Polynomial.natDegree_mul hX1_ne hQ₁_ne]
        have hd1 : (Polynomial.X - 1 : Polynomial ℚ).natDegree = 1 := by
          simpa using Polynomial.natDegree_X_sub_C (1 : ℚ)
        omega
      exact hQ₁_ne (ih Q₁.natDegree hdeg_lt Q₁ P₁ rfl heq₁)
  have hall := ostrowski_unipotent_transcendence_step D
    (Polynomial.coeToPowerSeries.ringHom (R := ℚ)) (@coe_polynomial_injective)
    DS hDS_mul hintertwine Polynomial.X logSeries hy hno_wron
  rintro ⟨Φ, hΦ_ne, hΦ0⟩
  exact hΦ_ne (hall Φ hΦ0)

/-- **All-Degree Formal Transcendence of `expSeries` (`expSeries_transcendental`, `0 sorry`):**
Semisimple degree-descent proof via `formalDx expSeries = expSeries` (`d/dX (E^i) = i E^i`),
where `P_m Φ' - (P_m' + m P_m) Φ = 0` forces `P_m P_i' - P_m' P_i = (m - i) P_m P_i`,
contradicting `natDegree` strictly dropping under differentiation. -/
theorem expSeries_transcendental : IsTranscendentalFormalJet expSeries := by
  have hexp_ne : expSeries ≠ 0 := by
    intro h0
    have hc0 := congr_arg (PowerSeries.coeff 0) h0
    simp [expSeries, PowerSeries.coeff_mk] at hc0
  have hdx_pow : ∀ i : ℕ, formalDx (expSeries ^ i) = (i : ℚ) • expSeries ^ i := by
    intro i
    rw [formalDx_pow, formalDx_expSeries]
    cases i with
    | zero =>
      simp
    | succ j =>
      simp only [Nat.add_sub_cancel, ← pow_succ]
  have hno_wron_exp : ∀ {c : ℚ}, c ≠ 0 → ∀ Q P : Polynomial ℚ, Q ≠ 0 → P ≠ 0 →
      Q * P.derivative - Q.derivative * P ≠ Polynomial.C c * Q * P := by
    intro c hc Q P hQ hP heq
    have hrhs_ne : Polynomial.C c * Q * P ≠ 0 :=
      mul_ne_zero (mul_ne_zero (Polynomial.C_ne_zero.mpr hc) hQ) hP
    have hrhs_deg : (Polynomial.C c * Q * P).natDegree = Q.natDegree + P.natDegree := by
      rw [Polynomial.natDegree_mul (mul_ne_zero (Polynomial.C_ne_zero.mpr hc) hQ) hP,
        Polynomial.natDegree_C_mul hc]
    by_cases hQP0 : Q.natDegree = 0 ∧ P.natDegree = 0
    · have hQd0 : Q.derivative = 0 := Polynomial.derivative_of_natDegree_zero hQP0.1
      have hPd0 : P.derivative = 0 := Polynomial.derivative_of_natDegree_zero hQP0.2
      rw [hQd0, hPd0, mul_zero, zero_mul, sub_self] at heq
      exact hrhs_ne heq.symm
    · have hsum_pos : 1 ≤ Q.natDegree + P.natDegree := by omega
      have hterm1 : (Q * P.derivative).natDegree ≤ Q.natDegree + P.natDegree - 1 := by
        by_cases hPd : P.derivative = 0
        · simp [hPd]
        · have hPdeg : P.natDegree ≠ 0 := fun h0 => hPd (Polynomial.derivative_of_natDegree_zero h0)
          have hPd_lt : P.derivative.natDegree < P.natDegree :=
            Polynomial.natDegree_derivative_lt hPdeg
          rw [Polynomial.natDegree_mul hQ hPd]
          omega
      have hterm2 : (Q.derivative * P).natDegree ≤ Q.natDegree + P.natDegree - 1 := by
        by_cases hQd : Q.derivative = 0
        · simp [hQd]
        · have hQdeg : Q.natDegree ≠ 0 := fun h0 => hQd (Polynomial.derivative_of_natDegree_zero h0)
          have hQd_lt : Q.derivative.natDegree < Q.natDegree :=
            Polynomial.natDegree_derivative_lt hQdeg
          rw [Polynomial.natDegree_mul hQd hP]
          omega
      have hlhs_deg : (Q * P.derivative - Q.derivative * P).natDegree ≤
          Q.natDegree + P.natDegree - 1 := by
        exact le_trans (Polynomial.natDegree_sub_le _ _) (max_le hterm1 hterm2)
      rw [heq, hrhs_deg] at hlhs_deg
      omega
  suffices ∀ (m : ℕ) (Φ : Polynomial (Polynomial ℚ)),
      Φ.natDegree = m → evalJet expSeries Φ = 0 → Φ = 0 by
    rintro ⟨Φ, hΦ_ne, hΦ0⟩
    exact hΦ_ne (this Φ.natDegree Φ rfl hΦ0)
  intro m
  induction m using Nat.strong_induction_on with
  | h m ih =>
    intro Φ hm hΦ
    by_contra hne
    cases m with
    | zero =>
      have hconst : Φ = Polynomial.C (Φ.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero hm
      rw [hconst] at hΦ hne
      have hc0 : ((Φ.coeff 0 : Polynomial ℚ) : PowerSeries ℚ) = ((0 : Polynomial ℚ) : PowerSeries ℚ) := by
        simpa using hΦ
      exact hne (by simp [coe_polynomial_injective hc0])
    | succ k =>
      set Pm := Φ.coeff (k + 1)
      have hPm : Pm ≠ 0 := by
        have hlead : Φ.leadingCoeff ≠ 0 := Polynomial.leadingCoeff_ne_zero.mpr hne
        rwa [Polynomial.leadingCoeff, hm] at hlead
      have hlt_deg : Φ.natDegree < k + 2 := by omega
      have hsum : evalJet expSeries Φ =
          ∑ i ∈ Finset.range (k + 2), ((Φ.coeff i : Polynomial ℚ) : PowerSeries ℚ) * expSeries ^ i := by
        unfold evalJet
        rw [Polynomial.coe_eval₂RingHom, Polynomial.eval₂_eq_sum_range' _ hlt_deg]
        rfl
      have hex_low : ∃ i ∈ Finset.range (k + 1), Φ.coeff i ≠ 0 := by
        by_contra hall0
        push_neg at hall0
        have hsum_top : evalJet expSeries Φ = (Pm : PowerSeries ℚ) * expSeries ^ (k + 1) := by
          rw [hsum, Finset.sum_range_succ]
          have hlow0 : ∑ i ∈ Finset.range (k + 1),
              ((Φ.coeff i : Polynomial ℚ) : PowerSeries ℚ) * expSeries ^ i = 0 :=
            Finset.sum_eq_zero fun i hi => by simp [hall0 i hi]
          rw [hlow0, zero_add]
        rw [hΦ] at hsum_top
        have hPm_coe : (Pm : PowerSeries ℚ) = ((0 : Polynomial ℚ) : PowerSeries ℚ) := by
          simpa using (mul_eq_zero.mp hsum_top.symm).resolve_right (pow_ne_zero (k + 1) hexp_ne)
        exact hPm (coe_polynomial_injective hPm_coe)
      rcases hex_low with ⟨i₀, hi₀_mem, hPi₀⟩
      have hi₀_lt : i₀ < k + 1 := Finset.mem_range.mp hi₀_mem
      let coeffPsi : ℕ → Polynomial ℚ := fun i =>
        Pm * (Φ.coeff i).derivative - Pm.derivative * Φ.coeff i -
          Polynomial.C (((k + 1 - i : ℕ) : ℚ)) * Pm * Φ.coeff i
      let Ψ : Polynomial (Polynomial ℚ) :=
        ∑ i ∈ Finset.range (k + 1), Polynomial.C (coeffPsi i) * Polynomial.X ^ i
      have hdx0 : formalDx (evalJet expSeries Φ) = 0 := by rw [hΦ, map_zero]
      have hΨ_eval : evalJet expSeries Ψ =
          (Pm : PowerSeries ℚ) * formalDx (evalJet expSeries Φ) -
            ((Pm.derivative + Polynomial.C ((k + 1 : ℕ) : ℚ) * Pm : Polynomial ℚ) : PowerSeries ℚ) *
              evalJet expSeries Φ := by
        have hdx_sum : formalDx (evalJet expSeries Φ) =
            ∑ i ∈ Finset.range (k + 2),
              ((((Φ.coeff i).derivative + Polynomial.C (i : ℚ) * Φ.coeff i : Polynomial ℚ) :
                  PowerSeries ℚ) * expSeries ^ i) := by
          rw [hsum, map_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [formalDx_mul, formalDx_coe_polynomial, hdx_pow, Algebra.smul_def,
            Polynomial.coe_add, Polynomial.coe_mul, Polynomial.coe_C, PowerSeries.C_eq_algebraMap,
            map_natCast]
          ring
        have hΨ_sum : evalJet expSeries Ψ =
            ∑ i ∈ Finset.range (k + 1), ((coeffPsi i : Polynomial ℚ) : PowerSeries ℚ) * expSeries ^ i := by
          simp only [Ψ, map_sum, map_mul, map_pow, evalJet_C, evalJet_X]
        rw [hΨ_sum, hdx_sum, hsum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
        conv_rhs => rw [Finset.sum_range_succ]
        have htop : (Pm : PowerSeries ℚ) *
            (((Pm.derivative + Polynomial.C ((k + 1 : ℕ) : ℚ) * Pm : Polynomial ℚ) : PowerSeries ℚ) *
              expSeries ^ (k + 1)) -
            ((Pm.derivative + Polynomial.C ((k + 1 : ℕ) : ℚ) * Pm : Polynomial ℚ) : PowerSeries ℚ) *
              ((Pm : PowerSeries ℚ) * expSeries ^ (k + 1)) = 0 := by ring
        rw [htop, add_zero]
        refine Finset.sum_congr rfl fun i hi => ?_
        have hik1 : i ≤ k + 1 := le_of_lt (Finset.mem_range.mp hi)
        have hcast_sub : ((k + 1 - i : ℕ) : ℚ) = ((k + 1 : ℕ) : ℚ) - (i : ℚ) :=
          Nat.cast_sub hik1
        simp only [coeffPsi, hcast_sub, Polynomial.coe_sub, Polynomial.coe_add, Polynomial.coe_mul,
          Polynomial.coe_C, map_sub]
        ring
      have hΨ0 : evalJet expSeries Ψ = 0 := by
        rw [hΨ_eval, hdx0, hΦ, mul_zero, mul_zero, sub_self]
      have hΨ_deg : Ψ.natDegree ≤ k := by
        refine natDegree_finset_sum_le _ _ k fun i hi => ?_
        have hik : i ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
        exact le_trans (Polynomial.natDegree_C_mul_X_pow_le (coeffPsi i) i) hik
      have hΨ_zero : Ψ = 0 := ih Ψ.natDegree (by omega) Ψ rfl hΨ0
      have hcoeff_i₀ : Ψ.coeff i₀ = 0 := by simp [hΨ_zero]
      have hcoeff_i₀_eq : Ψ.coeff i₀ = coeffPsi i₀ := by
        unfold Ψ
        simp only [Polynomial.finset_sum_coeff, Polynomial.coeff_C_mul_X_pow]
        rw [Finset.sum_eq_single i₀]
        · simp
        · intro i _ hii₀
          exact if_neg hii₀.symm
        · intro habs
          exact False.elim (habs hi₀_mem)
      rw [hcoeff_i₀_eq] at hcoeff_i₀
      have hwron_eq : Pm * (Φ.coeff i₀).derivative - Pm.derivative * Φ.coeff i₀ =
          Polynomial.C (((k + 1 - i₀ : ℕ) : ℚ)) * Pm * Φ.coeff i₀ :=
        sub_eq_zero.mp hcoeff_i₀
      have hc_ne : ((k + 1 - i₀ : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      exact hno_wron_exp hc_ne Pm (Φ.coeff i₀) hPm hPi₀ hwron_eq

end DifferentialTowerAndPentagonSignature

/-! ## Part 5: Decay-Filtered Archimedean Evaluation Transfer (`BombieriSiegelRemainderNonvanishing`) -/

noncomputable section BombieriSiegelTransfer

/-- Truncated degree-`M` rational evaluation `S_M(x) = ∑_{k=0}^M coeff_k(f) * x^k` of a formal jet. -/
def jetTruncEval (f : PowerSeries ℚ) (M : ℕ) (x : ℚ) : ℚ :=
  ∑ k ∈ Finset.range (M + 1), PowerSeries.coeff k f * x ^ k

/-- **Constructive Denominator Clearance of Truncated Jets (`jetTruncEval_cleared_is_int`):**
If `L_M` clears all jet coefficients `0 ≤ k ≤ M` into `ℤ`, then at any rational `x = p / q`
(`q ≥ 1`), `(L_M * q^M) * S_M(p / q)` is an exact integer in `ℤ`. -/
theorem jetTruncEval_cleared_is_int (f : PowerSeries ℚ) (M L_M : ℕ)
    (hclear : ∀ k ≤ M, ∃ u : ℤ, (L_M : ℚ) * PowerSeries.coeff k f = (u : ℚ))
    (p : ℤ) {q : ℕ} (hq : 1 ≤ q) :
    ∃ m : ℤ, ((L_M : ℚ) * (q : ℚ) ^ M) * jetTruncEval f M ((p : ℚ) / (q : ℚ)) = (m : ℚ) := by
  classical
  have hall : ∀ k : ℕ,
      ∃ u : ℤ, (if k ≤ M then (L_M : ℚ) * PowerSeries.coeff k f else 0) = (u : ℚ) := fun k => by
    by_cases hk : k ≤ M
    · rcases hclear k hk with ⟨u, hu⟩
      exact ⟨u, by rw [if_pos hk, hu]⟩
    · exact ⟨0, by simp [hk]⟩
  choose u hu using hall
  have hu_le : ∀ k ≤ M, (L_M : ℚ) * PowerSeries.coeff k f = (u k : ℚ) := fun k hk => by
    have hspec := hu k
    rwa [if_pos hk] at hspec
  refine ⟨∑ k ∈ Finset.range (M + 1), u k * p ^ k * (q : ℤ) ^ (M - k), ?_⟩
  unfold jetTruncEval
  rw [Finset.mul_sum]
  push_cast
  refine Finset.sum_congr rfl fun k hk => ?_
  have hkM : k ≤ M := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  have hq0 : (q : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hpow : (q : ℚ) ^ M = (q : ℚ) ^ k * (q : ℚ) ^ (M - k) := by
    rw [← pow_add, Nat.add_sub_of_le hkM]
  rw [div_pow, hpow]
  calc (L_M : ℚ) * ((q : ℚ) ^ k * (q : ℚ) ^ (M - k)) *
        (PowerSeries.coeff k f * ((p : ℚ) ^ k / (q : ℚ) ^ k))
      = ((L_M : ℚ) * PowerSeries.coeff k f) *
          ((q : ℚ) ^ k * ((p : ℚ) ^ k / (q : ℚ) ^ k)) * (q : ℚ) ^ (M - k) := by ring
    _ = (u k : ℚ) * (p : ℚ) ^ k * (q : ℚ) ^ (M - k) := by
          rw [hu_le k hkM, mul_div_cancel₀ _ (pow_ne_zero k hq0)]

/-- **Polynomial Power-Clearance Lemma (`poly_eval_jetTrunc_cleared_is_int`):**
For any integer polynomial `∑_{j=0}^d c_j Y^j` (`c_j ∈ ℤ`) evaluated at `S_M(p / q)`,
multiplying by `L_M^d * q^(d * M)` yields an exact integer in `ℤ`. -/
theorem poly_eval_jetTrunc_cleared_is_int (f : PowerSeries ℚ) (d M L_M : ℕ)
    (hclear : ∀ k ≤ M, ∃ u : ℤ, (L_M : ℚ) * PowerSeries.coeff k f = (u : ℚ))
    (c : Fin (d + 1) → ℤ) (p : ℤ) {q : ℕ} (hq : 1 ≤ q) :
    ∃ numInt : ℤ,
      (((L_M ^ d : ℕ) : ℚ) * (q : ℚ) ^ (d * M)) *
        (∑ j : Fin (d + 1), (c j : ℚ) * (jetTruncEval f M ((p : ℚ) / (q : ℚ))) ^ j.1) =
        (numInt : ℚ) := by
  rcases jetTruncEval_cleared_is_int f M L_M hclear p hq with ⟨m, hm⟩
  refine ⟨∑ j : Fin (d + 1),
    c j * m ^ j.1 * ((L_M : ℤ) ^ (d - j.1) * (q : ℤ) ^ ((d - j.1) * M)), ?_⟩
  rw [Finset.mul_sum]
  push_cast
  refine Finset.sum_congr rfl fun j _ => ?_
  have hjd : j.1 ≤ d := Nat.lt_succ_iff.mp j.2
  have hL_split : (L_M : ℚ) ^ d = (L_M : ℚ) ^ j.1 * (L_M : ℚ) ^ (d - j.1) := by
    rw [← pow_add, Nat.add_sub_of_le hjd]
  have hq_split : (q : ℚ) ^ (d * M) = (q : ℚ) ^ (j.1 * M) * (q : ℚ) ^ ((d - j.1) * M) := by
    rw [← pow_add]
    congr 1
    calc d * M = (j.1 + (d - j.1)) * M := by rw [Nat.add_sub_of_le hjd]
      _ = j.1 * M + (d - j.1) * M := Nat.add_mul j.1 (d - j.1) M
  have hqm_pow : (q : ℚ) ^ (j.1 * M) = ((q : ℚ) ^ M) ^ j.1 := by
    rw [← pow_mul, mul_comm]
  rw [hL_split, hq_split, hqm_pow]
  calc (L_M : ℚ) ^ j.1 * (L_M : ℚ) ^ (d - j.1) *
        (((q : ℚ) ^ M) ^ j.1 * (q : ℚ) ^ ((d - j.1) * M)) *
        ((c j : ℚ) * jetTruncEval f M ((p : ℚ) / (q : ℚ)) ^ j.1)
      = (c j : ℚ) * (((L_M : ℚ) * (q : ℚ) ^ M) * jetTruncEval f M ((p : ℚ) / (q : ℚ))) ^ j.1 *
          ((L_M : ℚ) ^ (d - j.1) * (q : ℚ) ^ ((d - j.1) * M)) := by
          rw [mul_pow, mul_pow]
          ring
    _ = (c j : ℚ) * (m : ℚ) ^ j.1 * ((L_M : ℚ) ^ (d - j.1) * (q : ℚ) ^ ((d - j.1) * M)) := by
          rw [hm]

/-- **Bombieri–Siegel Decay-Filtered Archimedean Evaluation Transfer Certificate
(`BombieriSiegelCertificate`):**
Packages an integer linear/polynomial form `c : Fin (d + 1) → ℤ`, exact values `yExact`,
rational jet approximants `yApprox`, remainder brackets `|yExact j - yApprox j| ≤ errBound j`,
cleared denominator `D_M * q^(d * M)`, non-zero integer numerator `numInt ≠ 0`, and sub-unit
total scaled error `D_M * q^(d * M) * ∑ |c_j| errBound_j < 1`. -/
structure BombieriSiegelCertificate (d M D_M q : ℕ) where
  hD_pos : 1 ≤ D_M
  hq_pos : 1 ≤ q
  coeffs : Fin (d + 1) → ℤ
  yExact : Fin (d + 1) → ℚ
  yApprox : Fin (d + 1) → ℚ
  errBound : Fin (d + 1) → ℚ
  rem_bracket : ∀ j : Fin (d + 1), |yExact j - yApprox j| ≤ errBound j
  numInt : ℤ
  numInt_ne_zero : numInt ≠ 0
  cleared_eq :
    ((D_M : ℚ) * (q : ℚ) ^ (d * M)) * (∑ j : Fin (d + 1), (coeffs j : ℚ) * yApprox j) =
      (numInt : ℚ)
  decay_lt_one :
    ((D_M : ℚ) * (q : ℚ) ^ (d * M)) * (∑ j : Fin (d + 1), |(coeffs j : ℚ)| * errBound j) < 1

/-- **MAIN ARCHIMEDEAN TRANSFER THEOREM (`bombieri_siegel_remainder_nonvanishing`, `0 sorry`):**
Given any `BombieriSiegelCertificate`, the cleared integer approximant has magnitude `≥ 1`
while the cleared remainder is `< 1`, forcing a strictly positive quantitative lower bound on
`|L_exact|` and hence **`∑ j, coeffs_j * yExact_j ≠ 0`**! -/
theorem bombieri_siegel_remainder_nonvanishing {d M D_M q : ℕ}
    (cert : BombieriSiegelCertificate d M D_M q) :
    (1 : ℚ) ≤ ((D_M : ℚ) * (q : ℚ) ^ (d * M)) *
        |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yApprox j| ∧
      (1 - ((D_M : ℚ) * (q : ℚ) ^ (d * M)) *
          (∑ j : Fin (d + 1), |(cert.coeffs j : ℚ)| * cert.errBound j)) ≤
        ((D_M : ℚ) * (q : ℚ) ^ (d * M)) *
          |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j| ∧
      (∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j) ≠ 0 := by
  set S := (D_M : ℚ) * (q : ℚ) ^ (d * M)
  have hD_q : (0 : ℚ) < (D_M : ℚ) := Nat.cast_pos.mpr cert.hD_pos
  have hq_q : (0 : ℚ) < (q : ℚ) := Nat.cast_pos.mpr cert.hq_pos
  have hS_pos : 0 < S := mul_pos hD_q (pow_pos hq_q (d * M))
  have hnum_ge : (1 : ℚ) ≤ |(cert.numInt : ℚ)| := by
    rw [← Int.cast_abs]
    exact_mod_cast Int.one_le_abs cert.numInt_ne_zero
  have hS_approx_abs : S * |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yApprox j| =
      |(cert.numInt : ℚ)| := by
    rw [← abs_of_pos hS_pos, ← abs_mul, cert.cleared_eq]
  have hge_one : (1 : ℚ) ≤ S * |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yApprox j| := by
    linarith
  have herr_sum :
      |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * (cert.yExact j - cert.yApprox j)| ≤
        ∑ j : Fin (d + 1), |(cert.coeffs j : ℚ)| * cert.errBound j := by
    calc |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * (cert.yExact j - cert.yApprox j)|
        ≤ ∑ j : Fin (d + 1), |(cert.coeffs j : ℚ) * (cert.yExact j - cert.yApprox j)| :=
          Finset.abs_sum_le_sum_abs _ _
      _ = ∑ j : Fin (d + 1), |(cert.coeffs j : ℚ)| * |cert.yExact j - cert.yApprox j| :=
          Finset.sum_congr rfl fun j _ => abs_mul _ _
      _ ≤ ∑ j : Fin (d + 1), |(cert.coeffs j : ℚ)| * cert.errBound j :=
          Finset.sum_le_sum fun j _ =>
            mul_le_mul_of_nonneg_left (cert.rem_bracket j) (abs_nonneg _)
  have hdecomp :
      (∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yApprox j) =
        (∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j) -
          (∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * (cert.yExact j - cert.yApprox j)) := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => by ring
  have htri :
      |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yApprox j| ≤
        |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j| +
          |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * (cert.yExact j - cert.yApprox j)| := by
    have heq_add : (∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yApprox j) =
        (∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j) +
          -(∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * (cert.yExact j - cert.yApprox j)) := by
      linarith [hdecomp]
    rw [heq_add]
    simpa [abs_neg] using abs_add_le
      (∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j)
      (-(∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * (cert.yExact j - cert.yApprox j)))
  have hS_tri : S * |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yApprox j| ≤
      S * |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j| +
        S * (∑ j : Fin (d + 1), |(cert.coeffs j : ℚ)| * cert.errBound j) := by
    have h1 := mul_le_mul_of_nonneg_left htri (le_of_lt hS_pos)
    have h2 := mul_le_mul_of_nonneg_left herr_sum (le_of_lt hS_pos)
    linarith
  have hgap :
      1 - S * (∑ j : Fin (d + 1), |(cert.coeffs j : ℚ)| * cert.errBound j) ≤
        S * |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j| := by
    linarith
  have hpos_exact : 0 < |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j| := by
    have hS_pos_val : 0 < S * |∑ j : Fin (d + 1), (cert.coeffs j : ℚ) * cert.yExact j| := by
      have hlt1 := cert.decay_lt_one
      linarith
    exact (mul_pos_iff_of_pos_left hS_pos).mp hS_pos_val
  exact ⟨hge_one, hgap, abs_pos.mp hpos_exact⟩

end BombieriSiegelTransfer

end CategoricalPolyJets
end MathlibExt

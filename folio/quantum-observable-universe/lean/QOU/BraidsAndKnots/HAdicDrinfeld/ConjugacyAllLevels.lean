import QOU.BraidsAndKnots.HAdicDrinfeld.JimboComparison
import QOU.BraidsAndKnots.HAdicDrinfeld.VectorLevelTen
import QOU.BraidsAndKnots.RationalAssociator.AllLevels

/-!
# The Drinfeld–Kohno conjugacies for every nilpotent parameter

Beans `qou-kzjb`, `qou-tnz5`. The conjugacies for `gl(V)` (`exists_conj_jimbo_gl`) and for `so(N)`,
`sp(N)` (`exists_conjugate`, `exists_conjugate_braids`) take an associator as an argument. By Drinfeld's
theorem (`RationalAssociator.exists_rational_associator`) there is one at every level, so for every nilpotent
element `c` of a commutative `ℚ`-algebra the conjugacies hold with no hypothesis on associators. The
exponential is `expHalfTrunc M`, that is `exp(x/2)` up to degree `M − 1`.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KohnoBCD.BMWTensor
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow)

universe u

section GeneralLinear

open Rep
open QOU.KZ.AssociatorLaws (multiples)
open HeckeTemperleyLieb.HeckeBraidedMonoidalCategory (TensorSpace)

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {k V : Type u} [CommRing k] [Algebra ℚ k] [AddCommGroup V] [Module k V] [Module.Free k V]
  [Module.Finite k V] [Algebra ℚ (UniversalEnvelopingAlgebra k (Module.End k V))]
  [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k (Module.End k V))] {d : ℕ}

omit [Algebra ℚ k] [Algebra ℚ (UniversalEnvelopingAlgebra k (Module.End k V))]
  [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k (Module.End k V))] in
variable (V) in
/-- For every nilpotent `c` the category of `gl(V)`-representations has a Drinfeld braiding with
parameter `c` and exponential `exp(x/2)`. -/
theorem exists_braidData {c : k} {m : ℕ} (hc : c ^ m = 0) :
    ∃ P : BraidData (glData k V), P.c = c ∧ P.E = expHalfTrunc (m + 2) := by
  obtain ⟨Φ, hΦ, -⟩ := exists_rational_associator (N := m + 2) (by omega)
  exact ⟨{ N := m + 2, c := c, hc := pow_eq_zero_of_le (by omega) hc, U := glCounit k V
           E := expHalfTrunc (m + 2), hE := algebraMapInv_expHalfTrunc (by omega), Φ := Φ, assoc := hΦ },
    rfl, rfl⟩

/-- **Drinfeld–Kohno for the vector representation of `gl(V)`, every nilpotent parameter.** There is a
Drinfeld braiding with parameter `c` such that for every number of strands the braid group action on
`V^{⊗(n+1)}` is conjugate, by an operator `≡ 1` modulo `c`, to that of Jimbo's R-matrix at
`q = exp(c/2)`. -/
theorem exists_conj_jimbo_gl_of_nilpotent {c : k} {m : ℕ} (hc : c ^ m = 0)
    (b : Module.Basis (Fin d) k V) :
    ∃ P : BraidData (glData k V), P.c = c ∧ P.E = expHalfTrunc (m + 2) ∧
      ∀ n, ∃ U : (Module.End k (TensorSpace k d (n + 1)))ˣ,
        (U : Module.End k (TensorSpace k d (n + 1))) - 1 ∈ multiples _ c ∧
          ∀ x : QOU.MathlibExt.Braid.BraidGroup n,
            drinfeldBraid P (X := vectorRep k V) b n x * U = U * jimboBraid k (qUnit P 1) d n x := by
  obtain ⟨P, rfl, hE⟩ := exists_braidData V hc
  exact ⟨P, rfl, hE, exists_conj_jimbo_gl P b⟩

end GeneralLinear

section Orthosymplectic

attribute [local instance 10] ratEnd

variable {N : ℕ} {t : VecType} (ht : t.Valid N) (hN : N ≠ 0) {k : Type u} [CommRing k] [Algebra ℚ k]
  {c : k}

include ht hN in
/-- **Drinfeld–Kohno for `so(N)` and `sp(N)`, every nilpotent parameter.** If `c^m = 0` there is an
associator `Φ` for `exp(x/2)` such that on every `(k^N)^{⊗(p+2)}` one invertible operator conjugates
Drinfeld's crossings, read from right to left, to Jimbo's `R`-matrices for `s = exp(c/4)`, so that
`q = s² = exp(c/2)`, and Drinfeld's cup-caps, rescaled by one scalar `a' ≡ 1` modulo `c`, to Jimbo's. -/
theorem exists_conjugate_of_nilpotent {m : ℕ} (hm : c ^ m = 0) :
    ∃ (Φ : FreeAlgebra ℚ (Fin 2)) (s : kˣ) (a' : k), AssocU4 (2 * m + 2) (expHalfTrunc (2 * m + 2)) Φ ∧
      (s : k) = eval (c * algebraMap ℚ k (1 / 2)) 0 (expHalfTrunc (2 * m + 2)) ∧
      (∃ y, a' - 1 = c * y) ∧ ∀ p, ∃ U : (Module.End k (TPow k (Fin N → k) (p + 2)))ˣ,
      ∀ i : Fin (p + 1),
        vCross t N c (expHalfTrunc (2 * m + 2)) Φ p (flipIdx p i) * U = U * jCross t s N p i ∧
        (a' • vCap t N c Φ p (flipIdx p i)) * U = U * jCap t s N p i := by
  obtain ⟨Φ, hΦ, -⟩ := exists_rational_associator (N := 2 * m + 2) (by omega)
  obtain ⟨a', h⟩ := exists_conjugate ht hN (algebraMapInv_expHalfTrunc (by omega)) hΦ
    (expHalfTrunc_linear (by omega)) hm (by omega) (pow_eq_zero_of_le (by omega) hm)
  exact ⟨Φ, _, a', hΦ, rfl, h⟩

open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction CategoryTheory QOU.KZ.AssociatorLaws in
include hN in
set_option smartUnfolding false in
/-- **The same for the braids of the h-adic Drinfeld category.** If `c^m = 0`, there are an exponential
`E = exp(x/2)`, up to degree `2m + 1`, and an associator `Φ` for it, whose deformed category of
representations has, on the vector representation of `so(N)` or `sp(N)`, crossings that, read from
right to left, are conjugate to Jimbo's `R`-matrices for `s = exp(c/4)`, so that `s² = E(c)`. The remaining
hypothesis `U` is a choice of the counit of the enveloping algebra (`formCounit` gives one). -/
theorem exists_conjugate_braids_of_nilpotent {m : ℕ} (hm : c ^ m = 0)
    [Algebra ℚ (UniversalEnvelopingAlgebra k
      (skewAdjointLieSubalgebra (weightForm (unitWeight k t N))))]
    [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k
      (skewAdjointLieSubalgebra (weightForm (unitWeight k t N))))]
    (U : CounitData (formData (vectorDual ht k) (algebraMap ℚ k (-1 / 2)))) :
    ∃ (M : ℕ) (E Φ : FreeAlgebra ℚ (Fin 2)) (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ)
      (hc : c ^ M = 0), M = 2 * m + 2 ∧ E = expHalfTrunc M ∧
      ∀ p, ∃ W : (Module.End k (TPow k (Fin N → k) (p + 2)))ˣ, ∀ i : Fin (p + 1),
        (show Module.End k (TPow k (Fin N → k) (p + 2)) from
          Rep.revEnd (Rep.formObj (vectorDual ht k) U) (p + 2)
            (crossing (C := Deformed (drinfeld hE hΦ (Rep.infBraiding U) hc))
              (Rep.formObj (vectorDual ht k) U) (p + 1) (flipIdx p i))) * W =
          W * jCross t (halfUnit hE hΦ hc) N p i := by
  obtain ⟨Φ, hΦ, -⟩ := exists_rational_associator (N := 2 * m + 2) (by omega)
  have hE := algebraMapInv_expHalfTrunc (N := 2 * m + 2) (by omega)
  have hc : c ^ (2 * m + 2) = 0 := pow_eq_zero_of_le (by omega) hm
  exact ⟨2 * m + 2, _, Φ, hE, hΦ, hc, rfl, rfl,
    exists_conjugate_braids ht hN hE hΦ (expHalfTrunc_linear (by omega)) hm (by omega) hc U⟩

end Orthosymplectic

end QOU.BraidsAndKnots.HAdicDrinfeld

import HeckeTemperleyLieb.TruncatedRootSummary
import CompactQuantumMetrics.OqSU2BaseChange
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The deformation parameter for `SU(2)`: every item

`O_q(SU(2))` over a commutative ring `R`, for a unit `q`; `param S q` is the image of `q` in an `R`-algebra `S`. At `q = exp(π i / N)`,
`N = k + 2 ≥ 3`, the category is that of the Temperley–Lieb diagrams modulo negligible morphisms, with direct summands. The algebra is in
`CompactQuantumMetrics/OqSU2BaseChange.lean` and `HeckeTemperleyLieb/TruncatedRootSummary.lean`.

Archimedean step: T3 `deformation_parameter_every_item`
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open _root_.MathlibExt _root_.MathlibExt.RibbonTrace
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

namespace QOU.HeckeTemperleyLieb.DeformationParameterSU2

/-- **The deformation parameter for `SU(2)`, every item.** -/
theorem deformation_parameter_every_item :
    -- a ring homomorphism `R → S` that sends `q` to `q'` turns `O_q(SU(2))` into `O_{q'}(SU(2))`
    (∀ (R S : Type) [CommRing R] [CommRing S] [Algebra R S] (q : Rˣ), ((param S q : Sˣ) : S) = algebraMap R S q ∧
      ∃ e : S ⊗[R] OqSU2 R q ≃ₐ[S] OqSU2 S (param S q), e (1 ⊗ₜ α q) = α (param S q) ∧ e (1 ⊗ₜ β q) = β (param S q) ∧
        e (1 ⊗ₜ γ q) = γ (param S q) ∧ e (1 ⊗ₜ δ q) = δ (param S q)) ∧
    -- the relations; the algebra is commutative exactly for `q = 1`, and then it is the coordinate ring of `SL₂`
    (∀ (R : Type) [CommRing R] (q : Rˣ), α (R := R) q * β q = (q : R) • (β q * α q) ∧ α (R := R) q * γ q = (q : R) • (γ q * α q) ∧
      β (R := R) q * δ q = (q : R) • (δ q * β q) ∧ γ (R := R) q * δ q = (q : R) • (δ q * γ q) ∧ β (R := R) q * γ q = γ q * β q ∧
      α (R := R) q * δ q - (q : R) • (β q * γ q) = 1 ∧ δ (R := R) q * α q - ((q⁻¹ : Rˣ) : R) • (β q * γ q) = 1 ∧
      ((∀ x y : OqSU2 R q, x * y = y * x) ↔ q = 1)) ∧
    (∀ (R : Type) [CommRing R], ∃ e : OqSU2 R 1 ≃ₐ[R] BraidKnot.SL2Coordinate.O R, e (α 1) = BraidKnot.SL2Coordinate.x 0 ∧
      e (β 1) = BraidKnot.SL2Coordinate.x 1 ∧ e (γ 1) = BraidKnot.SL2Coordinate.x 2 ∧ e (δ 1) = BraidKnot.SL2Coordinate.x 3) ∧
    -- the root of unity `q = exp(π i / N)`, with `N = k + 2`
    ∀ (k : ℕ), 1 ≤ k → ∀ q : ℂ, q = Complex.exp (Real.pi * Complex.I / (k + 2 : ℕ)) →
      -- the quantum integers `[n]`
      (∀ n, (q - Ring.inverse q) * qint (q + Ring.inverse q) n = q ^ n - Ring.inverse q ^ n) ∧
      (∀ n, 0 < n → n < k + 2 → qint (q + Ring.inverse q) n ≠ 0) ∧ qint (q + Ring.inverse q) (k + 2) = 0 ∧
      -- the category of the Temperley–Lieb diagrams with loop value `-[2]` modulo negligible morphisms, with direct summands
      ∃ (A ι δ ε : ℂ) (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1) (hε : δ * ε = 1)
        (T : MarkovTower δ ε) (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))), q = -A ^ 2 ∧ δ = -(q + Ring.inverse q) ∧
        letI := braidedCategory (T := T) (hε := hε) hA hδ hι
        letI R₁ := ribbonCategory (T := T) (hε := hε) hA hδ hι
        letI R₂ := (scalarGrading_strandSign (T := T) (hε := hε)).ribbon (hC := R₁)
        let V : Fin (k + 1) → TLMonObj T hε := fun i => obj T hε hU i (by omega)
        -- `V 0, …, V k` are simple and pairwise different, and every object is a finite sum of them
        ((∀ i, Function.Bijective fun r : ℂ => r • 𝟙 (V i)) ∧ ∀ i j, i ≠ j → ∀ f : V i ⟶ V j, f = 0) ∧
        (∀ X : TLMonObj T hε, ∃ n : Fin (k + 1) → ℕ, IsSumOf V X n) ∧
        -- the quantum dimensions, and modularity
        (∀ i, @dimR (TLMonObj T hε) _ _ _ _ R₂ (V i) = qint (q + Ring.inverse q) (i + 1) • 𝟙 (𝟙_ (TLMonObj T hε))) ∧
        (letI := R₂; MathlibExt.IsModularFamily ℂ V) := by
  refine ⟨fun R S _ _ _ q => ⟨rfl, exists_baseChange S q⟩, fun R _ q => ⟨rel_ab q, rel_ag q, rel_bd q, rel_gd q, rel_bg q, rel_det_left q,
    rel_det_right q, comm_iff q⟩, fun R _ => exists_equiv_one, fun k hk q hq => ?_⟩
  refine truncated_root_items (Field.toIsField ℂ) (fun x => IsAlgClosed.exists_pow_nat_eq x two_pos) hk ?_
  have h := Complex.isPrimitiveRoot_exp (2 * (k + 2)) (by omega)
  have e : 2 * (Real.pi : ℂ) * Complex.I / ((2 * (k + 2) : ℕ) : ℂ) = Real.pi * Complex.I / (k + 2 : ℕ) := by
    rw [Nat.cast_mul, Nat.cast_ofNat, mul_assoc, mul_div_mul_left _ _ two_ne_zero]
  rwa [e, ← hq] at h

end QOU.HeckeTemperleyLieb.DeformationParameterSU2

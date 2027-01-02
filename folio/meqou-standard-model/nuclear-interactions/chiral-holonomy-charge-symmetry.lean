import QOU.Nuclear.ChiralHolonomyChargeSymmetry

/-!
Sibling Lean file for [`prop:chiral-holonomy-charge-symmetry`](chiral-holonomy-charge-symmetry.md).

`chiral_holonomy_charge_symmetry` states the three items of the proposition in one theorem, from the
library lemmas of [`QOU.Nuclear.ChiralHolonomyChargeSymmetry`](../../quantum-observable-universe/lean/QOU/Nuclear/ChiralHolonomyChargeSymmetry.lean):

1. (any size `ι`) a reflected `w` (`J w J = D w D⁻¹`) has `tr(P_μ w) = tr(P_{−μ} w)` when
   `J P_μ J = P_{−μ}` and `D` commutes with `P_{−μ}`; the reflected set contains `1` and is closed
   under products and two-sided inverses (`trace_weight_symm`, `reflected_one`, `reflected_mul`,
   `reflected_of_inverse`);
2. (two strands) `Ř` satisfies the Hecke relation and is invertible with `Ř⁻¹ = Ř − (q − q⁻¹)`;
   flip-and-swap fixes `Ř`; `Ř(q⁻¹) = S Ř(q)⁻¹ S` (`rCheck_hecke`, `rCheck_mul_rCheckInv`,
   `rCheck_flipConj`, `rCheck_mirror`);
3. (three strands) `J P_m J = P_{−m}`, `Δ` commutes with every `P_m`, and for every word in
   `σ₁^{±1}, σ₂^{±1}` the weight-`m` and weight-`−m` traces agree (`flipRev3_wtProj`,
   `delta_wtProj`, `charge_symmetry_three_strands`). `m` is twice the isospin weight.

Base ring: any commutative ring, `q * qi = 1`.

-- Ref: [leitner2026] meqou-standard-model/nuclear-interactions/chiral-holonomy-charge-symmetry.md
-/

set_option autoImplicit false

namespace QOU.Nuclear.ChiralHolonomyChargeSymmetryBlock

open Matrix QOU.Nuclear.ChiralHolonomyChargeSymmetry

/-- **`prop:chiral-holonomy-charge-symmetry`, all three items.** -/
theorem chiral_holonomy_charge_symmetry {R : Type*} [CommRing R] (q qi : R) (h : q * qi = 1)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (J D D' P Q : Matrix ι ι R)
    (hJ : J * J = 1) (hD : D * D' = 1) (hD2 : D' * D = 1) :
    -- item 1
    ((∀ w : Matrix ι ι R, J * P * J = Q → D * Q = Q * D → Reflected J D D' w →
        trace (P * w) = trace (Q * w)) ∧
      Reflected J D D' 1 ∧
      (∀ a b : Matrix ι ι R, Reflected J D D' a → Reflected J D D' b →
        Reflected J D D' (a * b)) ∧
      (∀ w v : Matrix ι ι R, w * v = 1 → v * w = 1 → Reflected J D D' w →
        Reflected J D D' v)) ∧
    -- item 2
    (rCheck q qi * rCheck q qi = (q - qi) • rCheck q qi + 1 ∧
      rCheck q qi * rCheckInv q qi = 1 ∧ rCheckInv q qi * rCheck q qi = 1 ∧
      flipSwap2 * rCheck q qi * flipSwap2 = rCheck q qi ∧
      rCheck qi q = swap2 * rCheckInv q qi * swap2) ∧
    -- item 3
    (∀ m : ℤ, (flipRev3 : Matrix V3 V3 R) * wtProj m * flipRev3 = wtProj (-m) ∧
      delta q qi * wtProj m = wtProj m * delta q qi ∧
      ∀ word : List (Bool × Bool),
        trace (wtProj m * (word.map (letter q qi)).prod) =
          trace (wtProj (-m) * (word.map (letter q qi)).prod)) :=
  ⟨⟨fun _ hPQ hQD hw => trace_weight_symm hJ hD2 hPQ hQD hw, reflected_one hJ hD,
      fun _ _ ha hb => reflected_mul hJ hD2 ha hb,
      fun _ _ hwv hvw hw => reflected_of_inverse hJ hD hD2 hwv hvw hw⟩,
    ⟨rCheck_hecke q qi h, rCheck_mul_rCheckInv q qi h, rCheckInv_mul_rCheck q qi h,
      rCheck_flipConj q qi, rCheck_mirror q qi⟩,
    fun m => ⟨flipRev3_wtProj m, delta_wtProj q qi m,
      fun word => charge_symmetry_three_strands q qi h word m⟩⟩

end QOU.Nuclear.ChiralHolonomyChargeSymmetryBlock

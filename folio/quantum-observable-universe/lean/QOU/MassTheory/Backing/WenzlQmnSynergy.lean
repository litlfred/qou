import BraidKnotOctonion.MarkovTraceInstance
import HeckeTemperleyLieb.OcneanuWeightWenzl

/-!
# Backing for `prop:wenzl-qmn-synergy`

Over a commutative ring `K` with `q` invertible (inverse `qi`), every `1 − q^m` (`m ≠ 0`) a unit
(`GenericParameter.GenericUnits q`, the seminormal denominators) and `q² + 1` a unit, at the
Markov parameter `z = q³/(q²+1)` (written `q³ · (q²+1)⁻¹` with `Ring.inverse`):

* a normalised Markov trace on the Hecke tower `H_{n+1}(K, q)` (`σ² = (q − q⁻¹)σ + 1`) exists
  (`SeminormalRep.ocneanuMarkovTraceOf`);
* **every** such trace has the character expansion
  `tr_M(x) = Σ_{λ ⊢ n+1} y_λ · χ_λ(x)` for all `x ∈ H_{n+1}`, in particular for `x = T_w`,
  where `χ_λ(x)` is the trace of the seminormal representation of shape `λ` and
  `y_λ = ocneanuWeight q z λ`;
* the weight is the Wenzl-bridge closed form `y_λ = s_λ(1, Q) / (q² + 1)^{|λ|}`, `Q = q²`
  (principal specialisation at level `r = 2`).

Over a field, at `qi = q⁻¹`, the hypotheses are `q ≠ 0`, `q` not a root of unity and
`q² + 1 ≠ 0` (`GenericParameter.notRootOfUnity_iff_genericUnits`), and `seminormalRepOf q q⁻¹` is
`seminormalRep` by definition.

The Hecke tower here is indexed so that `Hecke K q qi n` has `n + 1` strands. The algorithmic
reading (the `q`-Murnaghan–Nakayama cost bound) is not part of the proposition and is not encoded.
-/

namespace QOU.MassTheory.Backing.WenzlQmnSynergy

open QOU.SchurWeyl QOU.QBeta.WenzlWeight

variable {K : Type*} [CommRing K]

/-- **`prop:wenzl-qmn-synergy`.** Existence of the Markov trace at `z = q³/(q²+1)`, its character
expansion with the Wenzl-bridge weights, and the closed form of those weights. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/wenzl-qmn-synergy.md
theorem markov_trace_character_expansion (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (hq21 : IsUnit (q ^ 2 + 1)) :
    Nonempty (HeckeCoset.MarkovTraceFamily K q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1))) ∧
    (∀ (T : HeckeCoset.MarkovTraceFamily K q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1))) (n : ℕ)
        (x : Hecke K q qi n),
      T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) ν.1
          * (SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 x).trace) ∧
    (∀ mu : YoungDiagram, ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) mu =
        schurPrincipal 2 (q ^ 2) mu * Ring.inverse ((q ^ 2 + 1) ^ mu.cells.card)) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2 : K) ^ i) := fun i hi => by
    have h := hq2.isUnit (m := ((2 * i : ℕ) : ℤ)) (by exact_mod_cast (by omega : 2 * i ≠ 0))
    rwa [GenericParameter.rzpow_natCast, pow_mul] at h
  exact ⟨⟨SeminormalRep.ocneanuMarkovTraceOf q qi hqi hq2 hq21 hgen⟩,
    fun T n x => by
      rw [SeminormalRep.eq_wtraceOf_of_markov q qi hqi hq2 hq21 hgen T n x,
        SeminormalRep.wtraceOf_apply],
    ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21⟩

end QOU.MassTheory.Backing.WenzlQmnSynergy

import BraidKnotOctonion.OcneanuMarkovTraceEveryZ

/-!
# Backing for `prop:wenzl-qmn-synergy`

Over a field `K` with `q` generic (`q ≠ 0`, `q` and `q²` not roots of unity, `q² + 1 ≠ 0`), at the
Markov parameter `z = q³/(q²+1)`:

* a normalised Markov trace on the Hecke tower `H_{n+1}(K, q)` (`σ² = (q − q⁻¹)σ + 1`) exists
  (`SeminormalRep.ocneanuMarkovTraceEveryZ`);
* **every** such trace has the character expansion
  `tr_M(x) = Σ_{λ ⊢ n+1} y_λ · χ_λ(x)` for all `x ∈ H_{n+1}`, in particular for `x = T_w`,
  where `χ_λ(x)` is the trace of the seminormal representation of shape `λ` and
  `y_λ = ocneanuWeight q z λ`;
* the weight is the Wenzl-bridge closed form `y_λ = s_λ(1, Q) / (q² + 1)^{|λ|}`, `Q = q²`
  (principal specialisation at level `r = 2`).

The Hecke tower here is indexed so that `Hecke K q q⁻¹ n` has `n + 1` strands. The algorithmic
reading (the `q`-Murnaghan–Nakayama cost bound) is not part of the proposition and is not encoded.
-/

namespace QOU.MassTheory.Backing.WenzlQmnSynergy

open QOU.SchurWeyl QOU.QBeta.WenzlWeight

variable {K : Type*} [Field K]

/-- **`prop:wenzl-qmn-synergy`.** Existence of the Markov trace at `z = q³/(q²+1)`, its character
expansion with the Wenzl-bridge weights, and the closed form of those weights. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/wenzl-qmn-synergy.md
theorem markov_trace_character_expansion (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : K)) ^ k ≠ 1) (hq21 : q ^ 2 + 1 ≠ 0) :
    Nonempty (HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) ∧
    (∀ (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) (n : ℕ)
        (x : Hecke K q q⁻¹ n),
      T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1
          * (SeminormalRep.seminormalRep q hq0 hq2 n ν.2 x).trace) ∧
    (∀ mu : YoungDiagram, ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) mu =
        schurPrincipal 2 (q ^ 2) mu / (q ^ 2 + 1) ^ mu.cells.card) :=
  ⟨⟨SeminormalRep.ocneanuMarkovTraceEveryZ q hq0 hq2 hgen _⟩,
   fun T n x => by
     rw [SeminormalRep.eq_ocneanuWtrace_of_markov q hq0 hq2 hgen _ T n x,
       SeminormalRep.wtraceW_apply],
   ocneanuWeight_conventionD_eq_schurPrincipal q hq0 hq21⟩

end QOU.MassTheory.Backing.WenzlQmnSynergy

import QOU.MassTheory.BridgeAFactorizableDischarge

/-!
# Bridge A with the tensor powers of the fundamental object as the `n`-body sector

Take the `n`-body sector to be `V^{⊗n}`, for the fundamental object `V` of a two-strand chiral
quantum universe, with the half-twists acting by the crossings of neighbouring factors. By
construction a crossing acts on its two factors alone, so this sector is factorizable.
`sector`: if `δ² - 4` is not a zero divisor, one unit `x` with `δ = -(x² + x⁻²)` normalises all crossings
at once, and the normalised crossings satisfy the relations of the Hecke algebra at `q = x²`.

So Bridge A is a theorem for this choice of the sector. What is left is the choice: the action is an
endomorphism of an object and does not name `V`, and the crossing of its own object can be an
involution (`qou_bridge_a_irreducible_obstructions`).
-/

set_option autoImplicit false

namespace QOU.MassTheory.BridgeATensorPowerSector

open CategoryTheory MonoidalCategory Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MassTheory.BridgeAAetherInstance QOU.MassTheory.BridgeAP1FromAether
open QOU.MassTheory.BridgeAHeckeTypeFromFusion QOU.MassTheory.BridgeAHeckePremise
open QOU.MassTheory.BridgeAFactorizableDischarge QOU.MassTheory.BridgeAHeckeNStrand

universe u v w

variable {R : Type w} [CommRing R] (Q : QuantumObservableUniverse.{u, v, w} R)

/-- The normalised crossings `T_i = x • σ_i` on the tensor powers of `V` satisfy the quadratic relation
at `q = x²`, the braid relation, and commute when they are two or more places apart. One unit `x`
serves every number of strands. -/
theorem sector (hχ : Q.TwoStrandChiral) {n₀ : ℕ}
    (b : letI := Q.catInst; Basis (Fin n₀) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hδ4 : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    ∃ x : Rˣ, Q.loopScalar = -δq (x ^ 2) ∧
      ∀ n : ℕ,
        let T : ℕ → End (tpow Q.fundamentalObj (n + 1)) :=
          fun i => (x : R) • crossE Q.fundamentalObj n i
        (∀ i, i ≤ n → (T i - algebraMap R _ ((x ^ 2 : Rˣ) : R)) *
            (T i + algebraMap R _ (((x ^ 2)⁻¹ : Rˣ) : R)) = 0) ∧
        (∀ i, i + 1 ≤ n → T i * T (i + 1) * T i = T (i + 1) * T i * T (i + 1)) ∧
        ∀ i j, i + 2 ≤ j → j ≤ n → T i * T j = T j * T i := by
  let _ := Q.catInst; let _ := Q.monInst; let _ := Q.preInst; let _ := Q.linInst
  let _ := Q.braidedInst
  obtain ⟨x, hδ, hquad⟩ := qou_n_strand_hecke_quad Q hχ b hδ4
  refine ⟨x, hδ, fun n => ⟨fun i hi => hquad n ⟨i, by omega⟩, fun i hi => ?_, fun i j h h' => ?_⟩⟩
  · have hb : crossE Q.fundamentalObj n i * crossE Q.fundamentalObj n (i + 1) *
        crossE Q.fundamentalObj n i = crossE Q.fundamentalObj n (i + 1) *
        crossE Q.fundamentalObj n i * crossE Q.fundamentalObj n (i + 1) :=
      congrArg End.of (crossN_braid Q.fundamentalObj n i hi)
    simp only [smul_mul_assoc, mul_smul_comm, hb]
  · have hf : crossE Q.fundamentalObj n i * crossE Q.fundamentalObj n j =
        crossE Q.fundamentalObj n j * crossE Q.fundamentalObj n i :=
      congrArg End.of (crossN_far Q.fundamentalObj n i j h h').symm
    simp only [smul_mul_assoc, mul_smul_comm, hf]

end QOU.MassTheory.BridgeATensorPowerSector

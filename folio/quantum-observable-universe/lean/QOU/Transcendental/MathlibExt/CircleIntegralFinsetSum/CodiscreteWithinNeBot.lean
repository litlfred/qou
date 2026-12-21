import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum.EqOnOfEventuallyEqCodiscreteWithin
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum

/-! Chain step of `QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum`: `codiscreteWithin_neBot`. Statement and proof unchanged. -/

open scoped Real
open MeasureTheory Filter Set Topology MeromorphicOn
namespace CircleIntegralFinsetSum
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
section IdentityTheorem
section NeBot
open Topology

/-- For a nonempty open `U ⊆ ℂ`, the codiscrete-within filter is non-trivial.
Without this the lemma above is vacuous. -/
theorem codiscreteWithin_neBot {U : Set ℂ} (hU : IsOpen U) (hne : U.Nonempty) :
    NeBot (codiscreteWithin U) := by
  obtain ⟨x, hx⟩ := hne
  rw [neBot_iff]
  intro hbot
  have hmem : (∅ : Set ℂ) ∈ codiscreteWithin U := hbot ▸ Filter.mem_bot
  rw [mem_codiscreteWithin] at hmem
  have hdis := hmem x hx
  rw [Set.diff_empty, disjoint_iff] at hdis
  -- `𝓝[≠] x ⊓ 𝓟 U = 𝓝[{x}ᶜ ∩ U] x`, and restricting to the neighbourhood `U`
  -- does not change it, so it is `𝓝[≠] x` — non-trivial, as `ℂ` has no
  -- isolated points.
  rw [nhdsWithin, inf_assoc, inf_principal, ← nhdsWithin] at hdis
  have hUmem : U ∈ 𝓝[{x}ᶜ] x := nhdsWithin_le_nhds (hU.mem_nhds hx)
  have heq : 𝓝[{x}ᶜ ∩ U] x = 𝓝[≠] x := nhdsWithin_inter_of_mem' hUmem
  rw [heq] at hdis
  exact (PerfectSpace.not_isolated x).ne hdis

end NeBot
end IdentityTheorem
end CircleIntegralFinsetSum

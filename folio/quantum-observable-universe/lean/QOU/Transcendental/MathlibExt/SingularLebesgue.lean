import MathlibExt.MayerVietorisChains
import QOU.Transcendental.MathlibExt.SingularAffine
import QOU.Transcendental.MathlibExt.StdSimplexCompact

/-!
# The Lebesgue number lemma for singular simplices

If the interiors of the sets `U α` cover `X`, every singular simplex `σ` satisfies the Lebesgue
condition for the sieve `inSets U` for some `r` (`exists_leb`): the sets `σ⁻¹(interior U α)`
are an open cover of the compact simplex `Δⁿ`, so they have a Lebesgue number `δ`, and a linear
simplex of vertex diameter less than `δ` lies in one ball of radius `δ`. This is the one
archimedean step of Hatcher, *Algebraic Topology*, Prop. 2.21; with it the inclusion of the
`U`-small singular chains is a homotopy equivalence (`singularSmallHomotopyEquiv`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularLebesgue

open Set Metric MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.SingularAffine MathlibExt.MayerVietorisChains

universe u

variable {X : Type u} [TopologicalSpace X] {ι : Type*} {U : ι → Set X}

/-- Every singular simplex satisfies the Lebesgue condition for some `r`. -/
theorem exists_leb (hU : ∀ x, ∃ α, U α ∈ nhds x) {n : ℕ} (σ : C(Δ n, X)) :
    ∃ r, Leb (inSets U) σ r := by
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric (isCompact_univ_toTopObj n)
    (c := fun α => σ ⁻¹' interior (U α)) (fun α => isOpen_interior.preimage σ.continuous)
    (fun x _ => by
      obtain ⟨α, hα⟩ := hU (σ x)
      exact mem_iUnion.2 ⟨α, mem_interior_iff_mem_nhds.2 hα⟩)
  obtain ⟨r, hr⟩ := exists_pow_lt_of_lt_one hδ (q_lt_one n)
  refine ⟨r, fun a v hv => ?_⟩
  obtain ⟨α, hα⟩ := hball (v 0) (mem_univ _)
  refine ⟨α, ?_⟩
  rintro _ ⟨t, rfl⟩
  have : lin v t ∈ ball (v 0) δ := mem_ball.2 ((dist_lin_le v t).trans_lt (hv.trans_lt hr))
  exact interior_subset (hα this)

variable (k : Type u) [CommRing k] in
/-- **The `U`-small singular chains are homotopy equivalent to all singular chains**, when the
interiors of the `U α` cover `X`. -/
def singularSmallHomotopyEquiv (hU : ∀ x, ∃ α, U α ∈ nhds x) :
    HomotopyEquiv (smallU k (inSets U)).cpx (fullCpx k (singular X)) :=
  smallHomotopyEquiv (fun σ => exists_leb hU σ)

end MathlibExt.SingularLebesgue

end

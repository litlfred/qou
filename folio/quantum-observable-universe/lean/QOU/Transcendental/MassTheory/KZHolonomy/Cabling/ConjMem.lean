import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzRange
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsKZJimboIff

/-!
# The conjugator of the monodromy carries the span of the permutations into Jimbo's algebra

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `conj_mem`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing

attribute [local instance] matNNormedRing matNNormedAlgebra

/-- The monodromy's conjugator carries the span of the permutations into Jimbo's algebra. -/
theorem conj_mem {d r : ℕ} [NeZero d] {c κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) {V : (MatN d r)ˣ}
    (hV : IsKZJimbo c κ V) {x : MatN d r} (hx : x ∈ flipAlg ℂ d r) :
    endOf ℂ d (r + 1) (conj ℂ V x) ∈ Algebra.adjoin ℂ (Set.range (braidEnd (R := ℂ) (d := d) (m := r) (qC κ) (qC κ)⁻¹)) := by
  have h1 : conj ℂ V x ∈ jimboAlg d r (qC κ) (qC κ)⁻¹ := by
    have e : (kzAlg d r κ c).map (conj ℂ V).toAlgHom = jimboAlg d r (qC κ) (qC κ)⁻¹ :=
      map_adjoin_conj (isUnit_iff_ne_zero.2 (Complex.exp_ne_zero _)) (isKZJimbo_iff.1 hV)
    rw [← e, kzAlg_eq κ c hκ]
    exact ⟨x, hx, rfl⟩
  have h2 := (Subalgebra.mem_map (f := (endOf ℂ d (r + 1)).toAlgHom)).2 ⟨_, h1, rfl⟩
  rw [jimboAlg, AlgHom.map_adjoin, ← Set.range_comp] at h2
  exact h2

end KZHolonomy.Cabling

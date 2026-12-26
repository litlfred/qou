import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsKZJimboIff

/-!
# The KZ monodromy has an intertwiner to Jimbo's representation, for `q` not a root of unity

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `exists_isKZJimbo`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl

attribute [local instance] matNNormedRing matNNormedAlgebra

theorem exists_isKZJimbo {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (c : ℂ) (d k : ℕ) :
    ∃ V : (MatN d k)ˣ, IsKZJimbo c κ V := by
  obtain ⟨V, hV⟩ := kz_conj_jimboN_complex_σ (d := d) (m := k) c κ hκ
  exact ⟨V, isKZJimbo_iff.2 hV⟩

end KZHolonomy.Cabling

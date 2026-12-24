import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.DrinfeldKohnoSl2
import BraidKnotOctonion.Sl2ToWeightModule

/-!
# The Drinfeld–Kohno theorem for every finite-dimensional `𝔰𝔩₂`-module

Let `ρ` be any `𝔰𝔩₂`-module on `V = ℂ^D`, with operators `e, f, h`, and let `q = e^{2πiκ}` be not a root of unity.

**`drinfeld_kohno`**: there is one `U_q(𝔰𝔩₂)`-module `τ` on the same space `V`, with the same weight spaces, such
that for every `m` the monodromy representation of the KZ equation

  `dΦ = κ Σ_{a ≠ b} Ω_{ab} dz_a / (z_a − z_b) Φ`,  `Ω = ½ h ⊗ h + e ⊗ f + f ⊗ e`,

on `V^{⊗(m+1)}` is conjugate to the representation `σ_j ↦ P_j R_{j,j+1}` given by the universal R-matrix of `U_q(𝔰𝔩₂)`
on `τ`. No scalar factor is needed, and `V` need not be simple.

*Proof.* `h` is diagonalisable with integer eigenvalues, so `ρ` has weight projections (`Sl2Mod.Rep.toQWt`), and
`drinfeld_kohno_sl2` applies. The residues of `moduleKZ ρ.toQWt` are `Ω`, because `[e, f] = h`. ∎

-- Ref: [kassel1995] C. Kassel, Quantum Groups, Thm XIX.4.1.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).
-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987).

Archimedean step: T3 `drinfeld_kohno`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid QOU.HeckeTemperleyLieb.BraidedStrandAction
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
open QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.ModulePieces QOU.SchurWeyl.WeightCorner QOU.SchurWeyl.CasimirSites
open QOU.SchurWeyl.ClusterAssembly QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QuantumWeight

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {D : ℕ}

/-- **The Drinfeld–Kohno theorem for every finite-dimensional `𝔰𝔩₂`-module.** If `q = e^{2πiκ}` is not a root of unity,
there is a `U_q(𝔰𝔩₂)`-module `τ` on `V` with the weight spaces of `ρ`, such that on every `V^{⊗(m+1)}` the KZ monodromy
is conjugate to the braiding `σ_j ↦ P_j R_{j,j+1}` of `τ`. -/
theorem drinfeld_kohno (ρ : Sl2Mod.Rep ℂ (Tensor ℂ D 1)) {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ τ : WtRep (sC_mul κ) (Module.End ℂ (Tensor ℂ D 1)),
      (∀ (a : ℤ) (x : Tensor ℂ D 1), τ.P a x = x ↔ ρ.h x = (a : ℂ) • x) ∧
      ∃ N, τ.Nil N ∧ ∀ m : ℕ, ∃ Φ : (Module.End ℂ (Tensor ℂ D (m + 1)))ˣ, ∀ j : Fin m,
        (Φ : Module.End ℂ (Tensor ℂ D (m + 1))) * endOf ℂ D (m + 1) (moduleKZ ρ.toQWt κ m (σ j) : (MatN D m)ˣ) =
          braidR τ N j * Φ := by
  obtain ⟨τ, hτ, h⟩ := drinfeld_kohno_sl2 ρ.toQWt hκ
  refine ⟨τ, fun a x => ⟨fun hx => ?_, fun hx => ?_⟩, h⟩
  · rw [← hx, hτ]
    exact ρ.weightProj_mem _ _
  · rw [hτ]
    exact (ρ.weightProj_apply hx a).trans (if_pos rfl)

end KZHolonomy.Cabling

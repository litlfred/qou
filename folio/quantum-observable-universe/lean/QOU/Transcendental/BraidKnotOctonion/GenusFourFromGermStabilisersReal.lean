import BraidKnotOctonion.GenusFourFromGermStabilisers
import QOU.Transcendental.MathlibExt.GermStabiliserCyclicReal
import Mathlib.Analysis.Complex.Basic

set_option autoImplicit false

/-!
# Genus 4 from Analytic Germ Actions at Fixed Points (`qou-qhcr`, `qou-dk7p`)

Analytic companion to `BraidKnotOctonion/GenusFourFromGermStabilisers.lean`.
-/

namespace QOU.BringsSurface.GenusFourFromGermStabilisers

open MulAction Filter Topology
open QOU.BringsSurface.RiemannHurwitzCellular
open QOU.RiemannSurface.GermStabiliserCyclic

/-- **Genus 4 from germ actions at the fixed points.** As above, with cyclicity of each vertex
stabiliser derived from an effective germ action at its point (M1b). The germ actions are the
chart step and remain hypotheses. -/
theorem genus_eq_four_of_germ_stabilisers
    (GA GS : Type*) [Group GA] [Fintype GA] [Group GS] [Fintype GS]
    (eA : GA ≃* alternatingGroup (Fin 5)) (eS : GS ≃* Equiv.Perm (Fin 5))
    (VA EA FA VS ES FS : Type*)
    [MulAction GA VA] [MulAction GA EA] [MulAction GA FA]
    [MulAction GS VS] [MulAction GS ES] [MulAction GS FS]
    [Fintype VA] [Fintype EA] [Fintype FA] [Fintype VS] [Fintype ES] [Fintype FS]
    [Fintype (Quotient (orbitRel GA VA))] [Fintype (Quotient (orbitRel GA EA))]
    [Fintype (Quotient (orbitRel GA FA))]
    [Fintype (Quotient (orbitRel GS VS))] [Fintype (Quotient (orbitRel GS ES))]
    [Fintype (Quotient (orbitRel GS FS))]
    [∀ v : VA, Fintype (stabilizer GA v)] [∀ e : EA, Fintype (stabilizer GA e)]
    [∀ f : FA, Fintype (stabilizer GA f)]
    [∀ v : VS, Fintype (stabilizer GS v)] [∀ e : ES, Fintype (stabilizer GS e)]
    [∀ f : FS, Fintype (stabilizer GS f)]
    (hEA : ∀ e : EA, Fintype.card (stabilizer GA e) = 1)
    (hFA : ∀ f : FA, Fintype.card (stabilizer GA f) = 1)
    (hES : ∀ e : ES, Fintype.card (stabilizer GS e) = 1)
    (hFS : ∀ f : FS, Fintype.card (stabilizer GS f) = 1)
    (hgermA : ∀ v : VA, ∃ A : GermAction (stabilizer GA v) ℂ,
      ∀ s, A.act s =ᶠ[𝓝 0] id → s = 1)
    (hgermS : ∀ v : VS, ∃ A : GermAction (stabilizer GS v) ℂ,
      ∀ s, A.act s =ᶠ[𝓝 0] id → s = 1)
    (g hA hS : ℕ)
    (hXA : ((Fintype.card VA : ℤ) - Fintype.card EA + Fintype.card FA) = 2 - 2 * g)
    (hYA : ((Fintype.card (Quotient (orbitRel GA VA)) : ℤ)
          - Fintype.card (Quotient (orbitRel GA EA)) + Fintype.card (Quotient (orbitRel GA FA)))
          = 2 - 2 * hA)
    (hXS : ((Fintype.card VS : ℤ) - Fintype.card ES + Fintype.card FS) = 2 - 2 * g)
    (hYS : ((Fintype.card (Quotient (orbitRel GS VS)) : ℤ)
          - Fintype.card (Quotient (orbitRel GS ES)) + Fintype.card (Quotient (orbitRel GS FS)))
          = 2 - 2 * hS)
    (hg : 2 ≤ g) (hdim : g = 1 ∨ g = 3 ∨ g = 4 ∨ g = 5) : g = 4 :=
  genus_eq_four_of_cyclic_stabilisers GA GS eA eS VA EA FA VS ES FS hEA hFA hES hFS
    (fun v => by obtain ⟨A, hA⟩ := hgermA v; exact A.isCyclic hA)
    (fun v => by obtain ⟨A, hA⟩ := hgermS v; exact A.isCyclic hA)
    g hA hS hXA hYA hXS hYS hg hdim

end QOU.BringsSurface.GenusFourFromGermStabilisers

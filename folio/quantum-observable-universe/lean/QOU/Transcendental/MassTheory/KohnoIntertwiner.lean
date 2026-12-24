import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoWeighted.BraidTraceEqKz
import QOU.Core.KohnoIntertwiner

/-!
# One weight-preserving intertwiner between the KZ and Jimbo representations

`QOU.Mass.KohnoWeighted.trace_res_kz_eq_jimbo` conjugates the KZ and Jimbo representations of
`H_{m+1}(q)` separately on each total-weight space `V_k ⊆ V^{⊗(m+1)}`, but never assembles the
conjugators. This file does:

* **Block assembly** (`asm`): a family of operators `B k` on the weight spaces `V_k` assembles to
  a block-diagonal operator on `V^{⊗N}`; it is weight-preserving (`WP_asm`), restricts back to
  `B k` (`res_asm`), and assembly is multiplicative and unital (`asm_mul`, `asm_one`). Two
  weight-preserving operators are equal as soon as all their restrictions are (`eq_of_res_eq`).
* **The intertwiner** (`kz_jimbo_intertwiner`): for every complex coupling `κ` with
  `q = e^{2πiκ}` not a root of unity there is ONE invertible `U`, preserving every weight space
  (`WP U`, equivalently commuting with every weight projector `wproj N k`), with
  `U · KZ(h) = Jimbo(h) · U` for every `h ∈ H_{m+1}(q)`.
* **Weighted traces by conjugation** (`weighted_trace_kz_eq_jimbo_of_intertwiner`): any
  weight-diagonal operator `D = wdiag f` commutes with such a `U`, so
  `Tr(D · Jimbo(h)) = Tr(D · KZ(h))` follows from the conjugation alone.

All statements are about operators in `Module.End ℂ (V^{⊗(m+1)})` (`kzEnd`, `jimboEnd`,
`LinearMap.trace`), as in `QOU.Transcendental.MassTheory.KohnoWeighted`.

The block assembly and the weighted-trace lemma live in `QOU.Core.KohnoIntertwiner`, same
namespace, same names, over a commutative ring.

Archimedean step: T3 `kz_jimbo_intertwiner`. The remaining 3 statement(s) of this file are one per module in the `KohnoIntertwiner/` chain; import `QOU.Transcendental.MassTheory.KohnoIntertwiner.BraidTraceEqKzOfIntertwiner` for all of them.

-/

namespace QOU.Mass.KohnoIntertwiner

open QOU.Mass.KohnoWeighted QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.RMatrix QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor
open QOU.MathlibExt.Braid

section Main

variable {m : ℕ}

/-- **One weight-preserving intertwiner.** For every complex coupling `κ` with `q = e^{2πiκ}`
not a root of unity there is a single invertible operator `U` on `V^{⊗(m+1)}` that preserves
every total weight space and satisfies `U · KZ(h) = Jimbo(h) · U` for all `h ∈ H_{m+1}(q)`. -/
theorem kz_jimbo_intertwiner (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ U : (Module.End ℂ (Vt ℂ (m + 1)))ˣ,
      WP (U : Module.End ℂ (Vt ℂ (m + 1))) ∧
      ∀ x : Hecke ℂ (qC κ) (qC κ)⁻¹ m,
        (U : Module.End ℂ (Vt ℂ (m + 1))) * kzEnd m c κ x =
          jimboEnd (qC κ) (qC_ne_zero κ) m x * (U : Module.End ℂ (Vt ℂ (m + 1))) := by
  have hk : ∀ k : ℕ, ∃ U : (Module.End ℂ (Wt (m + 1) k → ℂ))ˣ,
      ∀ x : Hecke ℂ (qC κ) (qC κ)⁻¹ m, (U : Module.End ℂ (Wt (m + 1) k → ℂ)) *
        res k (kzEnd m c κ x) = res k (jimboEnd (qC κ) (qC_ne_zero κ) m x) * U := fun k =>
    conj_of_eq_at_zero (n := m) (M := Wt (m + 1) k)
      (fun κ => resHom k (kzEnd m c κ) (WP_kzHeckeC c κ))
      (fun κ => resHom k (jimboEnd (qC κ) (qC_ne_zero κ) m) (WP_jimboRep _ _))
      (fun j v => by
        simp only [resHom_apply, kzEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
        exact continuous_res_apply k (continuous_kzHeckeC_σ c j) v)
      (fun j v => by
        simp only [resHom_apply, jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
        exact continuous_res_apply k (continuous_jimboRepC_σ j) v)
      (fun j => by simp only [resHom_apply, kzEnd, jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe, kzHeckeC_zero_σ c j]) hκ
  choose U hU using hk
  exact ⟨asmUnit U, WP_asmUnit U, fun x =>
    asm_intertwines (WP_kzHeckeC c κ x) (WP_jimboRep _ _ x) U fun k => hU k x⟩


end Main
end QOU.Mass.KohnoIntertwiner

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

/-- `weighted_trace_kz_eq_jimbo` recovered by conjugation with the single intertwiner. -/
theorem weighted_trace_kz_eq_jimbo_of_intertwiner (c κ : ℂ)
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) (f : ℕ → ℂ) (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (wdiag f * kzEnd m c κ x) =
      LinearMap.trace ℂ _ (wdiag f * jimboEnd (qC κ) (qC_ne_zero κ) m x) := by
  obtain ⟨U, hW, hU⟩ := kz_jimbo_intertwiner c κ hκ
  exact weighted_trace_eq_of_intertwiner U hW (hU x) f

/-- The site-weighted trace identity, by conjugation with the single intertwiner. -/
theorem siteWeight_trace_kz_eq_jimbo_of_intertwiner (c κ : ℂ)
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) (w : Fin 2 → ℂ)
    (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) * kzEnd m c κ x) =
      LinearMap.trace ℂ _
        (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) * jimboEnd (qC κ) (qC_ne_zero κ) m x) := by
  rw [siteWeight_eq_diag_cnt (N := m + 1)]
  exact weighted_trace_kz_eq_jimbo_of_intertwiner c κ hκ (fun k => w 0 ^ (m + 1 - k) * w 1 ^ k) x

open QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.BraidGroup in
/-- **The KZ-side mass identity as a corollary of the intertwiner**: same statement as
`KohnoWeighted.braidTrace_eq_kz`, obtained from conjugation by the weight-preserving `U` of
`kz_jimbo_intertwiner` rather than from per-weight-space trace equalities. -/
theorem braidTrace_eq_kz_of_intertwiner (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (w : Fin 2 → ℂ) (wi : ℂ) (β : BraidGroupN m) :
    braidTrace (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ)) w wi β =
      wi ^ (m + 1) * LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) *
        kzEnd m c κ ((JimboActionKernel.skeinCoxAEquiv (qC κ) (qC_ne_zero κ) m).symm
          ((heckeRep (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) coxA_symm β :
            (BalancedHecke (coxA m) (qC κ))ˣ) : BalancedHecke (coxA m) (qC κ)))) := by
  rw [siteWeight_trace_kz_eq_jimbo_of_intertwiner c κ hκ]
  simp only [jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
  rw [← map_mul, trace_toEnd, jimboRep_eq_jimbo, JimboActionKernel.jimbo_apply,
    AlgEquiv.apply_symm_apply, braidTrace, QOU.IwahoriHecke.MarkovNormalized.markovTr,
    QOU.IwahoriHecke.QuantumTrace.qTrace]

end Main

end QOU.Mass.KohnoIntertwiner

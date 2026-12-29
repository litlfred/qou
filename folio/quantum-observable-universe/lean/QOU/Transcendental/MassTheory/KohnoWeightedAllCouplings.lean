import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoWeighted.BraidTraceEqKz

set_option autoImplicit false

/-!
# The weighted-trace identity at every coupling, roots of unity included (step 1 of 8)

`QOU.Mass.KohnoWeighted.weighted_trace_kz_eq_jimbo` proves
`Tr(D · KZ(h)) = Tr(D · Jimbo(h))` for every complex coupling `κ` with `q = e^{2πiκ}` **not** a
root of unity: there the two representations of `H_{m+1}(q)` are conjugate on each weight space.
At a root of unity `q ≠ 1` the Hecke algebra is not semisimple and conjugacy can fail, but the
**trace identity does not need conjugacy**. This file removes the hypothesis.

* **Words in the generators** (`weighted_trace_word_kz_eq_jimbo`). Fix a word
  `σ_{j₁} ⋯ σ_{j_r}`. Both sides of the identity are continuous functions of `κ ∈ ℂ`: each
  generator image is continuous in `κ` (`continuous_kzHeckeC_σ`, `continuous_jimboRepC_σ`), a
  finite product of continuous matrix functions is continuous, and `X ↦ Tr(D · X)` is linear.
  They agree off the set `{κ : q(κ) is a root of unity} ⊆ ℚ`, which is countable
  (`countable_rootOfUnity_couplings`), so its complement is dense in `ℂ`. Two continuous
  functions that agree on a dense set agree everywhere.
* **Every Hecke element** (`weighted_trace_kz_eq_jimbo_all`). At a fixed `κ` the words span
  `H_{m+1}(q)` as a vector space (the generators generate it as an algebra,
  `HeckeInclusion.adjoin_range_σ_eq_top`), and both sides are linear in `h`.
* **The mass identity, KZ side** (`braidTrace_eq_kz_all`, `massClass_kz_all`): the statements of
  `braidTrace_eq_kz` and `massClass_kz` with the hypothesis `q not a root of unity` dropped.
* **Trace = limit of multiplicative integrals, every coupling** (`tendsto_siteWeight_trace_all`,
  `tendsto_massClass_all`,
  `exists_tendsto_massClass_all`): Bridge A (`BridgeAMultiplicativeIntegral.tendsto_massClass`)
  with the same hypothesis dropped. The mass of a braid class is the limit of the
  framing-corrected site-weighted traces of the `N`-step ordered (Chen) products of the
  Hecke-normalised KZ connection, for every `κ ∈ ℂ`.

No new axiom, no measured value: the proof uses only continuity, countability of `ℚ` and
linearity.

## References
- Ref: [kohno1987] Monodromy representations of braid groups and Yang–Baxter equations.

The theorems are split one per module, as a chain under `KohnoWeightedAllCouplings/` (owner card
2026-12-11, "Core moves, then split per precedent"). This root file holds step 1;
`KohnoWeightedAllCouplings.ExistsTendstoMassClassAll` is the chain end.

Archimedean step: T3 weighted_trace_word_kz_eq_jimbo
-/

namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set

section AllCouplings

variable {m : ℕ}

/-- **Words in the generators, every coupling.** For every complex coupling `κ` (roots of unity
included), every word `σ_{j₁} ⋯ σ_{j_r}` in `H_{m+1}(q)` and every `D` acting by a scalar `f(k)`
on the weight-`k` space, `Tr(D · KZ(σ_{j₁} ⋯ σ_{j_r})) = Tr(D · Jimbo(σ_{j₁} ⋯ σ_{j_r}))`, traces of operators on
`V^{⊗(m+1)}`. Both sides are continuous in `κ` and agree on the dense set of couplings with `q` not a root of
unity. -/
theorem weighted_trace_word_kz_eq_jimbo (c : ℂ) (f : ℕ → ℂ) (ℓ : List (Fin m)) (κ : ℂ) :
    LinearMap.trace ℂ _ (wdiag f * kzEnd m c κ (ℓ.map (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m)).prod) =
      LinearMap.trace ℂ _ (wdiag f *
        jimboEnd (qC κ) (qC_ne_zero κ) m (ℓ.map (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m)).prod) := by
  -- both sides read through the coordinate bridge, to use continuity of the entries in `κ`
  simp only [kzEnd, jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
  rw [← AlgEquiv.apply_symm_apply toEnd (wdiag f)]; erw [trace_toEnd_mul, trace_toEnd_mul]
  have key : (fun κ : ℂ => (toEnd.symm (wdiag (N := m + 1) f) *
        kzHeckeC m c κ (ℓ.map (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m)).prod).trace) =
      (fun κ : ℂ => (toEnd.symm (wdiag (N := m + 1) f) *
        jimboRep (qC κ) (qC_ne_zero κ) m (ℓ.map (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m)).prod).trace) := by
    refine Continuous.ext_on (countable_rootOfUnity_couplings.dense_compl ℂ) ?_ ?_ ?_
    · simp only [map_list_prod, List.map_map]
      exact (continuous_const.matrix_mul
        (continuous_list_prod ℓ fun j _ => continuous_kzHeckeC_σ c j)).matrix_trace
    · simp only [map_list_prod, List.map_map]
      exact (continuous_const.matrix_mul
        (continuous_list_prod ℓ fun j _ => continuous_jimboRepC_σ j)).matrix_trace
    · intro κ hκ
      have h := weighted_trace_kz_eq_jimbo c κ (by simpa using hκ) f
        (ℓ.map (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m)).prod
      simp only [kzEnd, jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe] at h
      rw [← AlgEquiv.apply_symm_apply toEnd (wdiag f)] at h; erw [trace_toEnd_mul, trace_toEnd_mul] at h; exact h
  exact congrFun key κ

end AllCouplings

end QOU.Mass.KohnoWeighted

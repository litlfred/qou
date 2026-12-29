import QOU.MassTheory.KohnoComparison
import QOU.Core.KohnoAssembly
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HeckeOfKZSigma
import HeckeTemperleyLieb.BraidHeckeFactor
import BraidKnotOctonion.JMProjectorContinuity
import BraidKnotOctonion.TensorEmbedding
import BraidKnotOctonion.JimboActionKernel
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Assembly of the Kohno comparison: KZ is conjugate to Jimbo on the real segment

This file assembles the rigidity route of docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md
§5 into one theorem, **with no hypotheses**. Gap 1 of §5.1 (the Hecke quadratic for the KZ
generator) is `KZHolonomy.LocalMonodromy.kzBraidRep_sigma_isHeckeQuad`; gaps 2 and 3
(continuity of the Wedderburn matrix units through `q = 1`, and the base point) are
`QOU.SchurWeyl.JMProjectorContinuity`. `kz_conj_jimbo` is first proved conditionally on the
quadratic (`KZQuad`), and `kzQuad_holds` then discharges it.

## Conventions (checked against the source, not assumed)

* The KZ representation is `KZHolonomy.kzBraidRep ρ κ c`, built from the transport of
  the KZ form with coupling `κ`; its generator, rescaled by `s = e^{2πiκc}`, satisfies the Hecke
  quadratic with **`q = e^{2πiκ}`** (`KZTwoStrandHecke`). Note `2πiκ`, not `iπκ`: with the
  corpus's normalisation of `kzForm`, the coupling of the real pin `q₀` is
  `κ₀ = ln q₀ / (2πi)`, purely imaginary.
* The Jimbo action is `QOU.SchurWeyl.JimboActionKernel.jimbo q : Hecke ℂ q q⁻¹ m →ₐ Matrix`,
  `σ_j ↦ Ř_{j,j+1}` (`strandBraid q q⁻¹ j`); `Ř` has eigenvalues `q` (symmetric channel) and
  `−q⁻¹` (antisymmetric channel).
* Both are maps out of the **same** algebra `Hecke ℂ q q⁻¹ m` with the same quadratic
  `β² = (q − q⁻¹)β + 1`. The KZ side needs the scalar `s = e^{2πiκc}` per crossing; that is the
  whole normalisation mismatch (it absorbs the choice of the Casimir shift `c`, e.g. the
  `gl₂` vs `sl₂` shift), and it is built into `heckeOfBraidRep`.
* At `κ = 0` the KZ generator is `ρ(s_j)` (`kzBraidRep_zero_σ`) and `s = 1`; at `q = 1` the
  Jimbo generator is the flip of sites `j, j+1` (`rCheck_one`). With `ρ = permRep`, the
  permutation representation of `S_{m+1}` on `V^{⊗(m+1)}`, `V = ℂ²`, the two agree **exactly**
  (`permRep_adjSwap`), with no scalar.

## Results

The algebraic part (`rCheck_map`, `embedPair_map`, `strandBraid_map`, `strandBraid_eq_eval`,
`permRep`, `permRep_apply`, `strandBraid_quad` for `q * qi = 1`, `rank_eq_of_intertwine`) lives
in `QOU.Core.KohnoAssembly`, same namespace, same names, over a commutative ring.

* `strandBraid_map` — the Jimbo generator commutes with any ring map of coefficients; with
  `laurentT := (T 1, T (-1))` over `LaurentPolynomial`, `strandBraid q q⁻¹ j` is the
  evaluation at `q` of one fixed Laurent-polynomial matrix (`strandBraid_eq_eval`).
* `continuous_strandBraid_exp` — hence continuous in the coupling.
* `permRep`, `permRep_adjSwap` — the base point match.
* `conj_of_isPreconnected_hecke` — the rigidity interface (written by the gap-2/3 prover on
  PR #7738, comment 6130311989 on #7673; committed here).
* `kz_conj_jimbo` — **the assembly.** For every `L ≥ 0`, if the first KZ generator satisfies
  the Hecke quadratic along the segment of couplings `κ(t) = t/(2πi)`, `t ∈ [0, L]`
  (so `q = e^{t}` real in `[1, e^L]`), then for every such `t` the KZ representation through
  `H_{m+1}(q)` is conjugate to the Jimbo representation by an invertible matrix.
* `kz_conj_jimbo_σ` — the same, stated on the braid generators.
* `kzQuad_holds` — the hypothesis holds; `kz_conj_jimbo_hecke`, `kz_conj_jimbo_σ'` are the
  unconditional statements for every `t ≥ 0`, every `m`, every `c`.
* `kz_conj_jimbo_pin` — at a real pin `q₀ ≥ 1`, coupling `κ₀ = ln q₀/(2πi)`
  (`kappa_eq`: `κ(t) = −i t/(2π)`), the rescaled KZ generators are simultaneously conjugate to
  Jimbo's `Ř(q₀)`. `qOf_mem`: along the segment `q` is real in `[1, q₀]`.
* `kz_conj_jimbo_complex`, `kz_conj_jimbo_complex_σ` — every complex `κ` with `q(κ)` not a
  root of unity; the root-of-unity couplings are countable (`countable_rootOfUnity_couplings`),
  so their complement in `ℂ` is path-connected and dense.
* `kz_conj_jimbo_real`, `kz_conj_jimbo_pos` — the same at every real `t`, i.e. every real
  `q₀ > 0` (rigidity run on `[t, 0]` for `t < 0`).

## Scope

* Representation space: `V^{⊗(m+1)}`, `V = ℂ²`, i.e. the KZ system with `ρ = permRep`
  (the `gl₂`-type Casimir `P − c` with an arbitrary scalar shift `c`).
* Couplings: every complex `κ` with `q = e^{2πiκ}` not a root of unity
  (`kz_conj_jimbo_complex`), and also every real `q > 0` including `q = 1`
  (`kz_conj_jimbo_real`, `kz_conj_jimbo_pos`). Roots of unity `q ≠ 1` (`κ ∈ ℚ ∖ {0}`) are
  not covered: there the Hecke algebra is not semisimple and the rank argument does not apply.
* The Jimbo map is `jimboRep`, built here from the universal property; `jimboRep_eq_jimbo`
  identifies it with the corpus's `JimboActionKernel.jimbo`.
* Conjugacy, not an explicit intertwiner: `U` is produced by rank comparison.

Archimedean step: T3 `permRep_adjSwap`. The remaining 42 statement(s) of this file are one per module in the `KohnoAssembly/` chain; import `QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma` for all of them.

-/

namespace QOU.Mass.KohnoAssembly

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix

open QOU.SchurWeyl QOU.SchurWeyl.JMProjector

open _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid

open Complex Set


/-! ## The Jimbo generator as a function of `q` -/


section JimboFamily


variable {R S : Type*} [CommRing R] [CommRing S]


/-- **The Jimbo generator is continuous in the coupling.** With `q = e^z`, `z ∈ ℂ`
(`z = 2πiκ` in the KZ normalisation), every entry is `0`, `1`, `q` or `q − q⁻¹`. -/
theorem continuous_strandBraid_exp {m : ℕ} (j : Fin m) :
    Continuous (fun z : ℂ => strandBraid (Complex.exp z) (Complex.exp z)⁻¹ j) := by
  refine continuous_matrix fun a b => ?_
  simp only [strandBraid, braidAt, embedPair_apply, rCheck_apply]
  split_ifs
  · exact Complex.continuous_exp
  · exact Complex.continuous_exp.sub (Complex.continuous_exp.inv₀ fun z => Complex.exp_ne_zero z)
  all_goals exact continuous_const

end JimboFamily


/-! ## The permutation representation and the base point -/


section Perm


variable {R : Type*} [CommRing R] {k : ℕ}


/-- **At `q = 1` the Jimbo generator is the permutation matrix of the adjacent transposition**,
exactly (no scalar). This is the base-point match between KZ at coupling `0`
(`kzBraidRep_zero_σ`) and Jimbo at `q = 1`. -/
theorem permRep_adjSwap {m : ℕ} (j : Fin m) :
    (permRep (adjSwap j) : Matrix _ _ R) = strandBraid (1 : R) 1 j := by
  ext a b
  rw [permRep_apply, strandBraid, braidAt, embedPair_apply, rCheck_one]
  simp only [QOU.IwahoriHecke.RMatrix.flip, Matrix.of_apply, Prod.mk.injEq]
  have hne : (j.castSucc : Fin (m + 1)) ≠ j.succ := by simp [Fin.ext_iff]
  by_cases hb : b = a ∘ adjSwap j
  · subst hb
    simp only [if_true, adjSwap, Function.comp_apply, Equiv.swap_apply_left,
      Equiv.swap_apply_right, and_self]
    rw [if_pos]
    intro k hk1 hk2
    rw [Equiv.swap_apply_of_ne_of_ne hk1 hk2]
  · rw [if_neg hb]
    symm
    rw [ite_eq_right_iff, ite_eq_right_iff]
    intro hagree h
    exfalso
    apply hb
    funext k
    simp only [adjSwap, Function.comp_apply]
    by_cases hk1 : k = j.castSucc
    · subst hk1; rw [Equiv.swap_apply_left]; exact h.2.symm
    · by_cases hk2 : k = j.succ
      · subst hk2; rw [Equiv.swap_apply_right]; exact h.1.symm
      · rw [Equiv.swap_apply_of_ne_of_ne hk1 hk2]; exact (hagree k hk1 hk2).symm

end Perm


/-! ## The Jimbo action on the skein presentation

`QOU.SchurWeyl.JimboActionKernel.jimbo` is the same map routed through the balanced
presentation. The map below is defined directly by the universal property of
`QOU.SchurWeyl.Hecke`; `jimboRep_eq_jimbo` proves the two are equal. -/

section JimboHecke


variable {K : Type*} [Field K]


/-- **The Jimbo action** `H_{m+1}(q) →ₐ M_{2^{m+1}}(K)`, `σ_j ↦ Ř_{j,j+1}`. -/
noncomputable def jimboRep (q : K) (hq : q ≠ 0) (m : ℕ) :
    Hecke K q q⁻¹ m →ₐ[K] Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) K :=
  Hecke.lift K q q⁻¹ m (fun j => strandBraid q q⁻¹ j) (fun j => strandBraid_quad (mul_inv_cancel₀ hq) j)
    (fun i hi => braidAt_braid (R := K) q q⁻¹ (i := i.castSucc) (j := i.succ)
      (k := (⟨(i : ℕ) + 1, hi⟩ : Fin m).succ)
      (by simp [Fin.ext_iff]) (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff])
      (mul_inv_cancel₀ hq) |>.trans (by
        have e : (⟨(i : ℕ) + 1, hi⟩ : Fin m).castSucc = i.succ := by simp [Fin.ext_iff]
        simp only [strandBraid, e]))
    (fun i j hij => braidAt_commute (R := K) q q⁻¹ (by simp [Fin.ext_iff])
      (by simp [Fin.ext_iff]) (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
      (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega))

end JimboHecke

end QOU.Mass.KohnoAssembly

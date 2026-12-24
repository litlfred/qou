import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzRange
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzInnerEq
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CabledJimbo

/-!
# Drinfeld–Kohno for tensor powers, with the algebra of every block

Put `W = (ℂ^d)^{⊗(k+1)}` at each of `m+1` points, with `q = e^{2πiκ}` not a root of unity.

**`kzBlock_conj_alg`**: there are an invertible `U` on `W^{⊗(m+1)}` and an invertible `V` on `W` such that

* `U` carries the KZ monodromy of the `m+1` points, up to a scalar on each generator, to the cabled R-matrix;
* `V` carries `End_{𝔤𝔩_d}(W)` onto `End_{U_q}(W)`;
* for every `x ∈ End_{𝔤𝔩_d}(W)` and every block `a`, `U x_a = (V x V⁻¹)_a U`: `x` acting on the factor `a`.

So an idempotent `x`, which cuts out a submodule of `W`, goes to the *same* idempotent `V x V⁻¹` in every block.

*Proof.* `kzBlock_conj_cabledJimbo` gives `U` with the third statement for the monodromy of the strands of block `a`.
That monodromy is the monodromy on `W`, acting on the factor `a` (`kzBraidRepOf_map`). The set of `x` for which the
statement holds is an algebra, and the monodromy generates `End_{𝔤𝔩_d}(W)` (`kzAlg_eq`). ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8, §2.2.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).

Archimedean step: T3 `kzBlock_conj_alg`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m k : ℕ}

/-- **Drinfeld–Kohno for `W = (ℂ^d)^{⊗(k+1)}` at every point, with `End(W)` in every block.** -/
theorem kzBlock_conj_alg [NeZero d] (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ (U : (MatN d (len m k))ˣ) (V : (MatN d k)ˣ),
      (∀ j : Fin m, (U : MatN d (len m k)) *
          (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) ^ ((k + 1) ^ 2) •
            ((kzBraidRepBlock (blockPermRep ℂ d m k) c κ (σ j) : (MatN d (len m k))ˣ) :
              MatN d (len m k))) =
        ((jimboBraid (d := d) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k) (blockCrossing k j) :
          (MatN d (len m k))ˣ) : MatN d (len m k)) * U) ∧
      (flipAlg ℂ d k).map (conj ℂ V).toAlgHom = jimboAlg d k (qC κ) (qC κ)⁻¹ ∧
      ∀ (a : Fin (m + 1)), ∀ x ∈ flipAlg ℂ d k,
        (U : MatN d (len m k)) * onBlock d m k a x = onBlock d m k a (conj ℂ V x) * U := by
  obtain ⟨W, hW1, hW2⟩ := kzBlock_conj_cabledJimbo (d := d) (m := m) (k := k) c κ hκ
  -- the comparison operator in coordinates
  set T := QuantumGLRing.endOf ℂ d (len m k + 1)
  set U : (MatN d (len m k))ˣ := Units.map (T.symm : _ →* MatN d (len m k)) W
  have hU1 := fun j => map_smul_mul_eq T.symm (hW1 j)
  have hU2 := fun a i => map_smul_mul_eq T.symm (hW2 a i)
  have hTU : T.symm W = (U : MatN d (len m k)) := rfl
  have hT : ∀ x, T.symm (QuantumGLRing.endOf ℂ d (len m k + 1) x) = x := T.symm_apply_apply
  simp only [onTensor_val, QuantumGLRing.braidEnd, hT, hTU] at hU1 hU2
  obtain ⟨V, hV⟩ := kz_conj_jimboN_complex_σ (d := d) (m := k) c κ hκ
  refine ⟨U, V, hU1, ?_, fun a x hx => ?_⟩
  · rw [← kzAlg_eq κ c hκ]; exact map_adjoin_conj (isUnit_iff_ne_zero.2 (Complex.exp_ne_zero _)) hV
  have hgen : ∀ i : Fin k, conj ℂ U (onBlock d m k a ((kzBraidRep permRepN κ c (σ i) : (MatN d k)ˣ) : MatN d k)) =
      onBlock d m k a (conj ℂ V ((kzBraidRep permRepN κ c (σ i) : (MatN d k)ˣ) : MatN d k)) := fun i => by
    have h1 := hU2 a i
    rw [inner_eq, ← onBlock_strandBraid] at h1
    refine smul_right_injective _ (Complex.exp_ne_zero (2 * κ * (Real.pi * Complex.I) * c)) ?_
    change _ • _ = _ • _
    rw [← map_smul (conj ℂ U), ← map_smul (onBlock d m k a) _ (conj ℂ V _), ← map_smul (conj ℂ V), conj_apply, h1, conj_apply, hV i,
      Units.mul_inv_cancel_right, Units.mul_inv_cancel_right]
  have hEq : Set.EqOn ((conj ℂ U).toAlgHom.comp (onBlock d m k a)) ((onBlock d m k a).comp (conj ℂ V).toAlgHom)
      (kzAlg d k κ c) := by
    refine AlgHom.eqOn_adjoin_iff.2 ?_
    rintro _ ⟨i, rfl⟩
    exact hgen i
  rw [← kzAlg_eq κ c hκ] at hx
  rw [← conj_mul (R := ℂ)]
  exact congrArg (· * (U : MatN d (len m k))) (hEq hx)

end KZHolonomy.Cabling

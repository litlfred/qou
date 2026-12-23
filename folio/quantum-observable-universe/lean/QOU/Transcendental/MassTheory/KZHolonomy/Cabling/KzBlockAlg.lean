import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzRange
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CabledJimbo
import BraidKnotOctonion.SiteEmbedding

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

Archimedean step: T3 `inner_eq`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid

variable {d m k : ℕ}

attribute [local instance] matNNormedRing matNNormedAlgebra

/-- The sites of block `a`. -/
def blockSites (m k : ℕ) (a : Fin (m + 1)) : Fin (k + 1) ↪ Fin (len m k + 1) :=
  ⟨fun s => finProdFinEquiv (a, s), fun _ _ h => congrArg Prod.snd (finProdFinEquiv.injective h)⟩

/-- An operator on `(ℂ^d)^{⊗(k+1)}`, acting on block `a`. -/
noncomputable def onBlock (d m k : ℕ) (a : Fin (m + 1)) : MatN d k →ₐ[ℂ] MatN d (len m k) :=
  siteHom (blockSites m k a) ℂ d

theorem onBlock_strandBraid (a : Fin (m + 1)) (i : Fin k) (q qi : ℂ) :
    onBlock d m k a (strandBraid q qi i) = strandBraid q qi ⟨(k + 1) * a + i, inBlock_lt a i⟩ :=
  siteHom_strandBraid _ q qi (Fin.ext (by simp [blockSites, finProdFinEquiv, add_comm]))
    (Fin.ext (by simp [blockSites, finProdFinEquiv]; ring))

theorem onBlock_perm (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (k + 1))) :
    onBlock d m k a (permRepN τ) = permRepN (innerPermAt a τ) := by
  refine siteHom_perm _ (fun s => ?_) fun x hx => ?_
  · change finProdFinEquiv _ = finProdFinEquiv (a, τ s)
    simp [blockSites]
  · obtain ⟨⟨b, s⟩, rfl⟩ := finProdFinEquiv.surjective (show Fin ((m + 1) * (k + 1)) from x)
    have hb : b ≠ a := fun h => hx s (h ▸ rfl)
    change finProdFinEquiv _ = _
    simp [hb]

theorem innerPermAt_swap (a : Fin (m + 1)) (s t : Fin (k + 1)) :
    finProdFinEquiv.permCongr (Equiv.swap (a, s) (a, t)) = innerPermAt a (Equiv.swap s t) := by
  refine congrArg _ (Equiv.ext fun ⟨b, u⟩ => ?_)
  change _ = (b, if b = a then Equiv.swap s t u else u)
  by_cases hb : b = a
  · subst hb
    rw [if_pos rfl, Equiv.swap_apply_def, Equiv.swap_apply_def]
    simp only [Prod.mk.injEq, true_and]
    split_ifs <;> rfl
  · rw [if_neg hb, Equiv.swap_apply_of_ne_of_ne] <;> simp [hb]

/-- **The monodromy of the strands of block `a` is the monodromy on `W`, acting on block `a`.** -/
theorem inner_eq (c κ : ℂ) (a : Fin (m + 1)) (β : BraidGroup k) :
    ((kzBraidRepOf (innerRes_fourT (permResid_pairFourT (blockPermRep d m k) c) a) κ
      (innerRes_equivariant (permResid_equivariant (blockPermRep d m k) c) a) β : (MatN d (len m k))ˣ) :
        MatN d (len m k)) = onBlock d m k a ((kzBraidRep permRepN κ c β : (MatN d k)ˣ) : MatN d k) := by
  refine kzBraidRepOf_map (onBlock d m k a) (onBlock d m k a).toLinearMap.continuous_of_finiteDimensional
    (fun s t => ?_) (fun τ => ?_) (kzResidue_fourT _ c) _ (permResid_equivariant _ c) _ κ β
  · change (permRepN (finProdFinEquiv.permCongr (Equiv.swap (a, s) (a, t))) : MatN d (len m k)) - algebraMap ℂ _ c =
      onBlock d m k a (permRepN (Equiv.swap s t) - algebraMap ℂ _ c)
    rw [map_sub, onBlock_perm, AlgHom.commutes, innerPermAt_swap]
    rfl
  · rw [onBlock_perm]
    exact congrArg permRepN (Equiv.ext fun x => by
      change finProdFinEquiv (finProdFinEquiv.symm (innerPermAt a τ (finProdFinEquiv (finProdFinEquiv.symm x)))) = _
      rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply])

/-- **Drinfeld–Kohno for `W = (ℂ^d)^{⊗(k+1)}` at every point, with `End(W)` in every block.** -/
theorem kzBlock_conj_alg [NeZero d] (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ (U : (MatN d (len m k))ˣ) (V : (MatN d k)ˣ),
      (∀ j : Fin m, (U : MatN d (len m k)) *
          (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) ^ ((k + 1) ^ 2) •
            ((kzBraidRepBlock (blockPermRep d m k) c κ (σ j) : (MatN d (len m k))ˣ) :
              MatN d (len m k))) =
        ((jimboBraid (d := d) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k) (blockCrossing k j) :
          (MatN d (len m k))ˣ) : MatN d (len m k)) * U) ∧
      (flipAlg d k).map (conj V).toAlgHom = jimboAlg d k (qC κ) ∧
      ∀ (a : Fin (m + 1)), ∀ x ∈ flipAlg d k,
        (U : MatN d (len m k)) * onBlock d m k a x = onBlock d m k a (conj V x) * U := by
  obtain ⟨U, hU1, hU2⟩ := kzBlock_conj_cabledJimbo (d := d) (m := m) (k := k) c κ hκ
  obtain ⟨V, hV⟩ := kz_conj_jimboN_complex_σ (d := d) (m := k) c κ hκ
  refine ⟨U, V, hU1, ?_, fun a x hx => ?_⟩
  · rw [← kzAlg_eq κ c hκ, map_kzAlg (exp_ne κ c) hV]
  have hgen : ∀ i : Fin k, conj U (onBlock d m k a ((kzBraidRep permRepN κ c (σ i) : (MatN d k)ˣ) : MatN d k)) =
      onBlock d m k a (conj V ((kzBraidRep permRepN κ c (σ i) : (MatN d k)ˣ) : MatN d k)) := fun i => by
    have h1 := hU2 a i
    rw [inner_eq, ← onBlock_strandBraid] at h1
    refine smul_right_injective _ (exp_ne κ c) ?_
    change _ • _ = _ • _
    rw [← map_smul (conj U), ← map_smul (onBlock d m k a) _ (conj V _), ← map_smul (conj V), conj_apply, h1, conj_apply, hV i,
      Units.mul_inv_cancel_right, Units.mul_inv_cancel_right]
  have hEq : Set.EqOn ((conj U).toAlgHom.comp (onBlock d m k a)) ((onBlock d m k a).comp (conj V).toAlgHom)
      (kzAlg d k κ c) := by
    refine AlgHom.eqOn_adjoin_iff.2 ?_
    rintro _ ⟨i, rfl⟩
    exact hgen i
  rw [← kzAlg_eq κ c hκ] at hx
  rw [← conj_mul]
  exact congrArg (· * (U : MatN d (len m k))) (hEq hx)

end KZHolonomy.Cabling

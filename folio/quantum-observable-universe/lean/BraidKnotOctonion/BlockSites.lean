import BraidKnotOctonion.SiteFamily

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The strands in blocks

`m+1` blocks of `k+1` strands. `blockSites m k a` are the sites of block `a`.

* `onBlock`, `atPoint`: an operator on `(R^d)^{⊗(k+1)}`, acting on the factors of block `a`, on arrays and on operators;
* `onBlock_strandBraid`, `onBlock_perm`: Jimbo's braidings and the permutations go to the ones of the strands of block `a`;
* `permE_pt_one`: permuting the points permutes the maps at the points.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily

variable {R : Type*} [CommRing R] {D d d' m k : ℕ}

/-- The permutations of the strands in blocks, acting on `(R^d)^{⊗(m+1)(k+1)}`. -/
noncomputable abbrev blockPermRep (R : Type*) [CommRing R] (d m k : ℕ) :
    Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* MatW R d (len m k + 1) :=
  pairRep (m := m) (k := k) (permRepN (R := R) (d := d) (k := (m + 1) * (k + 1)))

/-- The sites of block `a`. -/
def blockSites (m k : ℕ) (a : Fin (m + 1)) : Fin (k + 1) ↪ Fin (len m k + 1) :=
  ⟨fun s => finProdFinEquiv (a, s), fun _ _ h => congrArg Prod.snd (finProdFinEquiv.injective h)⟩

/-- An operator on `(R^d)^{⊗(k+1)}`, acting on block `a`. -/
noncomputable def onBlock (d m k : ℕ) (a : Fin (m + 1)) : MatW R d (k + 1) →ₐ[R] MatW R d (len m k + 1) :=
  siteHom (blockSites m k a) R d

theorem onBlock_strandBraid (a : Fin (m + 1)) (i : Fin k) (q qi : R) :
    onBlock d m k a (strandBraid q qi i) = strandBraid q qi ⟨(k + 1) * a + i, inBlock_lt a i⟩ :=
  siteHom_strandBraid _ q qi (Fin.ext (by simp [blockSites, finProdFinEquiv, add_comm]))
    (Fin.ext (by simp [blockSites, finProdFinEquiv]; ring))

theorem onBlock_perm (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (k + 1))) :
    onBlock d m k a (permRepN τ : MatW R d (k + 1)) = permRepN (innerPermAt a τ) := by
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

/-- An operator on `(R^d)^{⊗(k+1)}`, acting at the point `a`. -/
noncomputable abbrev atPoint (d m k : ℕ) (a : Fin (m + 1)) :
    Module.End R (Tensor R d (k + 1)) →ₐ[R] Module.End R (Tensor R d (len m k + 1)) := siteEnd (blockSites m k a)

theorem isSplit_one (n : ℕ) : IsSplit (one : Fin n → (Fin 1 ↪ Fin n)) :=
  ⟨fun _ _ h => Prod.ext h (Subsingleton.elim _ _), fun x => ⟨(x, 0), rfl⟩⟩

theorem isSplit_blockSites (m k : ℕ) : IsSplit (blockSites m k) := finProdFinEquiv.bijective

theorem castSucc_ne_succ (j : Fin m) : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne

/-- Permuting the points permutes the maps. -/
theorem permE_pt_one (σ : Equiv.Perm (Fin (m + 1))) (hσ : σ.symm = σ) (J : Fin (m + 1) → (Tensor R D 1 →ₗ[R] Tensor R 3 (k + 1))) :
    permE R 3 (outerPerm (k := k) σ) ∘ₗ pt one (blockSites m k) J =
      pt one (blockSites m k) (fun a => J (σ a)) ∘ₗ permE R D σ := by
  refine (permE_pt σ (g := σ) (fun a s => rfl) (fun a s => ?_) J).trans (by rw [hσ]; rfl)
  change finProdFinEquiv (Equiv.prodCongr σ (Equiv.refl _) (finProdFinEquiv.symm (finProdFinEquiv (a, s)))) = _
  rw [Equiv.symm_apply_apply]; rfl

end KZHolonomy.Cabling

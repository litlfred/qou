import BraidKnotOctonion.BlockSites

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The residues with trivial strands, as coefficient arrays

On `U^{⊗(m+1)}`, `U = R^d ⊕ R`, let `p_x` be the projection onto the words that are real at `x`. The residues are
`Ω_{xy} = (P_{xy} − c) p_x p_y`: two real sites interact by the flip minus `c`, and a trivial site does not interact.

* `ghostRes_fourT`, `ghostRes_equivariant`: the residues satisfy the four-term relations and are permuted by the
  permutations of the sites; `pairRes` is the same with the strands numbered by blocks (`strands_pairRes`);
* `onBlock_realN`: the projections of one block go to the projections of the strands of the block;
* `firstSites`: the initial segment of the sites; `strictMono_ghost`: a half-turn that moves at most one real site keeps
  the order of the real sites.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands

variable {R : Type*} [CommRing R] {d m k r : ℕ}

/-- The projection onto the words that are real at `x`, as an array. -/
noncomputable def realN (R : Type*) [CommRing R] (d m : ℕ) (x : Fin (m + 1)) : MatW R (d + 1) (m + 1) := (endOf R (d + 1) (m + 1)).symm (realE R d x)

theorem endOf_realN (x : Fin (m + 1)) : endOf R (d + 1) (m + 1) (realN R d m x) = realE R d x :=
  AlgEquiv.apply_symm_apply _ _

theorem sites_realN : Sites (permRepN : Equiv.Perm (Fin (m + 1)) →* MatW R (d + 1) (m + 1)) (realN R d m) where
  idem x := (endOf R (d + 1) (m + 1)).injective (by rw [map_mul, endOf_realN]; exact sites_realE.idem x)
  comm x y := (endOf R (d + 1) (m + 1)).injective (by
    rw [map_mul, map_mul, endOf_realN, endOf_realN]; exact sites_realE.comm x y)
  perm π x := (endOf R (d + 1) (m + 1)).injective (by
    rw [map_mul, map_mul, endOf_realN, endOf_realN]; exact sites_realE.perm π x)

/-- The residues with trivial strands. -/
noncomputable def ghostRes (d m : ℕ) (c : R) : Fin (m + 1) → Fin (m + 1) → MatW R (d + 1) (m + 1) :=
  sRes permRepN (realN R d m) c

theorem endOf_ghostRes (c : R) (x y : Fin (m + 1)) :
    endOf R (d + 1) (m + 1) (ghostRes d m c x y) = sRes (permHom R (d + 1) (m + 1)) (realE R d) c x y := by
  rw [ghostRes, sRes, gRes, map_sub, map_smul, map_mul, map_mul, endOf_realN, endOf_realN]; rfl

theorem ghostRes_fourT (c : R) : FourT (ghostRes d m c) := (sites_realN.sRes_pairFourT c).fourT

theorem ghostRes_equivariant (c : R) : Equivariant permRepN (ghostRes d m c) := sites_realN.sRes_equivariant c

/-- The initial segment of the sites. -/
def firstSites {k m : ℕ} (h : k ≤ m) : Fin (k + 1) ↪ Fin (m + 1) := (Fin.castLEEmb (Nat.succ_le_succ h))

theorem firstSites_strictMono {k m : ℕ} (h : k ≤ m) : StrictMono (firstSites h) :=
  Fin.strictMono_castLE (Nat.succ_le_succ h)

theorem strictMono_ghost {ι : Fin r ↪ Fin (m + 1)} (hι : StrictMono ι) {j : Fin m}
    (h : (∀ s, ι s ≠ j.castSucc) ∨ ∀ s, ι s ≠ j.succ) :
    StrictMono (ι.trans (Equiv.swap j.castSucc j.succ).toEmbedding) := fun a b hab => by
  have h1 := hι hab
  have h2 : (∀ s, ((ι s : Fin (m + 1)) : ℕ) ≠ j) ∨ ∀ s, ((ι s : Fin (m + 1)) : ℕ) ≠ j + 1 :=
    h.imp (fun h s e => h s (Fin.ext e)) fun h s e => h s (Fin.ext e)
  have hv : ∀ x : Fin (m + 1), ((Equiv.swap j.castSucc j.succ x : Fin (m + 1)) : ℕ) =
      if (x : ℕ) = j then (j : ℕ) + 1 else if (x : ℕ) = j + 1 then (j : ℕ) else x := fun x => by
    rw [Equiv.swap_apply_def]
    simp only [Fin.ext_iff]
    exact (apply_ite _ _ _ _).trans (if_congr Iff.rfl rfl ((apply_ite _ _ _ _).trans rfl))
  change Equiv.swap j.castSucc j.succ (ι a) < Equiv.swap j.castSucc j.succ (ι b)
  rw [Fin.lt_def, hv, hv]
  rw [Fin.lt_def] at h1
  rcases h2 with h2 | h2
  · have := h2 a; have := h2 b
    split_ifs <;> omega
  · have := h2 a; have := h2 b
    split_ifs <;> omega

/-- The frames of the first sites are the inverses of the given intertwiners. -/
def FrameInit (V : ∀ k, (MatW R d (k + 1))ˣ) :
    ∀ r : ℕ, ((Fin r ↪ Fin (m + 1)) → (Module.End R (Tensor R d r))ˣ) → Prop
  | 0, _ => True
  | k + 1, G => ∀ (h : k ≤ m) (φ : Tensor R d (k + 1)),
      (G (firstSites h) : Module.End R (Tensor R d (k + 1))) (endOf R d (k + 1) (V k : MatW R d (k + 1)) φ) = φ

/-- The projections onto the real words, for strands numbered by blocks. -/
noncomputable def realPair (R : Type*) [CommRing R] (d m k : ℕ) (x : Fin (m + 1) × Fin (k + 1)) : MatW R (d + 1) (len m k + 1) :=
  realN R d (len m k) (finProdFinEquiv x)

theorem sites_realPair : Sites (blockPermRep R (d + 1) m k) (realPair R d m k) where
  idem x := sites_realN.idem _
  comm x y := sites_realN.comm _ _
  perm π x := (sites_realN.perm _ _).trans (by
    change realN R d (len m k) (finProdFinEquiv (π (finProdFinEquiv.symm (finProdFinEquiv x)))) * _ = _
    rw [Equiv.symm_apply_apply]; rfl)

/-- The residues of the strands, numbered by blocks. -/
noncomputable def pairRes (d m k : ℕ) (c : R) := sRes (blockPermRep R (d + 1) m k) (realPair R d m k) c

theorem pairRes_equivariant (c : R) : Equivariant (blockPermRep R (d + 1) m k) (pairRes d m k c) :=
  sites_realPair.sRes_equivariant c

theorem pairRes_fourT (c : R) : PairFourT (pairRes d m k c) := sites_realPair.sRes_pairFourT c

theorem strands_pairRes (c : R) : strands (pairRes d m k c) = ghostRes d (len m k) c := by
  funext x y
  change (permRepN (finProdFinEquiv.permCongr (Equiv.swap (finProdFinEquiv.symm x) (finProdFinEquiv.symm y))) :
    MatW R (d + 1) (len m k + 1)) * (realN R d _ (finProdFinEquiv (finProdFinEquiv.symm x)) *
      realN R d _ (finProdFinEquiv (finProdFinEquiv.symm y))) - c • (realN R d _ (finProdFinEquiv (finProdFinEquiv.symm x)) *
        realN R d _ (finProdFinEquiv (finProdFinEquiv.symm y))) = _
  rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  refine congrArg (· * _ - _) (congrArg permRepN ?_)
  rw [Equiv.permCongr_def, Equiv.symm_trans_swap_trans, Equiv.apply_symm_apply, Equiv.apply_symm_apply]

theorem onBlock_realN (a : Fin (m + 1)) (s : Fin (k + 1)) :
    onBlock (d + 1) m k a (realN R d k s) = realN R d (len m k) (blockSites m k a s) :=
  (endOf R (d + 1) (len m k + 1)).injective (by
    rw [onBlock, endOf_siteHom, endOf_realN, endOf_realN, siteEnd_realE])

end KZHolonomy.Cabling

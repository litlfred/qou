import BraidKnotOctonion.TensorEmbeddingGL
import HeckeTemperleyLieb.Sl3JimboTower
import QOU.Core.KohnoAssemblyGL
import MathlibExt.PermSymmetriserRank
import MathlibExt.KZHolonomy.BlockStrands
import MathlibExt.KZHolonomy.InnerPerm

/-!
# Jimbo's braiding and permutation matrices, read as linear maps

**`toEnd`** is the algebra isomorphism from matrices indexed by a finite type `ι` to linear maps
of functions on `ι`, and **`toEnd_apply`** says how it acts: `toEnd M f c = Σ_b M c b f(b)`. Every
other statement is about `toEnd`, so this file names matrices only in those two.

* **`toEnd_strandBraid`**: `strandBraid q qi a` (`TensorEmbeddingGL`), Jimbo's `Ř` at the sites
  `a, a+1` of `(R^d)^{⊗(m+1)}`, is `jEnd R q qi d a` (`Sl3JimboTower`), the same operator on
  functions of colourings, for every `d`. The sum over colourings collapses to the four colours
  of the two sites (`sum_collapse`); of those only the colouring itself and its swap contribute.
* **`toEnd_sum_permRepN`**: for a group `G` mapped into the permutations of the sites, the sum of
  the permutations `permRepN (ρ g)` is the symmetriser `MathlibExt.PermSymm.symm` of the action
  `g • c = c ∘ ρ(g⁻¹)` on colourings (`siteAction`).
* **`toEnd_innerSym_pairRep`**: the sum of the in-block permutations of `m + 1` blocks of `k + 1`
  sites is the symmetriser of the in-block permutations acting through `blockSite`.

This file is the one bridge from the Kohno–Drinfeld comparison, stated with matrices, to the
matrix-free Temperley–Lieb and Jones–Wenzl lemmas of the spin-`j` corner step.
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.TensorEmbedGL

open HeckeTemperleyLieb.Sl3JimboTower HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
  QOU.MassTheory.BridgeASl3Tower

/-- Matrices indexed by `ι`, as linear maps of functions on `ι`. -/
noncomputable abbrev toEnd (R : Type*) [CommRing R] (ι : Type*) [Fintype ι] [DecidableEq ι] :
    Matrix ι ι R ≃ₐ[R] Module.End R (ι → R) :=
  Matrix.toLinAlgEquiv'

theorem toEnd_apply {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι R) (f : ι → R) (c : ι) : toEnd R ι M f c = ∑ b, M c b * f b :=
  rfl

variable {R : Type*} [CommRing R] (q qi : R) {d m : ℕ}

/-- **Jimbo's generator is the matrix-free one.** -/
theorem toEnd_strandBraid (a : Fin m) :
    toEnd R (ColorConfig m d) (strandBraid (d := d) q qi a) = jEnd R q qi d a := by
  have hij : a.castSucc ≠ a.succ := (Fin.castSucc_lt_succ a).ne
  refine LinearMap.ext fun f => funext fun c => ?_
  rw [toEnd_apply, jEnd_apply, strandBraid, braidAt,
    sum_collapse hij c (fun b => embedPair a.castSucc a.succ (rCheckN q qi) c b * f b)
      (fun b hb => by dsimp only; rw [embedPair_apply, if_neg hb, zero_mul])]
  simp only [embedPair_apply_update hij]
  set p : Fin d × Fin d := (c a.castSucc, c a.succ) with hp
  have hself : Function.update (Function.update c a.castSucc p.1) a.succ p.2 = c := by
    simp [hp]
  have hswap : Function.update (Function.update c a.castSucc p.2) a.succ p.1 = swapAt a c := by
    rw [swapAt_eq_update]
  by_cases hpp : c a.castSucc = c a.succ
  · rw [Fintype.sum_eq_single p (fun x hx => by
      rw [rCheckN_apply, if_neg (Ne.symm hx), if_neg (by
        intro h; simp only [hp, Prod.ext_iff] at h hx
        exact hx (Prod.ext_iff.mpr ⟨by rw [← h.2, hpp], by rw [← h.1, hpp]⟩)), zero_mul])]
    rw [rCheckN_apply, if_pos rfl, hself]
    simp [jimboDiag, hp, hpp]
  · have hne : p ≠ (p.2, p.1) := fun h => hpp (by simp only [hp, Prod.ext_iff] at h; exact h.1)
    rw [Fintype.sum_eq_add p (p.2, p.1) hne (fun x ⟨hx1, hx2⟩ => by
      rw [rCheckN_apply, if_neg (Ne.symm hx1), if_neg (by
        rintro h; exact hx2 (by rw [h])), zero_mul])]
    rw [rCheckN_apply, if_pos rfl, hself, rCheckN_apply, if_neg hne, if_pos rfl, one_mul,
      hswap]
    simp [jimboDiag, hp, hpp]

end QOU.IwahoriHecke.TensorEmbedGL

namespace QOU.Mass.KohnoAssemblyGL

open MathlibExt.PermSymm QOU.IwahoriHecke.TensorEmbedGL

variable {R : Type*} [CommRing R] {d k : ℕ}

theorem toEnd_permRepN_apply (σ : Equiv.Perm (Fin k)) (f : (Fin k → Fin d) → R)
    (c : Fin k → Fin d) : toEnd R (Fin k → Fin d) (permRepN (R := R) (d := d) σ) f c = f (c ∘ σ) := by
  rw [toEnd_apply, Finset.sum_eq_single (c ∘ σ)]
  · simp [permRepN]
  · intro b _ hb; simp [permRepN, hb]
  · simp

/-- A group acting on the sites acts on colourings: `g • c = c ∘ ρ(g⁻¹)`. -/
@[reducible] def siteAction {G : Type*} [Group G] (ρ : G →* Equiv.Perm (Fin k)) :
    MulAction G (Fin k → Fin d) where
  smul g c := c ∘ ρ g⁻¹
  one_smul c := by funext i; show c (ρ 1⁻¹ i) = c i; simp
  mul_smul g h c := by
    funext i; show c (ρ (g * h)⁻¹ i) = c (ρ h⁻¹ (ρ g⁻¹ i))
    rw [mul_inv_rev, map_mul, Equiv.Perm.mul_apply]

/-- **The permutation matrices sum to the symmetriser of the site action.** -/
theorem toEnd_sum_permRepN {G : Type*} [Group G] [Fintype G] (ρ : G →* Equiv.Perm (Fin k)) :
    letI := siteAction (d := d) ρ
    toEnd R (Fin k → Fin d) (∑ g : G, permRepN (R := R) (d := d) (ρ g)) =
      MathlibExt.PermSymm.symm (R := R) (G := G) (X := Fin k → Fin d) := by
  letI := siteAction (d := d) ρ
  refine LinearMap.ext fun f => funext fun c => ?_
  rw [map_sum, MathlibExt.PermSymm.symm, LinearMap.coeFn_sum, LinearMap.coeFn_sum, Finset.sum_apply,
    Finset.sum_apply, Finset.sum_apply, Finset.sum_apply]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [toEnd_permRepN_apply]
  show f (c ∘ ρ g) = f (c ∘ ρ g⁻¹⁻¹)
  rw [inv_inv]

/-- The in-block permutations of `m + 1` blocks of `k + 1` sites, on the numbered sites. -/
def blockSite (m k : ℕ) :
    (Fin (m + 1) → Equiv.Perm (Fin (k + 1))) →* Equiv.Perm (Fin ((m + 1) * (k + 1))) where
  toFun τ := finProdFinEquiv.permCongr (KZHolonomy.General.innerPerm τ)
  map_one' := by ext x; simp [Nat.mod_add_div]
  map_mul' τ τ' := by ext x; simp [Equiv.Perm.mul_apply]

theorem blockSite_finProdFinEquiv (m k : ℕ) (τ : Fin (m + 1) → Equiv.Perm (Fin (k + 1)))
    (p : Fin (m + 1) × Fin (k + 1)) :
    blockSite m k τ (finProdFinEquiv p) = finProdFinEquiv (KZHolonomy.General.innerPerm τ p) := by
  simp [blockSite, Equiv.permCongr_apply]

/-- **The in-block symmetriser is the symmetriser of the in-block site action.** -/
theorem toEnd_innerSym_pairRep (m k : ℕ) :
    letI := siteAction (d := d) (blockSite m k)
    toEnd R (Fin ((m + 1) * (k + 1)) → Fin d) (KZHolonomy.General.innerSym
        (KZHolonomy.General.pairRep (m := m) (k := k) (permRepN (R := R) (d := d)))) =
      MathlibExt.PermSymm.symm (R := R) (G := Fin (m + 1) → Equiv.Perm (Fin (k + 1)))
        (X := Fin ((m + 1) * (k + 1)) → Fin d) :=
  toEnd_sum_permRepN (blockSite m k)

end QOU.Mass.KohnoAssemblyGL

import BraidKnotOctonion.GhostStrands
import BraidKnotOctonion.QuantumGLWeightsRing
import HeckeTemperleyLieb.Sl3JimboTower
import MathlibExt.PermSymmetriserRank
import MathlibExt.KZHolonomy.BlockStrands
import MathlibExt.KZHolonomy.InnerPerm

/-!
# Jimbo's braiding and the block permutations as operators on tensor space

Operators on `(R^d)^{⊗n}`, realised as functions of colourings, over any commutative ring `R`.

* **`braidEnd_eq_jEnd`**: the braid generator `Ř_a` of `QuantumGLWeightsRing` is the operator
  `jEnd R q qi d a` of `Sl3JimboTower`, for every `d`. Its value at a colouring is a sum over
  the colours of the two sites (`sum_collapse`); only the colouring itself and its swap
  contribute.
* **`endOf_sum_permRepN`**: for a group `G` mapped into the permutations of the sites, the sum of
  the permutation operators is the symmetriser `MathlibExt.PermSymm.symm` of the action
  `g • c = c ∘ ρ(g⁻¹)` on colourings (`siteAction`).
* **`endOf_innerSym_pairRep`**: the sum of the in-block permutations of `m + 1` blocks of `k + 1`
  sites is the symmetriser of the in-block permutations acting through `blockSite`.
* **`onTensor`**: a representation of a group by invertible arrays, read as a representation by
  invertible operators.

Coordinate arrays enter only through `endOf`, the bridge of `QuantumGLWeightsRing`.
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.TensorEmbedGL

open HeckeTemperleyLieb.Sl3JimboTower HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
  QOU.MassTheory.BridgeASl3Tower QOU.SchurWeyl.QuantumGLRing

variable {R : Type*} [CommRing R] (q qi : R) {d m : ℕ}

/-- **The two operator forms of Jimbo's generator agree.** -/
theorem braidEnd_eq_jEnd (a : Fin m) :
    braidEnd (d := d) q qi a = jEnd R q qi d a := by
  have hij : a.castSucc ≠ a.succ := (Fin.castSucc_lt_succ a).ne
  refine LinearMap.ext fun f => funext fun c => ?_
  rw [braidEnd, endOf_apply, jEnd_apply, strandBraid, braidAt,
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

open MathlibExt.PermSymm QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing
  QOU.SchurWeyl.GhostStrands

variable {R : Type*} [CommRing R] {d k : ℕ}

/-- A group acting on the sites acts on colourings: `g • c = c ∘ ρ(g⁻¹)`. -/
@[reducible] def siteAction {G : Type*} [Group G] (ρ : G →* Equiv.Perm (Fin k)) :
    MulAction G (Fin k → Fin d) where
  smul g c := c ∘ ρ g⁻¹
  one_smul c := by funext i; show c (ρ 1⁻¹ i) = c i; simp
  mul_smul g h c := by
    funext i; show c (ρ (g * h)⁻¹ i) = c (ρ h⁻¹ (ρ g⁻¹ i))
    rw [mul_inv_rev, map_mul, Equiv.Perm.mul_apply]

/-- **The permutation operators sum to the symmetriser of the site action.** -/
theorem endOf_sum_permRepN {G : Type*} [Group G] [Fintype G] (ρ : G →* Equiv.Perm (Fin k)) :
    letI := siteAction (d := d) ρ
    endOf R d k (∑ g : G, permRepN (R := R) (d := d) (ρ g)) =
      MathlibExt.PermSymm.symm (R := R) (G := G) (X := Fin k → Fin d) := by
  letI := siteAction (d := d) ρ
  refine LinearMap.ext fun f => funext fun c => ?_
  rw [map_sum, MathlibExt.PermSymm.symm, LinearMap.coeFn_sum, LinearMap.coeFn_sum, Finset.sum_apply,
    Finset.sum_apply, Finset.sum_apply, Finset.sum_apply]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [endOf_perm]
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
theorem endOf_innerSym_pairRep (m k : ℕ) :
    letI := siteAction (d := d) (blockSite m k)
    endOf R d ((m + 1) * (k + 1)) (KZHolonomy.General.innerSym
        (KZHolonomy.General.pairRep (m := m) (k := k) (permRepN (R := R) (d := d)))) =
      MathlibExt.PermSymm.symm (R := R) (G := Fin (m + 1) → Equiv.Perm (Fin (k + 1)))
        (X := Fin ((m + 1) * (k + 1)) → Fin d) :=
  endOf_sum_permRepN (blockSite m k)

/-- An intertwining relation `U (z x) = y U` between arrays holds between the operators. -/
theorem map_smul_mul_eq {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    (φ : A ≃ₐ[R] B) {z : R} {x y u : A} (h : u * (z • x) = y * u) :
    φ u * (z • φ x) = φ y * φ u := by
  rw [← map_smul, ← map_mul, h, map_mul]

section Conj

variable {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] (φ : A ≃ₐ[R] B)
  {z r : R} {x e : A} {b : B} {U : Bˣ}

/-- If `U` carries `z x` to `b` and `x` acts on `e` from the left by `r`, then `b` acts on
`U e U⁻¹` by `z r`. -/
theorem mul_conj_eq_smul (h : ↑U * (z • φ x) = b * ↑U) (hx : x * e = r • e) :
    b * (↑U * φ e * ↑U⁻¹) = (z * r) • (↑U * φ e * ↑U⁻¹) := by
  rw [← mul_assoc, ← mul_assoc, ← h, mul_assoc (U : B), smul_mul_assoc, ← map_mul, hx, map_smul,
    smul_smul, mul_smul_comm, smul_mul_assoc]

/-- The same on the right. -/
theorem conj_mul_eq_smul (h : ↑U * (z • φ x) = b * ↑U) (hx : e * x = r • e) :
    (↑U * φ e * ↑U⁻¹) * b = (z * r) • (↑U * φ e * ↑U⁻¹) := by
  have h' : ↑U⁻¹ * b = (z • φ x) * ↑U⁻¹ := by
    rw [Units.eq_mul_inv_iff_mul_eq, mul_assoc, ← h, Units.inv_mul_cancel_left]
  rw [mul_assoc, h', mul_assoc (U : B), ← mul_assoc (φ e), mul_smul_comm, ← map_mul, hx, map_smul,
    smul_smul, smul_mul_assoc, mul_smul_comm, ← mul_assoc]

end Conj

/-- A representation by invertible arrays on the monomial basis, as operators on `(R^d)^{⊗n}`. -/
noncomputable def onTensor {G : Type*} [Monoid G] {n : ℕ} (θ : G →* (MatW R d n)ˣ) :
    G →* (Module.End R (Tensor R d n))ˣ :=
  (Units.map (endOf R d n : MatW R d n →* Module.End R (Tensor R d n))).comp θ

@[simp] theorem onTensor_val {G : Type*} [Monoid G] {n : ℕ} (θ : G →* (MatW R d n)ˣ) (g : G) :
    (onTensor θ g : Module.End R (Tensor R d n)) = endOf R d n (θ g : MatW R d n) := rfl

end QOU.Mass.KohnoAssemblyGL

import MathlibExt.KZHolonomy.ClusterResidueCommute

/-!
# Strands in blocks, numbered one after the other

`(m+1)(k+1)` strands in `m+1` blocks of `k+1`, numbered block by block (`finProdFinEquiv`); `bk x` is
the block of strand `x` and `ps x` its position in the block. `outerPerm π` moves the blocks by `π`,
`innerPermAt a τ` moves the strands of block `a` by `τ`.

Residues `Ω` and a permutation action `ρ` on `Fin (m+1) × Fin (k+1)` are read on the numbered strands
(`strands`, `strandRep`) and on the strands of one block (`innerRes`, `innerHom`); the 4T relations
and the equivariance are kept. Any ring.
-/

set_option autoImplicit false

namespace KZHolonomy.General

variable {m k : ℕ}

/-- The block of a strand. -/
def bk (x : Fin ((m + 1) * (k + 1))) : Fin (m + 1) := (finProdFinEquiv.symm x).1

/-- The position of a strand in its block. -/
def ps (x : Fin ((m + 1) * (k + 1))) : Fin (k + 1) := (finProdFinEquiv.symm x).2

@[simp] theorem bk_mk (p : Fin (m + 1) × Fin (k + 1)) : bk (finProdFinEquiv p) = p.1 := by
  simp [bk]

@[simp] theorem ps_mk (p : Fin (m + 1) × Fin (k + 1)) : ps (finProdFinEquiv p) = p.2 := by
  simp [ps]

theorem mk_bk_ps (x : Fin ((m + 1) * (k + 1))) : finProdFinEquiv (bk x, ps x) = x :=
  finProdFinEquiv.apply_symm_apply x

theorem ext_bk_ps {x y : Fin ((m + 1) * (k + 1))} (h1 : bk x = bk y) (h2 : ps x = ps y) :
    x = y := by rw [← mk_bk_ps x, ← mk_bk_ps y, h1, h2]

theorem val_eq (x : Fin ((m + 1) * (k + 1))) : (x : ℕ) = ps x + (k + 1) * bk x := by
  conv_lhs => rw [← mk_bk_ps x]
  rfl

theorem bk_mono : Monotone (bk (m := m) (k := k)) := fun x y h => by
  by_contra hc
  have h1 : (bk y : ℕ) + 1 ≤ bk x := Fin.lt_def.1 (not_le.1 hc)
  have h2 : (x : ℕ) ≤ y := h
  rw [val_eq x, val_eq y] at h2
  have h3 := (ps y).2
  have h4 := Nat.mul_le_mul_left (k + 1) h1
  rw [Nat.mul_add_one] at h4
  omega

theorem ps_lt {x y : Fin ((m + 1) * (k + 1))} (hb : bk x = bk y) (h : x < y) : ps x < ps y := by
  have h2 : (x : ℕ) < y := h
  rw [val_eq x, val_eq y, hb] at h2
  exact Fin.lt_def.2 (by omega)

/-- Moving the blocks by `π`. -/
def outerPerm (π : Equiv.Perm (Fin (m + 1))) : Equiv.Perm (Fin ((m + 1) * (k + 1))) :=
  finProdFinEquiv.permCongr (Equiv.prodCongr π (Equiv.refl _))

/-- Moving the strands of block `a` by `τ`. -/
def innerPermAt (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (k + 1))) :
    Equiv.Perm (Fin ((m + 1) * (k + 1))) :=
  finProdFinEquiv.permCongr
    { toFun := fun p => (p.1, if p.1 = a then τ p.2 else p.2)
      invFun := fun p => (p.1, if p.1 = a then τ.symm p.2 else p.2)
      left_inv := by rintro ⟨c, s⟩; by_cases h : c = a <;> simp [h]
      right_inv := by rintro ⟨c, s⟩; by_cases h : c = a <;> simp [h] }

@[simp] theorem bk_outerPerm (π : Equiv.Perm (Fin (m + 1))) (x : Fin ((m + 1) * (k + 1))) :
    bk (outerPerm π x) = π (bk x) := by
  rw [outerPerm, Equiv.permCongr_apply, bk_mk]; rfl

@[simp] theorem ps_outerPerm (π : Equiv.Perm (Fin (m + 1))) (x : Fin ((m + 1) * (k + 1))) :
    ps (outerPerm π x) = ps x := by
  rw [outerPerm, Equiv.permCongr_apply, ps_mk]; rfl

@[simp] theorem bk_innerPermAt (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (k + 1)))
    (x : Fin ((m + 1) * (k + 1))) : bk (innerPermAt a τ x) = bk x := by
  rw [innerPermAt, Equiv.permCongr_apply, bk_mk]; rfl

@[simp] theorem ps_innerPermAt (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (k + 1)))
    (x : Fin ((m + 1) * (k + 1))) : ps (innerPermAt a τ x) = if bk x = a then τ (ps x) else ps x := by
  rw [innerPermAt, Equiv.permCongr_apply, ps_mk]; rfl

variable {A : Type*} [Ring A]

/-- Residues of numbered strands. -/
def strands (Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A) :
    Fin ((m + 1) * (k + 1)) → Fin ((m + 1) * (k + 1)) → A :=
  fun x y => Ω (finProdFinEquiv.symm x) (finProdFinEquiv.symm y)

/-- The action of the permutations of numbered strands. -/
def strandRep (ρ : Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* A) :
    Equiv.Perm (Fin ((m + 1) * (k + 1))) →* A where
  toFun π := ρ (finProdFinEquiv.symm.permCongr π)
  map_one' := by rw [← map_one ρ]; congr 1; ext x <;> simp
  map_mul' π τ := by rw [← map_mul]; congr 1; ext x <;> simp

/-- Permutations of the strands of block `a`. -/
def innerHom (a : Fin (m + 1)) : Equiv.Perm (Fin (k + 1)) →* Equiv.Perm (Fin (m + 1) × Fin (k + 1)) where
  toFun τ := finProdFinEquiv.symm.permCongr (innerPermAt a τ)
  map_one' := by
    ext x : 1
    simp only [innerPermAt, Equiv.permCongr_apply, Equiv.symm_symm, Equiv.symm_apply_apply]
    exact Prod.ext rfl (by simp)
  map_mul' τ τ' := by
    ext x : 1
    simp only [innerPermAt, Equiv.permCongr_apply, Equiv.symm_symm, Equiv.symm_apply_apply,
      Equiv.Perm.mul_apply]
    refine Prod.ext rfl ?_
    by_cases h : x.1 = a <;> simp [h]

theorem innerHom_apply (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (k + 1)))
    (p : Fin (m + 1) × Fin (k + 1)) :
    innerHom a τ p = (p.1, if p.1 = a then τ p.2 else p.2) := by
  show finProdFinEquiv.symm.permCongr (innerPermAt a τ) p = _
  simp only [innerPermAt, Equiv.permCongr_apply, Equiv.symm_symm, Equiv.symm_apply_apply]
  rfl

variable {ρ : Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* A}
  {Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A}

theorem strandRep_outer (π : Equiv.Perm (Fin (m + 1))) :
    strandRep ρ (outerPerm π) = ρ (blockPerm π) := by
  show ρ _ = ρ _
  congr 1
  ext x <;> simp [outerPerm, blockPerm]

theorem strands_fourT (hΩ : PairFourT Ω) : FourT (strands Ω) :=
  (hΩ.comp finProdFinEquiv.symm.injective).fourT

theorem strands_equivariant (hρ : Equivariant ρ Ω) :
    Equivariant (strandRep ρ) (strands Ω) where
  comm π a b := by
    show ρ _ * Ω _ _ = Ω _ _ * ρ _
    rw [hρ.comm]
    simp only [Equiv.permCongr_apply, Equiv.symm_symm, Equiv.apply_symm_apply]

/-- An action of the permutations of the numbered strands, read on `Fin (m+1) × Fin (k+1)`. -/
def pairRep (P : Equiv.Perm (Fin ((m + 1) * (k + 1))) →* A) :
    Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* A where
  toFun π := P (finProdFinEquiv.permCongr π)
  map_one' := (congrArg P (Equiv.ext fun x => finProdFinEquiv.apply_symm_apply x)).trans (map_one P)
  map_mul' π τ := by rw [← map_mul]; congr 1; ext x : 1; simp

theorem strandRep_pairRep (P : Equiv.Perm (Fin ((m + 1) * (k + 1))) →* A) :
    strandRep (pairRep P) = P :=
  MonoidHom.ext fun π => congrArg P (Equiv.ext fun x => by
    simp only [Equiv.permCongr_apply, Equiv.symm_symm, Equiv.apply_symm_apply])

theorem strands_pairRep (P : Equiv.Perm (Fin ((m + 1) * (k + 1))) →* A) (z : A) :
    strands (fun x y => pairRep P (Equiv.swap x y) - z) = fun x y => P (Equiv.swap x y) - z := by
  funext x y
  refine congrArg (· - z) (congrArg P (Equiv.ext fun w => ?_))
  rw [Equiv.permCongr_apply, ← finProdFinEquiv.injective.swap_apply]
  simp only [Equiv.apply_symm_apply]

/-- The collision residue of the blocks, on the numbered strands. -/
theorem clusterSum_strands (Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A) :
    clusterSum bk (strands Ω) = clusterSum Prod.fst Ω := by
  unfold clusterSum
  rw [← finProdFinEquiv.sum_comp]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [← finProdFinEquiv.sum_comp]
  refine Finset.sum_congr rfl fun q _ => ?_
  simp only [bk_mk, strands, Equiv.symm_apply_apply, ne_eq, EmbeddingLike.apply_eq_iff_eq]

/-- The residues of block `a`. -/
def innerRes (Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A) (a : Fin (m + 1)) :
    Fin (k + 1) → Fin (k + 1) → A := fun s t => Ω (a, s) (a, t)

theorem innerRes_fourT (hΩ : PairFourT Ω) (a : Fin (m + 1)) :
    FourT (innerRes Ω a) :=
  (hΩ.comp (Prod.mk_right_injective a)).fourT

theorem innerRes_equivariant (hρ : Equivariant ρ Ω) (a : Fin (m + 1)) :
    Equivariant (ρ.comp (innerHom a)) (innerRes Ω a) where
  comm τ s t := by
    show ρ _ * Ω _ _ = Ω _ _ * ρ _
    rw [hρ.comm, innerHom_apply, innerHom_apply]
    simp

end KZHolonomy.General

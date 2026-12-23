import QOU.Core.SurfaceGluing

/-!
# QOU.Core.SurfaceBlock — three flips that give back the same triangulated surface

`chain` is a sphere made of four triangles `0, 1, 2, 3` in a row: `0` and `3` have two sides glued to each
other, their third sides are glued to `1` and to `2`, and `1`, `2` have two sides in common.

* `chain_isSurf`: this is a closed surface.
* `chain_block`: flip the edge between `0` and `1`, then one between `2` and `0`, then one between `1` and `0`.
  Up to the names of the vertices, the result is `chain` again. The same holds from the other end.

For a 2-bridge word these are the three tetrahedra of one crossing, from one end or the other according to
whether the letter changes.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

namespace Glue

/-- The gluing in which the edge `k` of the triangle `s` is glued by `e s k`. -/
def ofFun {S : Type*} (e : S → Fin 3 → S × Equiv.Perm (Fin 3)) : Glue S (Fin 3) :=
  fun s k s' σ => e s k = (s', σ)

/-- Closed surfaces that glue the same edges are equal. -/
theorem IsSurf.eq_ofFun {S : Type*} {E : Glue S (Fin 3)} (h : IsSurf E)
    {e : S → Fin 3 → S × Equiv.Perm (Fin 3)} (he : ∀ s k, E s k (e s k).1 (e s k).2) :
    E = ofFun e := by
  funext s k s' σ
  refine propext ⟨fun h' => ?_, fun h' => ?_⟩
  · obtain ⟨h1, h2⟩ := h.unique (he s k) h'
    exact Prod.ext h1 h2
  · have := he s k
    rwa [show e s k = (s', σ) from h'] at this

/-- Four triangles in a row. -/
def chainFun (s : Fin 4) (k : Fin 3) : Fin 4 × Equiv.Perm (Fin 3) :=
  if k = 2 then (![1, 0, 3, 2] s, 1) else (![0, 2, 1, 3] s, Equiv.swap 0 1)

@[inherit_doc chainFun]
def chain : Glue (Fin 4) (Fin 3) := ofFun chainFun

/-- The sphere made of four triangles in a row is a closed surface. -/
theorem chain_isSurf : IsSurf chain where
  symm {s k s' σ} h := by
    have key : ∀ s k, chainFun (chainFun s k).1 ((chainFun s k).2 k) = (s, (chainFun s k).2⁻¹) := by
      decide
    have := key s k
    rwa [show chainFun s k = (s', σ) from h] at this
  unique h h' := Prod.mk.inj ((h : chainFun _ _ = _).symm.trans h')
  total s k := ⟨_, _, rfl⟩
  ne {s k s' σ} h := by
    have key : ∀ s k, ((chainFun s k).1, (chainFun s k).2 k) ≠ (s, k) := by decide
    have := key s k
    rwa [show chainFun s k = (s', σ) from h] at this

/-- The two triangles of the flip `j`. The letter `b` says from which end of the row the flips are made. -/
def blockF (b : Bool) (j : Fin 3) : Fin 4 := if b then ![3, 1, 3] j else ![0, 2, 1] j

@[inherit_doc blockF]
def blockG (b : Bool) (j : Fin 3) : Fin 4 := if b then 2 else ![1, 0, 0] j

/-- The names of the vertices after the flip `j`. -/
def blockρ (b : Bool) (j : Fin 3) : Fin 4 → Equiv.Perm (Fin 3) :=
  if b then
    ![![1, Equiv.swap 1 2, Equiv.swap 0 2, 1], ![1, 1, Equiv.swap 0 2, Equiv.swap 0 1],
      ![1, (finRotate 3)⁻¹, Equiv.swap 0 1, Equiv.swap 0 1]] j
  else
    ![![Equiv.swap 0 2, 1, finRotate 3, 1], ![finRotate 3, 1, 1, 1], ![1, 1, Equiv.swap 1 2, 1]] j

section Decide

variable {S : Type*} [DecidableEq S]

instance (e : S → Fin 3 → S × Equiv.Perm (Fin 3)) (s k s' σ) : Decidable (ofFun e s k s' σ) :=
  inferInstanceAs (Decidable (e s k = (s', σ)))

instance (E : Glue S (Fin 3)) [∀ s k s' σ, Decidable (E s k s' σ)] (ρ : S → Equiv.Perm (Fin 3))
    (s k s' σ) : Decidable (E.relab ρ s k s' σ) :=
  inferInstanceAs (Decidable (E _ _ _ _))

instance (f g s : S) (k : Fin 3) : Decidable (Diag f g s k) :=
  inferInstanceAs (Decidable ((s = f ∨ s = g) ∧ k = 2))

instance (E : Glue S (Fin 3)) [∀ s k s' σ, Decidable (E s k s' σ)] (f g : S) (s k s' σ) :
    Decidable (E.flip f g s k s' σ) :=
  inferInstanceAs (Decidable (_ ∨ _))

end Decide

/-- The surfaces after the first, the second and the third flip. -/
def block₁ (b : Bool) : Fin 4 → Fin 3 → Fin 4 × Equiv.Perm (Fin 3) :=
  if b then
    ![![(0, Equiv.swap 0 1), (0, Equiv.swap 0 1), (1, 1)],
      ![(3, Equiv.swap 1 2), (2, (finRotate 3)⁻¹), (0, 1)],
      ![(1, finRotate 3), (3, 1), (3, 1)],
      ![(1, Equiv.swap 1 2), (2, 1), (2, 1)]]
  else
    ![![(2, Equiv.swap 1 2), (1, 1), (1, 1)],
      ![(2, finRotate 3), (0, 1), (0, 1)],
      ![(0, Equiv.swap 1 2), (1, (finRotate 3)⁻¹), (3, 1)],
      ![(3, Equiv.swap 0 1), (3, Equiv.swap 0 1), (2, 1)]]

@[inherit_doc block₁]
def block₂ (b : Bool) : Fin 4 → Fin 3 → Fin 4 × Equiv.Perm (Fin 3) :=
  if b then
    ![![(0, Equiv.swap 0 1), (0, Equiv.swap 0 1), (1, (finRotate 3)⁻¹)],
      ![(3, Equiv.swap 0 1), (0, finRotate 3), (2, 1)],
      ![(3, (finRotate 3)⁻¹), (3, (finRotate 3)⁻¹), (1, 1)],
      ![(2, finRotate 3), (1, Equiv.swap 0 1), (2, finRotate 3)]]
  else
    ![![(1, (finRotate 3)⁻¹), (1, (finRotate 3)⁻¹), (2, 1)],
      ![(0, finRotate 3), (2, Equiv.swap 0 1), (0, finRotate 3)],
      ![(1, Equiv.swap 0 1), (3, Equiv.swap 1 2), (0, 1)],
      ![(3, Equiv.swap 0 1), (3, Equiv.swap 0 1), (2, Equiv.swap 1 2)]]

@[inherit_doc block₁]
def block₃ (b : Bool) : Fin 4 → Fin 3 → Fin 4 × Equiv.Perm (Fin 3) :=
  if b then
    ![![(0, Equiv.swap 0 1), (0, Equiv.swap 0 1), (1, (finRotate 3)⁻¹)],
      ![(2, finRotate 3), (0, finRotate 3), (2, finRotate 3)],
      ![(1, (finRotate 3)⁻¹), (1, (finRotate 3)⁻¹), (3, 1)],
      ![(3, Equiv.swap 0 1), (3, Equiv.swap 0 1), (2, 1)]]
  else
    ![![(0, Equiv.swap 0 1), (0, Equiv.swap 0 1), (1, 1)],
      ![(2, (finRotate 3)⁻¹), (2, (finRotate 3)⁻¹), (0, 1)],
      ![(1, finRotate 3), (3, Equiv.swap 1 2), (1, finRotate 3)],
      ![(3, Equiv.swap 0 1), (3, Equiv.swap 0 1), (2, Equiv.swap 1 2)]]

/-- **Three flips give the same surface again**, from either end. -/
theorem chain_block (b : Bool) :
    (blockF b 0 ≠ blockG b 0 ∧ chain (blockF b 0) 2 (blockG b 0) 1 ∧
      chain.flip (blockF b 0) (blockG b 0) = ofFun (block₁ b)) ∧
    (blockF b 1 ≠ blockG b 1 ∧ (ofFun (block₁ b)).relab (blockρ b 0) (blockF b 1) 2 (blockG b 1) 1 ∧
      ((ofFun (block₁ b)).relab (blockρ b 0)).flip (blockF b 1) (blockG b 1) = ofFun (block₂ b)) ∧
    (blockF b 2 ≠ blockG b 2 ∧ (ofFun (block₂ b)).relab (blockρ b 1) (blockF b 2) 2 (blockG b 2) 1 ∧
      ((ofFun (block₂ b)).relab (blockρ b 1)).flip (blockF b 2) (blockG b 2) = ofFun (block₃ b)) ∧
    (ofFun (block₃ b)).relab (blockρ b 2) = chain := by
  obtain ⟨n1, n2, n3⟩ := (by decide : ∀ b, blockF b 0 ≠ blockG b 0 ∧ blockF b 1 ≠ blockG b 1 ∧
    blockF b 2 ≠ blockG b 2) b
  have d1 : chain (blockF b 0) 2 (blockG b 0) 1 :=
    (by decide : ∀ b, ofFun chainFun (blockF b 0) 2 (blockG b 0) 1) b
  have e1 := (chain_isSurf.flip n1 d1).eq_ofFun ((by decide : ∀ b s k,
    (ofFun chainFun).flip (blockF b 0) (blockG b 0) s k (block₁ b s k).1 (block₁ b s k).2) b)
  have h1 : IsSurf (ofFun (block₁ b)) := e1 ▸ chain_isSurf.flip n1 d1
  have d2 := (by decide : ∀ b, (ofFun (block₁ b)).relab (blockρ b 0) (blockF b 1) 2 (blockG b 1) 1) b
  have e2 := ((h1.relab _).flip n2 d2).eq_ofFun ((by decide : ∀ b s k,
    ((ofFun (block₁ b)).relab (blockρ b 0)).flip (blockF b 1) (blockG b 1) s k (block₂ b s k).1
      (block₂ b s k).2) b)
  have h2 : IsSurf (ofFun (block₂ b)) := e2 ▸ (h1.relab _).flip n2 d2
  have d3 := (by decide : ∀ b, (ofFun (block₂ b)).relab (blockρ b 1) (blockF b 2) 2 (blockG b 2) 1) b
  have e3 := ((h2.relab _).flip n3 d3).eq_ofFun ((by decide : ∀ b s k,
    ((ofFun (block₂ b)).relab (blockρ b 1)).flip (blockF b 2) (blockG b 2) s k (block₃ b s k).1
      (block₃ b s k).2) b)
  have h3 : IsSurf (ofFun (block₃ b)) := e3 ▸ (h2.relab _).flip n3 d3
  exact ⟨⟨n1, d1, e1⟩, ⟨n2, d2, e2⟩, ⟨n3, d3, e3⟩, (h3.relab _).eq_ofFun ((by decide : ∀ b s k,
    (ofFun (block₃ b)).relab (blockρ b 2) s k (chainFun s k).1 (chainFun s k).2) b)⟩

/-! ### A row of crossings

The crossing `i ≥ 1` with the letter `ℓ i` consists of the flips `3 (i - 1)`, `3 (i - 1) + 1`,
`3 (i - 1) + 2`. -/

variable (ℓ : ℕ → Bool)

/-- The two triangles of the flip `k`. -/
def rowF (k : ℕ) : Fin 4 := blockF (ℓ (k / 3 + 1)) (Fin.ofNat 3 k)

@[inherit_doc rowF]
def rowG (k : ℕ) : Fin 4 := blockG (ℓ (k / 3 + 1)) (Fin.ofNat 3 k)

/-- The surface before the flip `k`. -/
def rowE (k : ℕ) : Glue (Fin 4) (Fin 3) :=
  if k % 3 = 0 then ofFun (block₃ (ℓ (k / 3)))
  else if k % 3 = 1 then ofFun (block₁ (ℓ (k / 3 + 1)))
  else ofFun (block₂ (ℓ (k / 3 + 1)))

/-- The names of the vertices before the flip `k`. -/
def rowρ (k : ℕ) : Fin 4 → Equiv.Perm (Fin 3) :=
  if k % 3 = 0 then blockρ (ℓ (k / 3)) 2
  else if k % 3 = 1 then blockρ (ℓ (k / 3 + 1)) 0
  else blockρ (ℓ (k / 3 + 1)) 1

/-- **A row of crossings is a sequence of flips.** -/
theorem row_flip (k : ℕ) : rowF ℓ k ≠ rowG ℓ k ∧
    (rowE ℓ k).relab (rowρ ℓ k) (rowF ℓ k) 2 (rowG ℓ k) 1 ∧
      rowE ℓ (k + 1) = ((rowE ℓ k).relab (rowρ ℓ k)).flip (rowF ℓ k) (rowG ℓ k) := by
  obtain ⟨m, r, hr, rfl⟩ : ∃ m r, r < 3 ∧ k = 3 * m + r :=
    ⟨k / 3, k % 3, Nat.mod_lt _ (by decide), (Nat.div_add_mod k 3).symm⟩
  have hd : (3 * m + r) / 3 = m := by omega
  have hm : (3 * m + r) % 3 = r := by omega
  have hf : Fin.ofNat 3 (3 * m + r) = ⟨r, hr⟩ := Fin.ext hm
  obtain ⟨h1, h2, h3, -⟩ := chain_block (ℓ (m + 1))
  have h4 := (chain_block (ℓ m)).2.2.2
  unfold rowF rowG rowE rowρ
  rw [hd, hm, hf]
  rcases (by omega : r = 0 ∨ r = 1 ∨ r = 2) with rfl | rfl | rfl
  · rw [show (3 * m + 0 + 1) % 3 = 1 by omega, show (3 * m + 0 + 1) / 3 = m by omega, if_pos rfl,
      if_pos rfl, if_neg (by decide), if_pos rfl, h4]
    exact ⟨h1.1, h1.2.1, h1.2.2.symm⟩
  · rw [show (3 * m + 1 + 1) % 3 = 2 by omega, show (3 * m + 1 + 1) / 3 = m by omega,
      if_neg (by decide), if_pos rfl, if_neg (by decide), if_pos rfl, if_neg (by decide),
      if_neg (by decide)]
    exact ⟨h2.1, h2.2.1, h2.2.2.symm⟩
  · rw [show (3 * m + 2 + 1) % 3 = 0 by omega, show (3 * m + 2 + 1) / 3 = m + 1 by omega,
      if_neg (by decide), if_neg (by decide), if_neg (by decide), if_neg (by decide), if_pos rfl]
    exact ⟨h3.1, h3.2.1, h3.2.2.symm⟩

end Glue

end QOU.Core.SimplexGluing

/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTiles
import QOU.Core.GeodesicHermitianMobius

/-!
# QOU.Core.DevelopedTets — the developed tetrahedra of a gluing, and their face crossings

Fix a gluing `G` of `n` ideal tetrahedra with face pairings `pair i k ∈ SL(2, ℂ)`. Tetrahedron
`i` is cut out in `ℍ³` by four face forms `F i k`, placed by `gp i`: it is the set where each
`(gp i)⁻¹* F i k (gp i)⁻¹` is nonnegative. Developing from the tetrahedron `i₀` along face
crossings (`QOU.Core.IdealGluingCycles.Reach`) gives the tiles of the developed space:

* a **tile index** `TetIdx` is a tetrahedron `i` with the holonomy `h` of a walk from `i₀` to
  it, and its **tile** in the frame `Φ ∈ SL(2, ℂ)` is the closed copy `Φ h gp_i · T_i`
  (`tetTile`);
* the **tile across the face** `k` of `(i, h)` is `(partner i k, h · (pair i k)⁻¹)`
  (`tetCross`), and crossing back through the partner face returns (`tetCross_back`);
* two tiles are **glued at `y`** when face crossings through tiles that contain `y` join them
  (`tetRel`).

A change of frame by `A ∈ SL(2, ℂ)` moves every tile and every gluing by the Poincaré extension
of `A` (`mem_tetTile_poincareExt`, `tetRel_poincareExt`): this is how a tile is looked at with
one of its cusps at `∞`. A cusp walk from a corner of a tile is a walk of tiles
(`cuspTet`, `cuspTet_linkCross`), so the tiles round a cusp are tiles of the developed space.
If the face pairings reverse the faces (`FaceStep`, which is milestone P1 for a placed ideal
gluing), a point strictly inside the half-space of a face is not in the tile across it
(`not_mem_tetCross`).

Ring and order arithmetic, with the sign rules of `QOU.Core.GeodesicHermitianMobius`.

-- Ref: [ratcliffe] §11.2 (developing a gluing of polyhedra along its face pairings);
-- [thurston1978] Ch. 4
-/

namespace QOU.Core.DevelopedTets

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.CuspWalk
open QOU.Core.CuspLinkTiles QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm
open QOU.Core.GeodesicHermitianMobius

/-! ## Change of frame -/

section Action

attribute [local instance] mobiusAction

/-- The Poincaré extension of a product is the composite, on `ℍ³`. -/
theorem poincareExt_mul_SL (A B : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    poincareExt (A * B : SL2C) p = poincareExt A (poincareExt B p) := by
  have h := mul_smul A B p
  rwa [smul_def, smul_def, smul_def, mobiusSMul_of_mem hp, mobiusSMul_of_mem hp,
    mobiusSMul_of_mem (poincareExt_mapsTo B.2 hp)] at h

end Action

/-- **Signs of a moved form.** At a point of `ℍ³`, the form `(A B)⁻¹* H (A B)⁻¹` has the sign
of `B⁻¹* H B⁻¹` at `A⁻¹ p`. -/
theorem sign_pullSL_mul (H : HermForm ℝ) (hβ : Horiz H.β) (A B : SL2C) {p : Fin 3 → ℝ}
    (hp : p ∈ upperHalf) :
    (0 < (pullSL H (A * B)⁻¹).eval (emb p) ↔
        0 < (pullSL H B⁻¹).eval (emb (poincareExt (A⁻¹ : SL2C) p))) ∧
      ((pullSL H (A * B)⁻¹).eval (emb p) < 0 ↔
        (pullSL H B⁻¹).eval (emb (poincareExt (A⁻¹ : SL2C) p)) < 0) := by
  have hq := poincareExt_mapsTo (A⁻¹).2 hp
  have hmul : poincareExt ((A * B)⁻¹ : SL2C) p =
      poincareExt (B⁻¹ : SL2C) (poincareExt (A⁻¹ : SL2C) p) := by
    rw [mul_inv_rev]
    exact poincareExt_mul_SL _ _ hp
  refine ⟨?_, ?_⟩
  · rw [← pos_eval_poincareExt_iff H hβ _ hp, ← pos_eval_poincareExt_iff H hβ _ hq, hmul]
  · rw [← neg_eval_poincareExt_iff H hβ _ hp, ← neg_eval_poincareExt_iff H hβ _ hq, hmul]

/-- The nonnegative half-space moves with the frame. -/
theorem nonneg_pullSL_mul (H : HermForm ℝ) (hβ : Horiz H.β) (A B : SL2C) {p : Fin 3 → ℝ}
    (hp : p ∈ upperHalf) :
    0 ≤ (pullSL H (A * B)⁻¹).eval (emb p) ↔
      0 ≤ (pullSL H B⁻¹).eval (emb (poincareExt (A⁻¹ : SL2C) p)) := by
  rw [← not_lt, ← not_lt, (sign_pullSL_mul H hβ A B hp).2]

variable {n : ℕ} (G : Gluing n) (pair : Fin n → Fin 4 → SL2C) (i₀ : Fin n)

/-! ## Tiles and face crossings -/

/-- **The tile indices**: a tetrahedron and the holonomy of a walk of face crossings from
`i₀` to it. -/
abbrev TetIdx := {p : Fin n × SL2C // Reach G pair i₀ p.1 p.2}

variable {G pair i₀}
variable (F : Fin n → Fin 4 → HermForm ℝ) (gp : Fin n → SL2C)

/-- **The tile** `(i, h)` in the frame `Φ`: the closed developed tetrahedron
`Φ h gp_i · T_i`, where each form `(Φ h gp_i)⁻¹* F i k (Φ h gp_i)⁻¹` is nonnegative. -/
def tetTile (Φ : SL2C) (j : TetIdx G pair i₀) : Set (Fin 3 → ℝ) :=
  {p | p ∈ upperHalf ∧ ∀ k, 0 ≤ (pullSL (F j.1.1 k) (Φ * j.1.2 * gp j.1.1)⁻¹).eval (emb p)}

/-- The tile across the face `k`. -/
def tetCross (j : TetIdx G pair i₀) (k : Fin 4) : TetIdx G pair i₀ :=
  ⟨((G.partner j.1.1 k).1, j.1.2 * (pair j.1.1 k)⁻¹), Reach.step k j.2⟩

/-- One face crossing between two tiles that both contain `y`. -/
def tetStep (Φ : SL2C) (y : Fin 3 → ℝ) (j j' : TetIdx G pair i₀) : Prop :=
  y ∈ tetTile F gp Φ j ∧ y ∈ tetTile F gp Φ j' ∧ ∃ k, j' = tetCross j k

/-- **Glued at `y`**: joined by face crossings through tiles that contain `y`. -/
def tetRel (Φ : SL2C) (y : Fin 3 → ℝ) : TetIdx G pair i₀ → TetIdx G pair i₀ → Prop :=
  Relation.EqvGen (tetStep F gp Φ y)

variable {F gp}

/-- **A change of frame moves the tiles.** -/
theorem mem_tetTile_poincareExt (hβ : ∀ i k, Horiz (F i k).β) (A Φ : SL2C)
    (j : TetIdx G pair i₀) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    p ∈ tetTile F gp Φ j ↔ poincareExt (A : SL2C) p ∈ tetTile F gp (A * Φ) j := by
  have hq := poincareExt_mapsTo A.2 hp
  have hback : poincareExt (A⁻¹ : SL2C) (poincareExt (A : SL2C) p) = p :=
    poincareExt_inv_apply A hp
  simp only [tetTile, Set.mem_setOf_eq]
  refine ⟨fun h => ⟨hq, fun k => ?_⟩, fun h => ⟨hp, fun k => ?_⟩⟩
  · rw [mul_assoc, mul_assoc, nonneg_pullSL_mul _ (hβ _ _) A _ hq, hback, ← mul_assoc]
    exact h.2 k
  · have := h.2 k
    rw [mul_assoc, mul_assoc, nonneg_pullSL_mul _ (hβ _ _) A _ hq, hback, ← mul_assoc] at this
    exact this

/-- **A change of frame moves the gluings.** -/
theorem tetRel_poincareExt (hβ : ∀ i k, Horiz (F i k).β) (A Φ : SL2C) {p : Fin 3 → ℝ}
    (hp : p ∈ upperHalf) (j j' : TetIdx G pair i₀) :
    tetRel F gp Φ p j j' ↔ tetRel F gp (A * Φ) (poincareExt (A : SL2C) p) j j' := by
  have hstep : ∀ a b : TetIdx G pair i₀, tetStep F gp Φ p a b ↔
      tetStep F gp (A * Φ) (poincareExt (A : SL2C) p) a b :=
    fun a b => by
      simp only [tetStep, mem_tetTile_poincareExt hβ A Φ _ hp]
  unfold tetRel
  constructor
  · intro h
    induction h with
    | rel a b h => exact Relation.EqvGen.rel _ _ ((hstep a b).1 h)
    | refl => exact Relation.EqvGen.refl _
    | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
    | trans _ _ _ _ _ ih₁ ih₂ => exact Relation.EqvGen.trans _ _ _ ih₁ ih₂
  · intro h
    induction h with
    | rel a b h => exact Relation.EqvGen.rel _ _ ((hstep a b).2 h)
    | refl => exact Relation.EqvGen.refl _
    | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
    | trans _ _ _ _ _ ih₁ ih₂ => exact Relation.EqvGen.trans _ _ _ ih₁ ih₂

/-- **Crossing back.** The tile across the partner face of the tile across `k` is the tile
itself. -/
theorem tetCross_back (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (j : TetIdx G pair i₀) (k : Fin 4) :
    tetCross (tetCross j k) (G.partner j.1.1 k).2 = j := by
  obtain ⟨-, hpi, -, -, -⟩ := hwf
  apply Subtype.ext
  obtain ⟨⟨i, h⟩, hr⟩ := j
  simp only [tetCross]
  have e := hpi i k
  rw [hpp, inv_inv, mul_assoc, inv_mul_cancel, mul_one, e]

/-- **Gluing steps go both ways.** -/
theorem tetStep_symm (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹) (Φ : SL2C)
    {y : Fin 3 → ℝ} {j j' : TetIdx G pair i₀} (h : tetStep F gp Φ y j j') :
    tetStep F gp Φ y j' j := by
  obtain ⟨h1, h2, k, rfl⟩ := h
  exact ⟨h2, h1, _, (tetCross_back hwf hpp j k).symm⟩

/-- **The face pairings reverse the faces** (milestone P1 for a placed ideal gluing): at a point
of `ℍ³`, the form of the partner face, moved by the pairing, is positive exactly where the
form of the face is negative. -/
def FaceStep (G : Gluing n) (pair : Fin n → Fin 4 → SL2C) (F : Fin n → Fin 4 → HermForm ℝ)
    (gp : Fin n → SL2C) : Prop :=
  ∀ i k {p : Fin 3 → ℝ}, p ∈ upperHalf →
    (0 < (pullSL (F (G.partner i k).1 (G.partner i k).2) (gp (G.partner i k).1)⁻¹).eval
        (emb (poincareExt (pair i k : SL2C) p)) ↔
      (pullSL (F i k) (gp i)⁻¹).eval (emb p) < 0)

/-- **A point strictly inside a face's half-space is not in the tile across it.** -/
theorem not_mem_tetCross (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hβ : ∀ i k, Horiz (F i k).β) (hfs : FaceStep G pair F gp) (Φ : SL2C)
    (j : TetIdx G pair i₀) (k : Fin 4) {p : Fin 3 → ℝ}
    (hpos : 0 < (pullSL (F j.1.1 k) (Φ * j.1.2 * gp j.1.1)⁻¹).eval (emb p)) :
    p ∉ tetTile F gp Φ (tetCross j k) := by
  rintro ⟨hp, hk⟩
  obtain ⟨-, hpi, -, -, -⟩ := hwf
  set Ψ : SL2C := Φ * j.1.2 with hΨ
  set q := poincareExt (Ψ⁻¹ : SL2C) p with hqdef
  have hq : q ∈ upperHalf := poincareExt_mapsTo (Ψ⁻¹).2 hp
  -- the face of `j`, seen from the standard position of `T_i`
  have h1 : 0 < (pullSL (F j.1.1 k) (gp j.1.1)⁻¹).eval (emb q) :=
    (sign_pullSL_mul _ (hβ _ _) Ψ _ hp).1.1 hpos
  -- the partner face, seen from the standard position of its tetrahedron
  have h2 := hk (G.partner j.1.1 k).2
  simp only [tetCross] at h2
  have e : Φ * (j.1.2 * (pair j.1.1 k)⁻¹) * gp (G.partner j.1.1 k).1 =
      (Ψ * (pair j.1.1 k)⁻¹) * gp (G.partner j.1.1 k).1 := by simp only [hΨ, mul_assoc]
  rw [e, nonneg_pullSL_mul _ (hβ _ _) _ _ hp] at h2
  have hpq : poincareExt ((Ψ * (pair j.1.1 k)⁻¹)⁻¹ : SL2C) p =
      poincareExt (pair j.1.1 k : SL2C) q := by
    rw [mul_inv_rev, inv_inv]
    exact poincareExt_mul_SL _ _ hp
  rw [hpq] at h2
  -- the face step at the partner face, at the point `pair · q`
  have hq' : poincareExt (pair j.1.1 k : SL2C) q ∈ upperHalf :=
    poincareExt_mapsTo (pair j.1.1 k).2 hq
  have h3 := hfs (G.partner j.1.1 k).1 (G.partner j.1.1 k).2 hq'
  rw [hpi, hpp] at h3
  have hback : poincareExt ((pair j.1.1 k)⁻¹ : SL2C) (poincareExt (pair j.1.1 k : SL2C) q) = q :=
    poincareExt_inv_apply _ hq
  simp only at h3
  rw [hback] at h3
  linarith [h3.1 h1]

/-! ## The tiles round a cusp -/

/-- A cusp walk from the corner of a tile is a walk of tiles. -/
theorem reach_of_cuspReach {c₀ : Fin n × Fin 4} {h₀ : SL2C} (hr : Reach G pair i₀ c₀.1 h₀)
    {c : Fin n × Fin 4} {h : SL2C} (hc : CuspReach G pair c₀ c h) :
    Reach G pair i₀ c.1 (h₀ * h) := by
  induction hc with
  | base => simpa using hr
  | step k _ _ ih => simpa [mul_assoc] using Reach.step k ih

/-- **The tile of a cusp walk**: the link tile `k` round the corner `c₀` of the tile
`(c₀.1, h₀)` is the tile `(k.1, h₀ · k.2)`. -/
def cuspTet {c₀ : Fin n × Fin 4} {h₀ : SL2C} (hr : Reach G pair i₀ c₀.1 h₀)
    (k : LinkIdx G pair c₀) : TetIdx G pair i₀ :=
  ⟨(k.1.1.1, h₀ * k.1.2), reach_of_cuspReach hr k.2⟩

/-- A crossing of link tiles is a crossing of tiles. -/
theorem cuspTet_linkCross {c₀ : Fin n × Fin 4} {h₀ : SL2C} (hr : Reach G pair i₀ c₀.1 h₀)
    (k : LinkIdx G pair c₀) (f : Fin 4) (hf : f ≠ k.1.1.2) :
    cuspTet hr (linkCross k f hf) = tetCross (cuspTet hr k) f := by
  apply Subtype.ext
  simp [cuspTet, linkCross, tetCross, mul_assoc]

end QOU.Core.DevelopedTets

import QOU.Core.CuspLinkAround

/-!
# The weights of a point of the plane in a tile

Each point of the plane is an affine combination of the corners of a tile of the developed cusp link, with
weights `coord W g₀ j z`. They are affine functions of the point, all are at least zero exactly on the tile, and they are
the same when a closed walk moves the tile and the point.

`IsTiledLink` collects what we use about the developed link: the tiles are positively oriented, tiles with a common point are
glued there, and closed walks are translations.

-- Ref: [thurston1978] Ch. 4 (the developing map of a cusp link)
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkCoord

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle QOU.Core.CuspLinkTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkPoint QOU.Core.CuspLinkCuspGroup

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
  (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)

variable (G pair c₀) in
/-- The developed link is a tiling by positively oriented triangles, and closed walks are translations. -/
structure IsTiledLink : Prop where
  wf : G.WellFormed
  pair_partner : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹
  vtx : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) = d • W ((G.partner i k).1, G.perm i k x)
  oriented : ∀ j : LinkIdx G pair c₀, LinkOriented W g₀ j
  inj : ∀ (z : ℂ) (j j' : LinkIdx G pair c₀), z ∈ linkTile W g₀ j → z ∈ linkTile W g₀ j' → linkRel W g₀ z j j'
  shift : ∀ (t : SL2C) (ht : CuspReach G pair c₀ c₀ t) (j : LinkIdx G pair c₀) (k : Fin 4), k ≠ j.1.1.2 →
    linkVertex W g₀ (linkIdxSMul ht j) k = linkVertex W g₀ j k + cuspShift g₀ t

/-- The weight of the point `z` at the corner `k` of the tile `j`. -/
noncomputable def coord (j : LinkIdx G pair c₀) (z : ℂ) (k : Fin 4) : ℝ :=
  if k = j.1.1.2 then 0 else
    cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 - linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
        (z - linkVertex W g₀ j (linkEdge j.1.1.2 k).1) /
      cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 - linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
        (linkVertex W g₀ j k - linkVertex W g₀ j (linkEdge j.1.1.2 k).1)

theorem coord_apex (j : LinkIdx G pair c₀) (z : ℂ) : coord W g₀ j z j.1.1.2 = 0 := if_pos rfl

variable {W g₀}

/-- **The point determines the weights.** -/
theorem coord_linkPoint {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) {x : Fin 4 → ℝ} (hm : x j.1.1.2 = 0)
    (h1 : ∑ k, x k = 1) : coord W g₀ j (linkPoint W g₀ j x) = x := by
  funext k
  obtain rfl | hk := eq_or_ne k j.1.1.2
  · rw [coord_apex, hm]
  · rw [coord, if_neg hk, cross_linkPoint W g₀ hm h1 k hk]
    exact mul_div_cancel_right₀ _ (linkOriented_edge W g₀ ho k hk).ne'

/-- The weights have sum one. -/
theorem sum_coord {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) (z : ℂ) : ∑ k, coord W g₀ j z k = 1 := by
  have hc : ∀ m : Fin 4, linkEdge m (linkCorners m).2.2 = ((linkCorners m).1, (linkCorners m).2.1) ∧
      linkEdge m (linkCorners m).1 = ((linkCorners m).2.1, (linkCorners m).2.2) ∧
      linkEdge m (linkCorners m).2.1 = ((linkCorners m).2.2, (linkCorners m).1) := by decide
  obtain ⟨n1, n2, n3⟩ := linkCorners_ne j.1.1.2
  obtain ⟨h1, h2, h3⟩ := hc j.1.1.2
  have p1 := linkOriented_edge W g₀ ho _ n1
  have p2 := linkOriented_edge W g₀ ho _ n2
  have p3 := linkOriented_edge W g₀ ho _ n3
  rw [sum_link _ _ _ n3, coord_apex, zero_add]
  simp only [h1]
  rw [coord, coord, coord, if_neg n1, if_neg n2, if_neg n3]
  simp only [h1, h2, h3] at p1 p2 p3 ⊢
  generalize linkVertex W g₀ j (linkCorners j.1.1.2).1 = p at *
  generalize linkVertex W g₀ j (linkCorners j.1.1.2).2.1 = q at *
  generalize linkVertex W g₀ j (linkCorners j.1.1.2).2.2 = r at *
  have e2 : cross (p - r) (q - r) = cross (q - p) (r - p) := by simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  have e1 : cross (r - q) (p - q) = cross (q - p) (r - p) := by simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  rw [e1, e2, ← add_div, ← add_div, div_eq_one_iff_eq p3.ne']
  simp only [cross, Complex.sub_re, Complex.sub_im]
  ring

/-- **The point with the weights `coord` is the point itself.** -/
theorem linkPoint_coord {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) (z : ℂ) :
    linkPoint W g₀ j (coord W g₀ j z) = z := by
  have hc : ∀ m : Fin 4, linkEdge m (linkCorners m).2.2 = ((linkCorners m).1, (linkCorners m).2.1) ∧
      linkEdge m (linkCorners m).2.1 = ((linkCorners m).2.2, (linkCorners m).1) := by decide
  obtain ⟨n1, n2, n3⟩ := linkCorners_ne j.1.1.2
  obtain ⟨h1, h3⟩ := hc j.1.1.2
  have p2 := linkOriented_edge W g₀ ho _ n2
  have p3 := linkOriented_edge W g₀ ho _ n3
  rw [linkPoint_eq W g₀ (coord_apex W g₀ j z) (sum_coord ho z) _ n3]
  simp only [h1]
  rw [coord, coord, if_neg n2, if_neg n3]
  simp only [h1, h3] at p2 p3 ⊢
  generalize linkVertex W g₀ j (linkCorners j.1.1.2).1 = p at *
  generalize linkVertex W g₀ j (linkCorners j.1.1.2).2.1 = q at *
  generalize linkVertex W g₀ j (linkCorners j.1.1.2).2.2 = r at *
  have e2 : cross (p - r) (q - r) = cross (q - p) (r - p) := by simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  rw [e2]
  generalize hD : cross (q - p) (r - p) = D at *
  have hD0 : (D : ℂ) ≠ 0 := by exact_mod_cast p3.ne'
  push_cast
  field_simp
  rw [← hD]
  apply Complex.ext <;> simp [cross] <;> ring

/-- The weights are affine functions of the point. -/
theorem coord_line {j : LinkIdx G pair c₀} (z u : ℂ) (s : ℝ) (k : Fin 4) :
    coord W g₀ j (z + s * u) k = coord W g₀ j z k + s * (coord W g₀ j (z + u) k - coord W g₀ j z k) := by
  unfold coord
  split_ifs with h
  · ring
  · rw [← sub_div, ← mul_div_assoc, ← add_div]
    congr 1
    simp only [cross, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
      Complex.ofReal_re, Complex.ofReal_im]
    ring

/-- **The tile is where the weights are at least zero.** -/
theorem mem_linkTile_iff {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) {z : ℂ} :
    z ∈ linkTile W g₀ j ↔ ∀ k, 0 ≤ coord W g₀ j z k := by
  constructor
  · intro hz k
    obtain ⟨x, hx, rfl⟩ := CuspLinkLabel.exists_weight W g₀ ho hz
    rw [coord_linkPoint ho hx.apex hx.sum]
    exact hx.nonneg k
  · intro h
    have := linkPoint_mem W g₀ ho (x := coord W g₀ j z) ⟨h, coord_apex _ _ _ _, sum_coord ho z⟩
    rwa [linkPoint_coord ho] at this

theorem coord_injective {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) {z z' : ℂ}
    (h : coord W g₀ j z = coord W g₀ j z') : z = z' := by
  rw [← linkPoint_coord ho z, h, linkPoint_coord ho]

namespace IsTiledLink

variable (T : IsTiledLink G pair c₀ W g₀)
include T

/-- **A closed walk keeps the weights.** -/
theorem coord_smul {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) (j : LinkIdx G pair c₀) (z : ℂ) :
    coord W g₀ (linkIdxSMul ht j) (z + cuspShift g₀ t) = coord W g₀ j z := by
  have h1 : linkPoint W g₀ (linkIdxSMul ht j) (coord W g₀ j z) = z + cuspShift g₀ t := by
    have h2 : ∑ k, (coord W g₀ j z k : ℂ) = 1 := by exact_mod_cast congrArg Complex.ofReal (sum_coord (T.oriented j) z)
    conv_rhs => rw [← linkPoint_coord (T.oriented j) z, ← one_mul (cuspShift g₀ t), ← h2]
    rw [linkPoint, linkPoint, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    obtain rfl | hk := eq_or_ne k j.1.1.2
    · rw [coord_apex]; simp
    · rw [T.shift t ht j k hk]; ring
  rw [← h1]
  exact coord_linkPoint (T.oriented _) (coord_apex _ _ _ _) (sum_coord (T.oriented j) z)

/-- **On the common side the weights from both tiles are equal.** -/
theorem coord_cross {j : LinkIdx G pair c₀} {k : Fin 4} (hk : k ≠ j.1.1.2) {z : ℂ} (hz : coord W g₀ j z k = 0) (a : Fin 4) :
    coord W g₀ (linkCross j k hk) z (G.perm j.1.1.1 k a) = coord W g₀ j z a := by
  let e := Equiv.ofBijective _ (Finite.injective_iff_bijective.1 (AngledGluing.perm_injective T.wf j.1.1.1 k))
  let y : Fin 4 → ℝ := coord W g₀ j z ∘ e.symm
  have hy : ∀ a, y (G.perm j.1.1.1 k a) = coord W g₀ j z a := fun a => congrArg (coord W g₀ j z) (e.symm_apply_apply a)
  have h1 := linkPoint_cross W g₀ T.wf T.vtx j k hk hz hy
  rw [linkPoint_coord (T.oriented j)] at h1
  rw [← hy, ← h1]
  exact congrFun (coord_linkPoint (T.oriented _) ((hy _).trans (coord_apex _ _ _ _))
    ((e.symm.sum_comp _).trans (sum_coord (T.oriented j) z))) _

/-- **A point strictly inside a tile is in no other tile.** -/
theorem eq_of_pos {j j' : LinkIdx G pair c₀} {z : ℂ} (h : ∀ k, k ≠ j.1.1.2 → 0 < coord W g₀ j z k)
    (h' : z ∈ linkTile W g₀ j') : j' = j := by
  have h0 : ∀ k, 0 ≤ coord W g₀ j z k := fun k => by
    obtain rfl | hk := eq_or_ne k j.1.1.2
    · rw [coord_apex]
    · exact (h k hk).le
  refine eq_of_linkRel_of_pos W g₀ T.wf T.pair_partner T.vtx (T.oriented j) (x := coord W g₀ j z)
    ⟨h0, coord_apex _ _ _ _, sum_coord (T.oriented j) z⟩ h ?_
  rw [linkPoint_coord (T.oriented j)]
  exact T.inj _ _ _ ((mem_linkTile_iff (T.oriented j)).2 h0) h'

/-- Closed walks with the same shift move the tiles in the same way. -/
theorem smul_congr {t t' : SL2C} (ht : CuspReach G pair c₀ c₀ t) (ht' : CuspReach G pair c₀ c₀ t')
    (h : cuspShift g₀ t = cuspShift g₀ t') (j : LinkIdx G pair c₀) : linkIdxSMul ht j = linkIdxSMul ht' j :=
  CuspLinkLabel.eq_of_linkVertex_eq W g₀ T.wf T.pair_partner T.vtx T.oriented T.inj rfl fun k hk => by
    rw [T.shift t ht j k hk, T.shift t' ht' j k hk, h]

/-- A closed walk with shift zero does not move the tiles. -/
theorem smul_eq {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) (h : cuspShift g₀ t = 0) (j : LinkIdx G pair c₀) :
    linkIdxSMul ht j = j :=
  CuspLinkLabel.eq_of_linkVertex_eq W g₀ T.wf T.pair_partner T.vtx T.oriented T.inj rfl fun k hk => by
    rw [T.shift t ht j k hk, h, add_zero]

end IsTiledLink

end QOU.Core.CuspLinkCoord

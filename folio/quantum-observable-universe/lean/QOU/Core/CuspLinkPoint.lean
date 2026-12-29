import QOU.Core.CuspLinkOrient

/-!
# Points of a developed cusp link in barycentric coordinates

A tile `j` of the developed link of a cusp is a triangle whose vertices are the vertices `k ≠ m` of a tetrahedron, where
`m` is the vertex at the cusp. For weights `x` on the four vertices with `x m = 0` and sum one, `linkPoint j x` is the point of
the plane with these weights.

* `cross_linkPoint`: the height of `linkPoint j x` over the side opposite `k` is `x k` times the height of the vertex `k`.
* `linkPoint_injective`: the point determines the weights.
* `linkPoint_cross`: the same point, seen from the tile across a side.
* `eq_of_linkRel_of_pos`, `eq_or_eq_of_linkRel`: a point inside a tile lies in no other glued tile, and a point inside a side
  lies in one other.

-- Ref: [thurston1978] Ch. 4 (the developing map of a cusp link)
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkPoint

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
  (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)

/-- Weights of a point of the link triangle at the vertex `m`. -/
structure IsWeight (m : Fin 4) (x : Fin 4 → ℝ) : Prop where
  nonneg : ∀ k, 0 ≤ x k
  apex : x m = 0
  sum : ∑ k, x k = 1

/-- The point of the tile `j` with the weights `x`. -/
noncomputable def linkPoint (j : LinkIdx G pair c₀) (x : Fin 4 → ℝ) : ℂ := ∑ k, (x k : ℂ) * linkVertex W g₀ j k

/-- **A point of the plane from its heights over the sides of a triangle.** -/
theorem eq_add_heights {p q r y : ℂ} {D : ℝ} (hD : cross (q - p) (r - p) = D) (h0 : D ≠ 0) :
    p + ((cross (p - r) (y - r) / D : ℝ) : ℂ) * (q - p) + ((cross (q - p) (y - p) / D : ℝ) : ℂ) * (r - p) = y := by
  have h1 : (D : ℂ) ≠ 0 := by exact_mod_cast h0
  have e : ∀ a : ℝ, (D : ℂ) * ((a / D : ℝ) : ℂ) = a := fun a => by exact_mod_cast mul_div_cancel₀ a h0
  have key : (D : ℂ) * p + cross (p - r) (y - r) * (q - p) + cross (q - p) (y - p) * (r - p) = D * y := by
    rw [← hD]
    apply Complex.ext <;> simp [cross] <;> ring
  refine mul_left_cancel₀ h1 ?_
  linear_combination key + (q - p) * e (cross (p - r) (y - r)) + (r - p) * e (cross (q - p) (y - p))

/-- A sum over the four vertices, seen from a side of the link of `m`. -/
theorem sum_link : ∀ {R : Type*} [AddCommMonoid R] (f : Fin 4 → R) (m k : Fin 4), k ≠ m →
    ∑ a, f a = f m + (f (linkEdge m k).1 + f (linkEdge m k).2 + f k) := by
  intro R _ f m k hk
  rw [Fin.sum_univ_four]
  fin_cases m <;> fin_cases k <;> simp at hk <;> simp [linkEdge, linkCorners] <;> abel

theorem linkPoint_eq {j : LinkIdx G pair c₀} {x : Fin 4 → ℝ} (hm : x j.1.1.2 = 0) (h1 : ∑ k, x k = 1) (k : Fin 4)
    (hk : k ≠ j.1.1.2) : linkPoint W g₀ j x = linkVertex W g₀ j (linkEdge j.1.1.2 k).1 +
      x (linkEdge j.1.1.2 k).2 * (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 - linkVertex W g₀ j (linkEdge j.1.1.2 k).1) +
      x k * (linkVertex W g₀ j k - linkVertex W g₀ j (linkEdge j.1.1.2 k).1) := by
  rw [sum_link _ _ k hk, hm, zero_add] at h1
  have h2 : (x (linkEdge j.1.1.2 k).1 : ℂ) = 1 - x (linkEdge j.1.1.2 k).2 - x k := by
    have h3 := congrArg (Complex.ofReal) h1
    push_cast at h3
    linear_combination h3
  rw [linkPoint, sum_link _ _ k hk, hm, h2]
  push_cast
  ring

/-- **The height over a side.** -/
theorem cross_linkPoint {j : LinkIdx G pair c₀} {x : Fin 4 → ℝ} (hm : x j.1.1.2 = 0) (h1 : ∑ k, x k = 1) (k : Fin 4)
    (hk : k ≠ j.1.1.2) :
    cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 - linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
      (linkPoint W g₀ j x - linkVertex W g₀ j (linkEdge j.1.1.2 k).1) =
    x k * cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 - linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
      (linkVertex W g₀ j k - linkVertex W g₀ j (linkEdge j.1.1.2 k).1) := by
  rw [linkPoint_eq W g₀ hm h1 k hk]
  generalize linkVertex W g₀ j (linkEdge j.1.1.2 k).1 = a
  generalize linkVertex W g₀ j (linkEdge j.1.1.2 k).2 = b
  generalize linkVertex W g₀ j k = c
  simp only [cross, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
    Complex.ofReal_re, Complex.ofReal_im]
  ring

/-- **The point determines the weights.** -/
theorem linkPoint_injective {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) {x x' : Fin 4 → ℝ}
    (hx : IsWeight j.1.1.2 x) (hx' : IsWeight j.1.1.2 x') (h : linkPoint W g₀ j x = linkPoint W g₀ j x') : x = x' := by
  funext k
  obtain rfl | hk := eq_or_ne k j.1.1.2
  · rw [hx.apex, hx'.apex]
  · have e := cross_linkPoint W g₀ hx.apex hx.sum k hk
    rw [h, cross_linkPoint W g₀ hx'.apex hx'.sum k hk] at e
    exact (mul_right_cancel₀ (linkOriented_edge W g₀ ho k hk).ne' e).symm

theorem linkPoint_mem {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) {x : Fin 4 → ℝ} (hx : IsWeight j.1.1.2 x) :
    linkPoint W g₀ j x ∈ linkTile W g₀ j := by
  have key : ∀ k, k ≠ j.1.1.2 → 0 ≤ cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 -
      linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
      (linkPoint W g₀ j x - linkVertex W g₀ j (linkEdge j.1.1.2 k).1) := fun k hk => by
    rw [cross_linkPoint W g₀ hx.apex hx.sum k hk]
    exact mul_nonneg (hx.nonneg k) (linkOriented_edge W g₀ ho k hk).le
  have hc : ∀ m : Fin 4, linkEdge m (linkCorners m).2.2 = ((linkCorners m).1, (linkCorners m).2.1) ∧
      linkEdge m (linkCorners m).1 = ((linkCorners m).2.1, (linkCorners m).2.2) ∧
      linkEdge m (linkCorners m).2.1 = ((linkCorners m).2.2, (linkCorners m).1) := by decide
  obtain ⟨h1, h2, h3⟩ := hc j.1.1.2
  obtain ⟨n1, n2, n3⟩ := linkCorners_ne j.1.1.2
  have k1 := key _ n3
  have k2 := key _ n1
  have k3 := key _ n2
  rw [h1] at k1
  rw [h2] at k2
  rw [h3] at k3
  exact ⟨k1, k2, k3⟩

/-- A point is not in the tile across a side to which it has positive distance. -/
theorem linkPoint_notMem_cross (hwf : G.WellFormed)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) {x : Fin 4 → ℝ} (hx : IsWeight j.1.1.2 x) (k : Fin 4)
    (hk : k ≠ j.1.1.2) (h0 : 0 < x k) : linkPoint W g₀ j x ∉ linkTile W g₀ (linkCross j k hk) := by
  refine not_mem_linkTile_cross W g₀ hwf j k hk (hpv j.1.1.1 k) ?_
  rw [cross_linkPoint W g₀ hx.apex hx.sum k hk]
  exact mul_pos h0 (linkOriented_edge W g₀ ho k hk)

/-- **The same point from the other side.** -/
theorem linkPoint_cross (hwf : G.WellFormed)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (j : LinkIdx G pair c₀) (k : Fin 4) (hk : k ≠ j.1.1.2) {x y : Fin 4 → ℝ} (hx : x k = 0)
    (hy : ∀ a, y (G.perm j.1.1.1 k a) = x a) : linkPoint W g₀ (linkCross j k hk) y = linkPoint W g₀ j x := by
  have hinj : Function.Injective (G.perm j.1.1.1 k) := fun a b h => by
    rw [← hwf.2.2.2.1 j.1.1.1 k a, ← hwf.2.2.2.1 j.1.1.1 k b, h]
  have hb : Function.Bijective (G.perm j.1.1.1 k) := Finite.injective_iff_bijective.1 hinj
  rw [linkPoint, linkPoint, ← (Equiv.ofBijective _ hb).sum_comp]
  refine Finset.sum_congr rfl fun a _ => ?_
  change (y (G.perm j.1.1.1 k a) : ℂ) * linkVertex W g₀ _ (G.perm j.1.1.1 k a) = _
  rw [hy]
  obtain rfl | ha := eq_or_ne a k
  · rw [hx, Complex.ofReal_zero, zero_mul, zero_mul]
  · obtain ⟨d, hd, hp⟩ := hpv j.1.1.1 k a ha
    rw [linkVertex_cross W g₀ j k hk a hd hp]

/-- **A point strictly inside a tile is glued to that tile alone.** -/
theorem eq_of_linkRel_of_pos (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    {j j' : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) {x : Fin 4 → ℝ} (hx : IsWeight j.1.1.2 x)
    (h0 : ∀ k, k ≠ j.1.1.2 → 0 < x k) (h : linkRel W g₀ (linkPoint W g₀ j x) j j') : j' = j := by
  refine linkRel_eq_of_isolated W g₀ _ j (fun a b hab => ⟨?_, ?_⟩) h
  · rintro rfl
    obtain ⟨-, hb, k, hk, rfl⟩ := hab
    exact linkPoint_notMem_cross W g₀ hwf hpv ho hx k hk (h0 k hk) hb
  · rintro rfl
    obtain ⟨k, hk, e⟩ := linkStep_back W g₀ hwf hpp hab
    exact linkPoint_notMem_cross W g₀ hwf hpv ho hx k hk (h0 k hk) (e ▸ hab.1)

/-- **A point strictly inside a side is glued to the two tiles at that side alone.** -/
theorem eq_or_eq_of_linkRel (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (ho : ∀ j : LinkIdx G pair c₀, LinkOriented W g₀ j)
    {j j' : LinkIdx G pair c₀} {x : Fin 4 → ℝ} (hx : IsWeight j.1.1.2 x) (k : Fin 4) (hk : k ≠ j.1.1.2) (hk0 : x k = 0)
    (h0 : ∀ a, a ≠ j.1.1.2 → a ≠ k → 0 < x a) (h : linkRel W g₀ (linkPoint W g₀ j x) j j') :
    j' = j ∨ j' = linkCross j k hk := by
  have hinj : Function.Injective (G.perm j.1.1.1 k) := fun a b h => by
    rw [← hwf.2.2.2.1 j.1.1.1 k a, ← hwf.2.2.2.1 j.1.1.1 k b, h]
  have hb : Function.Bijective (G.perm j.1.1.1 k) := Finite.injective_iff_bijective.1 hinj
  let e := Equiv.ofBijective _ hb
  let y : Fin 4 → ℝ := x ∘ e.symm
  have hy : ∀ a, y (G.perm j.1.1.1 k a) = x a := fun a => congrArg x (e.symm_apply_apply a)
  have hyw : IsWeight (linkCross j k hk).1.1.2 y :=
    ⟨fun a => hx.nonneg _, (hy _).trans hx.apex, (e.symm.sum_comp x).trans hx.sum⟩
  have hpt := linkPoint_cross W g₀ hwf hpv j k hk hk0 hy
  have hk' : (G.partner j.1.1.1 k).2 ≠ (linkCross j k hk).1.1.2 := by
    rw [← hwf.2.2.1]; exact fun h => hk (hinj h)
  have hback := linkCross_back hwf hpp j k hk hk'
  -- the only side of `j` across which there is a tile at the point
  have s1 : ∀ l (hl : l ≠ j.1.1.2), linkPoint W g₀ j x ∈ linkTile W g₀ (linkCross j l hl) → l = k := fun l hl hm => by
    by_contra hlk
    exact linkPoint_notMem_cross W g₀ hwf hpv (ho j) hx l hl (h0 l hl hlk) hm
  have s2 : ∀ l (hl : l ≠ (linkCross j k hk).1.1.2),
      linkPoint W g₀ j x ∈ linkTile W g₀ (linkCross (linkCross j k hk) l hl) → l = (G.partner j.1.1.1 k).2 :=
    fun l hl hm => by
      by_contra hlk
      rw [← hpt] at hm
      obtain ⟨a, rfl⟩ := hb.2 l
      refine linkPoint_notMem_cross W g₀ hwf hpv (ho _) hyw _ hl ?_ hm
      rw [hy]
      refine h0 a (fun e => hl (by rw [e]; rfl)) fun e => hlk ?_
      rw [e, hwf.2.2.1]
  have step : ∀ a b : LinkIdx G pair c₀, linkStep W g₀ (linkPoint W g₀ j x) a b → (a = j ∨ a = linkCross j k hk) →
      (b = j ∨ b = linkCross j k hk) := by
    rintro a b ⟨-, hb, l, hl, rfl⟩ (rfl | rfl)
    · obtain rfl := s1 l hl hb
      exact .inr rfl
    · obtain rfl := s2 l hl hb
      exact .inl hback
  have back : ∀ a b : LinkIdx G pair c₀, linkStep W g₀ (linkPoint W g₀ j x) a b → linkStep W g₀ (linkPoint W g₀ j x) b a := fun a b h => by
    obtain ⟨k, hk, e⟩ := linkStep_back W g₀ hwf hpp h
    exact ⟨h.2.1, h.1, k, hk, e⟩
  exact (eqvGen_iff_of_step (P := fun a => a = j ∨ a = linkCross j k hk)
    (fun a b hab => ⟨step a b hab, step b a (back a b hab)⟩) h).1 (.inl rfl)

end QOU.Core.CuspLinkPoint

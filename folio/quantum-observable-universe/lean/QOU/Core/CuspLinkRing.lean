/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTiles
import QOU.Core.CuspLinkCycle

/-!
# QOU.Core.CuspLinkRing — the ring of tiles round a vertex of the cusp link

Let `j` be a tile of the developed cusp link, at the corner `(i, m)`, and `x ≠ m` a vertex
of the tetrahedron `i`. The point `v = linkVertex j x` is a vertex of the link, and the tiles
round it are those met by walking round the edge `{m, x}`. With `(x, y) = linkEdge m z`
(so `x, y, z` run round the link of `m` in positive order), take the flag `φ = (i, y, z)`:
`Gluing.next` walks round the edge `{m, x}`, leaving each tetrahedron through the face
opposite its current `y`.

* `ringIdx φ m s`: the tile after `s` steps, at the corner `edgeCorner φ m s` with the edge
  holonomy; `ringIdx_succ`: each is the tile across the face `y` of the one before.
* `ring_linkEdge`: the positive order is kept: `linkEdge m_s z_s = (x_s, y_s)` at every step,
  because each vertex map is odd and reverses the shared edge.
* `ring_center`, `ring_next_vertex`, `ring_tile`: every tile of the ring has the vertex `v` at
  `x_s`; the vertex `z_s` of one tile is the vertex `y_{s+1}` of the next; and tile `s` is the
  triangle `v p_s p_{s+1}` with `p_s` its vertex at `y_s`.
* `ring_closed`: if the walk returns to its corner with trivial holonomy, the ring closes.
* `ring_faces`: each face of a ring tile other than the cusp face leads to a ring tile, or
  (the face opposite `x_s`) to a tile on the far side of the outer edge `p_s p_{s+1}`.

These are the combinatorial inputs of the vertex star
(`QOU.Archimedean.IdealPoincareGlobalStep.cuspLink_star_vertex`). Ring arithmetic and the
combinatorics of the gluing.

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex; developing round an edge)
-/

namespace QOU.Core.CuspLinkRing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.CuspWalk
open QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTiles
open QOU.Core.CuspLinkCycle QOU.Core.PlaneTriangle

set_option maxRecDepth 100000 in
/-- Rotating the positive order of the link of `m`: if `(x, y) = linkEdge m z`, then
`(z, x) = linkEdge m y`. Checked on all cases. -/
theorem linkEdge_rot : ∀ m z x y : Fin 4, z ≠ m → linkEdge m z = (x, y) →
    linkEdge m y = (z, x) := by
  decide

set_option maxRecDepth 100000 in
/-- Every corner `x ≠ m` of the link of `m` starts an edge `linkEdge m z = (x, y)`. -/
theorem linkEdge_exists : ∀ m x : Fin 4, x ≠ m → ∃ y z, z ≠ m ∧ linkEdge m z = (x, y) := by
  decide

set_option maxRecDepth 100000 in
/-- The four corners `m, x, y, z` of `linkEdge m z = (x, y)` exhaust `{0, 1, 2, 3}`. -/
theorem linkEdge_cover : ∀ m z x y f : Fin 4, z ≠ m → linkEdge m z = (x, y) → f ≠ m →
    f = x ∨ f = y ∨ f = z := by
  decide

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}

/-- Crossing equal faces of equal tiles gives equal tiles. -/
theorem linkCross_congr {j j' : LinkIdx G pair c₀} {f f' : Fin 4} (hj : j = j') (hf : f = f')
    (hk : f ≠ j.1.1.2) (hk' : f' ≠ j'.1.1.2) : linkCross j f hk = linkCross j' f' hk' := by
  subst hj hf; rfl

section ring

variable (hwf : G.WellFormed) (φ : Flag n) (m : Fin 4) (hk : m ≠ φ.2.1) (hl : m ≠ φ.2.2)
  {h : SL2C} (hr : CuspReach G pair c₀ (φ.1, m) h)

/-- The tile after `s` steps round the edge of the flag `φ`. -/
def ringIdx (s : ℕ) : LinkIdx G pair c₀ :=
  ⟨(edgeCorner G φ m s, h * cycleHol G (fun x => pair x.1 x.2) φ s),
    cuspReach_edgeCorner hwf φ m hk hl hr s⟩

theorem ringIdx_zero : ringIdx hwf φ m hk hl hr 0 = ⟨((φ.1, m), h), hr⟩ := by
  apply Subtype.ext
  simp [ringIdx, edgeCorner, cycleHol_zero]

theorem ringIdx_corner (s : ℕ) : (ringIdx hwf φ m hk hl hr s).1.1 = edgeCorner G φ m s := rfl

theorem ringIdx_ne (s : ℕ) :
    (G.next^[s] φ).2.1 ≠ (ringIdx hwf φ m hk hl hr s).1.1.2 :=
  (edgeCorner_ne hwf φ m hk hl s).1.symm

/-- **Each tile of the ring is the tile across the face `y` of the one before.** -/
theorem ringIdx_succ (s : ℕ) :
    ringIdx hwf φ m hk hl hr (s + 1) =
      linkCross (ringIdx hwf φ m hk hl hr s) (G.next^[s] φ).2.1 (ringIdx_ne hwf φ m hk hl hr s) := by
  apply Subtype.ext
  have hf := edgeCorner_fst G φ m s
  simp only [ringIdx, linkCross]
  refine Prod.ext ?_ ?_
  · change ((G.partner (G.next^[s] φ).1 (G.next^[s] φ).2.1).1,
      G.perm (G.next^[s] φ).1 (G.next^[s] φ).2.1 (edgeCorner G φ m s).2) = _
    rw [hf]
  · change h * cycleHol G (fun x => pair x.1 x.2) φ (s + 1) = _
    rw [cycleHol_succ, ← mul_assoc]
    simp only [exitFace]
    rw [hf]

/-- The vertex carried along with `m` stays a vertex of the flag's tetrahedron: one step of
the corner `x` is the vertex map of the face crossed. -/
theorem edgeCorner_succ_snd (x : Fin 4) (s : ℕ) :
    (edgeCorner G φ x (s + 1)).2 =
      G.perm (ringIdx hwf φ m hk hl hr s).1.1.1 (G.next^[s] φ).2.1 (edgeCorner G φ x s).2 := by
  change G.perm (G.next^[s] φ).1 _ _ = G.perm (edgeCorner G φ m s).1 _ _
  rw [edgeCorner_fst]

include hwf hk hl in
/-- **The positive order is kept round the ring.** -/
theorem ring_linkEdge {x : Fin 4} (hx : linkEdge m φ.2.2 = (x, φ.2.1)) (s : ℕ) :
    linkEdge (edgeCorner G φ m s).2 (G.next^[s] φ).2.2 =
      ((edgeCorner G φ x s).2, (G.next^[s] φ).2.1) := by
  have hwf' := hwf
  obtain ⟨-, -, -, hinv, hodd⟩ := hwf'
  induction s with
  | zero => exact hx
  | succ s ih =>
    set ψ := G.next^[s] φ with hψ
    have hinj : Function.Injective (G.perm ψ.1 ψ.2.1) := fun a b hab => by
      rw [← hinv ψ.1 ψ.2.1 a, ← hinv ψ.1 ψ.2.1 b, hab]
    have hne := edgeCorner_ne hwf φ m hk hl s
    have hrot := linkEdge_rot _ _ _ _ hne.2.symm ih
    rw [Function.iterate_succ_apply']
    change linkEdge (G.perm ψ.1 ψ.2.1 (edgeCorner G φ m s).2) (G.perm ψ.1 ψ.2.1 ψ.2.1) =
      (G.perm ψ.1 ψ.2.1 (edgeCorner G φ x s).2, G.perm ψ.1 ψ.2.1 ψ.2.2)
    rw [linkEdge_odd _ hinj (hodd ψ.1 ψ.2.1) (edgeCorner G φ m s).2 ψ.2.1 hne.1, hrot]

variable (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)
  (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
    d • W ((G.partner i k).1, G.perm i k x))

include hwf hk hl in
/-- The corners `x_s`, `y_s`, `z_s` of a ring tile are distinct and off `m_s`. -/
theorem ring_ne {x : Fin 4} (hx : linkEdge m φ.2.2 = (x, φ.2.1)) (s : ℕ) :
    (edgeCorner G φ x s).2 ≠ (G.next^[s] φ).2.1 ∧
      (G.next^[s] φ).2.2 ≠ (G.next^[s] φ).2.1 := by
  have hne := edgeCorner_ne hwf φ m hk hl s
  obtain ⟨-, -, -, h4, h5⟩ := linkEdge_ne _ _ hne.2
  rw [ring_linkEdge hwf φ m hk hl hx s] at h4 h5
  exact ⟨h5, Ne.symm h4⟩

include hpv in
/-- **Every tile of the ring has the centre at its vertex `x_s`.** -/
theorem ring_center {x : Fin 4} (hx : linkEdge m φ.2.2 = (x, φ.2.1)) (s : ℕ) :
    linkVertex W g₀ (ringIdx hwf φ m hk hl hr s) (edgeCorner G φ x s).2 =
      linkVertex W g₀ (ringIdx hwf φ m hk hl hr 0) x := by
  induction s with
  | zero => rfl
  | succ s ih =>
    rw [ringIdx_succ, edgeCorner_succ_snd hwf φ m hk hl hr]
    obtain ⟨d, hd, hp⟩ := hpv (ringIdx hwf φ m hk hl hr s).1.1.1 (G.next^[s] φ).2.1
      (edgeCorner G φ x s).2 (ring_ne hwf φ m hk hl hx s).1
    rw [linkVertex_cross W g₀ _ _ _ _ hd hp, ih]

include hpv in
/-- **Consecutive tiles share an outer vertex**: `z_s` of tile `s` is `y_{s+1}` of tile
`s + 1`. -/
theorem ring_next_vertex {x : Fin 4} (hx : linkEdge m φ.2.2 = (x, φ.2.1)) (s : ℕ) :
    linkVertex W g₀ (ringIdx hwf φ m hk hl hr (s + 1)) (G.next^[s + 1] φ).2.1 =
      linkVertex W g₀ (ringIdx hwf φ m hk hl hr s) (G.next^[s] φ).2.2 := by
  rw [ringIdx_succ]
  have e : (G.next^[s + 1] φ).2.1 =
      G.perm (ringIdx hwf φ m hk hl hr s).1.1.1 (G.next^[s] φ).2.1 (G.next^[s] φ).2.2 := by
    rw [Function.iterate_succ_apply']
    change G.perm (G.next^[s] φ).1 _ _ = G.perm (edgeCorner G φ m s).1 _ _
    rw [edgeCorner_fst]
  rw [e]
  obtain ⟨d, hd, hp⟩ := hpv (ringIdx hwf φ m hk hl hr s).1.1.1 (G.next^[s] φ).2.1
    (G.next^[s] φ).2.2 (ring_ne hwf φ m hk hl hx s).2
  exact linkVertex_cross W g₀ _ _ _ _ hd hp

include hpv in
/-- **Tile `s` of the ring is the triangle `v p_s p_{s+1}`**, `v` the centre and `p_s` the
vertex of tile `s` at `y_s`. -/
theorem ring_tile {x : Fin 4} (hx : linkEdge m φ.2.2 = (x, φ.2.1)) (s : ℕ) :
    linkTile W g₀ (ringIdx hwf φ m hk hl hr s) =
      tri (linkVertex W g₀ (ringIdx hwf φ m hk hl hr 0) x)
        (linkVertex W g₀ (ringIdx hwf φ m hk hl hr s) (G.next^[s] φ).2.1)
        (linkVertex W g₀ (ringIdx hwf φ m hk hl hr (s + 1)) (G.next^[s + 1] φ).2.1) := by
  rw [linkTile_eq_edge W g₀ _ (G.next^[s] φ).2.2 (edgeCorner_ne hwf φ m hk hl s).2.symm]
  change tri (linkVertex W g₀ _ (linkEdge (edgeCorner G φ m s).2 _).1)
    (linkVertex W g₀ _ (linkEdge (edgeCorner G φ m s).2 _).2) _ = _
  rw [ring_linkEdge hwf φ m hk hl hx s, ring_center hwf φ m hk hl hr W g₀ hpv hx s,
    ring_next_vertex hwf φ m hk hl hr W g₀ hpv hx s]

/-- **The ring closes** when the walk returns to its corner with trivial holonomy. -/
theorem ring_closed {N : ℕ} (hc : edgeCorner G φ m N = (φ.1, m))
    (hhol : cycleHol G (fun x => pair x.1 x.2) φ N = 1) :
    ringIdx hwf φ m hk hl hr N = ringIdx hwf φ m hk hl hr 0 := by
  apply Subtype.ext
  simp only [ringIdx, hc, hhol, cycleHol_zero]
  rfl

include hpv in
/-- **Every face of a ring tile leads round the ring or outwards.** Each face of tile `s`
other than the cusp face leads to a ring tile, except the face opposite `x_s`, whose tile
lies on the far side of the outer edge `p_s p_{s+1}`. -/
theorem ring_faces (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    {x : Fin 4} (hx : linkEdge m φ.2.2 = (x, φ.2.1)) {N : ℕ} (hN0 : 0 < N)
    (hN : G.next^[N] φ = φ)
    (hjN : ringIdx hwf φ m hk hl hr N = ringIdx hwf φ m hk hl hr 0) :
    ∀ s < N, ∀ f (hf : f ≠ (ringIdx hwf φ m hk hl hr s).1.1.2),
      (∃ s' < N, linkCross (ringIdx hwf φ m hk hl hr s) f hf = ringIdx hwf φ m hk hl hr s') ∨
        ∀ y, 0 < cross (linkVertex W g₀ (ringIdx hwf φ m hk hl hr (s + 1)) (G.next^[s + 1] φ).2.1 -
            linkVertex W g₀ (ringIdx hwf φ m hk hl hr s) (G.next^[s] φ).2.1)
          (y - linkVertex W g₀ (ringIdx hwf φ m hk hl hr s) (G.next^[s] φ).2.1) →
          y ∉ linkTile W g₀ (linkCross (ringIdx hwf φ m hk hl hr s) f hf) := by
  intro s hs f hf
  have hwf' := hwf
  obtain ⟨-, -, hopp, -, -⟩ := hwf'
  set R := ringIdx hwf φ m hk hl hr with hR
  have hne := edgeCorner_ne hwf φ m hk hl s
  have hE := ring_linkEdge hwf φ m hk hl hx s
  rcases linkEdge_cover _ _ _ _ f hne.2.symm hE hf with hfx | hfy | hfz
  · -- the face opposite `x_s`: outwards
    right
    intro y hy
    subst hfx
    have hrot := linkEdge_rot _ _ _ _ hne.1.symm (linkEdge_rot _ _ _ _ hne.2.symm hE)
    apply not_mem_linkTile_cross W g₀ hwf (R s) _ hf (hpv (R s).1.1.1 _)
    change 0 < cross (linkVertex W g₀ (R s) (linkEdge (edgeCorner G φ m s).2 _).2 -
      linkVertex W g₀ (R s) (linkEdge (edgeCorner G φ m s).2 _).1)
      (y - linkVertex W g₀ (R s) (linkEdge (edgeCorner G φ m s).2 _).1)
    rw [hrot]
    rwa [← ring_next_vertex hwf φ m hk hl hr W g₀ hpv hx s]
  · -- the face `y_s`: the next tile
    left
    have e : linkCross (R s) f hf = R (s + 1) := by
      exact (linkCross_congr rfl hfy hf (ringIdx_ne hwf φ m hk hl hr s)).trans
        (ringIdx_succ hwf φ m hk hl hr s).symm
    rcases Nat.lt_or_ge (s + 1) N with h1 | h1
    · exact ⟨s + 1, h1, e⟩
    · have : s + 1 = N := by omega
      rw [this, hjN] at e
      exact ⟨0, hN0, e⟩
  · -- the face `z_s`: the tile before
    left
    -- the tile before, `s'`, with `s' + 1 = s` or `s' + 1 = N`
    obtain ⟨s', hs', hstep⟩ : ∃ s' < N, R s = R (s' + 1) ∧
        (G.next^[s] φ).2.2 = (G.next^[s' + 1] φ).2.2 := by
      rcases Nat.eq_zero_or_pos s with h0 | h0
      · subst h0
        refine ⟨N - 1, by omega, ?_, ?_⟩
        · rw [Nat.sub_add_cancel hN0, hjN]
        · rw [Nat.sub_add_cancel hN0, hN]; rfl
      · exact ⟨s - 1, by omega, by rw [Nat.sub_add_cancel h0], by rw [Nat.sub_add_cancel h0]⟩
    refine ⟨s', hs', ?_⟩
    have hz : (G.next^[s' + 1] φ).2.2 = (G.partner (R s').1.1.1 (G.next^[s'] φ).2.1).2 := by
      rw [Function.iterate_succ_apply']
      change G.perm (G.next^[s'] φ).1 _ _ = (G.partner (edgeCorner G φ m s').1 _).2
      rw [edgeCorner_fst, hopp]
    have hk' : (G.partner (R s').1.1.1 (G.next^[s'] φ).2.1).2 ≠
        (linkCross (R s') (G.next^[s'] φ).2.1 (ringIdx_ne hwf φ m hk hl hr s')).1.1.2 := by
      rw [← hz, ← ringIdx_succ, ← hR, ← hstep.1, ← hstep.2, ← hfz]; exact hf
    refine Eq.trans ?_ (linkCross_back hwf hpp (R s') _ (ringIdx_ne hwf φ m hk hl hr s') hk')
    exact linkCross_congr (hstep.1.trans (ringIdx_succ hwf φ m hk hl hr s'))
      (hfz.trans (hstep.2.trans hz)) _ _

end ring

end QOU.Core.CuspLinkRing

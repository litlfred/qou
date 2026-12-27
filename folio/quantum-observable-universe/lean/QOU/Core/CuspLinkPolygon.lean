import QOU.Core.CuspLinkPoint

/-!
# The polygon of a simple curve in a developed cusp link

A curve in the link of a cusp crosses the tiles `J 0, J 1, …` of the developed link. In the tile `J i` it runs straight from
the point with weights `e i`, inside the side `kin i`, to the point with weights `w i`, inside the side `kout i`. After `N`
tiles it repeats, moved by a translation `τ ≠ 0`, and segments in the same triangle of the link are disjoint (`TileCurve`).
If the tiles do not overlap, the polygon with vertices `P i` does not meet itself (`TileCurve.adjacent`,
`TileCurve.disjoint`).

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.2, 2.4.
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkPolygon

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkPoint

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
  (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)

/-- The weights of a point strictly inside the side `k` of the link of `m`. -/
structure IsSideWeight (m k : Fin 4) (x : Fin 4 → ℝ) : Prop extends IsWeight m x where
  zero : x k = 0
  pos : ∀ a, a ≠ m → a ≠ k → 0 < x a

/-- A simple periodic curve through the tiles of a developed cusp link. -/
structure TileCurve (N : ℕ) (τ : ℂ) where
  J : ℕ → LinkIdx G pair c₀
  kin : ℕ → Fin 4
  kout : ℕ → Fin 4
  e : ℕ → Fin 4 → ℝ
  w : ℕ → Fin 4 → ℝ
  N_pos : 0 < N
  τ_ne : τ ≠ 0
  kin_ne : ∀ i, kin i ≠ (J i).1.1.2
  kout_ne : ∀ i, kout i ≠ (J i).1.1.2
  ne : ∀ i, kin i ≠ kout i
  hJ : ∀ i, J (i + 1) = linkCross (J i) (kout i) (kout_ne i)
  hkin : ∀ i, kin (i + 1) = (G.partner (J i).1.1.1 (kout i)).2
  he : ∀ i, IsSideWeight (J i).1.1.2 (kin i) (e i)
  hw : ∀ i, IsSideWeight (J i).1.1.2 (kout i) (w i)
  hew : ∀ i a, e (i + 1) (G.perm (J i).1.1.1 (kout i) a) = w i a
  e_per : ∀ i, e (i + N) = e i
  w_per : ∀ i, w (i + N) = w i
  kout_per : ∀ i, kout (i + N) = kout i
  J_per : ∀ i x, IsWeight (J i).1.1.2 x → linkPoint W g₀ (J (i + N)) x = linkPoint W g₀ (J i) x + τ
  corner_per : ∀ i, (J (i + N)).1.1 = (J i).1.1
  simple : ∀ i k, i < N → k < N → i ≠ k → (J i).1.1 = (J k).1.1 → Disjoint (segment ℝ (e i) (w i)) (segment ℝ (e k) (w k))

namespace TileCurve

variable {W g₀} {N : ℕ} {τ : ℂ} (C : TileCurve (G := G) (pair := pair) (c₀ := c₀) W g₀ N τ)

/-- The vertices of the polygon. -/
noncomputable def P (i : ℕ) : ℂ := linkPoint W g₀ (C.J i) (C.w i)

theorem isWeight_of_mem {m : Fin 4} {x y z : Fin 4 → ℝ} (hx : IsWeight m x) (hy : IsWeight m y)
    (hz : z ∈ segment ℝ x y) : IsWeight m z := by
  obtain ⟨a, b, ha, hb, hab, rfl⟩ := hz
  refine ⟨fun k => ?_, ?_, ?_⟩
  · have := hx.nonneg k
    have := hy.nonneg k
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    positivity
  · simp [hx.apex, hy.apex]
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib, ← Finset.mul_sum, hx.sum, hy.sum,
      mul_one, hab]

theorem linkPoint_segment (j : LinkIdx G pair c₀) (x y : Fin 4 → ℝ) :
    segment ℝ (linkPoint W g₀ j x) (linkPoint W g₀ j y) = linkPoint W g₀ j '' segment ℝ x y := by
  have e : ∀ a b : ℝ, linkPoint W g₀ j (a • x + b • y) = a • linkPoint W g₀ j x + b • linkPoint W g₀ j y := fun a b => by
    simp only [linkPoint, Finset.smul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Complex.ofReal_add, Complex.ofReal_mul, Complex.real_smul]
    ring
  ext z
  constructor
  · rintro ⟨a, b, ha, hb, hab, rfl⟩
    exact ⟨_, ⟨a, b, ha, hb, hab, rfl⟩, e a b⟩
  · rintro ⟨_, ⟨a, b, ha, hb, hab, rfl⟩, rfl⟩
    exact ⟨a, b, ha, hb, hab, (e a b).symm⟩

variable (hwf : G.WellFormed)
  (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
    d • W ((G.partner i k).1, G.perm i k x))

include hwf hpv in
/-- The curve enters a tile where it left the last one. -/
theorem P_eq (i : ℕ) : C.P i = linkPoint W g₀ (C.J (i + 1)) (C.e (i + 1)) := by
  rw [P, C.hJ, linkPoint_cross W g₀ hwf hpv _ _ (C.kout_ne i) (C.hw i).zero (C.hew i)]

include hwf hpv in
theorem side_eq (i : ℕ) : segment ℝ (C.P i) (C.P (i + 1)) =
    linkPoint W g₀ (C.J (i + 1)) '' segment ℝ (C.e (i + 1)) (C.w (i + 1)) := by
  rw [C.P_eq hwf hpv, P, linkPoint_segment]

theorem P_per (i : ℕ) : C.P (i + N) = C.P i + τ := by rw [P, C.w_per, C.J_per _ _ (C.hw i).toIsWeight]; rfl

theorem per_mul (i m : ℕ) : C.e (i + m * N) = C.e i ∧ C.w (i + m * N) = C.w i ∧ (C.J (i + m * N)).1.1 = (C.J i).1.1 ∧
    ∀ x, IsWeight (C.J i).1.1.2 x → linkPoint W g₀ (C.J (i + m * N)) x = linkPoint W g₀ (C.J i) x + m * τ := by
  induction m with
  | zero => simp
  | succ m ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    rw [show i + (m + 1) * N = i + m * N + N by ring]
    refine ⟨(C.e_per _).trans h1, (C.w_per _).trans h2, (C.corner_per _).trans h3, fun x hx => ?_⟩
    rw [C.J_per _ _ (by rw [h3]; exact hx), h4 x hx]
    push_cast
    ring

variable (ho : ∀ j : LinkIdx G pair c₀, LinkOriented W g₀ j)

include ho in
/-- **Two segments in the same tile do not meet.** -/
theorem false_of_same_tile {a b : ℕ} (hab : a < b) (hJ : C.J a = C.J b) {x x' : Fin 4 → ℝ}
    (hx : x ∈ segment ℝ (C.e a) (C.w a)) (hx' : x' ∈ segment ℝ (C.e b) (C.w b))
    (h : linkPoint W g₀ (C.J a) x = linkPoint W g₀ (C.J b) x') : False := by
  obtain hm | hm := eq_or_ne (a % N) (b % N)
  · -- the same segment, moved
    obtain ⟨m, hm⟩ : ∃ m, b = a + m * N := by
      obtain ⟨m, hm⟩ := (Nat.modEq_iff_dvd' hab.le).1 hm
      exact ⟨m, by rw [Nat.mul_comm, ← hm]; omega⟩
    have h1 := (C.per_mul a m).2.2.2 x (isWeight_of_mem (C.he a).toIsWeight (C.hw a).toIsWeight hx)
    rw [← hm, ← hJ] at h1
    have h2 : (m : ℂ) * τ = 0 := by linear_combination -h1
    obtain h3 | h3 := mul_eq_zero.1 h2
    · rw [Nat.cast_eq_zero] at h3
      subst h3
      omega
    · exact C.τ_ne h3
  · -- two segments of the simple curve
    have r : ∀ a, C.e a = C.e (a % N) ∧ C.w a = C.w (a % N) ∧ (C.J a).1.1 = (C.J (a % N)).1.1 := fun a => by
      obtain ⟨h1, h2, h3, -⟩ := C.per_mul (a % N) (a / N)
      rw [Nat.mod_add_div'] at h1 h2 h3
      exact ⟨h1, h2, h3⟩
    have hwx := isWeight_of_mem (C.he a).toIsWeight (C.hw a).toIsWeight hx
    have hwx' := isWeight_of_mem (C.he b).toIsWeight (C.hw b).toIsWeight hx'
    rw [← hJ] at h hwx'
    obtain rfl := linkPoint_injective W g₀ (ho _) hwx hwx' h
    have hd := C.simple _ _ (Nat.mod_lt a C.N_pos) (Nat.mod_lt b C.N_pos) hm
      (by rw [← (r a).2.2, ← (r b).2.2, hJ])
    rw [← (r a).1, ← (r a).2.1, ← (r b).1, ← (r b).2.1] at hd
    exact Set.disjoint_left.1 hd hx hx'

variable (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
  (hinj : ∀ (z : ℂ) (j j' : LinkIdx G pair c₀), z ∈ linkTile W g₀ j → z ∈ linkTile W g₀ j' → linkRel W g₀ z j j')

include hwf hpv ho hpp hinj in
/-- **Two sides of the polygon meet only if they are neighbours, and then at the common vertex.** -/
theorem eq_of_meet {a b : ℕ} (hab : a < b) {x x' : Fin 4 → ℝ}
    (hx : x ∈ segment ℝ (C.e (a + 1)) (C.w (a + 1))) (hx' : x' ∈ segment ℝ (C.e (b + 1)) (C.w (b + 1)))
    (h : linkPoint W g₀ (C.J (a + 1)) x = linkPoint W g₀ (C.J (b + 1)) x') : b = a + 1 ∧ x = C.w (a + 1) := by
  have hwx := isWeight_of_mem (C.he (a + 1)).toIsWeight (C.hw (a + 1)).toIsWeight hx
  have hwx' := isWeight_of_mem (C.he (b + 1)).toIsWeight (C.hw (b + 1)).toIsWeight hx'
  have hrel := hinj _ _ _ (linkPoint_mem W g₀ (ho _) hwx) (h ▸ linkPoint_mem W g₀ (ho _) hwx')
  have hsame : C.J (b + 1) ≠ C.J (a + 1) := fun e =>
    C.false_of_same_tile ho (Nat.succ_lt_succ hab) e.symm hx hx' h
  obtain ⟨s, t, hs, ht, hst, rfl⟩ := id hx
  obtain rfl | hs0 := hs.eq_or_lt
  · -- the point where the curve leaves the tile
    obtain rfl : t = 1 := by linarith
    rw [zero_smul, one_smul, zero_add] at hrel h ⊢
    obtain h1 | h1 := eq_or_eq_of_linkRel W g₀ hwf hpp hpv ho (C.hw (a + 1)).toIsWeight _ (C.kout_ne (a + 1))
      (C.hw (a + 1)).zero (C.hw (a + 1)).pos hrel
    · exact absurd h1 hsame
    · rw [← C.hJ] at h1
      refine ⟨?_, rfl⟩
      by_contra hne
      have h2 : a + 1 + 1 < b + 1 := by omega
      refine C.false_of_same_tile ho h2 h1.symm (left_mem_segment ℝ _ _) hx' ?_
      rw [← C.P_eq hwf hpv, P, h]
  · obtain rfl | ht0 := ht.eq_or_lt
    · -- the point where the curve enters the tile
      obtain rfl : s = 1 := by linarith
      rw [zero_smul, one_smul, add_zero] at hrel h
      obtain h1 | h1 := eq_or_eq_of_linkRel W g₀ hwf hpp hpv ho (C.he (a + 1)).toIsWeight _ (C.kin_ne (a + 1))
        (C.he (a + 1)).zero (C.he (a + 1)).pos hrel
      · exact absurd h1 hsame
      · have h2 : linkCross (C.J (a + 1)) (C.kin (a + 1)) (C.kin_ne (a + 1)) = C.J a := by
          have hk' : (G.partner (C.J a).1.1.1 (C.kout a)).2 ≠
              (linkCross (C.J a) (C.kout a) (C.kout_ne a)).1.1.2 := by
            rw [← C.hJ, ← C.hkin]; exact C.kin_ne _
          rw [← linkCross_back hwf hpp (C.J a) (C.kout a) (C.kout_ne a) hk']
          have hc : ∀ {j j' : LinkIdx G pair c₀} {k k' : Fin 4} (hk : k ≠ j.1.1.2) (hk' : k' ≠ j'.1.1.2), j = j' → k = k' →
              linkCross j k hk = linkCross j' k' hk' := by rintro j _ k _ _ _ rfl rfl; rfl
          exact hc _ _ (C.hJ a) (C.hkin a)
        rw [h2] at h1
        exact (C.false_of_same_tile ho (by omega : a < b + 1) h1.symm (right_mem_segment ℝ _ _) hx'
          (by rw [← h, ← C.P_eq hwf hpv, P])).elim
    · -- a point inside the tile
      refine absurd (eq_of_linkRel_of_pos W g₀ hwf hpp hpv (ho _) hwx (fun k hk => ?_) hrel) hsame
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      obtain h1 | h1 := eq_or_ne k (C.kin (a + 1))
      · have h2 := (C.hw (a + 1)).pos k hk (h1 ▸ C.ne (a + 1))
        have h3 := (C.he (a + 1)).nonneg k
        positivity
      · have h2 := (C.he (a + 1)).pos k hk h1
        have h3 := (C.hw (a + 1)).nonneg k
        positivity

include hwf hpv ho in
theorem P_ne (i : ℕ) : C.P i ≠ C.P (i + 1) := fun h => by
  rw [C.P_eq hwf hpv, P] at h
  have h1 := linkPoint_injective W g₀ (ho _) (C.he (i + 1)).toIsWeight (C.hw (i + 1)).toIsWeight h
  have h2 := (C.he (i + 1)).pos _ (C.kout_ne (i + 1)) (C.ne (i + 1)).symm
  rw [h1, (C.hw (i + 1)).zero] at h2
  exact lt_irrefl _ h2

include hwf hpv ho hpp hinj in
/-- **Neighbouring sides meet at their common vertex alone.** -/
theorem adjacent (i : ℕ) : segment ℝ (C.P i) (C.P (i + 1)) ∩ segment ℝ (C.P (i + 1)) (C.P (i + 2)) ⊆ {C.P (i + 1)} := by
  rw [C.side_eq hwf hpv i, C.side_eq hwf hpv (i + 1)]
  rintro _ ⟨⟨x, hx, rfl⟩, ⟨x', hx', h⟩⟩
  rw [(C.eq_of_meet hwf hpv ho hpp hinj (Nat.lt_succ_self i) hx hx' h.symm).2]
  rfl

include hwf hpv ho hpp hinj in
/-- **Other sides are disjoint.** -/
theorem disjoint (i k : ℕ) (hik : i + 2 ≤ k) :
    Disjoint (segment ℝ (C.P i) (C.P (i + 1))) (segment ℝ (C.P k) (C.P (k + 1))) := by
  rw [C.side_eq hwf hpv i, C.side_eq hwf hpv k, Set.disjoint_left]
  rintro _ ⟨x, hx, rfl⟩ ⟨x', hx', h⟩
  have := (C.eq_of_meet hwf hpv ho hpp hinj (by omega : i < k) hx hx' h.symm).1
  omega

/-- The side through which the curve leaves the tile `i`, as a vector with the tile on its left. -/
noncomputable def E (i : ℕ) : ℂ := linkVertex W g₀ (C.J i) (linkEdge (C.J i).1.1.2 (C.kout i)).2 -
  linkVertex W g₀ (C.J i) (linkEdge (C.J i).1.1.2 (C.kout i)).1

include ho in
/-- The curve leaves the tile through this side, from the left to the right. -/
theorem cross_leave (hwf : G.WellFormed)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x)) (i : ℕ) : cross (C.E (i + 1)) (C.P (i + 1) - C.P i) < 0 := by
  have a1 := cross_linkPoint W g₀ (C.hw (i + 1)).apex (C.hw (i + 1)).sum _ (C.kout_ne (i + 1))
  have a2 := cross_linkPoint W g₀ (C.he (i + 1)).apex (C.he (i + 1)).sum _ (C.kout_ne (i + 1))
  rw [(C.hw (i + 1)).zero, zero_mul] at a1
  have a3 := mul_pos ((C.he (i + 1)).pos _ (C.kout_ne (i + 1)) (C.ne (i + 1)).symm)
    (linkOriented_edge W g₀ (ho _) _ (C.kout_ne (i + 1)))
  rw [← a2] at a3
  rw [C.P_eq hwf hpv i, P, E]
  simp only [cross, Complex.sub_re, Complex.sub_im] at a1 a3 ⊢
  linarith

theorem E_per (i : ℕ) : C.E (i + N) = C.E i := by
  have hv : ∀ k, k ≠ (C.J i).1.1.2 → linkVertex W g₀ (C.J (i + N)) k = linkVertex W g₀ (C.J i) k + τ := fun k hk => by
    have h := C.J_per i (Pi.single k 1) ⟨fun a => by
      obtain rfl | ha := eq_or_ne a k
      · rw [Pi.single_eq_same]; exact zero_le_one
      · rw [Pi.single_eq_of_ne ha], Pi.single_eq_of_ne hk.symm _, by simp⟩
    have e : ∀ j : LinkIdx G pair c₀, linkPoint W g₀ j (Pi.single k 1) = linkVertex W g₀ j k := fun j => by
      rw [linkPoint, Finset.sum_eq_single k (fun a _ ha => by simp [Pi.single_eq_of_ne ha]) (by simp)]
      simp
    rwa [e, e] at h
  obtain ⟨h1, h2, -⟩ := linkEdge_ne (C.J i).1.1.2 (C.kout i) (C.kout_ne i).symm
  rw [E, E, C.kout_per, C.corner_per, hv _ h1, hv _ h2]
  ring

include hwf hpv in
/-- The side, seen from the next tile. -/
theorem E_eq (i : ℕ) : C.E i = -(linkVertex W g₀ (C.J (i + 1)) (linkEdge (C.J (i + 1)).1.1.2 (C.kin (i + 1))).2 -
    linkVertex W g₀ (C.J (i + 1)) (linkEdge (C.J (i + 1)).1.1.2 (C.kin (i + 1))).1) := by
  obtain ⟨h1, h2⟩ := linkCross_edge W g₀ hwf (C.J i) (C.kout i) (C.kout_ne i) (hpv _ _)
  rw [← C.hJ, ← C.hkin] at h1 h2
  rw [h1, h2, E]
  ring

include hwf hpv ho in
/-- It also crosses this side from the left to the right after it left. -/
theorem cross_enter (i : ℕ) : cross (C.E i) (C.P (i + 1) - C.P i) < 0 := by
  have a1 := cross_linkPoint W g₀ (C.hw (i + 1)).apex (C.hw (i + 1)).sum _ (C.kin_ne (i + 1))
  have a2 := cross_linkPoint W g₀ (C.he (i + 1)).apex (C.he (i + 1)).sum _ (C.kin_ne (i + 1))
  rw [(C.he (i + 1)).zero, zero_mul] at a2
  have a3 := mul_pos ((C.hw (i + 1)).pos _ (C.kin_ne (i + 1)) (C.ne (i + 1)))
    (linkOriented_edge W g₀ (ho _) _ (C.kin_ne (i + 1)))
  rw [← a1] at a3
  rw [C.E_eq hwf hpv, C.P_eq hwf hpv i, P]
  simp only [cross, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im] at a2 a3 ⊢
  linarith

end TileCurve

end QOU.Core.CuspLinkPolygon

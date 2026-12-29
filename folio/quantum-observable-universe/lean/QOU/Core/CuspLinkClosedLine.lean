import QOU.Core.CuspLinkCurve
import QOU.Core.CuspLinkLine

/-!
# A straight line in a primitive direction gives a simple closed curve

Let the line `z₀ + s τ` meet no corner of the tiles, where `τ` is the shift of a closed walk. If the line does not stay
in finite time, the tiles that it crosses repeat after the shift by `τ` (`LineWalk.exists_period`). If moreover `τ` is
primitive, i.e. real multiples of `τ` are shifts only for integer factors, then the closed curve on the vertex links that the
line gives is simple (`LineWalk.exists_isSimpleCurve`).

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.2, 2.4.
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkLine

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.QuaternionPoincare QOU.Core.AngledGluing
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCoord QOU.Core.CuspLinkPoint QOU.Core.CuspLinkAction
open QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkPolygon QOU.Core.CuspLinkCurve

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
  {W : Fin n × Fin 4 → ℂ × ℂ} {g₀ : SL2C} {z₀ τ : ℂ}

theorem lw_smul (T : IsTiledLink G pair c₀ W g₀) {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) (hs : cuspShift g₀ t = τ)
    (j : LinkIdx G pair c₀) (s : ℝ) : lw W g₀ z₀ τ (linkIdxSMul ht j) (s + 1) = lw W g₀ z₀ τ j s := by
  have h := T.coord_smul ht j (z₀ + s * τ)
  rw [hs] at h
  rw [lw, lw, ← h]
  congr 1
  push_cast
  ring

namespace LineWalk

variable (L : LineWalk W g₀ z₀ τ G pair c₀)

/-- **The tiles along the line repeat after the shift.** -/
theorem exists_period (T : IsTiledLink G pair c₀ W g₀) {t : SL2C} (ht : CuspReach G pair c₀ c₀ t)
    (hs : cuspShift g₀ t = τ) (hu : ∃ i, L.t 0 + 1 < L.t i) :
    ∃ N, 0 < N ∧ L.J N = linkIdxSMul ht (L.J 0) ∧ L.t N = L.t 0 + 1 ∧ L.kin N = L.kin 0 := by
  obtain ⟨N, h1, h2⟩ : ∃ N, L.t N ≤ L.t 0 + 1 ∧ L.t 0 + 1 < L.t (N + 1) := by
    obtain ⟨i, hi⟩ := hu
    induction i with
    | zero => linarith
    | succ N ih => exact (le_or_gt (L.t N) (L.t 0 + 1)).elim (fun h => ⟨N, h, hi⟩) ih
  have h3 := L.lt 0
  rw [zero_add] at h3
  obtain ⟨ε, hε, e1, e2⟩ : ∃ ε > 0, L.t 0 + ε < L.t 1 ∧ L.t 0 + 1 + ε < L.t (N + 1) := by
    refine ⟨min (L.t 1 - L.t 0) (L.t (N + 1) - (L.t 0 + 1)) / 2, half_pos (lt_min (by linarith) (by linarith)), ?_, ?_⟩
    · have := min_le_left (L.t 1 - L.t 0) (L.t (N + 1) - (L.t 0 + 1)); linarith
    · have := min_le_right (L.t 1 - L.t 0) (L.t (N + 1) - (L.t 0 + 1)); linarith
  have p1 := L.pos N (s := L.t 0 + 1 + ε) (by linarith) e2
  have p2 : z₀ + ((L.t 0 + 1 + ε : ℝ) : ℂ) * τ ∈ linkTile W g₀ (linkIdxSMul ht (L.J 0)) := by
    refine (mem_linkTile_iff (T.oriented _)).2 fun k => ?_
    change 0 ≤ lw W g₀ z₀ τ (linkIdxSMul ht (L.J 0)) (L.t 0 + 1 + ε) k
    rw [show L.t 0 + 1 + ε = L.t 0 + ε + 1 by ring, lw_smul T ht hs]
    exact L.nonneg 0 (by linarith) (by rw [zero_add]; exact e1.le) k
  have hJN : L.J N = linkIdxSMul ht (L.J 0) := (T.eq_of_pos p1 p2).symm
  have h4 : L.t 0 + 1 ≤ L.t N := by
    have h5 : z₀ + ((L.t N - 1 : ℝ) : ℂ) * τ ∈ linkTile W g₀ (L.J 0) := by
      refine (mem_linkTile_iff (T.oriented _)).2 fun k => ?_
      change 0 ≤ lw W g₀ z₀ τ (L.J 0) (L.t N - 1) k
      rw [← lw_smul T ht hs, sub_add_cancel, ← hJN]
      exact L.nonneg N le_rfl (L.lt N).le k
    linarith [(L.le_of_mem T 0 h5).1]
  have htN := le_antisymm h1 h4
  refine ⟨N, Nat.pos_of_ne_zero fun h0 => ?_, hJN, htN, ?_⟩
  · rw [h0] at htN; linarith
  · by_contra hne
    have h5 := (L.entry N).pos (L.kin 0) (by rw [hJN]; exact (L.entry 0).ne) (Ne.symm hne)
    rw [htN, hJN, lw_smul T ht hs, (L.entry 0).zero] at h5
    exact lt_irrefl _ h5

/-- The segment of the curve in the tile `i`. -/
def seg (i : ℕ) : Seg n where
  tet := (L.J i).1.1.1
  v := (L.J i).1.1.2
  enter := L.kin i
  exit := L.kout i
  enter_ne := (L.entry i).ne
  exit_ne := L.kout_ne i
  ne e := by
    have := (L.entry i).slope_pos
    rw [e] at this
    exact lt_asymm this (L.out_slope i)

theorem seg_follows (T : IsTiledLink G pair c₀ W g₀) (i : ℕ) : (L.seg i).Follows G (L.seg (i + 1)) := by
  refine ⟨?_, ?_, ?_⟩
  · change (L.J (i + 1)).1.1.1 = _
    rw [L.hJ]; rfl
  · change L.kin (i + 1) = _
    rw [L.hkin]; exact (T.wf.2.2.1 _ _).symm
  · change (L.J (i + 1)).1.1.2 = _
    rw [L.hJ]; rfl

theorem mem_segment (j : LinkIdx G pair c₀) {a b : ℝ} (hab : a ≤ b) {x : Fin 4 → ℝ}
    (hx : x ∈ segment ℝ (lw W g₀ z₀ τ j a) (lw W g₀ z₀ τ j b)) : ∃ s, a ≤ s ∧ s ≤ b ∧ x = lw W g₀ z₀ τ j s := by
  obtain ⟨p, q, hp, hq, hpq, rfl⟩ := hx
  obtain rfl : p = 1 - q := by linarith
  refine ⟨(1 - q) * a + q * b, by nlinarith, by nlinarith, funext fun k => ?_⟩
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, lw_eq]
  ring

/-- **A line in a primitive direction gives a simple closed curve.** -/
theorem exists_isSimpleCurve (T : IsTiledLink G pair c₀ W g₀) {t : SL2C} (ht : CuspReach G pair c₀ c₀ t)
    (hs : cuspShift g₀ t = τ) (hu : ∃ i, L.t 0 + 1 < L.t i)
    (hprim : ∀ (t' : SL2C) (_ : CuspReach G pair c₀ c₀ t') (r : ℝ), cuspShift g₀ t' = r * τ → ∃ m : ℤ, r = m) :
    ∃ N, 0 < N ∧ L.J N = linkIdxSMul ht (L.J 0) ∧ IsClosedCurve G (fun i => L.seg (i % N)) N ∧
      ∃ e w, IsSimpleCurve G (fun i => L.seg (i % N)) N e w := by
  obtain ⟨N, hN0, hJN, htN, hkN⟩ := L.exists_period T ht hs hu
  have hlt : ∀ i < N, L.seg (i % N) = L.seg i := fun i hi => by rw [Nat.mod_eq_of_lt hi]
  refine ⟨N, hN0, hJN, ⟨fun i => ?_, by simp only [Nat.mod_self, Nat.zero_mod]⟩,
    fun i => lw W g₀ z₀ τ (L.J i) (L.t i), fun i => lw W g₀ z₀ τ (L.J i) (L.t (i + 1)), ?_⟩
  · have h2 := L.seg_follows T (i % N)
    obtain hi | hi := (Nat.succ_le_of_lt (Nat.mod_lt i hN0)).lt_or_eq
    · have h3 : (i + 1) % N = i % N + 1 := by rw [← Nat.mod_add_mod]; exact Nat.mod_eq_of_lt hi
      rwa [h3]
    · have h3 : (i + 1) % N = 0 := by rw [← Nat.mod_add_mod, ← Nat.succ_eq_add_one, hi, Nat.mod_self]
      rw [h3]
      rw [← Nat.succ_eq_add_one, hi] at h2
      obtain ⟨f1, f2, f3⟩ := h2
      have e1 : (L.J N).1.1 = (L.J 0).1.1 := by rw [hJN]; rfl
      exact ⟨(congrArg Prod.fst e1).symm.trans f1, hkN.symm.trans f2, (congrArg Prod.snd e1).symm.trans f3⟩
  have nn : ∀ i s, L.t i ≤ s → s ≤ L.t (i + 1) → IsWeight (L.J i).1.1.2 (lw W g₀ z₀ τ (L.J i) s) := fun i s h1 h2 =>
    ⟨L.nonneg i h1 h2, coord_apex _ _ _ _, sum_coord (T.oriented _) _⟩
  -- two points of the line that are the same point of a link triangle
  have key : ∀ i < N, ∀ k < N, (L.J i).1.1 = (L.J k).1.1 → ∀ s s', L.t i ≤ s → s ≤ L.t (i + 1) → L.t k ≤ s' →
      s' ≤ L.t (k + 1) → s ≤ s' → lw W g₀ z₀ τ (L.J i) s = lw W g₀ z₀ τ (L.J k) s' → i = k := by
    intro i hi k hk hc s s' h1 h2 h3 h4 hss he
    have hr := (L.J k).2
    rw [← hc] at hr
    have ht' := CuspReach.closed_of_two T.wf T.pair_partner (L.J i).2 hr
    have hJk : linkIdxSMul ht' (L.J i) = L.J k := Subtype.ext (Prod.ext hc (by simp [linkIdxSMul]))
    have e1 := T.coord_smul ht' (L.J i) (z₀ + s * τ)
    rw [hJk] at e1
    have e2 := coord_injective (T.oriented _) (e1.trans he)
    have e3 : cuspShift g₀ ((L.J k).1.2 * (L.J i).1.2⁻¹) = ((s' - s : ℝ) : ℂ) * τ := by
      push_cast; linear_combination e2
    obtain ⟨m, hm⟩ := hprim _ ht' _ e3
    have b1 := L.strictMono.monotone (Nat.zero_le i)
    have b2 := L.strictMono.monotone (Nat.succ_le_of_lt hk)
    rw [htN] at b2
    have b3 : L.t (k + 1) ≤ L.t 0 + 1 := b2
    have m0 : (0 : ℝ) ≤ m := by rw [← hm]; linarith
    have m1 : (m : ℝ) ≤ 1 := by rw [← hm]; linarith
    have m0' : 0 ≤ m := by exact_mod_cast m0
    have m1' : m ≤ 1 := by exact_mod_cast m1
    obtain rfl | rfl : m = 0 ∨ m = 1 := by omega
    · rw [hm] at e3
      refine L.J_injective T (hJk ▸ (T.smul_eq ht' ?_ (L.J i)).symm)
      rw [e3]; simp
    · rw [hm] at e3
      push_cast at hm
      have hi0 : i = 0 := by
        by_contra hi0
        have := L.strictMono (Nat.pos_of_ne_zero hi0)
        linarith
      subst hi0
      have h5 : L.J k = L.J N := by
        rw [hJN, ← hJk]
        exact T.smul_congr ht' ht (by rw [e3, hs]; simp) _
      exact absurd (L.J_injective T h5) hk.ne
  constructor
  · intro i hi
    try dsimp only
    rw [hlt i hi]
    exact ⟨nn i _ le_rfl (L.lt i).le, (L.entry i).zero, (L.entry i).pos⟩
  · intro i hi
    try dsimp only
    rw [hlt i hi]
    exact ⟨nn i _ (L.lt i).le le_rfl, L.out_zero i, L.out_pos i⟩
  · intro i hi a
    try dsimp only
    rw [hlt i hi, L.hJ]
    exact T.coord_cross (L.kout_ne i) (L.out_zero i) a
  · try dsimp only
    rw [htN, hJN, lw_smul T ht hs]
  · intro i hi k hk hik h1 h2
    rw [hlt i hi, hlt k hk] at h1 h2
    have hc : (L.J i).1.1 = (L.J k).1.1 := Prod.ext h1 h2
    refine Set.disjoint_left.2 fun x hx hx' => hik ?_
    obtain ⟨s, a1, a2, rfl⟩ := mem_segment _ (L.lt i).le hx
    obtain ⟨s', a3, a4, he⟩ := mem_segment _ (L.lt k).le hx'
    obtain h | h := le_total s s'
    · exact key i hi k hk hc s s' a1 a2 a3 a4 h he
    · exact (key k hk i hi hc.symm s' s a3 a4 a1 a2 h he.symm).symm

end LineWalk

end QOU.Core.CuspLinkLine

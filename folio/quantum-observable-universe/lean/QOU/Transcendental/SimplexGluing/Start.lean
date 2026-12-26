import QOU.Transcendental.SimplexGluing.Space
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Lattice

/-!
# SimplexGluing: the boundary of one simplex has a collar

The simplex is taken without its vertices, so a collar has to become thin near them: the point `z` of the
boundary is moved towards the centre by at most `(1 - max z) / 2` of the way.

* `Point.exists_collar`: the boundary points `z` and `-1 ≤ s ≤ 0` form a closed subspace of the simplex, in
  which `s > -1` is open, and `s = 0` is the boundary.

Archimedean step: T3 `Point.exists_collar`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing.Point

/-- **The boundary of a simplex without its vertices has a collar.** -/
theorem exists_collar {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
    (hI : 2 ≤ Fintype.card I) :
    ∃ c : {x : {p : Point I ℝ 2 // ∃ i, p.coord i = 0} × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → Point I ℝ 2,
      IsClosedEmbedding c ∧ IsOpen (c '' {x | -1 < x.1.2}) ∧
        ∀ z, c ⟨(z, 0), by norm_num, le_rfl⟩ = z.1 := by
  let N : ℝ := Fintype.card I
  have hN : 2 ≤ N := show (2 : ℝ) ≤ (Fintype.card I : ℝ) by exact_mod_cast hI
  have hN0 : 0 < N := by linarith
  let m : Point I ℝ 2 → ℝ := fun p => Finset.univ.inf' Finset.univ_nonempty p.coord
  let M : Point I ℝ 2 → ℝ := fun p => Finset.univ.sup' Finset.univ_nonempty p.coord
  have hco : ∀ i, Continuous fun p : Point I ℝ 2 => p.coord i := fun i =>
    (continuous_apply i).comp continuous_induced_dom
  have cm : Continuous m := Continuous.finset_inf'_apply _ fun i _ => hco i
  have cM : Continuous M := Continuous.finset_sup'_apply _ fun i _ => hco i
  have m_le : ∀ p i, m p ≤ p.coord i := fun p i => Finset.inf'_le _ (Finset.mem_univ i)
  have le_M : ∀ p i, p.coord i ≤ M p := fun p i => Finset.le_sup' p.coord (Finset.mem_univ i)
  have m_ex : ∀ p, ∃ i, m p = p.coord i := fun p => by
    obtain ⟨i, -, h⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty p.coord
    exact ⟨i, h⟩
  have M_ex : ∀ p, ∃ i, M p = p.coord i := fun p => by
    obtain ⟨i, -, h⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty p.coord
    exact ⟨i, h⟩
  have m0 : ∀ p, 0 ≤ m p := fun p => by obtain ⟨i, h⟩ := m_ex p; rw [h]; exact p.nonneg i
  -- The largest coordinate is less than `1`, more precisely:
  have M_lt : ∀ p, M p + (N - 1) * m p < 1 ∨ (0 < m p ∧ M p + (N - 1) * m p ≤ 1) := by
    intro p
    obtain ⟨k, hk⟩ := M_ex p
    have h1 : ∑ i ∈ Finset.univ.erase k, p.coord i + p.coord k = 1 := by
      rw [Finset.sum_erase_add _ _ (Finset.mem_univ k)]; exact p.sum_eq
    have h2 : (N - 1) * m p ≤ ∑ i ∈ Finset.univ.erase k, p.coord i := by
      have := Finset.card_nsmul_le_sum (Finset.univ.erase k) p.coord (m p) fun i _ => m_le p i
      rw [Finset.card_erase_of_mem (Finset.mem_univ k), nsmul_eq_mul, Finset.card_univ,
        Nat.cast_sub (by omega), Nat.cast_one] at this
      exact this
    rcases (m0 p).eq_or_lt with h | h
    · refine .inl ?_
      rw [← h, mul_zero, add_zero, hk]
      refine lt_of_not_ge fun h3 => ?_
      have h4 : ∑ i ∈ Finset.univ.erase k, p.coord i = 0 :=
        le_antisymm (by linarith) (Finset.sum_nonneg fun i _ => p.nonneg i)
      have h5 := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => p.nonneg i).1 h4
      refine absurd p.card (not_le.2 (Nat.lt_succ_of_le (Finset.card_le_one.2 fun i hi j hj => ?_)))
      have hi' : i = k := by_contra fun h =>
        (Finset.mem_filter.1 hi).2 (h5 i (Finset.mem_erase.2 ⟨h, Finset.mem_univ i⟩))
      have hj' : j = k := by_contra fun h =>
        (Finset.mem_filter.1 hj).2 (h5 j (Finset.mem_erase.2 ⟨h, Finset.mem_univ j⟩))
      rw [hi', hj']
    · exact .inr ⟨h, by linarith⟩
  have mz : ∀ z : {p : Point I ℝ 2 // ∃ i, p.coord i = 0}, m z.1 = 0 := fun ⟨p, i, hi⟩ =>
    le_antisymm ((m_le p i).trans_eq hi) (m0 p)
  have Mz : ∀ z : {p : Point I ℝ 2 // ∃ i, p.coord i = 0}, 0 < 1 - M z.1 ∧ 1 - M z.1 ≤ 1 :=
    fun z => by
      have h0 : 0 ≤ M z.1 := (M_ex z.1).elim fun i _ => (z.1.nonneg i).trans (le_M _ i)
      rcases M_lt z.1 with h | h
      · rw [mz, mul_zero, add_zero] at h; exact ⟨by linarith, by linarith⟩
      · exact absurd (mz z) h.1.ne'
  -- The part of the simplex that is the collar.
  let A : Set (Point I ℝ 2) :=
    {p | N * m p ≤ 1 / 2 ∧ N * m p * (1 - N * m p) ≤ (1 - N * m p - M p + m p) / 2}
  have hA : IsClosed A := (isClosed_le (continuous_const.mul cm) continuous_const).inter
    (isClosed_le ((continuous_const.mul cm).mul (continuous_const.sub (continuous_const.mul cm)))
      ((((continuous_const.sub (continuous_const.mul cm)).sub cM).add cm).div_const 2))
  -- Coordinates that are all less than `1` belong to a point that is not a vertex.
  have hcard : ∀ q : I → ℝ, ∑ i, q i = 1 → (∀ i, q i < 1) →
      2 ≤ (Finset.univ.filter fun i => q i ≠ 0).card := by
    intro q hq h1
    by_contra hc
    have hc' := Finset.card_le_one.1 (Nat.lt_succ_iff.1 (not_le.1 hc))
    by_cases h : ∃ k, q k ≠ 0
    · obtain ⟨k, hk⟩ := h
      have : ∑ i, q i = q k := Finset.sum_eq_single k (fun i _ hi => by_contra fun h' =>
        hi (hc' i (Finset.mem_filter.2 ⟨Finset.mem_univ _, h'⟩) k
          (Finset.mem_filter.2 ⟨Finset.mem_univ _, hk⟩))) fun h => absurd (Finset.mem_univ k) h
      exact absurd (this.symm.trans hq) (h1 k).ne
    · have : ∑ i, q i = 0 := Finset.sum_eq_zero fun i _ => by_contra fun h' => h ⟨i, h'⟩
      exact zero_ne_one (this.symm.trans hq)
  -- Moving towards the centre.
  have hl : ∀ x : {x : {p : Point I ℝ 2 // ∃ i, p.coord i = 0} × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0},
      0 ≤ -x.1.2 * (1 - M x.1.1.1) / 2 ∧ -x.1.2 * (1 - M x.1.1.1) / 2 ≤ (1 - M x.1.1.1) / 2 := by
    intro x
    obtain ⟨h1, h2⟩ := Mz x.1.1
    have := mul_le_mul_of_nonneg_right (show -x.1.2 ≤ 1 by linarith [x.2.1]) h1.le
    exact ⟨div_nonneg (mul_nonneg (by linarith [x.2.2]) h1.le) two_pos.le, by linarith⟩
  have hNN : N * (1 / N) = 1 := mul_one_div_cancel hN0.ne'
  have hNi : 0 < 1 / N ∧ 1 / N ≤ 1 / 2 := ⟨one_div_pos.2 hN0, one_div_le_one_div_of_le two_pos hN⟩
  have pmem : ∀ (z : {p : Point I ℝ 2 // ∃ i, p.coord i = 0}) (l : ℝ), 0 ≤ l → l ≤ 1 / 2 →
      ∃ p : Point I ℝ 2, (∀ i, p.coord i = (1 - l) * z.1.coord i + l * (1 / N)) ∧
        N * m p = l ∧ M p = (1 - l) * M z.1 + l * (1 / N) := by
    intro z l h0 h1
    have hs : ∑ i, ((1 - l) * z.1.coord i + l * (1 / N)) = 1 := by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, z.1.sum_eq, Finset.sum_const, nsmul_eq_mul,
        Finset.card_univ]
      change (1 - l) * 1 + N * (l * (1 / N)) = 1
      rw [mul_left_comm, hNN]; ring
    have hlt : ∀ i, (1 - l) * z.1.coord i + l * (1 / N) < 1 := fun i => by
      have a1 : (1 - l) * z.1.coord i < (1 - l) * 1 := mul_lt_mul_of_pos_left
        ((le_M _ i).trans_lt (by linarith [(Mz z).1])) (by linarith)
      have a2 : l * (1 / N) ≤ l * 1 := mul_le_mul_of_nonneg_left (by linarith [hNi.2]) h0
      linarith
    let p : Point I ℝ 2 := ⟨fun i => (1 - l) * z.1.coord i + l * (1 / N), fun i =>
      add_nonneg (mul_nonneg (by linarith) (z.1.nonneg i)) (mul_nonneg h0 hNi.1.le), hs,
        hcard _ hs hlt⟩
    have hp : ∀ i, p.coord i = (1 - l) * z.1.coord i + l * (1 / N) := fun _ => rfl
    refine ⟨p, hp, ?_, ?_⟩
    · have : m p = l * (1 / N) := by
        refine le_antisymm ?_ ?_
        · obtain ⟨i, hi⟩ := z.2
          refine (m_le p i).trans_eq ?_
          rw [hp, hi, mul_zero, zero_add]
        · obtain ⟨i, hi⟩ := m_ex p
          rw [hi, hp]
          linarith [mul_nonneg (show 0 ≤ 1 - l by linarith) (z.1.nonneg i)]
      rw [this, mul_left_comm, hNN, mul_one]
    · refine le_antisymm ?_ ?_
      · obtain ⟨i, hi⟩ := M_ex p
        rw [hi, hp]
        linarith [mul_le_mul_of_nonneg_left (le_M z.1 i) (show 0 ≤ 1 - l by linarith)]
      · obtain ⟨i, hi⟩ := M_ex z.1
        rw [hi, ← hp]; exact le_M p i
  choose P hP1 hP2 hP3 using pmem
  let L : {x : {p : Point I ℝ 2 // ∃ i, p.coord i = 0} × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → ℝ :=
    fun x => -x.1.2 * (1 - M x.1.1.1) / 2
  have hL : ∀ x, 0 ≤ L x ∧ L x ≤ 1 / 2 := fun x =>
    ⟨(hl x).1, (hl x).2.trans (by linarith [(Mz x.1.1).2])⟩
  let c : {x : {p : Point I ℝ 2 // ∃ i, p.coord i = 0} × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → Point I ℝ 2 :=
    fun x => P x.1.1 (L x) (hL x).1 (hL x).2
  -- In terms of `c x`, the place on the boundary and the height.
  have hD : ∀ x, 1 - N * m (c x) - M (c x) + m (c x) = (1 - L x) * (1 - M x.1.1.1) := fun x => by
    have h1 : N * m (c x) = L x := hP2 _ _ _ _
    have h2 : M (c x) = (1 - L x) * M x.1.1.1 + L x * (1 / N) := hP3 _ _ _ _
    have h3 : m (c x) = L x * (1 / N) := by
      rw [← h1, mul_right_comm, hNN, one_mul]
    rw [h1, h2, h3]; ring
  have hcA : ∀ x, c x ∈ A := fun x => by
    refine ⟨(hP2 _ _ _ _).trans_le (hL x).2, ?_⟩
    rw [hD, show N * m (c x) = L x from hP2 _ _ _ _, mul_comm, mul_div_assoc]
    exact mul_le_mul_of_nonneg_left (hl x).2 (by linarith [(hL x).2])
  -- The inverse.
  have hA1 : ∀ p ∈ A, 1 / 2 ≤ 1 - N * m p ∧ 0 < 1 - N * m p - M p + m p := by
    rintro p ⟨h1, h2⟩
    refine ⟨by linarith, ?_⟩
    rcases M_lt p with h | ⟨h, h'⟩
    · linarith
    · refine lt_of_le_of_ne (by linarith) fun h3 => ?_
      rw [← h3, zero_div] at h2
      exact absurd h2 (not_le.2 (mul_pos (mul_pos hN0 h) (by linarith)))
  have inv : ∀ p : A, ∃ z : {p : Point I ℝ 2 // ∃ i, p.coord i = 0},
      ∀ i, z.1.coord i = (p.1.coord i - m p.1) / (1 - N * m p.1) := by
    rintro ⟨p, hp⟩
    obtain ⟨h1, h2⟩ := hA1 p hp
    have h0 : 0 < 1 - N * m p := by linarith
    have hs : ∑ i, (p.coord i - m p) / (1 - N * m p) = 1 := by
      rw [← Finset.sum_div, Finset.sum_sub_distrib, p.sum_eq, Finset.sum_const, nsmul_eq_mul,
        Finset.card_univ]
      exact div_self h0.ne'
    refine ⟨⟨⟨fun i => (p.coord i - m p) / (1 - N * m p), fun i =>
      div_nonneg (sub_nonneg.2 (m_le p i)) h0.le, hs, hcard _ hs fun i => ?_⟩, ?_⟩, fun _ => rfl⟩
    · rw [div_lt_one h0]; linarith [le_M p i]
    · obtain ⟨i, hi⟩ := m_ex p
      exact ⟨i, by change (p.coord i - m p) / _ = 0; rw [hi, sub_self, zero_div]⟩
  choose Zp hZp using inv
  have hMZ : ∀ p : A, 1 - M (Zp p).1 = (1 - N * m p.1 - M p.1 + m p.1) / (1 - N * m p.1) := by
    intro p
    have h0 : 0 < 1 - N * m p.1 := by linarith [(hA1 _ p.2).1]
    have : M (Zp p).1 = (M p.1 - m p.1) / (1 - N * m p.1) := by
      refine le_antisymm ?_ ?_
      · obtain ⟨i, hi⟩ := M_ex (Zp p).1
        rw [hi, hZp]
        exact div_le_div_of_nonneg_right (by linarith [le_M p.1 i]) h0.le
      · obtain ⟨i, hi⟩ := M_ex p.1
        rw [hi, ← hZp]; exact le_M _ i
    rw [this, eq_div_iff h0.ne', sub_mul, div_mul_cancel₀ _ h0.ne']; ring
  let S : A → ℝ := fun p =>
    -(2 * (N * m p.1 * (1 - N * m p.1))) / (1 - N * m p.1 - M p.1 + m p.1)
  have hS : ∀ p, -1 ≤ S p ∧ S p ≤ 0 := fun p => by
    obtain ⟨h1, h2⟩ := hA1 _ p.2
    have h3 : 0 ≤ N * m p.1 * (1 - N * m p.1) :=
      mul_nonneg (mul_nonneg hN0.le (m0 _)) (by linarith)
    refine ⟨?_, div_nonpos_of_nonpos_of_nonneg (by linarith) h2.le⟩
    rw [le_div_iff₀ h2]
    linarith [p.2.2]
  let g : A → {x : {p : Point I ℝ 2 // ∃ i, p.coord i = 0} × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} :=
    fun p => ⟨(Zp p, S p), hS p⟩
  have hLg : ∀ p, L (g p) = N * m p.1 := fun p => by
    obtain ⟨h1, h2⟩ := hA1 _ p.2
    have h0 : 1 - N * m p.1 ≠ 0 := by linarith
    change -(S p) * (1 - M (Zp p).1) / 2 = _
    rw [hMZ]
    change -(-(2 * (N * m p.1 * (1 - N * m p.1))) / (1 - N * m p.1 - M p.1 + m p.1)) * _ / 2 = _
    generalize 1 - N * m p.1 - M p.1 + m p.1 = D at h2
    have h2' := h2.ne'
    field_simp
  have hcg : ∀ p : A, c (g p) = p.1 := fun p => by
    have h0 : 1 - N * m p.1 ≠ 0 := by linarith [(hA1 _ p.2).1]
    refine Point.ext (funext fun i => ?_)
    rw [show (c (g p)).coord i = (1 - L (g p)) * (Zp p).1.coord i + L (g p) * (1 / N) from
      hP1 _ _ _ _ i, hLg, hZp, mul_div_cancel₀ _ h0, mul_right_comm, hNN, one_mul]
    ring
  have hgc : ∀ x, g ⟨c x, hcA x⟩ = x := fun x => by
    have h0 : 1 - L x ≠ 0 := by linarith [(hL x).2]
    have h1 : N * m (c x) = L x := hP2 _ _ _ _
    have h3 : m (c x) = L x * (1 / N) := by rw [← h1, mul_right_comm, hNN, one_mul]
    refine Subtype.ext (Prod.ext (Subtype.ext (Point.ext (funext fun i => ?_))) ?_)
    · refine (hZp ⟨c x, hcA x⟩ i).trans ?_
      dsimp only
      rw [h1, h3, show (c x).coord i = (1 - L x) * x.1.1.1.coord i + L x * (1 / N) from
        hP1 _ _ _ _ i, add_sub_cancel_right, mul_div_cancel_left₀ _ h0]
    · change -(2 * (N * m (c x) * (1 - N * m (c x)))) / (1 - N * m (c x) - M (c x) + m (c x)) = _
      rw [hD, h1, div_eq_iff (mul_ne_zero h0 (Mz x.1.1).1.ne')]
      change -(2 * (-x.1.2 * (1 - M x.1.1.1) / 2 * (1 - L x))) = _
      ring
  -- Continuity.
  have cz : Continuous fun x : {x : {p : Point I ℝ 2 // ∃ i, p.coord i = 0} × ℝ //
      -1 ≤ x.2 ∧ x.2 ≤ 0} => x.1.1.1 :=
    continuous_subtype_val.comp (continuous_fst.comp continuous_subtype_val)
  have cL : Continuous L := (((continuous_snd.comp continuous_subtype_val).neg).mul
    (continuous_const.sub (cM.comp cz))).div_const 2
  have cc : Continuous c := by
    refine continuous_induced_rng.2 (continuous_pi fun i => ?_)
    have : (fun x => (c x).coord i) = fun x => (1 - L x) * x.1.1.1.coord i + L x * (1 / N) :=
      funext fun x => hP1 _ _ _ _ i
    change Continuous fun x => (c x).coord i
    rw [this]
    exact ((continuous_const.sub cL).mul ((hco i).comp cz)).add (cL.mul continuous_const)
  have cv : Continuous fun p : A => p.1 := continuous_subtype_val
  have c1 : Continuous fun p : A => N * m p.1 := continuous_const.mul (cm.comp cv)
  have cg : Continuous g := by
    refine Continuous.subtype_mk (Continuous.prodMk (Continuous.subtype_mk
      (f := fun p => (Zp p).1) (continuous_induced_rng.2 (continuous_pi fun i => ?_)) _) ?_) _
    · change Continuous fun p => (Zp p).1.coord i
      rw [show (fun p => (Zp p).1.coord i) = _ from funext fun p => hZp p i]
      exact (((hco i).comp cv).sub (cm.comp cv)).div (continuous_const.sub c1)
        fun p => by linarith [(hA1 _ p.2).1]
    · exact ((continuous_const.mul (c1.mul (continuous_const.sub c1))).neg).div
        (((continuous_const.sub c1).sub (cM.comp cv)).add (cm.comp cv))
          fun p => (hA1 _ p.2).2.ne'
  let e : {x : {p : Point I ℝ 2 // ∃ i, p.coord i = 0} × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} ≃ₜ A :=
    ⟨⟨fun x => ⟨c x, hcA x⟩, g, hgc, fun p => Subtype.ext (hcg p)⟩, cc.subtype_mk _, cg⟩
  refine ⟨c, hA.isClosedEmbedding_subtypeVal.comp e.isClosedEmbedding, ?_, fun z => ?_⟩
  · have : c '' {x | -1 < x.1.2} = {p | N * m p < 1 / 2 ∧
        N * m p * (1 - N * m p) < (1 - N * m p - M p + m p) / 2} := by
      ext p
      constructor
      · rintro ⟨x, hx, rfl⟩
        have h1 : N * m (c x) = L x := hP2 _ _ _ _
        have h2 : L x < (1 - M x.1.1.1) / 2 := by
          have := mul_lt_mul_of_pos_right (show -x.1.2 < 1 by linarith [show -1 < x.1.2 from hx])
            (Mz x.1.1).1
          change -x.1.2 * (1 - M x.1.1.1) / 2 < _
          linarith
        refine ⟨by rw [h1]; linarith [(Mz x.1.1).2], ?_⟩
        rw [hD, h1, mul_comm, mul_div_assoc]
        exact mul_lt_mul_of_pos_left h2 (by linarith [(hL x).2])
      · rintro ⟨h1, h2⟩
        have hp : p ∈ A := ⟨h1.le, h2.le⟩
        refine ⟨g ⟨p, hp⟩, ?_, hcg ⟨p, hp⟩⟩
        change -1 < S ⟨p, hp⟩
        rw [lt_div_iff₀ (hA1 _ hp).2]
        dsimp only
        linarith
    rw [this]
    exact (isOpen_lt (continuous_const.mul cm) continuous_const).inter
      (isOpen_lt ((continuous_const.mul cm).mul (continuous_const.sub (continuous_const.mul cm)))
        ((((continuous_const.sub (continuous_const.mul cm)).sub cM).add cm).div_const 2))
  · refine Point.ext (funext fun i => (hP1 _ _ _ _ i).trans ?_)
    change (1 - -(0 : ℝ) * (1 - M z.1) / 2) * z.1.coord i + -(0 : ℝ) * (1 - M z.1) / 2 * (1 / N) = _
    ring

end QOU.Core.SimplexGluing.Point

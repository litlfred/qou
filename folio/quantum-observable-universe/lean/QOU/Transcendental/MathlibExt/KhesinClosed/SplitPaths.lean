import QOU.Transcendental.MathlibExt.KhesinClosed.SplitTwo

/-!
# Closed orbits for a general system of paths

For a measurable system of paths, the orbits of `x` and `y`, closed by the paths, have a linking
number that is the sum of the linking numbers of their unit loops and end loops (`split_paths`). If
almost all pairs of closed orbits do not meet, then for almost all pairs of cone points the curves
of almost all pairs of orbits do not meet (`ae_apart_paths`).

Archimedean step: T1 the angle along a curve
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The curves of the orbit of `x`, closed by the path `c`. -/
def crvP (g : ℝ → M → M) (c : M → M → ℝ → M) (C : M → ℝ → M) (T : ℝ) (N : ℕ) :
    Fin (N + 1) ⊕ Fin 3 → M → ℝ → M :=
  Sum.elim (fun j x => C (g (j : ℕ) x))
    ![fun x => orb g T x, fun x => C (g T x), fun x => c (g T x) x]

variable {g : ℝ → M → M} {c : M → M → ℝ → M} {C C' : M → ℝ → M}

omit [MetricSpace M] [ChartedSpace H M] in
/-- A set that contains the curves contains the unit loops. -/
lemma legLoop_memP (hadd : ∀ s t x, g (s + t) x = g s (g t x)) {T : ℝ}
    (hT : 0 < T) {N : ℕ} (hN : (N : ℝ) < T) (y : M) {S : Set M}
    (hS : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, crvP g c C T N i y s ∈ S) {j : ℕ} (hj : j ≤ N) :
    ∀ s ∈ Icc (0 : ℝ) 1, legLoop g C (tm T N j) (g j y) s ∈ S := by
  have a0 := hS (Sum.inr 0)
  have a1 := hS (Sum.inr 1)
  have a2 : ∀ i ≤ N, ∀ s ∈ Icc (0 : ℝ) 1, C (g i y) s ∈ S :=
    fun i hi => hS (Sum.inl ⟨i, Nat.lt_succ_iff.2 hi⟩)
  have hjr : (j : ℝ) ≤ N := Nat.cast_le.2 hj
  have h3 : 0 ≤ tm T N j ∧ tm T N j + j ≤ T := by
    unfold tm; split_ifs with h
    · have : ((j + 1 : ℕ) : ℝ) ≤ N := Nat.cast_le.2 h
      push_cast at this
      exact ⟨zero_le_one, by linarith⟩
    · exact ⟨by linarith, by linarith⟩
  refine jn_mem (fun s hs => ?_) (jn_mem ?_ (rev_mem (a2 j hj)))
  · have h1 : orb g (tm T N j) (g j y) s = orb g T y ((tm T N j * s + j) / T) := by
      simp only [orb]; rw [← hadd, mul_div_cancel₀ _ hT.ne']
    rw [h1]
    refine a0 _ ⟨div_nonneg (add_nonneg (mul_nonneg h3.1 hs.1) (Nat.cast_nonneg _)) hT.le,
      (div_le_one hT).2 ?_⟩
    have := mul_le_of_le_one_right h3.1 hs.2
    linarith [h3.2]
  · rw [← hadd]
    unfold tm; split_ifs with h
    · have e : (1 : ℝ) + j = (j + 1 : ℕ) := by push_cast; ring
      rw [e]; exact a2 _ h
    · have e : T - N + j = T := by
        rw [le_antisymm hj (not_lt.1 h)]; ring
      rw [e]; exact a1

omit [MetricSpace M] [ChartedSpace H M] in
/-- A set that contains the curves contains the end loop. -/
lemma errLoop_memP (h0 : ∀ x, g 0 x = x) {T : ℝ} {N : ℕ} (y : M) {S : Set M}
    (hS : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, crvP g c C T N i y s ∈ S) :
    ∀ s ∈ Icc (0 : ℝ) 1, errLoop c C (g T y) y s ∈ S := by
  have a5 := hS (Sum.inl 0)
  have e5 : crvP g c C T N (Sum.inl 0) y = C y := by simp [crvP, h0]
  rw [e5] at a5
  exact jn_mem (hS (Sum.inr 2)) (jn_mem a5 (rev_mem (hS (Sum.inr 1))))

variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] {μ : ThreeForm I M}
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
  (h0 : ∀ x, g 0 x = x) (hadd : ∀ s t x, g (s + t) x = g s (g t x))
  (hgs : ∀ p x, PiecewiseC1 I (orb g p x) 1) (hc : ∀ x y, IsPath I (c x y) x y)

omit [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] in
include h0 hgs in
lemma isLoop_legLoop {m : M} (hC : ∀ x, IsPath I (C x) x m) (p : ℝ) (x : M) :
    IsLoop I (legLoop g C p x) :=
  ⟨piecewiseC1_jn (hgs _ _) (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) (by
    rw [(hC _).2.1, rev, sub_zero, (hC _).2.1])) (by rw [jn_zero, (hC _).1, orb, mul_one]),
      legLoop_closed h0 (fun x => (hC x).1) _ _⟩

omit [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] in
include hc in
lemma isLoop_errLoop {m : M} (hC : ∀ x, IsPath I (C x) x m) (x' x : M) :
    IsLoop I (errLoop c C x' x) :=
  ⟨piecewiseC1_jn (hc _ _).2.2 (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) (by
    rw [(hC _).2.1, rev, sub_zero, (hC _).2.1])) (by rw [jn_zero, (hC _).1, (hc _ _).2.1]),
      errLoop_closed (fun x y => (hc x y).1) (fun x => (hC x).1) _ _⟩

include hI hμ h0 hadd hgs hc

/-- **The linking number of a loop with an orbit that is closed by a path.** -/
theorem split_oneP {m : M} (hC : ∀ x, IsPath I (C x) x m) {T : ℝ} (hT : 0 < T) {N : ℕ}
    (hN : (N : ℝ) < T) {a : ℝ → M} (ha : IsLoop I a) {y : M}
    (hay : ∀ i, Apart a (crvP g c C T N i y)) {n : ℤ} (hn : Link μ a (unitOrbit g c T y) n) :
    ∃ (m : Fin (N + 1) → ℤ) (e : ℤ),
      (∀ j : Fin (N + 1), Link μ a (legLoop g C (tm T N j) (g (j : ℕ) y)) (m j)) ∧
        Link μ a (errLoop c C (g T y) y) e ∧ n = ∑ j, m j + e := by
  have ap : ∀ {e : ℝ → M}, (∀ S : Set M, (∀ i, ∀ s ∈ Icc (0 : ℝ) 1, crvP g c C T N i y s ∈ S) →
      ∀ s ∈ Icc (0 : ℝ) 1, e s ∈ S) → Apart a e := fun h s hs =>
    h {x | a s ≠ x} fun i t ht => hay i s hs t ht
  choose m hm using fun j : Fin (N + 1) => exists_link hI hμ ha
    (isLoop_legLoop h0 hgs hC (tm T N j) (g (j : ℕ) y))
      (ap fun S hS => legLoop_memP hadd hT hN y hS (Nat.lt_succ_iff.1 j.2))
  obtain ⟨e, he⟩ := exists_link hI hμ ha (isLoop_errLoop hc hC (g T y) y)
    (ap fun S hS => errLoop_memP h0 y hS)
  refine ⟨m, e, hm, he, ?_⟩
  have t1 : ∀ j : Fin N, tm T N j = 1 := fun j => if_pos j.2
  have t2 : tm T N N = T - N := if_neg (lt_irrefl _)
  have h1 := split_link hI hμ h0 hadd hgs hc hC hT hN ha
    (isLoop_unitOrbit h0 hc hT (hgs T y)) (hay (Sum.inr 0))
      (fun j hj => hay (Sum.inl ⟨j, Nat.lt_succ_iff.2 hj⟩)) (hay (Sum.inr 1)) (hay (Sum.inr 2)) hn
      (l := fun j => m j.castSucc) (r := m (Fin.last N)) (fun j => by
        have := hm j.castSucc
        rwa [show ((j.castSucc : Fin (N + 1)) : ℕ) = j from rfl, t1] at this) (by
          have := hm (Fin.last N)
          rw [Fin.val_last, t2] at this; exact this) he
  rw [h1, Fin.sum_univ_castSucc]

/-- **The linking number of two closed orbits as a double sum**, for a general system of paths. -/
theorem split_paths {m₁ m₂ : M} (hC : ∀ x, IsPath I (C x) x m₁) (hC' : ∀ x, IsPath I (C' x) x m₂)
    {T₁ T₂ : ℝ} (hT₁ : 0 < T₁) (hT₂ : 0 < T₂) {N₁ N₂ : ℕ} (hN₁ : (N₁ : ℝ) < T₁)
    (hN₂ : (N₂ : ℝ) < T₂) {x y : M}
    (hd : ∀ i j, Apart (crvP g c C T₁ N₁ i x) (crvP g c C' T₂ N₂ j y)) {n : ℤ}
    (hn : Link μ (unitOrbit g c T₁ x) (unitOrbit g c T₂ y) n)
    {Λ : M → M → ℝ} (hΛ : ∀ u v, ∀ m : ℤ, Link μ (legLoop g C 1 u) (legLoop g C' 1 v) m →
      Λ u v = m) {a : ℕ → ℕ → ℝ≥0∞} {b d : ℕ → ℝ≥0∞} {e : ℝ≥0∞}
    (ha : ∀ i ≤ N₁, ∀ j ≤ N₂, ∀ m : ℤ, Link μ (legLoop g C (tm T₁ N₁ i) (g i x))
      (legLoop g C' (tm T₂ N₂ j) (g j y)) m → ENNReal.ofReal |(m : ℝ)| ≤ a i j)
    (hb : ∀ i ≤ N₁, ∀ m : ℤ, Link μ (legLoop g C (tm T₁ N₁ i) (g i x))
      (errLoop c C' (g T₂ y) y) m → ENNReal.ofReal |(m : ℝ)| ≤ b i)
    (hb' : ∀ j ≤ N₂, ∀ m : ℤ, Link μ (errLoop c C (g T₁ x) x)
      (legLoop g C' (tm T₂ N₂ j) (g j y)) m → ENNReal.ofReal |(m : ℝ)| ≤ d j)
    (he : ∀ m : ℤ, Link μ (errLoop c C (g T₁ x) x) (errLoop c C' (g T₂ y) y) m →
      ENNReal.ofReal |(m : ℝ)| ≤ e) :
    ENNReal.ofReal |(n : ℝ) - ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂,
        Λ (g (i : ℕ) x) (g (j : ℕ) y)| ≤
      ∑ i ∈ Finset.range (N₁ + 1), a i N₂ + ∑ j ∈ Finset.range N₂, a N₁ j +
        ∑ i ∈ Finset.range (N₁ + 1), b i + ∑ j ∈ Finset.range (N₂ + 1), d j + e := by
  have lA : IsLoop I (unitOrbit g c T₁ x) := isLoop_unitOrbit h0 hc hT₁ (hgs _ _)
  have h1 : ∀ j, Apart (unitOrbit g c T₁ x) (crvP g c C' T₂ N₂ j y) := fun j s hs t ht =>
    unitOrbit_mem (S := {w | w ≠ crvP g c C' T₂ N₂ j y t}) hT₁ (fun x y => (hc x y).1)
      (fun s hs => hd (Sum.inr 0) j s hs t ht) (fun s hs => hd (Sum.inr 2) j s hs t ht) s hs
  obtain ⟨p, e', hp, he', h2⟩ := split_oneP hI hμ h0 hadd hgs hc hC' hT₂ hN₂ lA h1 hn
  have lV := fun j : Fin (N₂ + 1) => isLoop_legLoop h0 hgs hC' (tm T₂ N₂ j) (g (j : ℕ) y)
  have lU := fun i : Fin (N₁ + 1) => isLoop_legLoop h0 hgs hC (tm T₁ N₁ i) (g (i : ℕ) x)
  have lE := isLoop_errLoop hc hC (g T₁ x) x
  have lE' := isLoop_errLoop hc hC' (g T₂ y) y
  have ap : ∀ {w : ℝ → M}, (∀ S : Set M, (∀ i, ∀ s ∈ Icc (0 : ℝ) 1, crvP g c C' T₂ N₂ i y s ∈ S) →
      ∀ s ∈ Icc (0 : ℝ) 1, w s ∈ S) → ∀ i, Apart w (crvP g c C T₁ N₁ i x) := fun h i s hs t ht =>
    h {w | w ≠ crvP g c C T₁ N₁ i x t} (fun j s hs e => hd i j t ht s hs e.symm) s hs
  choose q v hq hv h3 using fun j : Fin (N₂ + 1) => split_oneP hI hμ h0 hadd hgs hc hC hT₁ hN₁
    (lV j) (ap fun S hS => legLoop_memP hadd hT₂ hN₂ y hS (Nat.lt_succ_iff.1 j.2))
      ((hp j).symm hI hμ lA (lV j))
  obtain ⟨u, w, hu, hw, h4⟩ := split_oneP hI hμ h0 hadd hgs hc hC hT₁ hN₁ lE'
    (ap fun S hS => errLoop_memP h0 y hS) (he'.symm hI hμ lA lE')
  let q' : ℕ → ℕ → ℝ := fun i j =>
    if h : i < N₁ + 1 ∧ j < N₂ + 1 then (q ⟨j, h.2⟩ ⟨i, h.1⟩ : ℝ) else 0
  let u' : ℕ → ℝ := fun i => if h : i < N₁ + 1 then (u ⟨i, h⟩ : ℝ) else 0
  let v' : ℕ → ℝ := fun j => if h : j < N₂ + 1 then (v ⟨j, h⟩ : ℝ) else 0
  have eq' : ∀ (i : Fin (N₁ + 1)) (j : Fin (N₂ + 1)), q' i j = q j i := fun i j =>
    dif_pos ⟨i.2, j.2⟩
  have eu' : ∀ i : Fin (N₁ + 1), u' i = u i := fun i => dif_pos i.2
  have ev' : ∀ j : Fin (N₂ + 1), v' j = v j := fun j => dif_pos j.2
  refine abs_double_sum q' u' v' w n (fun i j => Λ (g (i : ℕ) x) (g (j : ℕ) y)) ?_ ?_ ?_ ?_ ?_ ?_
  · rw [← Fin.sum_univ_eq_sum_range (fun j => ∑ i ∈ Finset.range (N₁ + 1), q' i j + v' j),
      ← Fin.sum_univ_eq_sum_range u']
    simp_rw [← Fin.sum_univ_eq_sum_range (fun i => q' i _), eq', eu', ev']
    rw [h2, Finset.sum_congr rfl fun j _ => h3 j, h4]
    push_cast; ring
  · intro i hi j hj
    have h4 := (hq ⟨j, by omega⟩ ⟨i, by omega⟩).symm hI hμ (lV _) (lU _)
    simp only [tm, if_pos hi, if_pos hj] at h4
    exact (hΛ _ _ _ h4).trans (eq' ⟨i, by omega⟩ ⟨j, by omega⟩).symm
  · intro i hi j hj
    rw [show q' i j = _ from eq' ⟨i, by omega⟩ ⟨j, by omega⟩]
    exact ha i hi j hj _ ((hq ⟨j, by omega⟩ ⟨i, by omega⟩).symm hI hμ (lV _) (lU _))
  · intro i hi
    rw [show u' i = _ from eu' ⟨i, by omega⟩]
    exact hb i hi _ ((hu ⟨i, by omega⟩).symm hI hμ lE' (lU _))
  · intro j hj
    rw [show v' j = _ from ev' ⟨j, by omega⟩]
    exact hb' j hj _ ((hv ⟨j, by omega⟩).symm hI hμ (lV _) lE)
  · exact he _ (hw.symm hI hμ lE' lE)

end

end MathlibExt.KhesinClosed

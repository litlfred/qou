import QOU.Core.AngledGluing

/-!
# Leading–trailing deformations are tangent

The leading–trailing deformation along a closed normal curve keeps the angle sums of an angled
gluing ([futer-gueritaud-angled], Lemma 4.2 and Proposition 4.3).

Let `y` be a function on the flags that does not change along the edge cycles. It gives every edge
`{a, b}` of a tetrahedron the number `e` that is the sum over its two flags. For a vertex `v` of a
face, `faceValue` is the sum of `e` over the two sides at `v` minus the third side. A segment that
enters through the face `k` and leaves through the face `l` changes the pairing with `y` by the
face value at `l` minus the one at `k`. The gluing preserves face values, so the sum along a closed
curve telescopes to `0`.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, §4.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles

variable {n : ℕ} {G : Gluing n} {R : Type*} [CommRing R]

/-- The value of `y` on the edge opposite `{l, m}`. -/
def edgeValue (y : Flag n → R) (i : Fin n) (l m : Fin 4) : R := y (i, l, m) + y (i, m, l)

/-- The value of the face `l` at its vertex `v`. -/
def faceValue (y : Flag n → R) (i : Fin n) (v l : Fin 4) : R :=
  ∑ m, edgeValue y i l m - 2 * edgeValue y i l v

theorem perm_injective (h : G.WellFormed) (i : Fin n) (k : Fin 4) :
    Function.Injective (G.perm i k) :=
  Function.LeftInverse.injective (h.2.2.2.1 i k)

theorem edgeValue_partner (h : G.WellFormed) {y : Flag n → R} (hy : ∀ φ, y (G.next φ) = y φ)
    (i : Fin n) (l m : Fin 4) :
    edgeValue y (G.partner i l).1 (G.perm i l l) (G.perm i l m) = edgeValue y i l m := by
  have h1 := hy (i, l, m)
  have h2 := hy ((G.partner i l).1, G.perm i l l, G.perm i l m)
  have o := h.2.2.1 i l
  have q := h.2.2.2.1 i l
  have r := h.2.1 i l
  rw [← o] at q r
  have e : G.next ((G.partner i l).1, G.perm i l l, G.perm i l m) = (i, m, l) := by
    simp only [Gluing.next, q, r]
  rw [e] at h2
  simp only [Gluing.next] at h1
  simp only [edgeValue, h1, ← h2, add_comm]

theorem faceValue_partner (h : G.WellFormed) {y : Flag n → R} (hy : ∀ φ, y (G.next φ) = y φ)
    (i : Fin n) (v l : Fin 4) :
    faceValue y (G.partner i l).1 (G.perm i l v) (G.perm i l l) = faceValue y i v l := by
  have hb : Function.Bijective (G.perm i l) :=
    Finite.injective_iff_bijective.1 (perm_injective h i l)
  simp only [faceValue, edgeValue_partner h hy]
  rw [← hb.sum_comp fun m => edgeValue y (G.partner i l).1 (G.perm i l l) m]
  simp only [edgeValue_partner h hy]

private theorem sum_segment_aux (z : Fin 4 → Fin 4 → R) (hd : ∀ k, z k k = 0) (v k l : Fin 4)
    (hk : k ≠ v) (hl : l ≠ v) (hkl : k ≠ l) :
    ∑ a, ∑ b, z a b * (((if edgeLabel a b = edgeLabel v k then 1 else 0) -
      (if edgeLabel a b = edgeLabel v l then 1 else 0) : ℤ) : R) =
      (∑ m, (z l m + z m l) - 2 * (z l v + z v l)) -
        (∑ m, (z k m + z m k) - 2 * (z k v + z v k)) := by
  simp only [Fin.sum_univ_four]
  have h0 := hd 0
  have h1 := hd 1
  have h2 := hd 2
  have h3 := hd 3
  fin_cases v <;> fin_cases k <;> first | exact absurd rfl hk | skip
  all_goals fin_cases l <;> first | exact absurd rfl hl | exact absurd rfl hkl | skip
  all_goals
    simp [edgeLabel, h0, h1, h2, h3]
    try ring

/-- The pairing of `y` with a segment is a difference of face values. -/
theorem sum_segment (y : Flag n → R) (hd : ∀ i k, y (i, k, k) = 0) (s : Seg n) :
    ∑ φ, y φ * (((Pi.single s.leading 1 - Pi.single s.trailing 1 : Fin n × Fin 3 → ℤ)
      (edgeKey φ) : ℤ) : R) = faceValue y s.tet s.v s.exit - faceValue y s.tet s.v s.enter := by
  obtain ⟨i, v, k, l, hk, hl, hkl⟩ := s
  rw [Fintype.sum_prod_type, Finset.sum_eq_single i]
  · simpa only [Seg.leading, Seg.trailing, faceValue, edgeValue, edgeKey, Fintype.sum_prod_type,
      Pi.sub_apply, Pi.single_apply, Prod.mk.injEq, true_and] using
      sum_segment_aux (fun a b => y (i, a, b)) (hd i) v k l hk hl hkl
  · intro j _ hj
    simp [Seg.leading, Seg.trailing, edgeKey, hj]
  · simp

/-- **The pairing of `y` with the deformation along a closed curve is `0`.** -/
theorem sum_leadingTrailing (h : G.WellFormed) {y : Flag n → R} (hy : ∀ φ, y (G.next φ) = y φ)
    (hd : ∀ i k, y (i, k, k) = 0) {s : ℕ → Seg n} {N : ℕ} (hs : IsClosedCurve G s N) :
    ∑ φ, y φ * ((leadingTrailing s N (edgeKey φ) : ℤ) : R) = 0 := by
  have e : ∀ φ, y φ * ((leadingTrailing s N (edgeKey φ) : ℤ) : R) = ∑ j ∈ Finset.range N, y φ *
      (((Pi.single (s j).leading 1 - Pi.single (s j).trailing 1 : Fin n × Fin 3 → ℤ)
        (edgeKey φ) : ℤ) : R) := fun φ => by
    rw [leadingTrailing, Finset.sum_apply, Int.cast_sum, Finset.mul_sum]
  simp only [e]
  rw [Finset.sum_comm]
  simp only [sum_segment y hd]
  have t : ∀ j, faceValue y (s j).tet (s j).v (s j).exit =
      faceValue y (s (j + 1)).tet (s (j + 1)).v (s (j + 1)).enter := fun j => by
    obtain ⟨h1, h2, h3⟩ := hs.follows j
    rw [h1, h2, h3, faceValue_partner h hy]
  simp only [t]
  rw [Finset.sum_range_sub fun j => faceValue y (s j).tet (s j).v (s j).enter, hs.closed, sub_self]

theorem cycleSum_eq_sum_range {M : Type*} [AddCommGroup M] (w : Fin n × Fin 3 → M) (φ : Flag n)
    (N : ℕ) : cycleSum G w φ N = ∑ m ∈ Finset.range N, w (edgeKey (G.next^[m] φ)) := by
  induction N with
  | zero => simp [cycleSum]
  | succ N ih => rw [cycleSum_succ, ih, Finset.sum_range_succ]

/-- The flags of the edge cycle of `φ`. -/
noncomputable def cycleFlags (G : Gluing n) (φ : Flag n) : Finset (Flag n) :=
  (Finset.range (Function.minimalPeriod G.next φ)).image fun m => G.next^[m] φ

/-- A sum around an edge is a sum over the flags of its cycle. -/
theorem edgeSum_eq_sum {M : Type*} [AddCommGroup M] (w : Fin n × Fin 3 → M) (φ : Flag n) :
    edgeSum G w φ = ∑ ψ ∈ cycleFlags G φ, w (edgeKey ψ) := by
  rw [cycleFlags, Finset.sum_image, edgeSum, cycleSum_eq_sum_range]
  intro a ha b hb hab
  exact Function.iterate_injOn_Iio_minimalPeriod (by simpa using ha) (by simpa using hb) hab

theorem minimalPeriod_pos (h : G.WellFormed) (φ : Flag n) :
    0 < Function.minimalPeriod G.next φ :=
  Function.minimalPeriod_pos_of_mem_periodicPts ((G.next_injective h).mem_periodicPts φ)

theorem mem_cycleFlags (h : G.WellFormed) {φ ψ : Flag n} :
    ψ ∈ cycleFlags G φ ↔ ∃ m, G.next^[m] φ = ψ := by
  simp only [cycleFlags, Finset.mem_image, Finset.mem_range]
  constructor
  · rintro ⟨m, -, e⟩
    exact ⟨m, e⟩
  · rintro ⟨m, e⟩
    exact ⟨m % Function.minimalPeriod G.next φ, Nat.mod_lt _ (minimalPeriod_pos h φ), by
      rw [Function.iterate_mod_minimalPeriod_eq, e]⟩

theorem next_mem_cycleFlags (h : G.WellFormed) {φ ψ : Flag n} :
    G.next ψ ∈ cycleFlags G φ ↔ ψ ∈ cycleFlags G φ := by
  simp only [mem_cycleFlags h]
  constructor
  · rintro ⟨m, e⟩
    have hp := minimalPeriod_pos h φ
    refine ⟨m + (Function.minimalPeriod G.next φ - 1), G.next_injective h ?_⟩
    rw [← Function.iterate_succ_apply' G.next, ← e,
      show (m + (Function.minimalPeriod G.next φ - 1)).succ =
        m + Function.minimalPeriod G.next φ by omega,
      Function.iterate_add_apply,
      Function.iterate_minimalPeriod]
  · rintro ⟨m, e⟩
    exact ⟨m + 1, by rw [Function.iterate_succ_apply', e]⟩

theorem ne_of_mem_cycleFlags (h : G.WellFormed) {φ ψ : Flag n} (hφ : φ.2.1 ≠ φ.2.2)
    (hψ : ψ ∈ cycleFlags G φ) : ψ.2.1 ≠ ψ.2.2 := by
  obtain ⟨m, rfl⟩ := (mem_cycleFlags h).1 hψ
  induction m with
  | zero => exact hφ
  | succ m ih =>
    rw [Function.iterate_succ_apply']
    exact fun e => ih ((mem_cycleFlags h).2 ⟨m, rfl⟩) (perm_injective h _ _ e).symm

/-- **The leading–trailing deformation along a closed curve is a tangent direction.** -/
theorem isTangent_leadingTrailing (h : G.WellFormed) {s : ℕ → Seg n} {N : ℕ}
    (hs : IsClosedCurve G s N) : IsTangent G fun x => ((leadingTrailing s N x : ℤ) : R) where
  tet i := by
    rw [← Int.cast_sum]
    simp only [leadingTrailing, Finset.sum_apply]
    rw [Finset.sum_comm, Finset.sum_eq_zero, Int.cast_zero]
    intro j _
    by_cases e : i = (s j).tet <;>
      simp [Seg.leading, Seg.trailing, Pi.single_apply, e]
  edge φ hφ := by
    rw [edgeSum_eq_sum, ← sum_leadingTrailing (R := R) h
      (y := fun ψ => if ψ ∈ cycleFlags G φ then 1 else 0)
      (fun ψ => by simp only [next_mem_cycleFlags h])
      (fun i k => if_neg fun hm => ne_of_mem_cycleFlags h hφ hm rfl) hs]
    simp

end QOU.Core.AngledGluing

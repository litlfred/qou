import MathlibExt.GridLineCount
import MathlibExt.PreconnectedClosedCover
import Mathlib.Analysis.Convex.Topology
import Mathlib.Data.Set.Card
import Mathlib.LinearAlgebra.Basis.VectorSpace
import QOU.Transcendental.MathlibExt.PiecewiseSmooth.Restrict

/-!
# The squares of a grid on which a piecewise smooth form is not smooth

Let `Z` be a polyhedron that is made of finitely many triangles and segments, and let `η` be a
differential form that is smooth on each triangle. A parallelogram inside `Z` is divided into `N²`
equal parallelograms. The form is smooth on all of them except at most `3 l N`, where `l` is the
number of segments, the edges of the triangles included.

Archimedean step: T1 ncard_not_smoothOn_le

-- Ref: [yekutieli2015] arXiv:1007.1250, Lemma 4.4.13
-/

set_option autoImplicit false

namespace MathlibExt.PiecewiseSmooth

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {r : ℕ}

/-- The standard triangle in the plane. -/
def triangle : Set (ℝ × ℝ) := {p | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1}

/-- The unit square in the plane. -/
def square : Set (ℝ × ℝ) := {p | (0 ≤ p.1 ∧ p.1 ≤ 1) ∧ 0 ≤ p.2 ∧ p.2 ≤ 1}

/-- The closed square `(i, j)` of the division of the unit square into `N²` squares. -/
def cell (N : ℕ) (p : Fin N × Fin N) : Set (ℝ × ℝ) :=
  {x | (((p.1 : ℕ) : ℝ) ≤ N * x.1 ∧ N * x.1 ≤ (p.1 : ℕ) + 1) ∧
    ((p.2 : ℕ) : ℝ) ≤ N * x.2 ∧ N * x.2 ≤ (p.2 : ℕ) + 1}

/-- A division of `Z` into the triangles `oᵢ + Lᵢ(triangle)` and the segments `[a_j, b_j]`, such
that `η` is smooth on each triangle. Two triangles meet only in points of the segments, so the
segments contain the edges at which triangles are glued; in a triangulation they are all the edges
and the segments that are not in a triangle. -/
structure Pieces (Z : Set E) (η : E → E [⋀^Fin r]→L[ℝ] F) (m l : ℕ) where
  /-- The corner `oᵢ` of the triangle `i`. -/
  corner : Fin m → E
  /-- The linear map `Lᵢ` that gives the two sides at this corner. -/
  sides : Fin m → ℝ × ℝ →L[ℝ] E
  /-- One end of the segment `j`. -/
  start : Fin l → E
  /-- The other end of the segment `j`. -/
  stop : Fin l → E
  injective : ∀ i, Function.Injective (sides i)
  cover : Z ⊆ (⋃ i, (fun p => corner i + sides i p) '' triangle) ∪
    ⋃ j, segment ℝ (start j) (stop j)
  meet : ∀ i i', i ≠ i' → ∀ x ∈ (fun p => corner i + sides i p) '' triangle,
    x ∈ (fun p => corner i' + sides i' p) '' triangle → ∃ j, x ∈ segment ℝ (start j) (stop j)
  smooth : ∀ i, SmoothOn (corner i) (sides i) η triangle

/-- **The number of squares on which a piecewise smooth form is not smooth.** Let `η` be smooth on
the triangles of a division of `Z` with `l` segments, and let the injective affine map `o + L` send
the unit square into `Z`. Then `η` is not smooth on at most `3 l N` of the `N²` parts.

**Why.** A part that does not meet a segment is connected and is covered by the triangles, which are
disjoint outside the segments. So it is inside one triangle, and `η` is smooth on it. The points of
the plane that `o + L` sends to one segment are on one line, and a line meets at most `3 N` squares
of the grid. -/
theorem ncard_not_smoothOn_le {Z : Set E} {η : E → E [⋀^Fin r]→L[ℝ] F} {m l : ℕ}
    (D : Pieces Z η m l) {o : E} {L : ℝ × ℝ →L[ℝ] E} (hL : Function.Injective L)
    (hZ : ∀ p ∈ square, o + L p ∈ Z) {N : ℕ} (hN : 0 < N) :
    {p | ¬SmoothOn o L η (cell N p)}.ncard ≤ 3 * l * N := by
  have hN' : (0 : ℝ) < N := Nat.cast_pos.2 hN
  -- a linear form that is constant on the segment and not on the plane
  have hline : ∀ d : E, ∃ f : E →ₗ[ℝ] ℝ, f d = 0 ∧ (f (L (1, 0)) ≠ 0 ∨ f (L (0, 1)) ≠ 0) := by
    intro d
    by_cases h1 : L (1, 0) ∈ Submodule.span ℝ {d}
    · by_cases h2 : L (0, 1) ∈ Submodule.span ℝ {d}
      · exfalso
        obtain ⟨s, hs⟩ := Submodule.mem_span_singleton.1 h1
        obtain ⟨t, ht⟩ := Submodule.mem_span_singleton.1 h2
        have h3 : L (t, -s) = L 0 := by
          have e : ((t, -s) : ℝ × ℝ) = t • ((1, 0) : ℝ × ℝ) + (-s) • ((0, 1) : ℝ × ℝ) := by
            ext <;> simp
          rw [e, map_add, map_smul, map_smul, ← hs, ← ht, smul_smul, smul_smul, ← add_smul,
            map_zero, show t * s + -s * t = 0 by ring, zero_smul]
        have h4 := Prod.ext_iff.1 (hL h3)
        have h5 : s = 0 := by simpa using h4.2
        rw [h5, zero_smul] at hs
        have h6 := Prod.ext_iff.1 (hL (hs.symm.trans (map_zero L).symm))
        exact one_ne_zero h6.1
      · obtain ⟨f, hf, hle⟩ := Submodule.exists_le_ker_of_notMem h2
        exact ⟨f, hle (Submodule.mem_span_singleton_self d), Or.inr hf⟩
    · obtain ⟨f, hf, hle⟩ := Submodule.exists_le_ker_of_notMem h1
      exact ⟨f, hle (Submodule.mem_span_singleton_self d), Or.inl hf⟩
  -- one segment
  let S : Fin l → Set (Fin N × Fin N) := fun j =>
    {p | ∃ x ∈ cell N p, o + L x ∈ segment ℝ (D.start j) (D.stop j)}
  have hS : ∀ j, (S j).toFinite.toFinset.card ≤ 3 * N := by
    intro j
    obtain ⟨f, hf, hne⟩ := hline (D.stop j - D.start j)
    refine GridLineCount.card_le (c := N * (f (D.start j) - f o)) hne _ fun p hp => ?_
    obtain ⟨x, ⟨⟨h1, h2⟩, h3, h4⟩, hx⟩ := (Set.Finite.mem_toFinset _).1 hp
    refine ⟨N * x.1, N * x.2, h1, h2, h3, h4, ?_⟩
    rw [segment_eq_image'] at hx
    obtain ⟨t, -, ht⟩ := hx
    have e : x = x.1 • ((1, 0) : ℝ × ℝ) + x.2 • ((0, 1) : ℝ × ℝ) := by ext <;> simp
    have h5 := congrArg f ht
    rw [e] at h5
    simp only [map_add, map_smul, hf, smul_eq_mul, mul_zero, add_zero] at h5
    linear_combination -(N : ℝ) * h5
  -- a part that meets no segment is inside one triangle
  have hsub : {p | ¬SmoothOn o L η (cell N p)} ⊆
      ((Finset.univ.biUnion fun j => (S j).toFinite.toFinset : Finset (Fin N × Fin N)) :
        Set (Fin N × Fin N)) := by
    intro p hp
    by_contra hno
    have hmiss : ∀ j, ∀ x ∈ cell N p, o + L x ∉ segment ℝ (D.start j) (D.stop j) :=
      fun j x hx h => hno (Finset.mem_coe.2 (Finset.mem_biUnion.2
        ⟨j, Finset.mem_univ j, (Set.Finite.mem_toFinset _).2 ⟨x, hx, h⟩⟩))
    have hc : ∀ a b : ℝ, 0 ≤ a → a ≤ 1 → 0 ≤ b → b ≤ 1 →
        ((((p.1 : ℕ) + a) / N, ((p.2 : ℕ) + b) / N) : ℝ × ℝ) ∈ cell N p := by
      intro a b h1 h2 h3 h4
      simp only [cell, Set.mem_setOf_eq, mul_div_cancel₀ _ hN'.ne']
      exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
    have hconv : Convex ℝ (cell N p) := by
      intro x hx y hy a b ha hb hab
      obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hx
      obtain ⟨⟨g1, g2⟩, g3, g4⟩ := hy
      have key : ∀ u v w w' : ℝ, w ≤ N * u → N * u ≤ w' → w ≤ N * v → N * v ≤ w' →
          w ≤ N * (a * u + b * v) ∧ N * (a * u + b * v) ≤ w' := by
        intro u v w w' k1 k2 k3 k4
        have e : (N : ℝ) * (a * u + b * v) = a * (N * u) + b * (N * v) := by ring
        have e1 : ∀ z : ℝ, z = a * z + b * z := fun z => by rw [← add_mul, hab, one_mul]
        rw [e]
        constructor
        · rw [e1 w]
          exact add_le_add (mul_le_mul_of_nonneg_left k1 ha) (mul_le_mul_of_nonneg_left k3 hb)
        · rw [e1 w']
          exact add_le_add (mul_le_mul_of_nonneg_left k2 ha) (mul_le_mul_of_nonneg_left k4 hb)
      exact ⟨key _ _ _ _ h1 h2 g1 g2, key _ _ _ _ h3 h4 g3 g4⟩
    have hsq : cell N p ⊆ square := by
      rintro x ⟨⟨h1, h2⟩, h3, h4⟩
      have key : ∀ (i : Fin N) (u : ℝ), ((i : ℕ) : ℝ) ≤ N * u → N * u ≤ (i : ℕ) + 1 →
          0 ≤ u ∧ u ≤ 1 := by
        intro i u k1 k2
        have k3 : ((i : ℕ) : ℝ) + 1 ≤ N := by exact_mod_cast i.2
        exact ⟨nonneg_of_mul_nonneg_right ((Nat.cast_nonneg _).trans k1) hN',
          le_of_mul_le_mul_left (by linarith) hN'⟩
      exact ⟨key _ _ h1 h2, key _ _ h3 h4⟩
    have hφ : Continuous fun x : ℝ × ℝ => o + L x := continuous_const.add L.continuous
    have htri : IsCompact triangle := by
      refine (isCompact_Icc (a := ((0, 0) : ℝ × ℝ)) (b := (1, 1))).of_isClosed_subset ?_ ?_
      · exact (isClosed_le continuous_const continuous_fst).inter
          ((isClosed_le continuous_const continuous_snd).inter
            (isClosed_le (continuous_fst.add continuous_snd) continuous_const))
      · rintro x ⟨h1, h2, h3⟩
        exact ⟨⟨h1, h2⟩, ⟨by linarith, by linarith⟩⟩
    obtain ⟨i, hi⟩ := exists_subset_of_isPreconnected (C := cell N p) hconv.isPreconnected
      ⟨_, hc 0 0 le_rfl zero_le_one le_rfl zero_le_one⟩
      (T := fun i => (fun x => o + L x) ⁻¹' ((fun q => D.corner i + D.sides i q) '' triangle))
      (fun i => (htri.image (continuous_const.add (D.sides i).continuous)).isClosed.preimage hφ)
      (fun x hx => by
        rcases D.cover (hZ x (hsq hx)) with h | h
        · obtain ⟨i, hi⟩ := Set.mem_iUnion.1 h
          exact Set.mem_iUnion.2 ⟨i, hi⟩
        · obtain ⟨j, hj⟩ := Set.mem_iUnion.1 h
          exact absurd hj (hmiss j x hx))
      (fun i i' hne x hx h h' => by
        obtain ⟨j, hj⟩ := D.meet i i' hne _ h h'
        exact hmiss j x hx hj)
    refine hp (smoothOn_of_subset (D.smooth i) (D.injective i) (fun x hx => hi hx)
      (c := (((p.1 : ℕ) + 0) / N, ((p.2 : ℕ) + 0) / N)) (ε := 1 / N) (one_div_ne_zero hN'.ne')
      (hc 0 0 le_rfl zero_le_one le_rfl zero_le_one) ?_ ?_)
    · convert hc 1 0 zero_le_one le_rfl le_rfl zero_le_one using 1
      ext <;> simp [add_div]
    · convert hc 0 1 le_rfl zero_le_one zero_le_one le_rfl using 1
      ext <;> simp [add_div]
  refine (Set.ncard_le_ncard hsub (Finset.finite_toSet _)).trans ?_
  rw [Set.ncard_coe_finset]
  refine Finset.card_biUnion_le.trans ((Finset.sum_le_sum fun j _ => hS j).trans ?_)
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]
  exact le_of_eq (by ring)

end MathlibExt.PiecewiseSmooth

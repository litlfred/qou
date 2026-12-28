import MathlibExt.ThreeSymmetricCompactSix

/-!
# Compact Lie algebras of dimension 7 and the isotropy algebra `𝔲(1)`

Lemma 5.1 of Butruille allows the isotropy algebra `𝔲(1)` for a homogeneous nearly Kähler manifold
of dimension 6, so the group has dimension 7. This file proves that such a group adds nothing: its
commutator algebra has dimension 6, is a complement of the isotropy algebra, and is `𝔰𝔬(3) ⊕ 𝔰𝔬(3)`.
So the space is the one of isotropy algebra `0`, which `ThreeSymmetricCompactSix` describes.

* `IsCompactBracket.not_rank_one`: in dimension more than 5 no centralizer is a line. The proof
  compares the planes that a unit vector `x` rotates. If `l` is the largest factor of rotation, then
  the bracket with the plane of `l` moves a plane of factor `n` to a plane of factor `l - n`
  (`weight_step`), and the lengths of the brackets force `2 n = l` (`weight_half`). Two different
  planes of factor `l / 2` have a bracket whose length would be negative.
* `IsCompactBracket.finrank_ne_four`, `IsCompactBracket.finrank_ne_seven`: there is no bracket with
  centre zero in dimension 4 or 7.
* `commutator_complement`: a bracket with an invariant inner product in dimension 7, of which one
  line `a` and the commutators span everything. The commutators have dimension 6, do not contain
  `a`, and have centre zero.

The invariant inner product is a hypothesis: it states that the group is compact. The proof uses no
classification of semisimple Lie algebras.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.ThreeSymmetric

open Module
open scoped InnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]

/-- An injective skew map on a nonzero invariant subspace has a plane on which it is a rotation with
the largest possible factor. -/
theorem exists_top_plane {A : V →ₗ[ℝ] V} (hA : ∀ x y, ⟪A x, y⟫_ℝ = -⟪x, A y⟫_ℝ)
    {S : Submodule ℝ V} (hS : ∀ x ∈ S, A x ∈ S) (hinj : ∀ x ∈ S, A x = 0 → x = 0) (hne : S ≠ ⊥) :
    ∃ u ∈ S, ∃ v ∈ S, ∃ l : ℝ, 0 < l ∧ ⟪u, u⟫_ℝ = 1 ∧ ⟪v, v⟫_ℝ = 1 ∧ A u = l • v ∧ A v = -(l • u) ∧
      ∀ z ∈ S, ⟪A z, A z⟫_ℝ ≤ l ^ 2 * ⟪z, z⟫_ℝ := by
  have : Nontrivial S := (Submodule.nontrivial_iff_ne_bot).2 hne
  let B : S →ₗ[ℝ] S := A.restrict hS
  have hB : ∀ x y : S, ⟪B x, y⟫_ℝ = -⟪x, B y⟫_ℝ := fun x y => hA x y
  let T : S →ₗ[ℝ] S := -(B ∘ₗ B)
  have hTi : ∀ x y : S, ⟪T x, y⟫_ℝ = ⟪B x, B y⟫_ℝ := fun x y => by
    change ⟪-(B (B x)), y⟫_ℝ = _
    rw [inner_neg_left, hB, neg_neg]
  have hT : T.IsSymmetric := fun x y => by
    rw [hTi, real_inner_comm (T y) x, hTi, real_inner_comm]
  have ht := hT.hasEigenvalue_iSup_of_finiteDimensional
  set t : ℝ := ⨆ x : { x : S // x ≠ 0 }, RCLike.re ⟪T x, x⟫_ℝ / ‖(x : S)‖ ^ 2 with htdef
  obtain ⟨u, hu⟩ := ht.exists_hasEigenvector
  have hu0 : u ≠ 0 := hu.2
  have hTu : T u = t • u := hu.apply_eq_smul
  -- the eigenvalue bounds `A`
  have hbound : ∀ z : S, ⟪B z, B z⟫_ℝ ≤ t * ⟪z, z⟫_ℝ := fun z => by
    by_cases hz : z = 0
    · simp [hz]
    have hp : 0 < ‖z‖ ^ 2 := by positivity
    have hbdd : BddAbove (Set.range fun x : { x : S // x ≠ 0 } =>
        RCLike.re ⟪T x, x⟫_ℝ / ‖(x : S)‖ ^ 2) := by
      refine ⟨‖LinearMap.toContinuousLinearMap T‖, ?_⟩
      rintro _ ⟨⟨x, hx⟩, rfl⟩
      have hp : 0 < ‖x‖ ^ 2 := by positivity
      change ⟪T x, x⟫_ℝ / ‖x‖ ^ 2 ≤ _
      rw [div_le_iff₀ hp]
      have h1 := real_inner_le_norm (T x) x
      have h2 : ‖T x‖ ≤ ‖LinearMap.toContinuousLinearMap T‖ * ‖x‖ :=
        (LinearMap.toContinuousLinearMap T).le_opNorm x
      nlinarith [norm_nonneg x]
    have h1 : ⟪T z, z⟫_ℝ / ‖z‖ ^ 2 ≤ t := le_ciSup hbdd ⟨z, hz⟩
    rw [div_le_iff₀ hp, hTi] at h1
    rwa [real_inner_self_eq_norm_sq z]
  have huu : 0 < ⟪u, u⟫_ℝ := real_inner_self_pos.2 hu0
  have hBu : B u ≠ 0 := fun e => hu0 (Subtype.ext (hinj u u.2 (congrArg Subtype.val e)))
  have htpos : 0 < t := by
    have h1 : ⟪B u, B u⟫_ℝ = t * ⟪u, u⟫_ℝ := by rw [← hTi, hTu, real_inner_smul_left]
    have h2 : 0 < ⟪B u, B u⟫_ℝ := real_inner_self_pos.2 hBu
    rw [h1] at h2
    exact (mul_pos_iff_of_pos_right huu).1 h2
  -- normalise
  have hAA : A (A u) = -(t • (u : V)) := by
    have := congrArg Subtype.val hTu
    change -(A (A u)) = t • (u : V) at this
    rw [← this, neg_neg]
  have hAuu : ⟪A u, A u⟫_ℝ = t * ⟪(u : V), u⟫_ℝ := by
    rw [hA, hAA, inner_neg_right, neg_neg, real_inner_smul_right]
  have nu : ‖(u : V)‖ ≠ 0 := norm_ne_zero_iff.2 fun e => hu0 (Subtype.ext e)
  have nA : ‖A u‖ ≠ 0 := norm_ne_zero_iff.2 fun e => hBu (Subtype.ext e)
  let k := ‖(u : V)‖⁻¹
  let l := ‖A u‖ * k
  have hl : 0 < l := mul_pos (norm_pos_iff.2 (norm_ne_zero_iff.1 nA))
    (inv_pos.2 (norm_pos_iff.2 (norm_ne_zero_iff.1 nu)))
  have hk : k ^ 2 * ⟪(u : V), u⟫_ℝ = 1 := by
    rw [real_inner_self_eq_norm_sq, ← mul_pow, inv_mul_cancel₀ nu, one_pow]
  have hl2 : l ^ 2 = t := by
    rw [mul_pow, ← real_inner_self_eq_norm_sq, hAuu, mul_assoc, mul_comm ⟪(u : V), u⟫_ℝ, hk,
      mul_one]
  refine ⟨k • (u : V), S.smul_mem _ u.2, (l⁻¹ * k) • A u, S.smul_mem _ (hS _ u.2), l, hl, ?_, ?_,
    ?_, ?_, fun z hz => ?_⟩
  · rw [real_inner_smul_left, real_inner_smul_right, ← mul_assoc, ← sq]
    exact hk
  · rw [real_inner_smul_left, real_inner_smul_right, hAuu, ← hl2]
    have : (l⁻¹ * k) * ((l⁻¹ * k) * (l ^ 2 * ⟪(u : V), u⟫_ℝ)) =
      (l⁻¹ * l) ^ 2 * (k ^ 2 * ⟪(u : V), u⟫_ℝ) := by ring
    rw [this, inv_mul_cancel₀ hl.ne', one_pow, one_mul]
    exact hk
  · rw [map_smul, smul_smul, ← mul_assoc, mul_inv_cancel₀ hl.ne', one_mul]
  · rw [map_smul, hAA, smul_neg, smul_smul, smul_smul, ← hl2]
    congr 2
    rw [show l⁻¹ * k * l ^ 2 = l⁻¹ * l * (l * k) by ring, inv_mul_cancel₀ hl.ne', one_mul]
  · rw [hl2]
    exact hbound ⟨z, hz⟩

variable {br : V →ₗ[ℝ] V →ₗ[ℝ] V} (h : IsCompactBracket br)
include h

/-- Two weight planes of `x` and the bracket between them. -/
theorem IsCompactBracket.weight_identity {x u v w w' : V} {l n N : ℝ} (hu : br x u = l • v)
    (hv : br x v = -(l • u)) (hw : br x w = n • w') (hw' : br x w' = -(n • w))
    (huv : br u v = l • x) (hN : ⟪w', w'⟫_ℝ = N) :
    l * n * N = ⟪br u w, br v w'⟫_ℝ - ⟪br u w', br v w⟫_ℝ ∧
    br x (br u w - br v w') = (l + n) • (br u w' + br v w) ∧
    br x (br u w' + br v w) = -((l + n) • (br u w - br v w')) ∧
    br x (br u w + br v w') = -((l - n) • (br u w' - br v w)) ∧
    br x (br u w' - br v w) = (l - n) • (br u w + br v w') := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · have e : br u (br v w) - br v (br u w) = (l * n) • w' := by
      have := h.jacobi u v w
      rw [huv, map_smul, LinearMap.smul_apply, hw, smul_smul] at this
      rw [this, add_sub_cancel_right]
    have e2 := congrArg (fun z => ⟪z, w'⟫_ℝ) e
    simp only [inner_sub_left, real_inner_smul_left, hN] at e2
    rw [h.inv u (br v w) w', h.inv v (br u w) w'] at e2
    rw [← e2, real_inner_comm (br v w) (br u w')]
    ring
  all_goals
    simp only [map_add, map_sub, h.jacobi x, hu, hv, hw, hw', map_smul, map_neg,
      LinearMap.smul_apply, LinearMap.neg_apply]
    module

theorem IsCompactBracket.inner_left (x y : V) : ⟪x, br x y⟫_ℝ = 0 := by
  have := h.inv x x y
  rw [h.self, inner_zero_left] at this
  linarith

/-- The bracket of two vectors that `x` rotates into each other. -/
theorem IsCompactBracket.bracket_plane {x w w' : V} {n : ℝ} (hx : ⟪x, x⟫_ℝ = 1)
    (hker : ∀ y, br x y = 0 → ∃ a : ℝ, y = a • x) (hw : br x w = n • w')
    (hw' : br x w' = -(n • w)) (hN : ⟪w', w'⟫_ℝ = 1) : br w w' = n • x := by
  obtain ⟨a, ha⟩ := hker (br w w') (by
    rw [h.jacobi, hw, hw', map_neg, map_smul, map_smul, LinearMap.smul_apply, h.self, h.self]
    simp)
  have h1 : ⟪br x w, w'⟫_ℝ = a := by
    have e1 := h.inv w x w'
    rw [ha, real_inner_smul_right, hx, mul_one, h.anti w x, inner_neg_left, neg_inj] at e1
    exact e1
  rw [hw, real_inner_smul_left, hN, mul_one] at h1
  rw [ha, h1]

/-- The largest rotation plane of `x` moves another plane of weight `n` to one of weight `l - n`. -/
theorem IsCompactBracket.weight_step {x u v : V} {l : ℝ} (hx : ⟪x, x⟫_ℝ = 1)
    (hker : ∀ y, br x y = 0 → ∃ a : ℝ, y = a • x) (hl : 0 < l) (hu : br x u = l • v)
    (hv : br x v = -(l • u)) (huv : br u v = l • x)
    (htop : ∀ z, ⟪x, z⟫_ℝ = 0 → ⟪br x z, br x z⟫_ℝ ≤ l ^ 2 * ⟪z, z⟫_ℝ) {w w' : V} {n N : ℝ}
    (hn : 0 < n) (hnl : n ≤ l) (hw : br x w = n • w') (hw' : br x w' = -(n • w))
    (hNp : 0 < N) (hN' : ⟪w', w'⟫_ℝ = N) (wu : ⟪w, u⟫_ℝ = 0) (wv : ⟪w, v⟫_ℝ = 0) :
    0 < l - n ∧ br x (br u w) = (l - n) • (-br u w') ∧ br x (-br u w') = -((l - n) • br u w) ∧
      ⟪br u w, br u w⟫_ℝ = l * n * N / 2 ∧ ⟪-br u w', -br u w'⟫_ℝ = l * n * N / 2 ∧
      ⟪br u w, u⟫_ℝ = 0 ∧ ⟪br u w, v⟫_ℝ = 0 := by
  obtain ⟨i1, i2, i3, i4, i5⟩ := h.weight_identity hu hv hw hw' huv hN'
  have hln : l + n ≠ 0 := by positivity
  have orth : ∀ y z : V, ∀ c : ℝ, c ≠ 0 → br x y = c • z → ⟪x, z⟫_ℝ = 0 := fun y z c hc hz => by
    have := h.inner_left x y
    rw [hz, real_inner_smul_right, mul_eq_zero] at this
    exact this.resolve_left hc
  -- the components of weight `l + n` vanish
  have o1 := orth _ _ _ hln i2
  have o2 := orth _ _ (-(l + n)) (neg_ne_zero.2 hln) (by rw [i3, neg_smul])
  have t1 := htop _ o1
  have t2 := htop _ o2
  rw [i3, inner_neg_neg, real_inner_smul_left, real_inner_smul_right] at t1
  rw [i2, real_inner_smul_left, real_inner_smul_right] at t2
  have q1 := real_inner_self_nonneg (x := br u w - br v w')
  have q2 := real_inner_self_nonneg (x := br u w' + br v w)
  have pq : ⟪br u w - br v w', br u w - br v w'⟫_ℝ + ⟪br u w' + br v w, br u w' + br v w⟫_ℝ = 0 :=
    by
    have : 0 < 2 * l * n + n ^ 2 := by positivity
    nlinarith
  have p0 : br v w' = br u w := (sub_eq_zero.1 (inner_self_eq_zero.1
    (by linarith : ⟪br u w - br v w', br u w - br v w'⟫_ℝ = 0))).symm
  have q0 : br v w = -br u w' := (eq_neg_of_add_eq_zero_right (inner_self_eq_zero.1
    (by linarith : ⟪br u w' + br v w, br u w' + br v w⟫_ℝ = 0)))
  rw [p0, q0] at i1 i4 i5
  have two : ∀ y : V, y + y = (2 : ℝ) • y := fun y => (two_smul ℝ y).symm
  have j1 : br x (br u w) = (l - n) • (-br u w') := by
    have : (2 : ℝ) • br x (br u w) = (2 : ℝ) • ((l - n) • (-br u w')) := by
      rw [← map_smul, ← two, i4]; module
    exact smul_right_injective V two_ne_zero this
  have j2 : br x (-br u w') = -((l - n) • br u w) := by
    have : (2 : ℝ) • br x (-br u w') = (2 : ℝ) • (-((l - n) • br u w)) := by
      have e : (2 : ℝ) • br x (-br u w') = -br x (br u w' - -br u w') := by
        rw [sub_neg_eq_add, two, map_neg, map_smul]; module
      rw [e, i5]; module
    exact smul_right_injective V two_ne_zero this
  rw [inner_neg_right, sub_neg_eq_add] at i1
  have wv' : ⟪w', v⟫_ℝ = 0 := by
    have := h.inv x w v
    rw [hw, hv, inner_neg_right, real_inner_smul_left, real_inner_smul_right, wu, mul_zero,
      neg_zero, neg_zero, mul_eq_zero] at this
    exact this.resolve_left hn.ne'
  have xu : ∀ y, ⟪y, v⟫_ℝ = 0 → ⟪br u y, x⟫_ℝ = 0 := fun y hy => by
    rw [h.inv, h.anti u x, hu, inner_neg_right, neg_neg, real_inner_smul_right, hy, mul_zero]
  have hpos : 0 < l * n * N := by positivity
  have hln' : 0 < l - n := by
    refine lt_of_le_of_ne (by linarith) fun e => ?_
    rw [← e, zero_smul] at j1
    rw [← e, zero_smul, neg_zero, map_neg, neg_eq_zero] at j2
    have zero : ∀ y, ⟪y, v⟫_ℝ = 0 → br x (br u y) = 0 → br u y = 0 := fun y hy h0 => by
      obtain ⟨a, ha⟩ := hker _ h0
      have := xu y hy
      rw [ha, real_inner_smul_left, hx, mul_one] at this
      rw [ha, this, zero_smul]
    rw [zero w wv j1, zero w' wv' j2, inner_zero_left, add_zero] at i1
    linarith
  have eqn : ⟪br u w, br u w⟫_ℝ = ⟪br u w', br u w'⟫_ℝ := by
    have := h.inv x (br u w) (-br u w')
    rw [j1, j2, real_inner_smul_left, inner_neg_right (br u w), neg_neg, real_inner_smul_right,
      inner_neg_neg] at this
    exact (mul_left_cancel₀ hln'.ne' this).symm
  refine ⟨hln', j1, j2, by linarith, by rw [inner_neg_neg]; linarith, ?_, ?_⟩
  · rw [real_inner_comm]; exact h.inner_left u w
  · rw [h.inv, huv, real_inner_smul_right]
    have := h.inner_left x w'
    rw [hw', inner_neg_right, real_inner_smul_right, neg_eq_zero, mul_eq_zero] at this
    rw [real_inner_comm, this.resolve_left hn.ne', mul_zero, neg_zero]

/-- Every other rotation plane of `x` has half the largest weight. -/
theorem IsCompactBracket.weight_half {x u v : V} {l : ℝ} (hx : ⟪x, x⟫_ℝ = 1)
    (hker : ∀ y, br x y = 0 → ∃ a : ℝ, y = a • x) (hl : 0 < l) (hu : br x u = l • v)
    (hv : br x v = -(l • u)) (huv : br u v = l • x)
    (htop : ∀ z, ⟪x, z⟫_ℝ = 0 → ⟪br x z, br x z⟫_ℝ ≤ l ^ 2 * ⟪z, z⟫_ℝ) {w w' : V} {n N : ℝ}
    (hn : 0 < n) (hnl : n ≤ l) (hw : br x w = n • w') (hw' : br x w' = -(n • w))
    (hNp : 0 < N) (hN : ⟪w, w⟫_ℝ = N) (hN' : ⟪w', w'⟫_ℝ = N) (wu : ⟪w, u⟫_ℝ = 0)
    (wv : ⟪w, v⟫_ℝ = 0) : 2 * n = l := by
  -- one step gives `n ≤ l - n`
  have key : ∀ {w w' : V} {n N : ℝ}, 0 < n → n ≤ l → br x w = n • w' → br x w' = -(n • w) →
      0 < N → ⟪w, w⟫_ℝ = N → ⟪w', w'⟫_ℝ = N → ⟪w, u⟫_ℝ = 0 → ⟪w, v⟫_ℝ = 0 → n ≤ l - n :=
    fun {w w' n N} hn hnl hw hw' hNp hN hN' wu wv => by
      obtain ⟨a1, a2, a3, a4, a5, a6, a7⟩ :=
        h.weight_step hx hker hl hu hv huv htop hn hnl hw hw' hNp hN' wu wv
      have hN2 : 0 < l * n * N / 2 := by positivity
      obtain ⟨-, -, -, b4, -⟩ :=
        h.weight_step hx hker hl hu hv huv htop a1 (by linarith) a2 a3 hN2 a5 a6 a7
      have cs := real_inner_mul_inner_self_le w (br u (br u w))
      have e := h.inv u w (br u w)
      rw [a4] at e
      rw [hN, b4, show ⟪w, br u (br u w)⟫_ℝ = -(l * n * N / 2) by linarith] at cs
      have c1 : (l * n * N / 2) * (l * N / 2) * n ≤ (l * n * N / 2) * (l * N / 2) * (l - n) := by
        nlinarith
      exact le_of_mul_le_mul_left c1 (by positivity)
  have k1 := key hn hnl hw hw' hNp hN hN' wu wv
  obtain ⟨a1, a2, a3, a4, a5, a6, a7⟩ :=
    h.weight_step hx hker hl hu hv huv htop hn hnl hw hw' hNp hN' wu wv
  have k2 := key a1 (by linarith) a2 a3 (by positivity) a4 a5 a6 a7
  linarith

omit h in
/-- The vectors orthogonal to a finite family, and the dimension that is left. -/
theorem exists_orth_ne {m : ℕ} (f : Fin m → V) (hm : m < finrank ℝ V) :
    (Submodule.span ℝ (Set.range f))ᗮ ≠ ⊥ ∧
      ∀ z, z ∈ (Submodule.span ℝ (Set.range f))ᗮ ↔ ∀ i, ⟪f i, z⟫_ℝ = 0 := by
  refine ⟨fun e => ?_, fun z => ⟨fun hz i => hz _ (Submodule.subset_span ⟨i, rfl⟩), fun hz => ?_⟩⟩
  · have h1 := (Submodule.span ℝ (Set.range f)).finrank_add_finrank_orthogonal
    have h2 := finrank_range_le_card (R := ℝ) f
    rw [e, finrank_bot, add_zero] at h1
    rw [Fintype.card_fin] at h2
    have h3 : finrank ℝ (Submodule.span ℝ (Set.range f)) ≤ m := h2
    omega
  · rw [Submodule.mem_orthogonal]
    intro y hy
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hy
    · rintro _ ⟨i, rfl⟩; exact hz i
    · exact inner_zero_left _
    · intro a b _ _ ha hb; rw [inner_add_left, ha, hb, add_zero]
    · intro c a _ ha; rw [real_inner_smul_left, ha, mul_zero]

/-- **An element whose centralizer is a line exists only in dimension at most 5.** -/
theorem IsCompactBracket.not_rank_one (h6 : 5 < finrank ℝ V) {x : V} (hx : ⟪x, x⟫_ℝ = 1)
    (hker : ∀ y, br x y = 0 → ∃ a : ℝ, y = a • x) : False := by
  have hinj : ∀ y, ⟪x, y⟫_ℝ = 0 → br x y = 0 → y = 0 := fun y hy h0 => by
    obtain ⟨a, rfl⟩ := hker y h0
    rw [real_inner_smul_right, hx, mul_one] at hy
    rw [hy, zero_smul]
  -- the largest plane
  obtain ⟨n0, m0⟩ := exists_orth_ne ![x] (by omega)
  replace m0 : ∀ z, z ∈ (Submodule.span ℝ (Set.range ![x]))ᗮ ↔ ⟪x, z⟫_ℝ = 0 := fun z => by
    rw [m0]
    exact ⟨fun k => k 0, fun a i => by fin_cases i; exact a⟩
  obtain ⟨u, hu', v, hv', l, hl, uu, vv, hu, hv, top⟩ := exists_top_plane (A := br x) (h.inv x)
    (fun z _ => (m0 _).2 (h.inner_left x z)) (fun z hz => hinj z ((m0 z).1 hz)) n0
  have htop : ∀ z, ⟪x, z⟫_ℝ = 0 → ⟪br x z, br x z⟫_ℝ ≤ l ^ 2 * ⟪z, z⟫_ℝ := fun z hz =>
    top z ((m0 z).2 hz)
  have huv := h.bracket_plane hx hker hu hv vv
  -- two more planes
  have inv2 : ∀ {p q z : V} {k : ℝ}, br x q = -(k • p) → ⟪p, z⟫_ℝ = 0 → ⟪q, br x z⟫_ℝ = 0 :=
    fun {p q z k} hq hp => by
      have := h.inv x q z
      rw [hq, inner_neg_left, real_inner_smul_left, hp, mul_zero, neg_zero] at this
      linarith
  have inv1 : ∀ {p q z : V} {k : ℝ}, br x p = k • q → ⟪q, z⟫_ℝ = 0 → ⟪p, br x z⟫_ℝ = 0 :=
    fun {p q z k} hp hq => by
      have := h.inv x p z
      rw [hp, real_inner_smul_left, hq, mul_zero] at this
      linarith
  have le_top : ∀ {w w' : V} {n : ℝ}, 0 < n → ⟪x, w⟫_ℝ = 0 → br x w = n • w' → ⟪w, w⟫_ℝ = 1 →
      ⟪w', w'⟫_ℝ = 1 → n ≤ l := fun {w w' n} hn hw0 hw hN hN' => by
    have := htop w hw0
    rw [hw, real_inner_smul_left, real_inner_smul_right, hN, hN', mul_one, mul_one] at this
    nlinarith
  obtain ⟨n1, m1⟩ := exists_orth_ne ![x, u, v] (by omega)
  have m1' : ∀ z, z ∈ (Submodule.span ℝ (Set.range ![x, u, v]))ᗮ ↔
      ⟪x, z⟫_ℝ = 0 ∧ ⟪u, z⟫_ℝ = 0 ∧ ⟪v, z⟫_ℝ = 0 := fun z => by
    rw [m1]
    exact ⟨fun k => ⟨k 0, k 1, k 2⟩, fun ⟨a, b, c⟩ i => by fin_cases i <;> assumption⟩
  obtain ⟨w, hw0, w', hw0', n, hn, ww, ww', hw, hw', -⟩ := exists_top_plane (A := br x) (h.inv x)
    (fun z hz => by
      rw [m1'] at hz ⊢
      exact ⟨h.inner_left x z, inv1 hu hz.2.2, inv2 hv hz.2.1⟩)
    (fun z hz => hinj z ((m1' z).1 hz).1) n1
  rw [m1'] at hw0 hw0'
  have e1 := h.weight_half hx hker hl hu hv huv htop hn (le_top hn hw0.1 hw ww ww') hw hw' one_pos
    ww ww' (by rw [real_inner_comm]; exact hw0.2.1) (by rw [real_inner_comm]; exact hw0.2.2)
  obtain ⟨n2, m2⟩ := exists_orth_ne ![x, u, v, w, w'] h6
  have m2' : ∀ z, z ∈ (Submodule.span ℝ (Set.range ![x, u, v, w, w']))ᗮ ↔ ⟪x, z⟫_ℝ = 0 ∧
      ⟪u, z⟫_ℝ = 0 ∧ ⟪v, z⟫_ℝ = 0 ∧ ⟪w, z⟫_ℝ = 0 ∧ ⟪w', z⟫_ℝ = 0 := fun z => by
    rw [m2]
    exact ⟨fun k => ⟨k 0, k 1, k 2, k 3, k 4⟩, fun ⟨a, b, c, d, e⟩ i => by
      fin_cases i <;> assumption⟩
  obtain ⟨z, hz0, z', hz0', m, hm, zz, zz', hz, hz', -⟩ := exists_top_plane (A := br x) (h.inv x)
    (fun z hz => by
      rw [m2'] at hz ⊢
      exact ⟨h.inner_left x z, inv1 hu hz.2.2.1, inv2 hv hz.2.1, inv1 hw hz.2.2.2.2,
        inv2 hw' hz.2.2.2.1⟩)
    (fun z hz => hinj z ((m2' z).1 hz).1) n2
  rw [m2'] at hz0 hz0'
  have e2 := h.weight_half hx hker hl hu hv huv htop hm (le_top hm hz0.1 hz zz zz') hz hz' one_pos
    zz zz' (by rw [real_inner_comm]; exact hz0.2.1) (by rw [real_inner_comm]; exact hz0.2.2.1)
  obtain rfl : m = n := by linarith
  -- both planes have the same weight, so their bracket has no component of weight zero
  obtain ⟨i1, -, -, i4, i5⟩ :=
    h.weight_identity hw hw' hz hz' (h.bracket_plane hx hker hw hw' ww') zz'
  rw [sub_self, zero_smul, neg_zero] at i4
  rw [sub_self, zero_smul] at i5
  have x1 : ∀ y, ⟪w', y⟫_ℝ = 0 → ⟪x, br w y⟫_ℝ = 0 := fun y hy => by
    have := h.inv w x y
    rw [h.anti w x, hw, inner_neg_left, real_inner_smul_left, hy] at this
    linarith
  have x2 : ∀ y, ⟪w, y⟫_ℝ = 0 → ⟪x, br w' y⟫_ℝ = 0 := fun y hy => by
    have := h.inv w' x y
    rw [h.anti w' x, hw', neg_neg, real_inner_smul_left, hy] at this
    linarith
  have r1 := hinj _ (by rw [inner_add_right, x1 z hz0.2.2.2.2, x2 z' hz0'.2.2.2.1, add_zero]) i4
  have r2 := hinj _ (by rw [inner_sub_right, x1 z' hz0'.2.2.2.2, x2 z hz0.2.2.2.1, sub_zero]) i5
  rw [eq_neg_of_add_eq_zero_right r1, ← sub_eq_zero.1 r2, inner_neg_right] at i1
  have q1 := real_inner_self_nonneg (x := br w z)
  have q2 := real_inner_self_nonneg (x := br w z')
  have : 0 < m * m * 1 := by positivity
  linarith

/-- **No compact Lie algebra with centre zero has dimension 4.** -/
theorem IsCompactBracket.finrank_ne_four : finrank ℝ V ≠ 4 := fun h4 => by
  have : Nontrivial V := nontrivial_of_finrank_pos (R := ℝ) (by omega)
  obtain ⟨x, hx⟩ := exists_ne (0 : V)
  have hW : finrank ℝ (LinearMap.ker (br x))ᗮ = 2 := by
    obtain ⟨m, hm⟩ := h.even_orth x
    have e := h.finrank_ker x
    have p : 0 < finrank ℝ (LinearMap.ker (br x)) := by
      have : Nontrivial (LinearMap.ker (br x)) := ⟨⟨x, h.self x⟩, 0, fun e =>
        hx (congrArg Subtype.val e)⟩
      exact finrank_pos
    have q : finrank ℝ (LinearMap.ker (br x)) ≠ 4 := fun e6 => hx (h.center x fun y => by
      have : LinearMap.ker (br x) = ⊤ := Submodule.eq_top_of_finrank_eq (by rw [e6, h4])
      exact LinearMap.mem_ker.1 (this ▸ Submodule.mem_top))
    omega
  -- the complement of the ideal of dimension 3 is a central line
  obtain ⟨I, h1, -, -, -, comm⟩ := h.exists_ideal_of_plane hW
  obtain ⟨⟨y, hy⟩, hy0, hy1⟩ := finrank_eq_one_iff'.1 (show finrank ℝ I = 1 by omega)
  refine hy0 (Subtype.ext (h.center y fun z => ?_))
  obtain ⟨a, ha, b, hb, rfl⟩ := I.exists_add_mem_mem_orthogonal z
  obtain ⟨c, hc⟩ := hy1 ⟨a, ha⟩
  have hc' : c • y = a := congrArg Subtype.val hc
  rw [map_add, ← hc', map_smul, h.self, h.anti y b, comm b hb y hy, smul_zero, neg_zero, add_zero]

omit [FiniteDimensional ℝ V] in
/-- The bracket on an ideal that commutes with its orthogonal complement. -/
theorem IsCompactBracket.restrict {I : Submodule ℝ V} [I.HasOrthogonalProjection]
    (hI : ∀ x, ∀ y ∈ I, br x y ∈ I) (hI' : ∀ x ∈ Iᗮ, ∀ y ∈ I, br x y = 0) :
    IsCompactBracket (LinearMap.mk₂ ℝ (fun x y : I => (⟨br x y, hI x y y.2⟩ : I))
      (fun a b c => Subtype.ext (by simp)) (fun a b c => Subtype.ext (by simp))
      (fun a b c => Subtype.ext (by simp)) (fun a b c => Subtype.ext (by simp))) where
  anti x y := Subtype.ext (h.anti x y)
  jacobi x y z := Subtype.ext (h.jacobi x y z)
  inv x y z := h.inv x y z
  center x hx := Subtype.ext (h.center x fun y => by
    obtain ⟨a, ha, b, hb, rfl⟩ := I.exists_add_mem_mem_orthogonal y
    have e : br x a = 0 := congrArg Subtype.val (hx ⟨a, ha⟩)
    rw [map_add, e, h.anti _ b, hI' b hb x x.2, neg_zero, add_zero])

/-- **No compact Lie algebra with centre zero has dimension 7.** The dimension of a centralizer is
odd. It is not 1 by `not_rank_one`, and an element whose centralizer has dimension 5 gives an ideal
of dimension 4, which `finrank_ne_four` excludes. If the centralizer of `x` has dimension 3, then
some `y - t • x` in it kills a plane that `x` rotates, so its centralizer has dimension 5. -/
theorem IsCompactBracket.finrank_ne_seven : finrank ℝ V ≠ 7 := fun h7 => by
  have : Nontrivial V := nontrivial_of_finrank_pos (R := ℝ) (by omega)
  -- the dimension of a centralizer is 3
  have dims : ∀ x, x ≠ 0 → finrank ℝ (LinearMap.ker (br x)) = 3 := fun x hx => by
    obtain ⟨m, hm⟩ := h.even_orth x
    have e := h.finrank_ker x
    have q : finrank ℝ (LinearMap.ker (br x)) ≠ 7 := fun e6 => hx (h.center x fun y => by
      have : LinearMap.ker (br x) = ⊤ := Submodule.eq_top_of_finrank_eq (by rw [e6, h7])
      exact LinearMap.mem_ker.1 (this ▸ Submodule.mem_top))
    have q5 : finrank ℝ (LinearMap.ker (br x)) ≠ 5 := fun e5 => by
      obtain ⟨I, h1, -, hI, -, comm⟩ := h.exists_ideal_of_plane (x := x) (by omega)
      exact (h.restrict hI comm).finrank_ne_four (by omega)
    have q1 : finrank ℝ (LinearMap.ker (br x)) ≠ 1 := fun e1 => by
      have n0 : ‖x‖ ≠ 0 := norm_ne_zero_iff.2 hx
      refine h.not_rank_one (by omega) (x := ‖x‖⁻¹ • x) ?_ fun y hy => ?_
      · rw [real_inner_smul_left, real_inner_smul_right, real_inner_self_eq_norm_sq, sq,
          show ‖x‖⁻¹ * (‖x‖⁻¹ * (‖x‖ * ‖x‖)) = (‖x‖⁻¹ * ‖x‖) * (‖x‖⁻¹ * ‖x‖) by ring,
          inv_mul_cancel₀ n0, mul_one]
      · rw [map_smul, LinearMap.smul_apply, smul_eq_zero] at hy
        have hy' := hy.resolve_left (inv_ne_zero n0)
        obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' (⟨x, h.self x⟩ : LinearMap.ker (br x))
          fun e => hx (congrArg Subtype.val e)).1 e1 ⟨y, hy'⟩
        have hc' : c • x = y := congrArg Subtype.val hc
        exact ⟨c * ‖x‖, by rw [smul_smul, mul_assoc, mul_inv_cancel₀ n0, mul_one, hc']⟩
    omega
  obtain ⟨x, hx⟩ := exists_ne (0 : V)
  have hk := dims x hx
  -- a second element of the centralizer
  obtain ⟨y, hy, hyx⟩ : ∃ y ∈ LinearMap.ker (br x), y ∉ Submodule.span ℝ {x} := by
    by_contra hc
    push_neg at hc
    have := Submodule.finrank_mono (show LinearMap.ker (br x) ≤ Submodule.span ℝ {x} from hc)
    rw [finrank_span_singleton hx] at this
    omega
  have hy' : br x y = 0 := hy
  have : Nontrivial (LinearMap.ker (br x))ᗮ := nontrivial_of_finrank_pos (R := ℝ) (by
    have := h.finrank_ker x; omega)
  obtain ⟨t, v, hv, hvt⟩ := exists_singular_of_commute (A := orthAct h (h.self x))
    (C := orthAct h hy') (fun v w => h.inv x v w) (fun v w => h.inv y v w)
    (fun v => Subtype.ext (by
      change br x (br y v) = br y (br x v)
      rw [h.jacobi, hy', map_zero, LinearMap.zero_apply, zero_add]))
    fun v hv => Subtype.ext (h.orth_inj v v.2 (congrArg Subtype.val hv))
  have hvt' : br y v = t • br x v := congrArg Subtype.val hvt
  have hne : y - t • x ≠ 0 := fun e => hyx (Submodule.mem_span_singleton.2
    ⟨t, (sub_eq_zero.1 e).symm⟩)
  have hv0 : (v : V) ≠ 0 := fun e => hv (Subtype.ext e)
  have hyx' : br y x = 0 := by rw [h.anti, hy', neg_zero]
  have hzx : br x (y - t • x) = 0 := by rw [map_sub, map_smul, hy', h.self, smul_zero, sub_zero]
  have hzv : br (y - t • x) v = 0 := by
    rw [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, hvt', sub_self]
  -- its centralizer contains `x`, `y`, `v` and `[x, v]`
  have le1 : Submodule.span ℝ {x, y} ≤ LinearMap.ker (br x) := Submodule.span_le.2 (by
    rintro z (rfl | rfl)
    · exact h.self _
    · exact hy)
  have le2 : Submodule.span ℝ {(v : V), br x v} ≤ (LinearMap.ker (br x))ᗮ := Submodule.span_le.2 (by
    rintro z (rfl | rfl)
    · exact v.2
    · exact h.mem_orth (h.self x) v.2)
  have le3 : Submodule.span ℝ {x, y} ⊔ Submodule.span ℝ {(v : V), br x v} ≤
      LinearMap.ker (br (y - t • x)) := sup_le (Submodule.span_le.2 (by
        rintro z (rfl | rfl)
        · simp [hyx', h.self]
        · simp [hy', h.self])) (Submodule.span_le.2 (by
        rintro z (rfl | rfl)
        · exact hzv
        · change br _ _ = 0
          have := h.jacobi x (y - t • x) v
          rw [hzx, hzv, map_zero, map_zero, LinearMap.zero_apply, zero_add] at this
          exact this.symm))
  have d1 : finrank ℝ (Submodule.span ℝ {x, y}) = 2 := finrank_span_pair (by
    rw [LinearIndependent.pair_iff' hx]
    exact fun a ha => hyx (Submodule.mem_span_singleton.2 ⟨a, ha⟩))
  have d2 : finrank ℝ (Submodule.span ℝ {(v : V), br x v}) = 2 := finrank_span_pair (by
    rw [LinearIndependent.pair_iff' hv0]
    intro a ha
    have := h.inv x v v
    rw [← ha, real_inner_smul_left, real_inner_smul_right] at this
    have h0 : a * ⟪(v : V), v⟫_ℝ = 0 := by linarith
    rcases mul_eq_zero.1 h0 with rfl | e
    · exact hv0 (h.orth_inj v v.2 (by rw [← ha, zero_smul]))
    · exact hv0 (inner_self_eq_zero.1 e))
  have d0 : Submodule.span ℝ {x, y} ⊓ Submodule.span ℝ {(v : V), br x v} = ⊥ :=
    le_bot_iff.1 ((inf_le_inf le1 le2).trans (Submodule.inf_orthogonal_eq_bot _).le)
  have d := Submodule.finrank_sup_add_finrank_inf_eq (Submodule.span ℝ {x, y})
    (Submodule.span ℝ {(v : V), br x v})
  rw [d0, finrank_bot, d1, d2] at d
  have := Submodule.finrank_mono le3
  have := dims _ hne
  omega

omit h

section Commutator

variable (anti : ∀ x y, br x y = -br y x)
  (jacobi : ∀ x y z, br x (br y z) = br (br x y) z + br y (br x z))
  (inv : ∀ x y z, ⟪br x y, z⟫_ℝ = -⟪y, br x z⟫_ℝ)

/-- The span of the commutators. -/
def commutator (br : V →ₗ[ℝ] V →ₗ[ℝ] V) : Submodule ℝ V :=
  Submodule.span ℝ (Set.range fun p : V × V => br p.1 p.2)

omit [FiniteDimensional ℝ V] in
theorem lie_mem_commutator (x y : V) : br x y ∈ commutator br :=
  Submodule.subset_span ⟨(x, y), rfl⟩

include anti inv in
omit [FiniteDimensional ℝ V] in
/-- The orthogonal complement of the commutators is the centre. -/
theorem mem_orthogonal_commutator (x : V) : x ∈ (commutator br)ᗮ ↔ ∀ y, br x y = 0 := by
  constructor
  · intro hx y
    have h1 := hx _ (lie_mem_commutator (br := br) y (br x y))
    rw [inv, anti y x, inner_neg_right, neg_neg] at h1
    exact inner_self_eq_zero.1 h1
  · intro hx
    rw [commutator, Submodule.mem_orthogonal]
    intro u hu
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hu
    · rintro _ ⟨⟨y, z⟩, rfl⟩
      change ⟪br y z, x⟫_ℝ = 0
      rw [inv, anti y x, hx, neg_zero, inner_zero_right, neg_zero]
    · exact inner_zero_left _
    · intro a b _ _ ha hb; rw [inner_add_left, ha, hb, add_zero]
    · intro c a _ ha; rw [real_inner_smul_left, ha, mul_zero]

include anti jacobi inv in
/-- The bracket on the commutators has centre zero. -/
theorem isCompactBracket_commutator :
    IsCompactBracket (LinearMap.mk₂ ℝ
      (fun x y : commutator br => (⟨br x y, lie_mem_commutator _ _⟩ : commutator br))
      (fun a b c => Subtype.ext (by simp)) (fun a b c => Subtype.ext (by simp))
      (fun a b c => Subtype.ext (by simp)) (fun a b c => Subtype.ext (by simp))) where
  anti x y := Subtype.ext (anti x y)
  jacobi x y z := Subtype.ext (jacobi x y z)
  inv x y z := inv x y z
  center x hx := by
    have hx' : (x : V) ∈ (commutator br)ᗮ := (mem_orthogonal_commutator anti inv _).2 fun y => by
      obtain ⟨a, ha, b, hb, rfl⟩ := (commutator br).exists_add_mem_mem_orthogonal y
      have e : br x a = 0 := congrArg Subtype.val (hx ⟨a, ha⟩)
      rw [map_add, e, anti _ b, (mem_orthogonal_commutator anti inv b).1 hb, neg_zero, add_zero]
    exact Subtype.ext (inner_self_eq_zero.1 (hx' x x.2))

include anti jacobi inv in
/-- **The isotropy algebra `𝔲(1)`.** If a line and the commutators span a Lie algebra of dimension 7
that has an invariant inner product, then the commutators have dimension 6 and are a complement of
the line. -/
theorem commutator_complement (h7 : finrank ℝ V = 7) {a : V}
    (ha : Submodule.span ℝ {a} ⊔ commutator br = ⊤) :
    finrank ℝ (commutator br) = 6 ∧ IsCompl (Submodule.span ℝ {a}) (commutator br) := by
  have hc := isCompactBracket_commutator anti jacobi inv
  have n7 := hc.finrank_ne_seven
  have h1 : finrank ℝ (Submodule.span ℝ {a}) ≤ 1 := by
    simpa using finrank_span_le_card (R := ℝ) ({a} : Set V)
  have h2 := Submodule.finrank_le (commutator br)
  have h3 := Submodule.finrank_sup_add_finrank_inf_eq (Submodule.span ℝ {a}) (commutator br)
  rw [ha, finrank_top] at h3
  have h6 : finrank ℝ (commutator br) = 6 := by omega
  exact ⟨h6, disjoint_iff.2 (Submodule.finrank_eq_zero.1 (by omega)), codisjoint_iff.2 ha⟩

include anti jacobi inv in
/-- So the commutators are the sum of two commuting ideals of dimension 3, each of them `𝔰𝔬(3)`. -/
theorem commutator_ideals (h7 : finrank ℝ V = 7) {a : V}
    (ha : Submodule.span ℝ {a} ⊔ commutator br = ⊤) :
    ∃ I : Submodule ℝ (commutator br), finrank ℝ I = 3 ∧ finrank ℝ Iᗮ = 3 ∧
      (∀ x : commutator br, ∀ y ∈ I, (⟨br x y, lie_mem_commutator _ _⟩ : commutator br) ∈ I) ∧
      (∀ x : commutator br, ∀ y ∈ Iᗮ, (⟨br x y, lie_mem_commutator _ _⟩ : commutator br) ∈ Iᗮ) ∧
      ∀ x ∈ Iᗮ, ∀ y ∈ I, br x y = 0 := by
  obtain ⟨I, h1, h2, h3, h4, h5⟩ := (isCompactBracket_commutator anti jacobi inv).exists_ideals
    (commutator_complement anti jacobi inv h7 ha).1
  exact ⟨I, h1, h2, h3, h4, fun x hx y hy => congrArg Subtype.val (h5 x hx y hy)⟩

end Commutator

end MathlibExt.ThreeSymmetric

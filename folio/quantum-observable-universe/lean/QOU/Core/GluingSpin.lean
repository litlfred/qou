import QOU.Core.GluingSigns

/-!
# Signs of face pairings from square roots

Give every ideal vertex `m` of every tetrahedron `i` of a gluing a vector in the plane, and let
`lam i k l` be the area of the vectors of `k` and `l`. Let the pairing of the face `(i, k)` send
the vector of `m` to `e i k m` times the vector of its image, with `e i k m = 1` or `-1`. Let `q` be
square roots of the shape parameters, with product `I` in every tetrahedron and `-1` around every
edge.

`exists_pairingSigns`: there are signs `x` at the faces such that the product of `x * e` around
every edge is `1`. So the pairings times `x` have trivial holonomy around the edges.

The areas and square roots give signs at the corners and at the faces as in `exists_faceSigns`.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics

/-- A sign in a ring. -/
def signUnit (R : Type*) [CommRing R] : ℤˣ →* Rˣ := Units.map (Int.castRingHom R : ℤ →* R)

section signUnit

variable {R : Type*} [CommRing R]

@[simp] theorem signUnit_neg (u : ℤˣ) : signUnit R (-u) = -signUnit R u := by
  ext
  simp [signUnit]

theorem signUnit_sq (u : ℤˣ) : signUnit R u * signUnit R u = 1 := by
  rw [← map_mul, Int.units_mul_self, map_one]

theorem signUnit_injective [CharZero R] : Function.Injective (signUnit R) := fun a b e => by
  have := congrArg Units.val e
  simp only [signUnit, Units.coe_map, MonoidHom.coe_coe, eq_intCast, Int.cast_inj] at this
  exact Units.ext this

theorem exists_signUnit [IsDomain R] {w : Rˣ} (h : w * w = 1) : ∃ u, signUnit R u = w := by
  rcases mul_self_eq_one_iff.1 (congrArg Units.val h) with e | e
  · exact ⟨1, by rw [map_one]; exact Units.ext e.symm⟩
  · exact ⟨-1, by rw [signUnit_neg, map_one]; exact Units.ext e.symm⟩

end signUnit

theorem rotFace_table : ∀ k l : Fin 4, k ≠ l →
    rotFace k l ≠ k ∧ rotFace k l ≠ l ∧ rotFace l k ≠ k ∧ rotFace l k ≠ l ∧
    rotFace k l ≠ rotFace l k ∧ rotFace k (rotFace k l) = rotFace l k ∧
    rotFace l (rotFace l k) = rotFace k l ∧ rotFace l (rotFace k l) = k ∧
    rotFace (rotFace k l) k = l ∧ rotFace (rotFace k l) l = rotFace l k ∧
    edgeLabel l k = edgeLabel k l ∧ edgeLabel (rotFace k l) (rotFace l k) = edgeLabel k l ∧
    edgeLabel k l ≠ edgeLabel l (rotFace k l) ∧ edgeLabel k l ≠ edgeLabel (rotFace k l) k ∧
    edgeLabel l (rotFace k l) ≠ edgeLabel (rotFace k l) k := by decide

theorem prod_four {M : Type*} [CommMonoid M] (f : Fin 4 → M) {k l : Fin 4} (h : k ≠ l) :
    ∏ m, f m = f k * (f l * (f (rotFace k l) * f (rotFace l k))) := by
  obtain ⟨h1, h2, h3, h4, h5, -⟩ := rotFace_table k l h
  have : (Finset.univ : Finset (Fin 4)) = {k, l, rotFace k l, rotFace l k} := by
    revert k l
    decide
  rw [this, Finset.prod_insert, Finset.prod_insert, Finset.prod_pair h5]
  · simp [h2.symm, h4.symm]
  · simp [h, h1.symm, h3.symm]

theorem prod_three {M : Type*} [CommMonoid M] (f : Fin 3 → M) {a b c : Fin 3} (h1 : a ≠ b)
    (h2 : a ≠ c) (h3 : b ≠ c) : ∏ m, f m = f a * (f b * f c) := by
  have : (Finset.univ : Finset (Fin 3)) = {a, b, c} := by
    revert a b c
    decide
  rw [this, Finset.prod_insert, Finset.prod_pair h3]
  simp [h1, h2]

variable {n : ℕ} {G : Gluing n} {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- **Signs at the faces that correct the holonomy around the edges.** -/
theorem exists_pairingSigns (h : G.WellFormed) (hr : NoReversedEdge G)
    {lam : Fin n → Fin 4 → Fin 4 → Rˣ} (hl : ∀ i k l, k ≠ l → lam i l k = -lam i k l)
    {e : Fin n → Fin 4 → Fin 4 → Rˣ} (he : ∀ i k m, m ≠ k → e i k m * e i k m = 1)
    (hel : ∀ i k m m', m ≠ k → m' ≠ k → m ≠ m' →
      e i k m * e i k m' * lam (G.partner i k).1 (G.perm i k m) (G.perm i k m') = lam i m m')
    (hep : ∀ i k m, m ≠ k → e (G.partner i k).1 (G.partner i k).2 (G.perm i k m) = e i k m)
    {I : Rˣ} (hI : I * I = -1) {q : Fin n × Fin 3 → Rˣ} (hq3 : ∀ i, ∏ c, q (i, c) = I)
    (hq : ∀ i k l, k ≠ l → lam i l (rotFace k l) * lam i k (rotFace l k) =
      q (i, edgeLabel k l) * q (i, edgeLabel k l) * (lam i k (rotFace k l) * lam i l (rotFace l k)))
    (hqe : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ),
      q (edgeKey (G.next^[j] φ)) = -1)
    {s : Fin n × Fin 4 → Rˣ} (hs : ∀ i k l, k ≠ l → s (i, k) * s (i, k) =
      lam i l (rotFace k l) * lam i (rotFace k l) (rotFace l k) * lam i (rotFace l k) l) :
    ∃ x : Fin n × Fin 4 → ℤˣ, (∀ i k, x (G.partner i k) = x (i, k)) ∧
      ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ),
        (signUnit R (x (exitFace (G.next^[j] φ))) * e (G.next^[j] φ).1 (G.next^[j] φ).2.1
          (rotFace (G.next^[j] φ).2.2 (G.next^[j] φ).2.1)) = 1 := by
  -- the signs at the corners
  have t0 : ∀ φ : Flag n, ∃ u : ℤˣ, φ.2.1 ≠ φ.2.2 →
      signUnit R u * (s (φ.1, φ.2.1) * lam φ.1 φ.2.1 (rotFace φ.2.1 φ.2.2) * q (edgeKey φ)) =
        I * lam φ.1 φ.2.2 (rotFace φ.2.1 φ.2.2) * s (φ.1, φ.2.2) := fun ⟨i, k, l⟩ => by
    by_cases hkl : k = l
    · exact ⟨1, fun hn => absurd hkl hn⟩
    obtain ⟨h1, h2, h3, h4, h5, -⟩ := rotFace_table k l hkl
    have key : (I * lam i l (rotFace k l) * s (i, l)) * (I * lam i l (rotFace k l) * s (i, l)) =
        (s (i, k) * lam i k (rotFace k l) * q (i, edgeLabel k l)) *
          (s (i, k) * lam i k (rotFace k l) * q (i, edgeLabel k l)) := by
      have a1 := congrArg Units.val (hs i k l hkl)
      have a2 := congrArg Units.val (hs i l k (Ne.symm hkl))
      have a3 := congrArg Units.val (hq i k l hkl)
      rw [hl i l _ h4.symm] at a1
      rw [hl i (rotFace k l) _ h5, hl i k _ h1.symm] at a2
      ext
      push_cast at a1 a2 a3 ⊢
      have a4 := congrArg Units.val hI
      push_cast at a4
      linear_combination (lam i l (rotFace k l) : R) ^ 2 * (s (i, l) : R) ^ 2 * a4 -
        (lam i l (rotFace k l) : R) ^ 2 * a2 - (lam i k (rotFace k l) : R) ^ 2 *
          (q (i, edgeLabel k l) : R) ^ 2 * a1 - (lam i l (rotFace k l) : R) *
            (lam i (rotFace k l) (rotFace l k) : R) * (lam i k (rotFace k l) : R) * a3
    obtain ⟨u, hu⟩ := exists_signUnit (w := I * lam i l (rotFace k l) * s (i, l) *
      (s (i, k) * lam i k (rotFace k l) * q (i, edgeLabel k l))⁻¹) (by
        rw [mul_mul_mul_comm, key, ← mul_inv, mul_inv_cancel])
    exact ⟨u, fun _ => by rw [hu]; exact inv_mul_cancel_right _ _⟩
  choose t ht using t0
  have inj := signUnit_injective (R := R)
  have t1 : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → t (flip φ) = -t φ := fun ⟨i, k, l⟩ hkl => by
    change k ≠ l at hkl
    obtain ⟨h1, h2, h3, h4, h5, -, -, -, -, -, h6, -⟩ := rotFace_table k l hkl
    have a1 := congrArg Units.val (ht (i, k, l) hkl)
    have a2 := congrArg Units.val (ht (i, l, k) hkl.symm)
    have a3 := congrArg Units.val (hq i k l hkl)
    have a4 := congrArg Units.val hI
    have k1 : edgeKey (i, l, k) = (i, edgeLabel k l) := Prod.ext rfl h6
    have k2 : edgeKey (i, k, l) = (i, edgeLabel k l) := rfl
    simp only [k1, k2] at a1 a2
    have key : signUnit R (t (i, k, l)) * signUnit R (t (i, l, k)) = -1 := by
      refine mul_right_cancel (b := s (i, k) * s (i, l) * (q (i, edgeLabel k l) *
        q (i, edgeLabel k l) * (lam i k (rotFace k l) * lam i l (rotFace l k)))) ?_
      ext
      push_cast at a1 a2 a3 a4 ⊢
      linear_combination (signUnit R (t (i, l, k)) : R) * s (i, l) * lam i l (rotFace l k) *
        q (i, edgeLabel k l) * a1 + (I : R) * lam i l (rotFace k l) * s (i, l) * a2 +
          (lam i l (rotFace k l) : R) * s (i, l) * lam i k (rotFace l k) * s (i, k) * a4 -
            (s (i, k) : R) * s (i, l) * a3
    have key2 : t (i, k, l) * t (i, l, k) = -1 := inj (by rw [map_mul, key]; simp)
    change t (i, l, k) = -t (i, k, l)
    rw [← one_mul (t (i, l, k)), ← Int.units_mul_self (t (i, k, l)), mul_assoc, key2, mul_neg,
      mul_one]
  have t2 : ∀ (i : Fin n) (k l : Fin 4), k ≠ l →
      t (i, k, l) * t (i, l, rotFace k l) * t (i, rotFace k l, k) = 1 := fun i k l hkl => by
    obtain ⟨h1, h2, h3, h4, h5, -, -, r1, r2, -, -, -, l1, l2, l3⟩ := rotFace_table k l hkl
    have a1 := ht (i, k, l) hkl
    have a2 := ht (i, l, rotFace k l) h2.symm
    have a3 := ht (i, rotFace k l, k) h1
    have a0 := hq3 i
    rw [prod_three _ l1 l2 l3] at a0
    simp only [r1, r2, edgeKey] at a1 a2 a3
    generalize rotFace k l = m at *
    rw [hl i m k h1] at a1
    rw [hl i k l hkl] at a2
    rw [hl i l m h2.symm] at a3
    refine inj ?_
    rw [map_mul, map_mul, map_one]
    refine mul_right_cancel (b := s (i, k) * s (i, l) * s (i, m) * lam i m k * lam i k l *
      lam i l m * (q (i, edgeLabel k l) * (q (i, edgeLabel l m) * q (i, edgeLabel m k)))) ?_
    have key := congrArg₂ (· * ·) (congrArg₂ (· * ·) a1 a2) a3
    have a0 := congrArg Units.val a0
    have a4 := congrArg Units.val hI
    have key := congrArg Units.val key
    ext
    push_cast at a0 a4 key ⊢
    linear_combination -key - (s (i, k) : R) * s (i, l) * s (i, m) * lam i m k * lam i k l *
      lam i l m * a0 - (I : R) * s (i, k) * s (i, l) * s (i, m) * lam i m k * lam i k l *
        lam i l m * a4
  -- the signs at the faces
  have p0 : ∀ i k l, k ≠ l → rotFace (G.perm i k k) (G.perm i k l) = G.perm i k (rotFace l k) ∧
      rotFace (G.perm i k l) (G.perm i k k) = G.perm i k (rotFace k l) := fun i k l hkl => by
    obtain ⟨-, -, -, -, -, h6, h7, -⟩ := rotFace_table k l hkl
    exact ⟨by rw [rotFace_perm h _ _ _ _ hkl, h6], by rw [rotFace_perm h _ _ _ _ hkl.symm, h7]⟩
  have q0 : ∀ k : Fin 4, k ≠ if k = 0 then 1 else 0 := by decide
  have n0 : ∀ f : Fin n × Fin 4, ∃ u : ℤˣ, s (G.partner f.1 f.2) = I * signUnit R u * s f :=
      fun ⟨i, k⟩ => by
    obtain ⟨l, hkl⟩ : ∃ l, k ≠ l := ⟨_, q0 k⟩
    obtain ⟨h1, h2, h3, h4, h5, -⟩ := rotFace_table k l hkl
    have hinj := perm_injective h i k
    have key : s (G.partner i k) * s (G.partner i k) = I * s (i, k) * (I * s (i, k)) := by
      have b1 := hs (G.partner i k).1 (G.perm i k k) (G.perm i k l) (hinj.ne hkl)
      rw [(p0 i k l hkl).1, (p0 i k l hkl).2] at b1
      have b0 : ((G.partner i k).1, G.perm i k k) = G.partner i k := Prod.ext rfl (h.2.2.1 i k)
      rw [b0] at b1
      have b2 := hs i k l hkl
      have c1 := congrArg Units.val (hel i k l _ hkl.symm h3 h4.symm)
      have c2 := congrArg Units.val (hel i k _ _ h3 h1 h5.symm)
      have c3 := congrArg Units.val (hel i k _ l h1 hkl.symm h2)
      have d1 := congrArg Units.val (he i k l hkl.symm)
      have d2 := congrArg Units.val (he i k _ h1)
      have d3 := congrArg Units.val (he i k _ h3)
      rw [hl i _ _ h5] at c2
      rw [hl i _ _ h2.symm] at c3
      rw [hl i _ _ h4.symm] at b2
      have b1 := congrArg Units.val b1
      have b2 := congrArg Units.val b2
      have a4 := congrArg Units.val hI
      ext
      generalize (G.partner i k).1 = j at *
      generalize rotFace k l = a at *
      generalize rotFace l k = b at *
      generalize G.perm i k l = l' at *
      generalize G.perm i k a = a' at *
      generalize G.perm i k b = b' at *
      push_cast at a4 b1 b2 c1 c2 c3 d1 d2 d3 ⊢
      have m1 : (lam j l' b' : R) * lam j b' a' * lam j a' l' =
          (e i k l * e i k b * lam j l' b') * (e i k b * e i k a * lam j b' a') *
            (e i k a * e i k l * lam j a' l') := by
        linear_combination -(lam j l' b' : R) * lam j b' a' * lam j a' l' *
          (d1 + e i k l * e i k l * (d2 + e i k a * e i k a * d3))
      rw [c1, c2, c3] at m1
      linear_combination b1 + m1 + b2 - (s (i, k) : R) ^ 2 * a4
    obtain ⟨u, hu⟩ := exists_signUnit (w := s (G.partner i k) * (I * s (i, k))⁻¹) (by
      rw [mul_mul_mul_comm, key, ← mul_inv, mul_inv_cancel])
    refine ⟨u, ?_⟩
    rw [hu, mul_right_comm, mul_comm (I * _), inv_mul_cancel_right]
  choose η hη using n0
  have η1 : ∀ i k, η (G.partner i k) = -η (i, k) := fun i k => by
    have a1 := hη (i, k)
    have a2 := hη (G.partner i k)
    rw [h.2.1, a1] at a2
    have key : signUnit R (η (G.partner i k)) * signUnit R (η (i, k)) = -1 := by
      refine mul_right_cancel (b := s (i, k)) ?_
      have a2 := congrArg Units.val a2
      have a4 := congrArg Units.val hI
      ext
      push_cast at a2 a4 ⊢
      linear_combination a2 + (signUnit R (η (G.partner i k)) : R) * signUnit R (η (i, k)) *
        s (i, k) * a4
    have key2 : η (G.partner i k) * η (i, k) = -1 := inj (by rw [map_mul, key]; simp)
    rw [← mul_one (η (G.partner i k)), ← Int.units_mul_self (η (i, k)), ← mul_assoc, key2, neg_mul,
      one_mul]
  obtain ⟨x, hx1, hx2⟩ := exists_faceSigns h hr t1 t2 η1
  -- the sign of a pairing
  have x0 : ∀ f : Fin n × Fin 4, ∃ u : ℤˣ,
      signUnit R u = ∏ m, if m = f.2 then 1 else e f.1 f.2 m := fun f => exists_signUnit (by
    rw [← Finset.prod_mul_distrib]
    refine Finset.prod_eq_one fun m _ => ?_
    by_cases hm : m = f.2
    · rw [if_pos hm, mul_one]
    · rw [if_neg hm, he _ _ _ hm])
  choose X hX using x0
  have X1 : ∀ i k, X (G.partner i k) = X (i, k) := fun i k => inj (by
    rw [hX, hX]
    have hinj := perm_injective h i k
    refine (Fintype.prod_bijective (G.perm i k) (Finite.injective_iff_bijective.1 hinj) _ _
      fun m => ?_).symm
    rw [← h.2.2.1 i k]
    by_cases hm : m = k
    · simp only [if_pos hm, if_pos (congrArg (G.perm i k) hm)]
    · simp only [if_neg hm, if_neg (hinj.ne hm)]
      rw [h.2.2.1 i k, hep i k m hm])
  refine ⟨fun f => x f * X f, fun i k => by simp only [hx1, X1], fun φ hφ => ?_⟩
  let N := Function.minimalPeriod G.next φ
  have hφ' : ∀ j, (G.next^[j] φ).2.1 ≠ (G.next^[j] φ).2.2 := fun j => by
    induction j with
    | zero => exact hφ
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      exact fun e => ih (perm_injective h _ _ e).symm
  have cyc : ∀ f : Flag n → Rˣ, ∏ j ∈ Finset.range N, f (G.next (G.next^[j] φ)) =
      ∏ j ∈ Finset.range N, f (G.next^[j] φ) := fun f => by
    have r1 := Finset.prod_range_succ (fun j => f (G.next^[j] φ)) N
    have r2 := Finset.prod_range_succ' (fun j => f (G.next^[j] φ)) N
    rw [r1, Function.iterate_minimalPeriod] at r2
    simp only [← Function.iterate_succ_apply' G.next]
    exact (mul_right_cancel r2).symm
  let A : Flag n → Rˣ := fun φ => lam φ.1 φ.2.2 (rotFace φ.2.1 φ.2.2)
  let B : Flag n → Rˣ := fun φ => lam φ.1 φ.2.1 (rotFace φ.2.1 φ.2.2)
  let E : Flag n → Rˣ := fun φ => e φ.1 φ.2.1 (rotFace φ.2.2 φ.2.1)
  have s1 : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → signUnit R (X (exitFace φ)) * E φ * B (G.next φ) = A φ :=
      fun ⟨i, k, l⟩ hkl => by
    change k ≠ l at hkl
    obtain ⟨h1, h2, h3, h4, h5, -⟩ := rotFace_table k l hkl
    have c := hel i k l _ hkl.symm h1 h2.symm
    have d := he i k _ h3
    simp only [A, B, E, Gluing.next, exitFace]
    rw [(p0 i k l hkl).2, hX, prod_four _ hkl]
    simp only [if_pos, if_neg hkl.symm, if_neg h1, if_neg h3]
    rw [← c, one_mul, mul_assoc (e i k l), mul_assoc (e i k l), mul_assoc (e i k (rotFace k l)), d,
      mul_one, ← mul_assoc]
  have s2 : ∀ φ : Flag n, s ((G.next φ).1, (G.next φ).2.2) =
      I * signUnit R (η (exitFace φ)) * s (φ.1, φ.2.1) := fun φ => by
    have : ((G.next φ).1, (G.next φ).2.2) = G.partner φ.1 φ.2.1 := Prod.ext rfl (h.2.2.1 _ _)
    rw [this]
    exact hη (φ.1, φ.2.1)
  have P1 : (∏ j ∈ Finset.range N, signUnit R (X (exitFace (G.next^[j] φ)))) *
      (∏ j ∈ Finset.range N, E (G.next^[j] φ)) * ∏ j ∈ Finset.range N, B (G.next^[j] φ) =
        ∏ j ∈ Finset.range N, A (G.next^[j] φ) := by
    rw [← cyc B, ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun j _ => s1 _ (hφ' j)
  have P2 : (∏ j ∈ Finset.range N, signUnit R (t (G.next^[j] φ))) *
      ((∏ j ∈ Finset.range N, s ((G.next^[j] φ).1, (G.next^[j] φ).2.1)) *
        (∏ j ∈ Finset.range N, B (G.next^[j] φ)) * -1) = (∏ _j ∈ Finset.range N, I) *
          (∏ j ∈ Finset.range N, A (G.next^[j] φ)) *
            ∏ j ∈ Finset.range N, s ((G.next^[j] φ).1, (G.next^[j] φ).2.2) := by
    rw [← hqe φ hφ]
    simp only [N, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun j _ => ht _ (hφ' j)
  have P3 := cyc fun φ => s (φ.1, φ.2.2)
  simp only [s2, Finset.prod_mul_distrib] at P3
  have P4 := congrArg (signUnit R) (hx2 φ hφ)
  have P5 : ∏ _j ∈ Finset.range N, (-1 : Rˣ) =
      (∏ _j ∈ Finset.range N, I) * ∏ _j ∈ Finset.range N, I := by
    rw [← Finset.prod_mul_distrib, hI]
  have P6 := signUnit_sq (R := R) (∏ j ∈ Finset.range N, t (G.next^[j] φ))
  have P7 := signUnit_sq (R := R) (∏ j ∈ Finset.range N, x (exitFace (G.next^[j] φ)))
  have e0 : ∀ ψ, signUnit R (-(x (exitFace ψ) * η (exitFace ψ) * t ψ)) = -1 *
      signUnit R (x (exitFace ψ)) * signUnit R (η (exitFace ψ)) * signUnit R (t ψ) := fun ψ => by
    rw [signUnit_neg, map_mul, map_mul, neg_mul, neg_mul, neg_mul, one_mul]
  rw [map_prod, Finset.prod_congr rfl fun j _ => e0 _, Finset.prod_mul_distrib,
    Finset.prod_mul_distrib, Finset.prod_mul_distrib, P5, signUnit_neg, map_one] at P4
  rw [map_prod] at P6 P7
  simp only [map_mul, Finset.prod_mul_distrib]
  change _ * _ * ∏ j ∈ Finset.range N, E (G.next^[j] φ) = 1
  refine mul_right_cancel (b := (∏ j ∈ Finset.range N, B (G.next^[j] φ)) *
    ∏ j ∈ Finset.range N, s ((G.next^[j] φ).1, (G.next^[j] φ).2.1)) ?_
  simp only [exitFace] at *
  generalize ∏ j ∈ Finset.range N, B (G.next^[j] φ) = pB at *
  generalize ∏ j ∈ Finset.range N, A (G.next^[j] φ) = pA at *
  generalize ∏ j ∈ Finset.range N, E (G.next^[j] φ) = pE at *
  generalize ∏ _j ∈ Finset.range N, I = pI at *
  generalize ∏ j ∈ Finset.range N, s ((G.next^[j] φ).1, (G.next^[j] φ).2.1) = pK at *
  generalize ∏ j ∈ Finset.range N, s ((G.next^[j] φ).1, (G.next^[j] φ).2.2) = pL at *
  generalize ∏ j ∈ Finset.range N, signUnit R (t (G.next^[j] φ)) = pt at *
  generalize ∏ j ∈ Finset.range N,
    signUnit R (x ((G.next^[j] φ).1, (G.next^[j] φ).2.1)) = px at *
  generalize ∏ j ∈ Finset.range N,
    signUnit R (X ((G.next^[j] φ).1, (G.next^[j] φ).2.1)) = pX at *
  generalize ∏ j ∈ Finset.range N,
    signUnit R (η ((G.next^[j] φ).1, (G.next^[j] φ).2.1)) = pη at *
  have c1 := congrArg Units.val P1
  have c2 := congrArg Units.val P2
  have c3 := congrArg Units.val P3
  have c4 := congrArg Units.val P4
  have c6 := congrArg Units.val P6
  have c7 := congrArg Units.val P7
  ext
  push_cast at c1 c2 c3 c4 c6 c7 ⊢
  linear_combination (px : R) * pK * c1 + (px : R) * ((px : R) * pt * c2 -
    (px : R) * pt * pI * pA * c3 + (pA : R) * pK * c4 + (px : R) * pK * pB * c6) +
      (pK : R) * pB * c7

end QOU.Core.AngledGluing

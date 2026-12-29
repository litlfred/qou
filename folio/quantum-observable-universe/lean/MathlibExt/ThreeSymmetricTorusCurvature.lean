import MathlibExt.ThreeSymmetricTorsion

/-!
# Uniqueness of the curvature for isotropy of rank 2

Let `D` be an algebraic curvature tensor of Kähler type on a space `𝔪` with an adapted basis `e i`,
`J (e i)`, whose values have complex trace zero. Suppose that `D` is invariant under an element that
acts by `e i ↦ α i • J (e i)` with generic weights `α`. Then the only components of `D` that can be
nonzero are those that the numbers `K i k = g (D (e i) (J (e i)) (e k)) (J (e k))` determine.

For each pair `i ≠ j`, suppose that one of the following holds.

* The values of `D` do not mix the complex lines of `e i` and `e j`. Then `K i j = 0`.
* `D` is invariant under the rotation that takes `e i` to `e j`. Then `K i i = K j j = 2 K i j`.

The trace condition says that each row of `K` has the sum zero. In a row with `d` pairs of the
second kind this gives `(2 + d) K i i = 0`, so `K = 0` and `D = 0` (`eq_zero_of_torus`).

An algebra `𝔥 ⊂ 𝔰𝔲(3)` that contains the diagonal torus is the torus, `𝔲(2)` or `𝔰𝔲(3)`. A curvature
tensor with values in `𝔥` that is invariant under `𝔥` satisfies one of the two conditions for each
pair. So two reductive pairs with the same `𝔥` and the same structure on `𝔪` have the same
curvature.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The weights separate the roots: the squares of two differences agree only for the same pair. -/
structure IsGeneric (α : Fin 3 → R) : Prop where
  ne : ∀ i j, i ≠ j → ∀ r : R, (α i - α j) ^ 2 * r = 0 → r = 0
  sep : ∀ i j k l, i ≠ j → k ≠ l → ¬(k = i ∧ l = j) → ¬(k = j ∧ l = i) →
    ∀ r : R, ((α i - α j) ^ 2 - (α k - α l) ^ 2) * r = 0 → r = 0

variable {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M}

/-- **An invariant curvature tensor of Kähler type with trace zero vanishes** when the isotropy
algebra contains a maximal torus of `𝔰𝔲(3)`. -/
theorem IsAdapted.eq_zero_of_torus (h : IsAdapted g J P μ b)
    (h2 : ∀ r : R, 2 * r = 0 → r = 0) (h3 : ∀ r : R, 3 * r = 0 → r = 0)
    (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hsymm : ∀ x y, g x y = g y x)
    {D : M →ₗ[R] M →ₗ[R] Module.End R M} (hD : ∀ x y, D x y = -D y x)
    (hDg : ∀ x y z w, g (D x y z) w = -g z (D x y w)) (hDJ : ∀ x y z, D x y (J z) = J (D x y z))
    (hJD : ∀ x y, D (J x) y = -D x (J y))
    (hB : ∀ x y z, D x y z + D y z x + D z x y = 0)
    (htr : ∀ x y, ∑ k, g (D x y (b (Sum.inl k))) (J (b (Sum.inl k))) = 0)
    {A : Module.End R M} (hAg : ∀ x y, g (A x) y = -g x (A y)) (hAJ : ∀ x, A (J x) = J (A x))
    {α : Fin 3 → R} (hα : ∀ i, A (b (Sum.inl i)) = α i • J (b (Sum.inl i))) (hn : IsGeneric α)
    (hAD : ∀ x y z, A (D x y z) = D (A x) y z + D x (A y) z + D x y (A z))
    (hpair : ∀ i j, i ≠ j →
      (∀ x y, g (D x y (b (Sum.inl i))) (J (b (Sum.inl j))) = 0) ∨
      ∃ B : Module.End R M, (∀ x y, g (B x) y = -g x (B y)) ∧ (∀ x, B (J x) = J (B x)) ∧
        B (b (Sum.inl i)) = b (Sum.inl j) ∧ B (b (Sum.inl j)) = -b (Sum.inl i) ∧
        ∀ x y z, B (D x y z) = D (B x) y z + D x (B y) z + D x y (B z)) : D = 0 := by
  -- the four kinds of components
  let e : Fin 3 → M := fun i => b (Sum.inl i)
  let a : Fin 3 → Fin 3 → Fin 3 → Fin 3 → R := fun i j k l => g (D (e i) (e j) (e k)) (e l)
  let p : Fin 3 → Fin 3 → Fin 3 → Fin 3 → R := fun i j k l => g (D (e i) (J (e j)) (e k)) (e l)
  let c : Fin 3 → Fin 3 → Fin 3 → Fin 3 → R := fun i j k l => g (D (e i) (e j) (e k)) (J (e l))
  let d : Fin 3 → Fin 3 → Fin 3 → Fin 3 → R := fun i j k l => g (D (e i) (J (e j)) (e k)) (J (e l))
  have hD' : ∀ x y z, D x y z = -D y x z := fun x y z => by rw [hD x y]; rfl
  have hJD' : ∀ x y z, D (J x) y z = -D x (J y) z := fun x y z => by rw [hJD]; rfl
  have hswap : ∀ x y z, D x (J y) z = D y (J x) z := fun x y z => by
    rw [hD', hJD', neg_neg]
  have hgg : ∀ x y, g (J x) (J y) = g x y := fun x y => by rw [hgJ, hJ, map_neg, neg_neg]
  -- the symmetries
  have a1 : ∀ i j k l, a i j k l = -a j i k l := fun i j k l => by
    change g _ _ = -g _ _
    rw [hD', map_neg, LinearMap.neg_apply]
  have c1 : ∀ i j k l, c i j k l = -c j i k l := fun i j k l => by
    change g _ _ = -g _ _
    rw [hD', map_neg, LinearMap.neg_apply]
  have p1 : ∀ i j k l, p i j k l = p j i k l := fun i j k l => by
    change g _ _ = g _ _
    rw [hswap]
  have d1 : ∀ i j k l, d i j k l = d j i k l := fun i j k l => by
    change g _ _ = g _ _
    rw [hswap]
  have a2 : ∀ i j k l, a i j k l = -a i j l k := fun i j k l => by
    change g _ _ = -g _ _
    rw [hDg, hsymm]
  have p2 : ∀ i j k l, p i j k l = -p i j l k := fun i j k l => by
    change g _ _ = -g _ _
    rw [hDg, hsymm]
  have c2 : ∀ i j k l, c i j k l = c i j l k := fun i j k l => by
    change g _ _ = g _ _
    rw [hDg, hDJ, ← hgJ, hsymm]
  have d2 : ∀ i j k l, d i j k l = d i j l k := fun i j k l => by
    change g _ _ = g _ _
    rw [hDg, hDJ, ← hgJ, hsymm]
  -- the Bianchi identity
  have bi : ∀ i j k, D (e i) (J (e j)) (e k) - D (e k) (J (e j)) (e i) +
      J (D (e k) (e i) (e j)) = 0 := fun i j k => by
    have := hB (e i) (J (e j)) (e k)
    rwa [hJD', hswap (e j) (e k), hDJ, ← sub_eq_add_neg] at this
  have bp : ∀ i j k l, p i j k l - p k j i l = c k i j l := fun i j k l => by
    have := congrArg (fun v => g v (e l)) (bi i j k)
    simp only [map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply, map_zero,
      LinearMap.zero_apply, hgJ] at this
    linear_combination this
  have bd : ∀ i j k l, d i j k l - d k j i l = -a k i j l := fun i j k l => by
    have := congrArg (fun v => g v (J (e l))) (bi i j k)
    simp only [map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply, map_zero,
      LinearMap.zero_apply, hgg] at this
    linear_combination this
  -- the invariance under the torus element
  have hAe : ∀ i, A (e i) = α i • J (e i) := hα
  have hAJe : ∀ i, A (J (e i)) = -(α i • e i) := fun i => by
    rw [hAJ, hAe, map_smul, hJ, smul_neg]
  have w1 : ∀ i j k, A (D (e i) (e j) (e k)) =
      -(α i - α j) • D (e i) (J (e j)) (e k) + α k • J (D (e i) (e j) (e k)) := fun i j k => by
    rw [hAD, hAe, hAe, hAe, map_smul, map_smul, map_smul, LinearMap.smul_apply,
      LinearMap.smul_apply, LinearMap.smul_apply, hJD', hDJ, neg_smul, sub_smul, smul_neg]
    abel
  have w2 : ∀ i j k, A (D (e i) (J (e j)) (e k)) =
      (α i - α j) • D (e i) (e j) (e k) + α k • J (D (e i) (J (e j)) (e k)) := fun i j k => by
    rw [hAD, hAe, hAJe, hAe, map_smul, map_smul, map_neg, map_smul, LinearMap.smul_apply,
      LinearMap.smul_apply, LinearMap.neg_apply, LinearMap.smul_apply, hJD', hJ, map_neg,
      LinearMap.neg_apply, neg_neg, hDJ, sub_smul]
    abel
  have t : ∀ i j k l, (α k - α l) * c i j k l = -((α i - α j) * p i j k l) ∧
      (α k - α l) * a i j k l = (α i - α j) * d i j k l ∧
      (α k - α l) * d i j k l = (α i - α j) * a i j k l ∧
      (α k - α l) * p i j k l = -((α i - α j) * c i j k l) := fun i j k l => by
    have q1 := congrArg (fun v => g v (e l)) (w1 i j k)
    have q2 := congrArg (fun v => g v (J (e l))) (w1 i j k)
    have q3 := congrArg (fun v => g v (e l)) (w2 i j k)
    have q4 := congrArg (fun v => g v (J (e l))) (w2 i j k)
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hAg, hAe,
      hAJe, map_neg, hgg, neg_neg] at q1 q2 q3 q4
    simp only [hgJ] at q1 q2 q3 q4
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination q1
    · linear_combination -q2
    · linear_combination q3
    · linear_combination -q4
  have cancel : ∀ i j, i ≠ j → ∀ r : R, (α i - α j) * r = 0 → r = 0 := fun i j hij r hr =>
    hn.ne i j hij r (by linear_combination (α i - α j) * hr)
  -- the numbers `K i j = d i i j j`
  have k1 : ∀ i j, i ≠ j → a j i i j = -d j i i j ∧ d i i j j = 2 * d j i i j ∧
      p j i i j = 0 ∧ c j i i j = 0 := fun i j hij => by
    obtain ⟨t1, t2, -, -⟩ := t j i i j
    have ha : a j i i j = -d j i i j := by
      rw [← sub_eq_zero]
      exact cancel i j hij _ (by linear_combination t2)
    have hc : c j i i j = p j i i j := by
      rw [← sub_eq_zero]
      exact cancel i j hij _ (by linear_combination t1)
    have hp : p j i i j = 0 := h2 _ (h2 _ (by
      linear_combination -2 * bp i i j j - 2 * hc + p2 i i j j))
    exact ⟨ha, by linear_combination bd i i j j - ha, hp, by rw [hc, hp]⟩
  have k2 : ∀ i j, i ≠ j → d i i j j = 0 ∨ d i i i i = 2 * d i i j j ∧ d j j j j = 2 * d i i j j :=
    fun i j hij => by
      have hs : d j i i j = d i j j i := by rw [d1, d2]
      rcases hpair i j hij with hA | ⟨B, hBg, hBJ, hBi, hBj, hBD⟩
      · left
        rw [(k1 i j hij).2.1, show d j i i j = 0 from hA _ _, mul_zero]
      · right
        have hBi' : B (e i) = e j := hBi
        have hBj' : B (e j) = -e i := hBj
        have r1 := congrArg (fun v => g v (J (e j))) (hBD (e i) (J (e i)) (e i))
        have r2 := congrArg (fun v => g v (J (e i))) (hBD (e j) (J (e j)) (e j))
        simp only [hBg, hBJ, hBi', hBj', map_neg, map_add, LinearMap.add_apply, LinearMap.neg_apply,
          neg_neg] at r1 r2
        have e1 : d i i i i = d j i i j + d i j i j + d i i j j := r1
        have e2 : -d j j j j = -d i j j i + -d j i j i + -d j j i i := r2
        have k := (k1 i j hij).2.1
        have k' := (k1 j i hij.symm).2.1
        exact ⟨by linear_combination e1 - d1 j i i j - k,
          by linear_combination -e2 + k' + d1 j i j i - 2 * k - 4 * hs⟩
  have row : ∀ i, d i i 0 0 + d i i 1 1 + d i i 2 2 = 0 := fun i => by
    have := htr (e i) (J (e i))
    rwa [Fin.sum_univ_three] at this
  have ksymm : ∀ i j, i ≠ j → d i i j j = d j j i i := fun i j hij => by
    rw [(k1 i j hij).2.1, (k1 j i hij.symm).2.1, d1, d2]
  have aux : ∀ x y z : R, x + y + z = 0 → (y = 0 ∨ x = 2 * y) → (z = 0 ∨ x = 2 * z) → x = 0 := by
    rintro x y z hs (hy | hy) (hz | hz)
    · linear_combination hs - hy - hz
    · exact h3 _ (by linear_combination 2 * hs - 2 * hy + hz)
    · exact h3 _ (by linear_combination 2 * hs - 2 * hz + hy)
    · exact h2 _ (h2 _ (by linear_combination 2 * hs + hy + hz))
  have k2' : ∀ i j, i ≠ j → d i i j j = 0 ∨ d i i i i = 2 * d i i j j := fun i j hij =>
    (k2 i j hij).imp_right And.left
  have diag : ∀ i, d i i i i = 0 := fun i => by
    fin_cases i
    · exact aux _ _ _ (row 0) (k2' 0 1 (by decide)) (k2' 0 2 (by decide))
    · change d 1 1 1 1 = 0
      exact aux _ (d 1 1 0 0) (d 1 1 2 2) (by linear_combination row 1) (k2' 1 0 (by decide))
        (k2' 1 2 (by decide))
    · change d 2 2 2 2 = 0
      exact aux _ (d 2 2 0 0) (d 2 2 1 1) (by linear_combination row 2) (k2' 2 0 (by decide))
        (k2' 2 1 (by decide))
  have K0 : ∀ i j, d i i j j = 0 := fun i j => by
    rcases eq_or_ne i j with rfl | hij
    · exact diag i
    · exact (k2' i j hij).elim id fun hk => h2 _ (by rw [← hk, diag])
  -- all components vanish
  have cross : ∀ i j, i ≠ j → (a i j j i = 0 ∧ p i j j i = 0) ∧ c i j j i = 0 ∧ d i j j i = 0 :=
    fun i j hij => by
      obtain ⟨m1, m2, m3, m4⟩ := k1 j i hij.symm
      have hd : d i j j i = 0 := h2 _ (by rw [← m2, K0])
      exact ⟨⟨by rw [m1, hd, neg_zero], m3⟩, m4, hd⟩
  have all : ∀ i j k l, (a i j k l = 0 ∧ p i j k l = 0) ∧ c i j k l = 0 ∧ d i j k l = 0 :=
    fun i j k l => by
      obtain ⟨t1, t2, t3, t4⟩ := t i j k l
      rcases eq_or_ne i j with rfl | hij
      · refine ⟨⟨h2 _ (by linear_combination a1 i i k l), ?_⟩, h2 _ (by
          linear_combination c1 i i k l), ?_⟩
        · rcases eq_or_ne k l with rfl | hkl
          · exact h2 _ (by linear_combination p2 i i k k)
          · exact cancel k l hkl _ (by linear_combination t4)
        · rcases eq_or_ne k l with rfl | hkl
          · exact K0 i k
          · exact cancel k l hkl _ (by linear_combination t3)
      · rcases eq_or_ne k l with rfl | hkl
        · exact ⟨⟨cancel i j hij _ (by linear_combination -t3),
            cancel i j hij _ (by linear_combination t1)⟩,
            cancel i j hij _ (by linear_combination t4),
            cancel i j hij _ (by linear_combination -t2)⟩
        · by_cases s1 : k = i ∧ l = j
          · obtain ⟨rfl, rfl⟩ := s1
            obtain ⟨⟨m1, m2⟩, m3, m4⟩ := cross k l hij
            exact ⟨⟨by rw [a2, m1, neg_zero], by rw [p2, m2, neg_zero]⟩, by rw [c2, m3],
              by rw [d2, m4]⟩
          · by_cases s2 : k = j ∧ l = i
            · obtain ⟨rfl, rfl⟩ := s2
              exact cross l k hij
            · have s := hn.sep i j k l hij hkl s1 s2
              refine ⟨⟨s _ ?_, s _ ?_⟩, s _ ?_, s _ ?_⟩
              · linear_combination -(α i - α j) * t3 - (α k - α l) * t2
              · linear_combination (α i - α j) * t1 - (α k - α l) * t4
              · linear_combination (α i - α j) * t4 - (α k - α l) * t1
              · linear_combination -(α i - α j) * t2 - (α k - α l) * t3
  have hzero : ∀ v, (∀ s, g v (b s) = 0) → v = 0 := fun v hv =>
    h.bijective.1 (by rw [map_zero]; exact b.ext hv)
  have z1 : ∀ i j k, D (e i) (e j) (e k) = 0 := fun i j k =>
    hzero _ (Sum.rec (fun l => (all i j k l).1.1) fun l => by rw [h.inr]; exact (all i j k l).2.1)
  have z2 : ∀ i j k, D (e i) (J (e j)) (e k) = 0 := fun i j k =>
    hzero _ (Sum.rec (fun l => (all i j k l).1.2) fun l => by rw [h.inr]; exact (all i j k l).2.2)
  have z3 : ∀ x y, (∀ k, D x y (e k) = 0) → D x y = 0 := fun x y hxy =>
    b.ext (Sum.rec hxy fun k => by
      rw [h.inr, hDJ, show D x y (b (Sum.inl k)) = 0 from hxy k, map_zero, LinearMap.zero_apply])
  have y1 : ∀ i j, D (e i) (e j) = 0 := fun i j => z3 _ _ (z1 i j)
  have y2 : ∀ i j, D (e i) (J (e j)) = 0 := fun i j => z3 _ _ (z2 i j)
  refine b.ext (Sum.rec (fun i => b.ext (Sum.rec (y1 i) fun j => ?_)) fun i =>
    b.ext (Sum.rec (fun j => ?_) fun j => ?_))
  · rw [h.inr]; exact y2 i j
  · rw [h.inr, hJD]; exact neg_eq_zero.2 (y2 i j)
  · rw [h.inr, h.inr, hJD, hJ, map_neg, neg_neg]; exact y1 i j

end MathlibExt.ThreeSymmetric

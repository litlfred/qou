import MathlibExt.ThreeSymmetricReductive

/-!
# Homogeneous nearly Kähler spaces with a non-resonant isotropy element are 3-symmetric

Let `𝔤 = 𝔥 ⊕ 𝔪` be a reductive pair whose space `𝔪` carries an invariant nearly Kähler structure of
dimension 6. The map `S x = 2 Λ x - J ∘ P x` measures the difference between the Levi-Civita
connection and the connection of a 3-symmetric space. It commutes with `J`, and it is equivariant
under the isotropy algebra.

Suppose that an element of `𝔥` acts on `𝔪` by `e i ↦ α i • J (e i)` in an adapted basis. The value
`S (e i)` then has the weight `α i` under this element. The complex linear maps have the weights
`α j - α k`. If no `α i ^ 2` meets an `(α j - α k) ^ 2`, then `S = 0`
(`IsReductive.torsion_eq_zero`), and the part of the bracket in `𝔪` is `J (P x y)`
(`IsReductive.bracket_eq`). This is the bracket of a 3-symmetric space.

The condition is `IsNonResonant`: each difference `α i ^ 2 - (α j - α k) ^ 2` is not a zero divisor.
It holds for the weights `(1, 1, -2)` of the centre of `𝔲(2) ⊂ 𝔰𝔲(3)` when 2 and 5 are not zero
divisors (`isNonResonant_center`). So it applies when the isotropy algebra is `𝔰𝔲(3)`, `𝔲(2)` or a
maximal torus, because each of them contains this element.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Section 5.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R L M : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [AddCommGroup M] [Module R M]

/-- No square of a weight of `𝔪` meets the square of a difference of two weights. -/
def IsNonResonant (α : Fin 3 → R) : Prop :=
  ∀ i j k, ∀ r : R, (α i ^ 2 - (α j - α k) ^ 2) * r = 0 → r = 0

/-- The weights `(1, 1, -2)` of the centre of `𝔲(2)` are non-resonant. -/
theorem isNonResonant_center (h2 : ∀ r : R, 2 * r = 0 → r = 0) (h5 : ∀ r : R, 5 * r = 0 → r = 0) :
    IsNonResonant (![1, 1, -2] : Fin 3 → R) := by
  have h8 : ∀ r : R, 8 * r = 0 → r = 0 := fun r hr =>
    h2 _ (h2 _ (h2 _ (by linear_combination hr)))
  have h4 : ∀ r : R, 4 * r = 0 → r = 0 := fun r hr => h2 _ (h2 _ (by linear_combination hr))
  intro i j k r hr
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp at hr <;> (try ring_nf at hr) <;>
    first
    | exact hr
    | exact h4 r (by linear_combination hr)
    | exact h8 r (by linear_combination -hr)
    | exact h5 r (by linear_combination -hr)

/-- Twice the difference between the Levi-Civita connection and the 3-symmetric one. -/
def torsionDefect (J : Module.End R M) (P : M →ₗ[R] M →ₗ[R] M) (Λ : M →ₗ[R] Module.End R M) :
    M →ₗ[R] Module.End R M :=
  (2 : R) • Λ - P.compr₂ J

theorem torsionDefect_apply (J : Module.End R M) (P : M →ₗ[R] M →ₗ[R] M)
    (Λ : M →ₗ[R] Module.End R M) (x y : M) :
    torsionDefect J P Λ x y = (2 : R) • Λ x y - J (P x y) := rfl

variable {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M}

/-- An equivariant map from `𝔪` to the complex linear maps is zero when there is no resonance. -/
theorem IsAdapted.eq_zero_of_nonResonant (h : IsAdapted g J P μ b)
    (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    {A : Module.End R M} (hAg : ∀ x y, g (A x) y = -g x (A y)) (hAJ : ∀ x, A (J x) = J (A x))
    {α : Fin 3 → R} (hα : ∀ i, A (b (Sum.inl i)) = α i • b (Sum.inr i)) (hn : IsNonResonant α)
    {S : M →ₗ[R] Module.End R M} (hSJ : ∀ x y, S x (J y) = J (S x y))
    (hS : ∀ x y, A (S x y) = S (A x) y + S x (A y)) : S = 0 := by
  have hα' : ∀ i, A (b (Sum.inr i)) = -(α i • b (Sum.inl i)) := fun i => by
    rw [h.inr, hAJ, hα, map_smul, h.inr, hJ, smul_neg]
  have hJr : ∀ i, J (b (Sum.inr i)) = -b (Sum.inl i) := fun i => by rw [h.inr, hJ]
  have hzero : ∀ v, (∀ s, g v (b s) = 0) → v = 0 := fun v hv =>
    h.bijective.1 (by rw [map_zero]; exact b.ext hv)
  -- the values of `S` at the basis vectors
  have key : ∀ i k, S (b (Sum.inl i)) (b (Sum.inl k)) = 0 ∧
      S (b (Sum.inr i)) (b (Sum.inl k)) = 0 := fun i k => by
    set v := S (b (Sum.inl i)) (b (Sum.inl k)) with hv
    set w := S (b (Sum.inr i)) (b (Sum.inl k)) with hw
    have ev : A v = α i • w + α k • J v := by
      rw [hv, hS, hα, hα, map_smul, LinearMap.smul_apply, map_smul, h.inr k, hSJ]
    have ew : A w = -(α i • v) + α k • J w := by
      rw [hw, hS, hα', hα, map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply, map_smul,
        h.inr k, hSJ]
    have q : ∀ u j, g (A u) (b (Sum.inl j)) = -(α j * g u (b (Sum.inr j))) ∧
        g (A u) (b (Sum.inr j)) = α j * g u (b (Sum.inl j)) ∧
        g (J u) (b (Sum.inl j)) = -g u (b (Sum.inr j)) ∧
        g (J u) (b (Sum.inr j)) = g u (b (Sum.inl j)) := fun u j => by
      refine ⟨?_, ?_, ?_, ?_⟩
      · rw [hAg, hα, map_smul, smul_eq_mul]
      · rw [hAg, hα', map_neg, neg_neg, map_smul, smul_eq_mul]
      · rw [hgJ, ← h.inr]
      · rw [hgJ, hJr, map_neg, neg_neg]
    have c : ∀ j, (g v (b (Sum.inl j)) = 0 ∧ g v (b (Sum.inr j)) = 0) ∧
        g w (b (Sum.inl j)) = 0 ∧ g w (b (Sum.inr j)) = 0 := fun j => by
      obtain ⟨v1, v2, v3, v4⟩ := q v j
      obtain ⟨w1, w2, w3, w4⟩ := q w j
      rw [ev, map_add, LinearMap.add_apply, map_smul, map_smul, LinearMap.smul_apply,
        LinearMap.smul_apply, smul_eq_mul, smul_eq_mul] at v1 v2
      rw [ew, map_add, LinearMap.add_apply, map_neg, map_smul, map_smul, LinearMap.neg_apply,
        LinearMap.smul_apply, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul] at w1 w2
      rw [v3] at v1
      rw [v4] at v2
      rw [w3] at w1
      rw [w4] at w2
      refine ⟨⟨hn i j k _ ?_, hn i j k _ ?_⟩, hn i j k _ ?_, hn i j k _ ?_⟩
      · linear_combination (α j - α k) * v2 - α i * w1
      · linear_combination -(α j - α k) * v1 - α i * w2
      · linear_combination α i * v1 + (α j - α k) * w2
      · linear_combination α i * v2 - (α j - α k) * w1
    exact ⟨hzero v (Sum.rec (fun j => (c j).1.1) fun j => (c j).1.2),
      hzero w (Sum.rec (fun j => (c j).2.1) fun j => (c j).2.2)⟩
  refine b.ext fun s => b.ext fun t => ?_
  rw [LinearMap.zero_apply, LinearMap.zero_apply]
  rcases s with i | i <;> rcases t with k | k
  · exact (key i k).1
  · rw [h.inr k, hSJ, (key i k).1, map_zero]
  · exact (key i k).2
  · rw [h.inr k, hSJ, (key i k).2, map_zero]

section reductive

variable {ι : M →ₗ[R] L} {π : L →ₗ[R] M} (hr : IsReductive ι π)
  {Λ : M →ₗ[R] Module.End R M} (htor : ∀ x y, Λ x y - Λ y x = π ⁅ι x, ι y⁆)
  (h2 : IsUnit (2 : R)) (hsymm : ∀ x y, g x y = g y x)
  (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
  (hinv : ∀ a x y, π a = 0 → g (π ⁅a, ι x⁆) y = -g x (π ⁅a, ι y⁆))
  (h : IsAdapted g J P μ b)
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
  (hJinv : ∀ a x, π a = 0 → π ⁅a, ι (J x)⁆ = J (π ⁅a, ι x⁆))
  (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y)
  {c : L} (hc : π c = 0) {α : Fin 3 → R}
  (hα : ∀ i, π ⁅c, ι (b (Sum.inl i))⁆ = α i • b (Sum.inr i)) (hn : IsNonResonant α)
include hr htor h2 hsymm hΛ hinv h hJ hgJ hJinv hdJ hc hα hn

/-- If the isotropy algebra has a non-resonant element, the Levi-Civita connection is that of a
3-symmetric space. -/
theorem IsReductive.torsion_eq_zero (x y : M) : (2 : R) • Λ x y = J (P x y) := by
  have hg : ∀ x, (∀ y, g x y = 0) → x = 0 := fun x hx =>
    h.bijective.1 (by rw [map_zero]; exact LinearMap.ext hx)
  have hcon := fun x y => hr.connection_invariant htor hg h2 hsymm hΛ hinv hc x y
  have hS : torsionDefect J P Λ = 0 := by
    refine h.eq_zero_of_nonResonant hJ hgJ (A := isotropyAction ι π c)
      (fun x y => hinv c x y hc) (fun x => hJinv c x hc) hα hn (fun x y => ?_) (fun x y => ?_)
    · have e : Λ x (J y) = P x y + J (Λ x y) := by rw [← hdJ, sub_add_cancel]
      rw [torsionDefect_apply, torsionDefect_apply, P_J_right hJ hdJ, e]
      rw [two_smul, two_smul, map_neg, hJ, neg_neg, map_sub, map_add, hJ]
      abel
    · change π ⁅c, ι ((2 : R) • Λ x y - J (P x y))⁆ =
        ((2 : R) • Λ (π ⁅c, ι x⁆) y - J (P (π ⁅c, ι x⁆) y)) +
          ((2 : R) • Λ x (π ⁅c, ι y⁆) - J (P x (π ⁅c, ι y⁆)))
      have hP : π ⁅c, ι (P x y)⁆ = P (π ⁅c, ι x⁆) y + P x (π ⁅c, ι y⁆) := by
        rw [← hdJ, ← hdJ, ← hdJ, map_sub, lie_sub, map_sub, hcon, hJinv _ _ hc, hJinv _ _ hc,
          hcon, map_add]
        abel
      rw [map_sub, lie_sub, map_sub, map_smul, lie_smul, map_smul, hcon, hJinv _ _ hc, hP, map_add,
        smul_add]
      abel
  have := LinearMap.congr_fun (LinearMap.congr_fun hS x) y
  rwa [torsionDefect_apply, LinearMap.zero_apply, LinearMap.zero_apply, sub_eq_zero] at this

/-- The part of the bracket in `𝔪` is that of a 3-symmetric space. -/
theorem IsReductive.bracket_eq (hP : ∀ x y, P x y = -P y x) (x y : M) :
    π ⁅ι x, ι y⁆ = J (P x y) := by
  have e := hr.torsion_eq_zero htor h2 hsymm hΛ hinv h hJ hgJ hJinv hdJ hc hα hn
  refine h2.smul_left_cancel.1 ?_
  rw [← htor, smul_sub, e, e, hP y x, map_neg, two_smul]
  abel

end reductive

end MathlibExt.ThreeSymmetric

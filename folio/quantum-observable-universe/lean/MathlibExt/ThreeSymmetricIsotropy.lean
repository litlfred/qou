import MathlibExt.ThreeSymmetricSphereProduct

/-!
# The isotropy algebra of a nearly Kähler structure in dimension 6 is in `𝔰𝔲(3)`

First step of Butruille's Lemma 5.1. An infinitesimal symmetry `A` of the bracket, the metric and
the complex structure preserves the derivative `dω` of the Kähler form (`dKahler_derivation`). In
dimension 6 this form is the real part of a complex volume form, and `A` acts on it by its complex
trace. Over the real numbers the complex trace of `A` is therefore zero when `dω ≠ 0`
(`trace_eq_zero`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

section Isotropy

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  {b : M →ₗ[R] M →ₗ[R] M} {g : LinearMap.BilinForm R M} {K A : M →ₗ[R] M}

/-- A derivation of the bracket that commutes with `K` and is skew for `g` preserves `dω`. -/
theorem dKahler_derivation (hb : ∀ X Y, A (b X Y) = b (A X) Y + b X (A Y))
    (hA : ∀ X, A (K X) = K (A X)) (hg : ∀ X Y, g (A X) Y = -g X (A Y)) (X Y Z : M) :
    dKahler b g K (A X) Y Z + dKahler b g K X (A Y) Z + dKahler b g K X Y (A Z) = 0 := by
  have h : ∀ X Y Z, g (K (b (A X) Y)) Z + g (K (b X (A Y))) Z + g (K (b X Y)) (A Z) = 0 :=
    fun X Y Z => by
      rw [← LinearMap.add_apply, ← map_add, ← map_add, ← hb, ← hA, hg, neg_add_cancel]
  simp only [dKahler]
  linear_combination h X Y Z + h Y Z X + h Z X Y

variable (hself : ∀ X, b X X = 0) (hswap : ∀ X Y, b X Y = -b Y X)
include hself hswap

/-- `dω` is alternating in the first two arguments. -/
theorem dKahler_self (X Z : M) : dKahler b g K X X Z = 0 := by
  rw [dKahler, hself, hswap Z X]
  simp only [map_zero, map_neg, LinearMap.zero_apply, LinearMap.neg_apply]
  ring

variable (h2 : IsUnit (2 : R)) (hK : ∀ X, K (K X) = -((3 : R) • X))
  (hmove : ∀ X Y Z, dKahler b g K (K X) Y Z = dKahler b g K X (K Y) Z)
include h2 hK hmove

/-- **The isotropy algebra is in `𝔰𝔲(3)`.** Let `e₀, e₁, e₂` be vectors and
`A eᵢ = ∑ⱼ (pᵢⱼ + qᵢⱼ K) eⱼ`. If `A` preserves `dω`, then the real part `∑ pᵢᵢ` and the imaginary
part `∑ qᵢᵢ` of the complex trace are killed by `3a² + c²`, where `a` and `c` are the values of
`dω` on `(e₀, e₁, e₂)` and `(K e₀, e₁, e₂)`. -/
theorem trace_eq_zero (hA : ∀ X, A (K X) = K (A X))
    (hinv : ∀ X Y Z, dKahler b g K (A X) Y Z + dKahler b g K X (A Y) Z +
      dKahler b g K X Y (A Z) = 0)
    {e : Fin 3 → M} {p q : Fin 3 → Fin 3 → R}
    (he : ∀ i, A (e i) = ∑ j, (p i j • e j + q i j • K (e j))) :
    (p 0 0 + p 1 1 + p 2 2) * (3 * dKahler b g K (e 0) (e 1) (e 2) ^ 2 +
        dKahler b g K (K (e 0)) (e 1) (e 2) ^ 2) = 0 ∧
      (q 0 0 + q 1 1 + q 2 2) * (3 * dKahler b g K (e 0) (e 1) (e 2) ^ 2 +
        dKahler b g K (K (e 0)) (e 1) (e 2) ^ 2) = 0 := by
  set D := dKahler b g K with hD
  have hcyc : ∀ X Y Z, D X Y Z = D Y Z X := dKahler_cycle
  have hself' : ∀ X Z, D X X Z = 0 := dKahler_self hself hswap
  have hKself : ∀ X Z, D (K X) X Z = 0 := fun X Z => by
    have h := hself' (X + K X) Z
    have hadd : D (X + K X) (X + K X) Z = D X X Z + D (K X) (K X) Z + (D X (K X) Z +
        D (K X) X Z) := by
      simp only [hD, dKahler, map_add, LinearMap.add_apply]; ring
    rw [hadd, hself', hself', ← hmove] at h
    exact h2.mul_left_cancel (by linear_combination h)
  have l1 : ∀ (r : R) X X' Y Z, D (r • X + X') Y Z = r * D X Y Z + D X' Y Z := fun r X X' Y Z => by
    simp only [hD, dKahler, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
      smul_eq_mul]
    ring
  have l0 : ∀ Y Z, D 0 Y Z = 0 := fun Y Z => by simp [hD, dKahler]
  have h3 : ∀ X Z, D X Z X = 0 := fun X Z => by rw [hcyc, hcyc, hself']
  have h4 : ∀ X Z, D (K X) Z X = 0 := fun X Z => by rw [hcyc, hcyc, ← hmove, hKself]
  have hK' : ∀ X, K (K X) = (-3 : R) • X := fun X => by rw [hK]; module
  -- the action on one argument picks out the diagonal coefficient
  have G : ∀ (x y z : M) (p₀ q₀ p₁ q₁ p₂ q₂ : R), D (p₀ • x + (q₀ • K x + (p₁ • y + (q₁ • K y +
      (p₂ • z + (q₂ • K z + 0)))))) y z = p₀ * D x y z + q₀ * D (K x) y z :=
    fun x y z p₀ q₀ p₁ q₁ p₂ q₂ => by
      rw [l1, l1, l1, l1, l1, l1, l0, hself', hKself, h3, h4]; ring
  have G' : ∀ (x y z : M) (p₀ q₀ p₁ q₁ p₂ q₂ : R), D (K (p₀ • x + (q₀ • K x + (p₁ • y +
      (q₁ • K y + (p₂ • z + (q₂ • K z + 0))))))) y z = p₀ * D (K x) y z - 3 * q₀ * D x y z :=
    fun x y z p₀ q₀ p₁ q₁ p₂ q₂ => by
      simp only [map_add, map_smul, map_zero, hK', smul_smul]
      rw [l1, l1, l1, l1, l1, l1, l0, hself', hKself, h3, h4]; ring
  have a0 : A (e 0) = p 0 0 • e 0 + (q 0 0 • K (e 0) + (p 0 1 • e 1 + (q 0 1 • K (e 1) +
      (p 0 2 • e 2 + (q 0 2 • K (e 2) + 0))))) := by rw [he, Fin.sum_univ_three]; abel
  have a1 : A (e 1) = p 1 1 • e 1 + (q 1 1 • K (e 1) + (p 1 2 • e 2 + (q 1 2 • K (e 2) +
      (p 1 0 • e 0 + (q 1 0 • K (e 0) + 0))))) := by rw [he, Fin.sum_univ_three]; abel
  have a2 : A (e 2) = p 2 2 • e 2 + (q 2 2 • K (e 2) + (p 2 0 • e 0 + (q 2 0 • K (e 0) +
      (p 2 1 • e 1 + (q 2 1 • K (e 1) + 0))))) := by rw [he, Fin.sum_univ_three]; abel
  have c1 : D (e 1) (e 2) (e 0) = D (e 0) (e 1) (e 2) := (hcyc _ _ _).symm
  have c2 : D (e 2) (e 0) (e 1) = D (e 0) (e 1) (e 2) := hcyc _ _ _
  have k2 : D (K (e 2)) (e 0) (e 1) = D (K (e 0)) (e 1) (e 2) := by rw [hmove, hcyc]
  have k1 : D (K (e 1)) (e 2) (e 0) = D (K (e 0)) (e 1) (e 2) := by rw [hmove, hcyc, k2]
  have r1 : D (A (e 0)) (e 1) (e 2) + D (A (e 1)) (e 2) (e 0) + D (A (e 2)) (e 0) (e 1) = 0 := by
    rw [← hinv (e 0) (e 1) (e 2), hcyc (e 0) (A (e 1)), hcyc (A (e 2)) (e 0) (e 1)]
  have r2 : D (K (A (e 0))) (e 1) (e 2) + D (K (A (e 1))) (e 2) (e 0) +
      D (K (A (e 2))) (e 0) (e 1) = 0 := by
    rw [← hinv (K (e 0)) (e 1) (e 2), hA, hmove (e 0) (A (e 1)), hcyc (e 0) (K (A (e 1))),
      hmove (e 0) (e 1) (A (e 2)), hcyc (e 0) (K (e 1)), hmove (e 1) (A (e 2)),
      hcyc (e 1) (K (A (e 2)))]
  rw [a0, a1, a2, G, G, G, c1, c2, k1, k2] at r1
  rw [a0, a1, a2, G', G', G', c1, c2, k1, k2] at r2
  constructor
  · linear_combination 3 * D (e 0) (e 1) (e 2) * r1 + D (K (e 0)) (e 1) (e 2) * r2
  · linear_combination D (K (e 0)) (e 1) (e 2) * r1 - D (e 0) (e 1) (e 2) * r2

end Isotropy

end MathlibExt.ThreeSymmetric

import MathlibExt.ThreeSymmetricRicci

/-!
# A homogeneous nearly Kähler space of dimension 6 is Einstein

`ThreeSymmetricRicci` finds the Ricci tensor from a formula for the covariant derivative of
`P x y = (∇_x J) y`. This file proves that formula in dimension 6 from the nearly Kähler identity
`P x y = -P y x`. The base is a commutative ring in which `2` and `3` are invertible.

The dimension enters through an adapted basis (`IsAdapted`): a unitary basis `e₀, e₁, e₂, J e₀,
J e₁, J e₂` with `P e₀ e₁ = μ e₂` and the cyclic permutations. Here `μ` is not a zero divisor, so
the structure is not Kähler.

* `cross_cross`: the formula for `P x (P y z)`.
* `unitary_action`: a skew map that commutes with `J` acts on `P` by its complex trace.
* `closed_P`: the form `g(P x y, z)` is closed, by the Bianchi identity.
* `covariantP_formula`: the covariant derivative of `P`. By `unitary_action` it is known up to a
  one-form `t`, and `closed_P` gives `t = 0`.
* `ricci_eq`: the Ricci tensor is `5 μ² g`.
* `closed_oneForm_eq_zero`: there is no invariant closed one-form except zero.

The last statement is the part of Myers' theorem that concerns one-forms, without integration.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Section 2 and Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- A unitary basis `e₀, e₁, e₂, J e₀, J e₁, J e₂` in which `P` is `μ` times the complex cross
product. -/
structure IsAdapted (g : LinearMap.BilinForm R M) (J : Module.End R M) (P : M →ₗ[R] M →ₗ[R] M)
    (μ : R) (b : Basis (Fin 3 ⊕ Fin 3) R M) : Prop where
  inr : ∀ i, b (Sum.inr i) = J (b (Sum.inl i))
  orthonormal : ∀ s t, g (b s) (b t) = if s = t then 1 else 0
  p01 : P (b (Sum.inl 0)) (b (Sum.inl 1)) = μ • b (Sum.inl 2)
  p12 : P (b (Sum.inl 1)) (b (Sum.inl 2)) = μ • b (Sum.inl 0)
  p20 : P (b (Sum.inl 2)) (b (Sum.inl 0)) = μ • b (Sum.inl 1)

section cross

variable {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M} (h : IsAdapted g J P μ b) (hsymm : ∀ x y, g x y = g y x)
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
  (hPself : ∀ x, P x x = 0) (hPJ : ∀ x y, P x (J y) = -J (P x y))

include hP hPJ in
theorem apply_J_left (x y : M) : P (J x) y = -J (P x y) := by rw [hP, hPJ, ← map_neg, ← hP]

/-- The difference of the two sides of `cross_cross`. -/
def crossDefect (g : LinearMap.BilinForm R M) (J : Module.End R M) (P : M →ₗ[R] M →ₗ[R] M) (μ : R)
    (x y z : M) : M := P x (P y z) - μ ^ 2 •
      (g x z • y + g (J x) z • J y - g x y • z - g (J x) y • J z)

include hJ hgJ hP hPJ in
theorem crossDefect_J (x y z : M) :
    crossDefect g J P μ (J x) y z = -J (crossDefect g J P μ x y z) ∧
      crossDefect g J P μ x (J y) z = J (crossDefect g J P μ x y z) ∧
      crossDefect g J P μ x y (J z) = J (crossDefect g J P μ x y z) := by
  have k : ∀ x y, g x (J y) = -g (J x) y := fun x y => by rw [hgJ, neg_neg]
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [crossDefect, apply_J_left hP hPJ, hPJ, hJ, k, map_sub, map_add, map_smul, map_neg,
      LinearMap.neg_apply] <;> module

include h hsymm hJ hgJ hP hPself hPJ

omit hsymm in
/-- **The iterated cross product.** -/
theorem cross_cross (x y z : M) : P x (P y z) =
    μ ^ 2 • (g x z • y + g (J x) z • J y - g x y • z - g (J x) y • J z) := by
  have q10 : P (b (Sum.inl 1)) (b (Sum.inl 0)) = -(μ • b (Sum.inl 2)) := by rw [hP, h.p01]
  have q21 : P (b (Sum.inl 2)) (b (Sum.inl 1)) = -(μ • b (Sum.inl 0)) := by rw [hP, h.p12]
  have q02 : P (b (Sum.inl 0)) (b (Sum.inl 2)) = -(μ • b (Sum.inl 1)) := by rw [hP, h.p20]
  have g1 : ∀ i j, g (b (Sum.inl i)) (b (Sum.inl j)) = if i = j then 1 else 0 := fun i j => by
    rw [h.orthonormal]; simp
  have g2 : ∀ i j, g (J (b (Sum.inl i))) (b (Sum.inl j)) = 0 := fun i j => by
    rw [← h.inr, h.orthonormal]; simp
  have p01 := h.p01
  have p12 := h.p12
  have p20 := h.p20
  have base0 : ∀ i j l, crossDefect g J P μ (b (Sum.inl i)) (b (Sum.inl j)) (b (Sum.inl l)) =
      0 := by
    intro i j l
    simp only [crossDefect, g1, g2]
    fin_cases i <;> fin_cases j <;> fin_cases l <;>
      simp [p01, p12, p20, q10, q21, q02, hPself, smul_smul, pow_two]
  have hJd := crossDefect_J (g := g) (μ := μ) hJ hgJ hP hPJ
  have base : ∀ s t u, crossDefect g J P μ (b s) (b t) (b u) = 0 := by
    intro s t u
    rcases s with s | s <;> rcases t with t | t <;> rcases u with u | u <;>
      simp only [h.inr, (hJd _ _ _).1, (hJd _ _ _).2.1, (hJd _ _ _).2.2, base0, map_zero, neg_zero]
  have hz : ∀ s t z, crossDefect g J P μ (b s) (b t) z = 0 := fun s t z =>
    LinearMap.congr_fun (b.ext (base s t) : P (b s) ∘ₗ P (b t) - μ ^ 2 •
      ((g (b s)).smulRight (b t) + (g (J (b s))).smulRight (J (b t)) -
        g (b s) (b t) • LinearMap.id - g (J (b s)) (b t) • J) = 0) z
  have hy : ∀ s y z, crossDefect g J P μ (b s) y z = 0 := fun s y z =>
    LinearMap.congr_fun (b.ext (fun t => hz s t z) : P (b s) ∘ₗ P.flip z - μ ^ 2 •
      (g (b s) z • LinearMap.id + g (J (b s)) z • J -
        (g (b s)).smulRight z - (g (J (b s))).smulRight (J z)) = 0) y
  exact sub_eq_zero.1 (LinearMap.congr_fun (b.ext (fun s => hy s y z) : P.flip (P y z) - μ ^ 2 •
      ((g.flip z).smulRight y + (g.flip z ∘ₗ J).smulRight (J y) -
        (g.flip y).smulRight z - (g.flip y ∘ₗ J).smulRight (J z)) = 0) x)

/-- The sum of iterated cross products that occurs in the covariant derivative of `P`. -/
theorem cross_identity (x y z : M) : J (P x (P y z) + P (P x y) z + P y (P x z)) =
    -(2 * μ ^ 2) • (g x y • J z - g x z • J y + g (J y) z • x) := by
  have c := cross_cross h hJ hgJ hP hPself hPJ
  have k : ∀ x y, g (J x) y = -g (J y) x := fun x y => by rw [hgJ, hsymm]
  rw [hP (P x y) z, c, c, c, k z x, k z y, k y x, hsymm z x, hsymm z y, hsymm y x]
  simp only [map_add, map_sub, map_neg, map_smul, hJ]
  module

end cross

/-! ### The action of a unitary map on the cross product -/

section unitary

variable {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M} (h : IsAdapted g J P μ b)
include h

theorem IsAdapted.sum_eq (x : M) : ∑ s, g (b s) x • b s = x := by
  have e : ∑ s, (g (b s)).smulRight (b s) = LinearMap.id := b.ext fun t => by
    rw [LinearMap.sum_apply, Finset.sum_eq_single t (fun s _ hs => by
      rw [LinearMap.smulRight_apply, h.orthonormal, if_neg hs, zero_smul])
      (fun ht => absurd (Finset.mem_univ t) ht), LinearMap.smulRight_apply, h.orthonormal,
      if_pos rfl, one_smul, LinearMap.id_apply]
  have := LinearMap.congr_fun e x
  simpa [LinearMap.sum_apply] using this

theorem IsAdapted.trace_eq (A : Module.End R M) :
    LinearMap.trace R M A = ∑ s, g (b s) (A (b s)) := by
  have := Module.Finite.of_basis b
  have := Module.Free.of_basis b
  have e : A = ∑ s, (g (b s)).smulRight (A (b s)) := LinearMap.ext fun x => by
    conv_lhs => rw [← h.sum_eq x]
    simp [LinearMap.sum_apply]
  conv_lhs => rw [e, map_sum]
  exact Finset.sum_congr rfl fun s _ => LinearMap.trace_smulRight _ _

theorem IsAdapted.bijective : Function.Bijective g := by
  constructor
  · refine (injective_iff_map_eq_zero g).2 fun x hx => ?_
    refine b.ext_elem fun s => ?_
    have h1 : g (∑ t, b.repr x t • b t) (b s) = b.repr x s := by
      rw [map_sum, LinearMap.sum_apply, Finset.sum_eq_single s (fun t _ ht => by
        rw [map_smul, LinearMap.smul_apply, h.orthonormal, if_neg ht, smul_zero])
        (fun hs => absurd (Finset.mem_univ s) hs), map_smul, LinearMap.smul_apply, h.orthonormal,
        if_pos rfl, smul_eq_mul, mul_one]
    rw [← h1, b.sum_repr, hx, map_zero]
    rfl
  · intro f
    refine ⟨∑ s, f (b s) • b s, b.ext fun t => ?_⟩
    rw [map_sum, LinearMap.sum_apply, Finset.sum_eq_single t (fun s _ hs => by
      rw [map_smul, LinearMap.smul_apply, h.orthonormal, if_neg hs, smul_zero])
      (fun ht => absurd (Finset.mem_univ t) ht), map_smul, LinearMap.smul_apply, h.orthonormal,
      if_pos rfl, smul_eq_mul, mul_one]

variable (hsymm : ∀ x y, g x y = g y x)
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
  (hPself : ∀ x, P x x = 0) (hPJ : ∀ x y, P x (J y) = -J (P x y))
include hsymm hJ hgJ hP hPself hPJ

/-- **A skew map that commutes with `J` acts on `P` by its complex trace.** -/
theorem unitary_action {A : Module.End R M} (hA : ∀ x y, g (A x) y = -g x (A y))
    (hAJ : ∀ x, A (J x) = J (A x)) (y z : M) :
    (2 : R) • (A (P y z) - P (A y) z - P y (A z)) =
      -(LinearMap.trace R M (J * A) • J (P y z)) := by
  have hl := apply_J_left hP hPJ
  -- the coefficients of `A`
  obtain ⟨a, ha⟩ : ∃ a : Fin 3 → Fin 3 → R, ∀ i j, a i j = g (b (Sum.inl j)) (A (b (Sum.inl i))) :=
    ⟨_, fun _ _ => rfl⟩
  obtain ⟨d, hd⟩ : ∃ d : Fin 3 → Fin 3 → R,
      ∀ i j, d i j = g (J (b (Sum.inl j))) (A (b (Sum.inl i))) := ⟨_, fun _ _ => rfl⟩
  have hAe : ∀ i, A (b (Sum.inl i)) = a i 0 • b (Sum.inl 0) + a i 1 • b (Sum.inl 1) +
      a i 2 • b (Sum.inl 2) + (d i 0 • J (b (Sum.inl 0)) + d i 1 • J (b (Sum.inl 1)) +
        d i 2 • J (b (Sum.inl 2))) := fun i => by
    conv_lhs => rw [← h.sum_eq (A (b (Sum.inl i)))]
    rw [Fintype.sum_sum_type, Fin.sum_univ_three, Fin.sum_univ_three]
    simp only [h.inr, ← ha, ← hd]
  have haa : ∀ i j, a i j = -a j i := fun i j => by rw [ha, ha, hsymm, hA]
  have hdd : ∀ i j, d i j = d j i := fun i j => by
    rw [hd, hd, hgJ, ← hAJ, hsymm (b (Sum.inl j)), hA, hsymm, hA, neg_neg, hAJ, hsymm, hgJ]
  have ht : LinearMap.trace R M (J * A) = -(2 * (d 0 0 + d 1 1 + d 2 2)) := by
    have e1 : ∀ i, g (b (Sum.inl i)) (J (A (b (Sum.inl i)))) = -d i i := fun i => by
      rw [hd, hgJ, neg_neg]
    have e2 : ∀ i, g (J (b (Sum.inl i))) (J (A (J (b (Sum.inl i))))) = -d i i := fun i => by
      rw [hAJ, hJ, map_neg, hd]
    rw [h.trace_eq, Fintype.sum_sum_type, Fin.sum_univ_three, Fin.sum_univ_three]
    simp only [h.inr, Module.End.mul_apply, e1, e2]
    ring
  have q10 : P (b (Sum.inl 1)) (b (Sum.inl 0)) = -(μ • b (Sum.inl 2)) := by rw [hP, h.p01]
  have q21 : P (b (Sum.inl 2)) (b (Sum.inl 1)) = -(μ • b (Sum.inl 0)) := by rw [hP, h.p12]
  have q02 : P (b (Sum.inl 0)) (b (Sum.inl 2)) = -(μ • b (Sum.inl 1)) := by rw [hP, h.p20]
  let E : M → M → M := fun y z => (2 : R) • (A (P y z) - P (A y) z - P y (A z)) +
    LinearMap.trace R M (J * A) • J (P y z)
  have hE : ∀ y z, E y z = (2 : R) • (A (P y z) - P (A y) z - P y (A z)) +
    LinearMap.trace R M (J * A) • J (P y z) := fun _ _ => rfl
  have Eswap : ∀ y z, E y z = -E z y := fun y z => by
    rw [hE, hE, hP y z, hP (A y), hP y (A z)]
    simp only [map_neg]
    module
  have EJ : ∀ y z, E y (J z) = -J (E y z) := fun y z => by
    simp only [hE, hAJ, hPJ, map_neg, map_add, map_sub, map_smul]
    module
  have EJ' : ∀ y z, E (J y) z = -J (E y z) := fun y z => by
    rw [Eswap, EJ, ← map_neg, ← Eswap]
  have Eself : ∀ y, E y y = 0 := fun y => by
    rw [hE, hPself, hP (A y), map_zero, map_zero]
    module
  have a00 : ∀ i, 2 * a i i = 0 := fun i => by linear_combination haa i i
  have E01 : E (b (Sum.inl 0)) (b (Sum.inl 1)) = 0 := by
    rw [hE, h.p01, ht, map_smul, hAe 0, hAe 1, hAe 2]
    simp only [map_add, map_smul, map_neg, map_zero, LinearMap.add_apply, LinearMap.smul_apply,
      hl, hPJ, h.p01, q21, q02, hPself]
    rw [haa 2 0, haa 2 1, hdd 2 0, hdd 2 1]
    calc _ = (μ * (2 * a 2 2) - μ * (2 * a 0 0) - μ * (2 * a 1 1)) • b (Sum.inl 2) := by module
      _ = 0 := by rw [a00, a00, a00]; module
  have E12 : E (b (Sum.inl 1)) (b (Sum.inl 2)) = 0 := by
    rw [hE, h.p12, ht, map_smul, hAe 0, hAe 1, hAe 2]
    simp only [map_add, map_smul, map_neg, map_zero, LinearMap.add_apply, LinearMap.smul_apply,
      hl, hPJ, h.p12, q02, q10, hPself]
    rw [haa 0 1, haa 0 2, hdd 0 1, hdd 0 2]
    calc _ = (μ * (2 * a 0 0) - μ * (2 * a 1 1) - μ * (2 * a 2 2)) • b (Sum.inl 0) := by module
      _ = 0 := by rw [a00, a00, a00]; module
  have E20 : E (b (Sum.inl 2)) (b (Sum.inl 0)) = 0 := by
    rw [hE, h.p20, ht, map_smul, hAe 0, hAe 1, hAe 2]
    simp only [map_add, map_smul, map_neg, map_zero, LinearMap.add_apply, LinearMap.smul_apply,
      hl, hPJ, h.p20, q10, q21, hPself]
    rw [haa 1 2, haa 1 0, hdd 1 2, hdd 1 0]
    calc _ = (μ * (2 * a 1 1) - μ * (2 * a 2 2) - μ * (2 * a 0 0)) • b (Sum.inl 1) := by module
      _ = 0 := by rw [a00, a00, a00]; module
  have E0 : ∀ i j, E (b (Sum.inl i)) (b (Sum.inl j)) = 0 := by
    intro i j
    fin_cases i <;> fin_cases j
    exacts [Eself _, E01, by rw [Eswap]; exact neg_eq_zero.2 E20,
      by rw [Eswap]; exact neg_eq_zero.2 E01, Eself _, E12, E20,
      by rw [Eswap]; exact neg_eq_zero.2 E12, Eself _]
  have Eb : ∀ s t, E (b s) (b t) = 0 := by
    intro s t
    rcases s with s | s <;> rcases t with t | t <;>
      simp only [h.inr, EJ, EJ', E0, map_zero, neg_zero]
  have Ez : ∀ s z, E (b s) z = 0 := fun s z =>
    LinearMap.congr_fun (b.ext (Eb s) : (2 : R) • (A ∘ₗ P (b s) - P (A (b s)) - P (b s) ∘ₗ A) +
      LinearMap.trace R M (J * A) • (J ∘ₗ P (b s)) = 0) z
  exact eq_neg_of_add_eq_zero_left (LinearMap.congr_fun (b.ext (fun s => Ez s z) :
    (2 : R) • (A ∘ₗ P.flip z - P.flip z ∘ₗ A - P.flip (A z)) +
      LinearMap.trace R M (J * A) • (J ∘ₗ P.flip z) = 0) y)

end unitary

/-! ### The covariant derivative of `P` -/

section derivative

variable {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M} {Λ : M →ₗ[R] Module.End R M}
  {D : M →ₗ[R] M →ₗ[R] Module.End R M}
  (h : IsAdapted g J P μ b) (hμ : ∀ r : R, r * μ = 0 → r = 0)
  (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) (hsymm : ∀ x y, g x y = g y x)
  (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
  (hjacobi : ∀ x y z, curvature Λ D x y z + curvature Λ D y z x + curvature Λ D z x y = 0)
  (hDanti : ∀ x y, D x y = -D y x) (hD : ∀ x y z t, g (D x y z) t = -g z (D x y t))
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
  (hDJ : ∀ x y z, D x y (J z) = J (D x y z))
  (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y) (hP : ∀ x y, P x y = -P y x)

include hJ hdJ in
theorem P_J_right (x y : M) : P x (J y) = -J (P x y) := by
  rw [← hdJ, ← hdJ, hJ, map_sub, hJ, map_neg]; abel

include hsymm hΛ hgJ hdJ in
theorem form_P_right (x y z : M) : g (P x y) z = -g (P x z) y := by
  rw [← hdJ, ← hdJ, map_sub, map_sub, LinearMap.sub_apply, LinearMap.sub_apply]
  linear_combination hΛ x (J y) z - hgJ (Λ x y) z + hΛ x (J z) y - hgJ (Λ x z) y +
    hsymm (Λ x y) (J z) + hsymm (Λ x z) (J y)

/-- The covariant derivative of `P`. -/
def covariantP (Λ : M →ₗ[R] Module.End R M) (P : M →ₗ[R] M →ₗ[R] M) (x y z : M) : M :=
  Λ x (P y z) - P (Λ x y) z - P y (Λ x z)

include hΛ hD in
theorem curvature_skew (x y z t : M) :
    g (curvature Λ D x y z) t = -g z (curvature Λ D x y t) := by
  simp only [curvature_apply, map_sub, LinearMap.sub_apply]
  rw [hΛ, hΛ, hΛ, hΛ, hΛ, hΛ, hD]
  ring

include hdJ hDJ in
/-- The curvature acts on `J` by the skew part of the covariant derivative of `P`. -/
theorem curvature_J (x y z : M) : curvature Λ D x y (J z) =
    J (curvature Λ D x y z) + covariantP Λ P x y z - covariantP Λ P y x z := by
  have a : ∀ x y, Λ x (J y) = J (Λ x y) + P x y := fun x y => by rw [← hdJ]; abel
  simp only [curvature_apply, covariantP, a, hDJ, map_add, map_sub, LinearMap.sub_apply]
  abel

include hsymm hΛ hjacobi hDanti hD hgJ hDJ hdJ in
/-- The three-form `g(P x y, z)` is closed. -/
theorem closed_P (x y z w : M) :
    g (covariantP Λ P x y z - covariantP Λ P y x z) w +
      g (covariantP Λ P z w x - covariantP Λ P w z x) y +
      g (covariantP Λ P y z x - covariantP Λ P z y x) w +
      g (covariantP Λ P x w y - covariantP Λ P w x y) z +
      g (covariantP Λ P z x y - covariantP Λ P x z y) w +
      g (covariantP Λ P y w z - covariantP Λ P w y z) x = 0 := by
  have q : ∀ x y z w, g (covariantP Λ P x y z - covariantP Λ P y x z) w =
      g (curvature Λ D x y z) (J w) - g (curvature Λ D x y w) (J z) := fun x y z w => by
    have e : covariantP Λ P x y z - covariantP Λ P y x z =
        curvature Λ D x y (J z) - J (curvature Λ D x y z) := by
      rw [curvature_J hDJ hdJ]; abel
    rw [e, map_sub, LinearMap.sub_apply]
    linear_combination curvature_skew hΛ hD x y (J z) w - hgJ (curvature Λ D x y z) w -
      hsymm (J z) (curvature Λ D x y w)
  have r : ∀ x y z w, g (curvature Λ D x y z) w + g (curvature Λ D y z x) w +
      g (curvature Λ D z x y) w = 0 := fun x y z w => by
    rw [← LinearMap.add_apply, ← LinearMap.add_apply, ← map_add, ← map_add, hjacobi, map_zero,
      LinearMap.zero_apply]
  have s : ∀ x y z w, g (curvature Λ D x y z) w = -g (curvature Λ D y x z) w := fun x y z w => by
    have : curvature Λ D x y z = -curvature Λ D y x z := by
      rw [curvature_apply, curvature_apply, hDanti, ← neg_sub (Λ y x), map_neg, LinearMap.neg_apply,
        LinearMap.neg_apply]
      abel
    rw [this, map_neg, LinearMap.neg_apply]
  rw [q, q, q, q, q, q]
  linear_combination r x y z (J w) - r x y w (J z) - r z x w (J y) - r y z w (J x) +
    s x w y (J z) + s z w x (J y) + s y w z (J x)

include h h2 hsymm hΛ hJ hgJ hdJ hP in
/-- The covariant derivative of `P` up to a one-form `t`. -/
theorem covariantP_eq (x y z : M) : (4 : R) • covariantP Λ P x y z =
    -(LinearMap.trace R M (J * ((2 : R) • Λ x - J * P x)) • J (P y z)) -
      (4 * μ ^ 2) • (g x y • J z - g x z • J y + g (J y) z • x) := by
  have hPJ := P_J_right hJ hdJ
  have hPself : ∀ x, P x x = 0 := fun x => by
    have : (2 : R) • P x x = 0 := by
      rw [two_smul]; nth_rewrite 1 [hP x x]; exact neg_add_cancel _
    exact (h2.smul_eq_zero).1 this
  have hl := apply_J_left hP hPJ
  have a : ∀ x y, Λ x (J y) = J (Λ x y) + P x y := fun x y => by rw [← hdJ]; abel
  have hu := unitary_action h hsymm hJ hgJ hP hPself hPJ
    (A := (2 : R) • Λ x - J * P x) (fun u v => by
      change g ((2 : R) • Λ x u - J (P x u)) v = -g u ((2 : R) • Λ x v - J (P x v))
      simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul]
      have e1 := form_P_right hsymm hΛ hgJ hdJ x u (J v)
      rw [hPJ, map_neg, LinearMap.neg_apply] at e1
      rw [hΛ, hgJ, e1, hsymm (J _) u]
      ring) (fun u => by
      change (2 : R) • Λ x (J u) - J (P x (J u)) = J ((2 : R) • Λ x u - J (P x u))
      rw [a, hPJ, map_neg, hJ, map_sub, map_smul, hJ]
      module) y z
  have hc := cross_identity h hsymm hJ hgJ hP hPself hPJ x y z
  have e : ((2 : R) • Λ x - J * P x) (P y z) - P (((2 : R) • Λ x - J * P x) y) z -
      P y (((2 : R) • Λ x - J * P x) z) = (2 : R) • covariantP Λ P x y z -
        J (P x (P y z) + P (P x y) z + P y (P x z)) := by
    change (2 : R) • Λ x (P y z) - J (P x (P y z)) - P ((2 : R) • Λ x y - J (P x y)) z -
      P y ((2 : R) • Λ x z - J (P x z)) = _
    simp only [covariantP, map_sub, map_add, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
      hl, hPJ]
    module
  rw [e, hc] at hu
  rw [← hu]
  module

include h hμ h2 h3 hsymm hΛ hjacobi hDanti hD hJ hgJ hDJ hdJ hP in
/-- **The covariant derivative of `P` in dimension 6.** -/
theorem covariantP_formula (x y z : M) : Λ x (P y z) - P (Λ x y) z - P y (Λ x z) =
    -μ ^ 2 • (g x y • J z - g x z • J y + g (J y) z • x) := by
  have hPJ := P_J_right hJ hdJ
  have hPself : ∀ x, P x x = 0 := fun x => by
    have : (2 : R) • P x x = 0 := by
      rw [two_smul]; nth_rewrite 1 [hP x x]; exact neg_add_cancel _
    exact (h2.smul_eq_zero).1 this
  have hl := apply_J_left hP hPJ
  let t : M →ₗ[R] R := LinearMap.trace R M ∘ₗ LinearMap.mulLeft R J ∘ₗ
    ((2 : R) • Λ - (LinearMap.mulLeft R J).comp (P : M →ₗ[R] Module.End R M))
  have hN : ∀ x y z, (4 : R) • covariantP Λ P x y z = -(t x • J (P y z)) -
      (4 * μ ^ 2) • (g x y • J z - g x z • J y + g (J y) z • x) :=
    covariantP_eq h h2 hsymm hΛ hJ hgJ hdJ hP
  -- the three-form `φ = g(J P y z, w)`
  have sw : ∀ y z w, g (J (P y z)) w = -g (J (P z y)) w := fun y z w => by
    rw [hP, map_neg, map_neg, LinearMap.neg_apply]
  have sw' : ∀ y z w, g (J (P y z)) w = -g (J (P y w)) z := fun y z w => by
    have e := form_P_right hsymm hΛ hgJ hdJ y z (J w)
    rw [hPJ, map_neg, LinearMap.neg_apply, neg_neg] at e
    rw [hgJ, e]
  have cy : ∀ y z w, g (J (P y z)) w = g (J (P z w)) y := fun y z w => by
    rw [sw, sw' z y, neg_neg]
  have om : ∀ x y, g (J x) y = -g (J y) x := fun x y => by rw [hgJ, hsymm]
  have four : ∀ x y z w, 3 * (t x * g (J (P y z)) w - t y * g (J (P x z)) w +
      t z * g (J (P x y)) w - t w * g (J (P x y)) z) = 0 := fun x y z w => by
    have c := closed_P hsymm hΛ hjacobi hDanti hD hgJ hDJ hdJ x y z w
    have q : ∀ x y z w, 4 * g (covariantP Λ P x y z - covariantP Λ P y x z) w =
        -(t x * g (J (P y z)) w) - 4 * μ ^ 2 *
          (g x y * g (J z) w - g x z * g (J y) w + g (J y) z * g x w) +
        t y * g (J (P x z)) w + 4 * μ ^ 2 *
          (g y x * g (J z) w - g y z * g (J x) w + g (J x) z * g y w) := fun x y z w => by
      have e : 4 * g (covariantP Λ P x y z - covariantP Λ P y x z) w =
          g ((4 : R) • covariantP Λ P x y z - (4 : R) • covariantP Λ P y x z) w := by
        rw [← smul_sub, map_smul, LinearMap.smul_apply, smul_eq_mul]
      rw [e, hN, hN]
      simp only [map_sub, map_add, map_neg, map_smul, LinearMap.sub_apply, LinearMap.add_apply,
        LinearMap.neg_apply, LinearMap.smul_apply, smul_eq_mul]
      ring
    have f1 : g (J (P w x)) y = g (J (P x y)) w := cy w x y
    have f2 : g (J (P z x)) y = g (J (P x y)) z := cy z x y
    have f3 : g (J (P z x)) w = -g (J (P x z)) w := sw z x w
    have f4 : g (J (P y x)) w = -g (J (P x y)) w := sw y x w
    have f5 : g (J (P w y)) z = g (J (P y z)) w := cy w y z
    have f6 : g (J (P z y)) w = -g (J (P y z)) w := sw z y w
    have f7 : g (J (P w z)) x = -g (J (P x z)) w := by rw [cy w z x, sw]
    have f8 : g (J (P y z)) x = g (J (P x y)) z := (cy x y z).symm
    have q1 := q x y z w
    have q2 := q z w x y
    have q3 := q y z x w
    have q4 := q x w y z
    have q5 := q z x y w
    have q6 := q y w z x
    simp only [f1, f2, f3, f4, f5, f6, f7, f8, om w z, om w y, om w x, om z y, om z x, om y x,
      hsymm w z, hsymm w y, hsymm w x, hsymm z y, hsymm z x, hsymm y x] at q1 q2 q3 q4 q5 q6
    linear_combination q1 + q2 + q3 + q4 + q5 + q6 - 4 * c
  -- the one-form `t` vanishes on the basis
  have key : ∀ u v w, P u v = μ • w → g w w = 1 → t u = 0 ∧ t (J u) = 0 := by
    intro u v w hw hww
    have k0 : g (J w) w = 0 := by
      refine h2.mul_right_eq_zero.1 ?_
      linear_combination om w w
    have c1 : ∀ r : R, 3 * (r * μ) = 0 → r = 0 := fun r hr => hμ r (h3.mul_right_eq_zero.1 hr)
    have e1 : t u = 0 := c1 _ (by
      have := four u (J u) v w
      simp only [hl, hPJ, hPself, hw, map_neg, map_smul, hJ, map_zero, neg_zero, neg_neg, smul_neg,
        LinearMap.smul_apply, LinearMap.zero_apply, smul_eq_mul, hww, k0] at this
      linear_combination this)
    refine ⟨e1, c1 _ ?_⟩
    have := four u (J u) (J v) w
    simp only [hl, hPJ, hPself, hw, map_neg, map_smul, hJ, map_zero, neg_zero, neg_neg, smul_neg,
      LinearMap.neg_apply, LinearMap.smul_apply, LinearMap.zero_apply, smul_eq_mul, hww, k0] at this
    linear_combination -this
  have hww : ∀ s, g (b s) (b s) = 1 := fun s => by rw [h.orthonormal, if_pos rfl]
  have k0 := key _ _ _ h.p01 (hww _)
  have k1 := key _ _ _ h.p12 (hww _)
  have k2 := key _ _ _ h.p20 (hww _)
  have ht : t = 0 := b.ext fun s => by
    rcases s with s | s
    · fin_cases s
      exacts [k0.1, k1.1, k2.1]
    · rw [h.inr]
      fin_cases s
      exacts [k0.2, k1.2, k2.2]
  have h4 : IsUnit (4 : R) := by
    have := h2.mul h2
    norm_num at this
    exact this
  refine h4.smul_left_cancel.1 ?_
  change (4 : R) • covariantP Λ P x y z = _
  rw [hN, ht, LinearMap.zero_apply]
  module

include h hμ hsymm hJ hgJ hdJ hP h2 in
/-- The symmetries of the structure have complex trace zero. -/
theorem trace_symmetry (A : Module.End R M) (hA : ∀ x y, g (A x) y = -g x (A y))
    (hAJ : ∀ x, A (J x) = J (A x)) (hAP : ∀ x y, A (P x y) = P (A x) y + P x (A y)) :
    LinearMap.trace R M (J * A) = 0 := by
  have hPself : ∀ x, P x x = 0 := fun x => by
    have : (2 : R) • P x x = 0 := by
      rw [two_smul]; nth_rewrite 1 [hP x x]; exact neg_add_cancel _
    exact (h2.smul_eq_zero).1 this
  have hu := unitary_action h hsymm hJ hgJ hP hPself (P_J_right hJ hdJ) hA hAJ
    (b (Sum.inl 0)) (b (Sum.inl 1))
  rw [hAP, add_sub_cancel_left, sub_self, smul_zero, eq_comm, neg_eq_zero, h.p01, map_smul,
    ← h.inr, smul_smul] at hu
  have h1 := congrArg (fun x => g x (b (Sum.inr 2))) hu
  simp only [map_smul, LinearMap.smul_apply, h.orthonormal, if_true, map_zero, LinearMap.zero_apply,
    smul_eq_mul, mul_one] at h1
  exact hμ _ h1

variable (hDP : ∀ x y z w, D x y (P z w) = P (D x y z) w + P z (D x y w))
include h hμ h2 h3 hsymm hΛ hjacobi hDanti hD hJ hgJ hDJ hdJ hP hDP

/-- **A homogeneous nearly Kähler space of dimension 6 is Einstein**, with Ricci tensor `5 μ² g`.
The space is given by the reductive pair, and only the nearly Kähler identity `hP` is assumed. -/
theorem ricci_eq (y z : M) : ricci (curvature Λ D) y z = 5 * μ ^ 2 * g y z := by
  have := Module.Finite.of_basis b
  have := Module.Free.of_basis b
  have : Nontrivial R ∨ Subsingleton R := (subsingleton_or_nontrivial R).symm
  rcases this with hR | hR
  · rw [ricci_nearlyKahler h.bijective h2 hsymm hΛ hjacobi hDanti hD hJ hgJ hDJ hDP hdJ hP
      (covariantP_formula h hμ h2 h3 hsymm hΛ hjacobi hDanti hD hJ hgJ hDJ hdJ hP)
      (trace_symmetry h hμ h2 hsymm hJ hgJ hdJ hP), finrank_eq_card_basis b]
    simp only [Fintype.card_sum, Fintype.card_fin]
    push_cast
    ring
  · exact Subsingleton.elim _ _

/-- **A homogeneous nearly Kähler space of dimension 6 has no invariant closed one-form.** The
hypothesis `hpos` holds over `ℝ`: `A` is symmetric, so the trace of `A ∘ A` is a sum of squares. -/
theorem closed_oneForm_eq_zero {v : M} (hDv : ∀ x y, D x y v = 0)
    (hclosed : ∀ x y, g (Λ x v) y = g (Λ y v) x)
    (hpos : ∀ (A : Module.End R M) (w : M), (∀ x y, g (A x) y = g (A y) x) →
      5 * μ ^ 2 * g w w + LinearMap.trace R M (A * A) = 0 → w = 0) : v = 0 := by
  refine eq_zero_of_ricci (fun x hx => h.bijective.1 (by rw [map_zero]; exact LinearMap.ext hx)) hΛ
    h2 hsymm hclosed ?_ hpos
  rw [← ricci_eq h hμ h2 h3 hsymm hΛ hjacobi hDanti hD hJ hgJ hDJ hdJ hP hDP v v, ricci]
  congr 1
  refine LinearMap.ext fun x => ?_
  change _ = curvature Λ D x v v
  rw [jacobi_apply, curvature_apply, hDv, LinearMap.zero_apply]

end derivative

end MathlibExt.ThreeSymmetric

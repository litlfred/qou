import MathlibExt.LeftInvariantNearlyKahler
import MathlibExt.DotCross

/-!
# Uniqueness of the nearly Kähler algebra on `R³ × R³`

Let `R` be an ordered commutative ring. On `R³ × R³` take the product
`(x, y) (x', y') = (x × x', y × y')`, a positive definite symmetric form `g`, and an endomorphism
`J` with `J² = −1` that is skew for `g`. Assume the two equations of a left-invariant nearly Kähler
structure (`IsNK`, from `MathlibExt.LeftInvariantNK`). Then there are a scalar `p` with `3 p² = 1`,
a scale `κ > 0`, and an injective linear map `Q` with `Q x × Q y = 2 p Q (x × y)`, such that

  `J (x, 0) = (p x, Q x)`, `J (0, Q x) = (−4 p² x, −p Q x)`,

  `g (x, 0) (y, 0) = κ x·y`, `g (x, 0) (0, Q y) = −κ p x·y`, `g (0, Q x) (0, Q y) = 4 p² κ x·y`

(`IsNK.normal_form`). So the structure is unique up to a scale, the sign of `p`, and an automorphism
of the cross product.

The proof. Write `J (x, 0) = (P x, Q x)`. The first equation on the first factor shows that
`g (J (u, 0)) (0, Q x)` is a multiple `κ u·x` of the scalar product, and positivity gives `κ > 0`.
It also gives `g (J (x, 0)) (0, Q y × Q z) = κ x·(P y × z + y × P z)` (`M_cross`), and from this the
first factor is isotropic for the form `g (J ·) ·` (`form_inl`). The second equation then says that
`P` is `0` on each `x × P x`, and this forces `P` to be a scalar `p` (`P_cross_self`). No basis is
chosen in which a tensor is diagonal, and no element of `R` is inverted.

-- Ref: [arxiv-math-0612655v1] Butruille, "Homogeneous nearly Kähler manifolds", §2, Prop. 2.5
-/

namespace MathlibExt.CrossSquare

open LeftInvariantNK DotCross

variable {R : Type*} [CommRing R]

/-- Triples over `R`. -/
abbrev V (R : Type*) := Fin 3 → R

/-- The product of `𝔰𝔬(3) × 𝔰𝔬(3)`. -/
def br : (V R × V R) →ₗ[R] (V R × V R) →ₗ[R] V R × V R :=
  LinearMap.mk₂ R (fun X Y => (crossProduct X.1 Y.1, crossProduct X.2 Y.2))
    (fun _ _ _ => by simp) (fun _ _ _ => by simp) (fun _ _ _ => by simp) (fun _ _ _ => by simp)

theorem br_apply (X Y : V R × V R) :
    br X Y = (crossProduct X.1 Y.1, crossProduct X.2 Y.2) := rfl

theorem exp3 (x : V R) : x = x 0 • ![1, 0, 0] + x 1 • ![0, 1, 0] + x 2 • ![0, 0, 1] := by
  funext i; fin_cases i <;> simp

theorem dot_apply (x y : V R) : dotProduct x y = x 0 * y 0 + x 1 * y 1 + x 2 * y 2 := by
  simp [dotProduct, Fin.sum_univ_three]

theorem exists_form (f : V R →ₗ[R] R) : ∃ m : V R, ∀ x, f x = dotProduct m x := by
  refine ⟨![f ![1, 0, 0], f ![0, 1, 0], f ![0, 0, 1]], fun x => ?_⟩
  conv_lhs => rw [exp3 x]
  simp only [map_add, map_smul, smul_eq_mul, dot_apply]
  simp; ring

/-- A bilinear form in coordinates. -/
theorem bil_apply (T : V R →ₗ[R] V R →ₗ[R] R) (x y : V R) : T x y =
    x 0 * (y 0 * T ![1, 0, 0] ![1, 0, 0] + y 1 * T ![1, 0, 0] ![0, 1, 0] +
      y 2 * T ![1, 0, 0] ![0, 0, 1]) +
    x 1 * (y 0 * T ![0, 1, 0] ![1, 0, 0] + y 1 * T ![0, 1, 0] ![0, 1, 0] +
      y 2 * T ![0, 1, 0] ![0, 0, 1]) +
    x 2 * (y 0 * T ![0, 0, 1] ![1, 0, 0] + y 1 * T ![0, 0, 1] ![0, 1, 0] +
      y 2 * T ![0, 0, 1] ![0, 0, 1]) := by
  conv_lhs => rw [exp3 x, exp3 y]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
  ring

/-- An alternating form on `R³` is `α · (x × y)`. -/
theorem exists_vec {T : V R →ₗ[R] V R →ₗ[R] R} (hT : ∀ x, T x x = 0) :
    ∃ α : V R, ∀ x y, T x y = dotProduct α (crossProduct x y) := by
  have h : ∀ x y, T y x = -T x y := fun x y => by
    have h1 := hT (x + y)
    simp only [map_add, LinearMap.add_apply, hT, zero_add, add_zero] at h1
    exact eq_neg_of_add_eq_zero_left h1
  refine ⟨![T ![0, 1, 0] ![0, 0, 1], T ![0, 0, 1] ![1, 0, 0], T ![1, 0, 0] ![0, 1, 0]],
    fun x y => ?_⟩
  rw [bil_apply, hT, hT, hT, h ![0, 1, 0] ![0, 0, 1], h ![0, 0, 1] ![1, 0, 0],
    h ![1, 0, 0] ![0, 1, 0], dot_apply]
  simp [cross_apply]
  ring

theorem jacobi (α x y z : V R) : dotProduct α (crossProduct (crossProduct x y) z) +
    dotProduct α (crossProduct (crossProduct y z) x) +
    dotProduct α (crossProduct (crossProduct z x) y) = 0 := by
  simp only [dot_apply]; simp [cross_apply]; ring

section order

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem dot_self_eq_zero {x : V R} (h : dotProduct x x = 0) : x = 0 := by
  by_contra h0
  exact absurd h (dot_pos h0).ne'

theorem ext_dot {x y : V R} (h : ∀ u, dotProduct u x = dotProduct u y) : x = y := by
  refine sub_eq_zero.1 (dot_self_eq_zero ?_)
  rw [dotProduct_sub, h, sub_self]

/-- A form with `T x (y × z) = T y (z × x)` is a multiple of the scalar product. -/
theorem exists_scalar {T : V R →ₗ[R] V R →ₗ[R] R}
    (hT : ∀ x y z, T x (crossProduct y z) = T y (crossProduct z x)) :
    ∃ κ, ∀ x y, T x y = κ * dotProduct x y := by
  have c01 : crossProduct ![1, 0, 0] ![0, 1, 0] = (![0, 0, 1] : V R) := by simp [cross_apply]
  have c12 : crossProduct ![0, 1, 0] ![0, 0, 1] = (![1, 0, 0] : V R) := by simp [cross_apply]
  have c20 : crossProduct ![0, 0, 1] ![1, 0, 0] = (![0, 1, 0] : V R) := by simp [cross_apply]
  have z : ∀ x y, T x (crossProduct x y) = 0 := fun x y => by
    have h := hT x x y
    rw [cross_skew y x, map_neg] at h
    linarith
  have z' : ∀ x y, T x (crossProduct y x) = 0 := fun x y => by
    rw [cross_skew, map_neg, z, neg_zero]
  have a1 := z ![1, 0, 0] ![0, 1, 0]
  have a2 := z' ![1, 0, 0] ![0, 0, 1]
  have a3 := z ![0, 1, 0] ![0, 0, 1]
  have a4 := z' ![0, 1, 0] ![1, 0, 0]
  have a5 := z ![0, 0, 1] ![1, 0, 0]
  have a6 := z' ![0, 0, 1] ![0, 1, 0]
  have d1 := hT ![1, 0, 0] ![0, 1, 0] ![0, 0, 1]
  have d2 := hT ![0, 1, 0] ![0, 0, 1] ![1, 0, 0]
  rw [c01] at a1 a4 d2
  rw [c12] at a3 a6 d1
  rw [c20] at a2 a5 d1 d2
  refine ⟨T ![1, 0, 0] ![1, 0, 0], fun x y => ?_⟩
  rw [bil_apply, a1, a2, a3, a4, a5, a6, ← d2, ← d1, dot_apply]
  ring

/-- An endomorphism of `R³` for which each vector is an eigenvector is a scalar. -/
theorem exists_eigen {P : V R →ₗ[R] V R} (hP : ∀ x, crossProduct x (P x) = 0) :
    ∃ p : R, ∀ x, P x = p • x := by
  have h : ∀ x y, crossProduct x (P y) = -crossProduct y (P x) := fun x y => by
    have h1 := hP (x + y)
    simp only [map_add, LinearMap.add_apply, hP, zero_add, add_zero] at h1
    exact eq_neg_of_add_eq_zero_right h1
  have e0 := hP ![1, 0, 0]
  have e1 := hP ![0, 1, 0]
  have e2 := hP ![0, 0, 1]
  have e3 := h ![1, 0, 0] ![0, 1, 0]
  have e4 := h ![1, 0, 0] ![0, 0, 1]
  simp only [cross_apply] at e0 e1 e2 e3 e4
  refine ⟨P ![1, 0, 0] 0, fun x => ?_⟩
  have a1 := congrFun e0 1; have a2 := congrFun e0 2
  have a3 := congrFun e1 0; have a4 := congrFun e1 2
  have a5 := congrFun e2 0; have a6 := congrFun e2 1
  have a7 := congrFun e3 2; have a8 := congrFun e4 1
  simp at a1 a2 a3 a4 a5 a6 a7 a8
  conv_lhs => rw [exp3 x]
  simp only [map_add, map_smul]
  funext i; fin_cases i <;> simp [a1, a2, a3, a4, a5, a6, a7, a8]
  all_goals linarith

/-! ## The equations -/

/-- A metric `g` and an endomorphism `J` of `R³ × R³` that satisfy the equations of a left-invariant
nearly Kähler structure. -/
structure IsNK (g : (V R × V R) →ₗ[R] (V R × V R) →ₗ[R] R) (J : (V R × V R) →ₗ[R] V R × V R) :
    Prop where
  symm : ∀ X Y, g X Y = g Y X
  pos : ∀ X, X ≠ 0 → 0 < g X X
  sq : ∀ X, J (J X) = -X
  skew : ∀ X Y, g (J X) Y = -g X (J Y)
  type : ∀ X Y Z, psi g br J (J X) Y Z = psi g br J X (J Y) Z
  self : ∀ X W, g (br X (J X)) W =
    g (J X) (br X W) + g X (br (J X) W) + 2 * g X (br X (J W))

/-- The exchange of the two factors. -/
def sw : (V R × V R) →ₗ[R] V R × V R := (LinearEquiv.prodComm R (V R) (V R)).toLinearMap

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem sw_sw (X : V R × V R) : sw (sw X) = X := rfl

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem sw_br (X Y : V R × V R) : sw (br X Y) = br (sw X) (sw Y) := rfl

variable {g : (V R × V R) →ₗ[R] (V R × V R) →ₗ[R] R} {J : (V R × V R) →ₗ[R] V R × V R}

omit [IsStrictOrderedRing R] in
theorem IsNK.swap (h : IsNK g J) : IsNK (g.compl₁₂ sw sw) (sw ∘ₗ J ∘ₗ sw) where
  symm X Y := h.symm _ _
  pos X hX := h.pos _ fun h0 => hX (by rw [← sw_sw X, h0, map_zero])
  sq X := by
    change sw (J (sw (sw (J (sw X))))) = -X
    rw [sw_sw, h.sq, map_neg, sw_sw]
  skew X Y := h.skew _ _
  type X Y Z := h.type (sw X) (sw Y) (sw Z)
  self X W := h.self (sw X) (sw W)

namespace IsNK

variable (h : IsNK g J)

/-- The first component of `J` on the first factor. -/
def P (J : (V R × V R) →ₗ[R] V R × V R) : V R →ₗ[R] V R :=
  LinearMap.fst R _ _ ∘ₗ J ∘ₗ LinearMap.inl R _ _

/-- The second component of `J` on the first factor. -/
def Q (J : (V R × V R) →ₗ[R] V R × V R) : V R →ₗ[R] V R :=
  LinearMap.snd R _ _ ∘ₗ J ∘ₗ LinearMap.inl R _ _

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem J_inl (x : V R) : J (x, 0) = (P J x, 0) + (0, Q J x) := by simp [P, Q]

/-- The pairing of the two factors. -/
def M (g : (V R × V R) →ₗ[R] (V R × V R) →ₗ[R] R) (J : (V R × V R) →ₗ[R] V R × V R) :
    V R →ₗ[R] V R →ₗ[R] R := g.compl₁₂ (J ∘ₗ LinearMap.inl R _ _) (LinearMap.inr R _ _)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem M_apply (u y : V R) : M g J u y = g (J (u, 0)) (0, y) := rfl

include h

omit [IsStrictOrderedRing R] in
theorem M_eq (u y : V R) : M g J u y = -g (u, 0) (J (0, y)) := h.skew _ _

/-- The fundamental form on the first factor. -/
theorem exists_alpha : ∃ α : V R, ∀ x y, g (x, 0) (J (y, 0)) = dotProduct α (crossProduct x y) :=
  exists_vec (T := g.compl₁₂ (LinearMap.inl R _ _) (J ∘ₗ LinearMap.inl R _ _)) fun x => by
    have h1 := h.skew (x, 0) (x, 0)
    rw [h.symm] at h1
    change g (x, 0) (J (x, 0)) = 0
    linarith

theorem psi_three (x y z : V R) : psi g br J (x, 0) (y, 0) (z, 0) = 0 := by
  obtain ⟨α, hα⟩ := h.exists_alpha
  simp only [psi, br_apply, map_zero, hα]
  exact jacobi α x y z

omit [IsStrictOrderedRing R] in
theorem psi_two (x y z : V R) :
    psi g br J (x, 0) (y, 0) (0, z) = -M g J (crossProduct x y) z := by
  rw [h.M_eq, neg_neg]
  simp only [psi, br_apply, map_zero, LinearMap.zero_apply]
  simp [← Prod.zero_eq_mk]

omit [IsStrictOrderedRing R] in
theorem psi_one (x y z : V R) :
    psi g br J (x, 0) (0, y) (0, z) = M g J x (crossProduct y z) := by
  rw [M_apply, h.symm]
  simp only [psi, br_apply, map_zero, LinearMap.zero_apply]
  simp [← Prod.zero_eq_mk]

omit h in
omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem psi_add_left (X X' Y Z : V R × V R) :
    psi g br J (X + X') Y Z = psi g br J X Y Z + psi g br J X' Y Z := by
  simp only [psi, map_add, LinearMap.add_apply]; ring

omit h in
omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem psi_cyc (X Y Z : V R × V R) : psi g br J X Y Z = psi g br J Y Z X := by
  simp only [psi]; ring

omit [IsStrictOrderedRing R] in
theorem psi_two' (x y z : V R) :
    psi g br J (0, z) (x, 0) (y, 0) = -M g J (crossProduct x y) z := by
  rw [psi_cyc, h.psi_two]

omit [IsStrictOrderedRing R] in
theorem psi_one' (x y z : V R) :
    psi g br J (0, y) (0, z) (x, 0) = M g J x (crossProduct y z) := by
  rw [← psi_cyc, h.psi_one]

theorem exists_kappa : ∃ κ, ∀ u x, M g J u (Q J x) = κ * dotProduct u x := by
  obtain ⟨κ, hκ⟩ := exists_scalar (T := ((M g J).flip ∘ₗ Q J)) fun x y z => by
    have h1 := h.type (x, 0) (y, 0) (z, 0)
    rw [psi_cyc (g := g) (J := J) (x, 0)] at h1
    rw [J_inl, J_inl, psi_add_left, psi_add_left, h.psi_three, h.psi_three, zero_add, zero_add,
      h.psi_two', h.psi_two'] at h1
    simpa using h1
  exact ⟨κ, fun u x => (hκ x u).trans (by rw [dotProduct_comm])⟩

omit [IsStrictOrderedRing R] in
theorem J_Q (x : V R) : J (0, Q J x) = -(x, 0) - J (P J x, 0) := by
  have h1 := h.sq (x, 0)
  rw [J_inl, map_add] at h1
  exact eq_sub_of_add_eq' h1

/-- The product of two vectors of the second factor. -/
theorem M_cross {κ : R} (hκ : ∀ u x, M g J u (Q J x) = κ * dotProduct u x) (x y z : V R) :
    M g J x (crossProduct (Q J y) (Q J z)) =
      κ * dotProduct x (crossProduct (P J y) z + crossProduct y (P J z)) := by
  have h1 : psi g br J (x, 0) (J (y, 0)) (0, Q J z) = psi g br J (x, 0) (y, 0) (J (0, Q J z)) := by
    rw [← h.type, psi_cyc, psi_cyc, ← h.type, psi_cyc]
  have e1 : psi g br J (x, 0) (J (y, 0)) (0, Q J z) =
      -M g J (crossProduct x (P J y)) (Q J z) + M g J x (crossProduct (Q J y) (Q J z)) := by
    rw [J_inl, psi_cyc, psi_add_left, psi_cyc, psi_cyc, h.psi_two, h.psi_one']
  have e2 : psi g br J (x, 0) (y, 0) (J (0, Q J z)) = M g J (crossProduct x y) (Q J (P J z)) := by
    have e3 : J (0, Q J z) = (-z - P J (P J z), 0) + (0, -Q J (P J z)) := by
      rw [h.J_Q, J_inl]; ext i <;> simp
    rw [e3, ← psi_cyc, psi_add_left, h.psi_three, h.psi_two', map_neg, neg_neg, zero_add]
  rw [e1, e2, hκ, hκ] at h1
  have e4 : dotProduct x (crossProduct (P J y) z + crossProduct y (P J z)) =
      dotProduct (crossProduct x (P J y)) z + dotProduct (crossProduct x y) (P J z) := by
    simp only [dot_apply]; simp [cross_apply]; ring
  rw [e4]
  linear_combination h1

omit [IsStrictOrderedRing R] in
theorem g_inl (x y : V R) : ∀ κ : R, (∀ u x, M g J u (Q J x) = κ * dotProduct u x) →
    g (x, 0) (y, 0) = κ * dotProduct x y - g (x, 0) (J (P J y, 0)) := fun κ hκ => by
  have h1 := h.sq (y, 0)
  have h2 : g (x, 0) (J (J (y, 0))) = -g (x, 0) (y, 0) := by rw [h1, map_neg]
  rw [J_inl, map_add, map_add] at h2
  have h3 := h.M_eq x (Q J y)
  rw [hκ] at h3
  linear_combination h2 - h3

theorem kappa_pos {κ : R} (hκ : ∀ u x, M g J u (Q J x) = κ * dotProduct u x) : 0 < κ := by
  obtain ⟨α, hα⟩ := h.exists_alpha
  have key : ∀ x : V R, x ≠ 0 → dotProduct α (crossProduct x (P J x)) = 0 → 0 < κ := by
    intro x hx h0
    have h1 := h.pos (x, 0) fun h2 => hx (congrArg Prod.fst h2)
    rw [h.g_inl x x κ hκ, hα, h0, sub_zero] at h1
    by_contra hc
    have h3 := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 hc) (dot_pos hx).le
    linarith
  by_cases h0 : α = 0
  · exact key ![1, 0, 0] (fun h1 => one_ne_zero (congrFun h1 0)) (by rw [h0, zero_dotProduct])
  · exact key α h0 (by simp only [dot_apply]; simp [cross_apply]; ring)

omit [IsStrictOrderedRing R] in
theorem M_swap (u y : V R) : M (g.compl₁₂ sw sw) (sw ∘ₗ J ∘ₗ sw) u y = -M g J y u := by
  rw [h.M_eq, neg_neg, h.symm]; rfl

theorem exists_kappa' : ∃ κ, 0 < κ ∧
    ∀ u x, M g J (Q (sw ∘ₗ J ∘ₗ sw) x) u = -(κ * dotProduct u x) := by
  obtain ⟨κ, hκ⟩ := h.swap.exists_kappa
  exact ⟨κ, h.swap.kappa_pos hκ, fun u x => by rw [← hκ, h.M_swap, neg_neg]⟩

theorem eq_zero_of_M {y : V R} (hy : ∀ u, M g J u y = 0) : y = 0 := by
  obtain ⟨κ, h0, hκ⟩ := h.exists_kappa'
  have h1 := hκ y y
  rw [hy, eq_comm, neg_eq_zero] at h1
  exact dot_self_eq_zero ((mul_eq_zero.1 h1).resolve_left h0.ne')

theorem ext_M {x y : V R} (hy : ∀ u, M g J u x = M g J u y) : x = y :=
  sub_eq_zero.1 (h.eq_zero_of_M fun u => by rw [map_sub, hy, sub_self])

variable {κ : R} (hκ : ∀ u x, M g J u (Q J x) = κ * dotProduct u x)

include hκ

theorem Q_inj {x : V R} (hx : Q J x = 0) : x = 0 := by
  have h1 := hκ x x
  rw [hx, map_zero, eq_comm] at h1
  exact dot_self_eq_zero ((mul_eq_zero.1 h1).resolve_left (h.kappa_pos hκ).ne')

theorem eq_zero_of_dot_Q {m : V R} (hm : ∀ x, dotProduct m (Q J x) = 0) : m = 0 := by
  obtain ⟨κ', h0, hκ'⟩ := h.exists_kappa'
  refine h.swap.Q_inj (κ := κ') (fun u x => by rw [h.M_swap, hκ', neg_neg]) ?_
  refine ext_dot fun u => ?_
  have h1 := hκ (Q (sw ∘ₗ J ∘ₗ sw) m) u
  rw [hκ', dotProduct_comm _ m, hm, mul_zero, neg_zero, eq_comm] at h1
  rw [dotProduct_zero, dotProduct_comm]
  exact (mul_eq_zero.1 h1).resolve_left (h.kappa_pos hκ).ne'

theorem eq_zero_of_dot_cross {m : V R}
    (hm : ∀ x y, dotProduct m (crossProduct (Q J x) (Q J y)) = 0) : m = 0 := by
  have h1 : ∀ x, crossProduct m (Q J x) = 0 := fun x => h.eq_zero_of_dot_Q hκ fun y => by
    rw [← hm x y]; simp only [dot_apply]; simp [cross_apply]; ring
  refine dot_self_eq_zero ?_
  have h2 : ∀ v, crossProduct v m = 0 := fun v => h.eq_zero_of_dot_Q hκ fun x => by
    have h3 := congrArg (dotProduct v) (h1 x)
    rw [dotProduct_zero] at h3
    rw [← h3]; simp only [dot_apply]; simp [cross_apply]; ring
  have e0 := congrFun (h2 ![1, 0, 0])
  have e1 := congrFun (h2 ![0, 1, 0])
  have a1 := e0 1; have a2 := e0 2; have a3 := e1 2
  simp [cross_apply] at a1 a2 a3
  simp [dot_apply, a1, a2, a3]

/-- The first factor is isotropic for the fundamental form. -/
theorem form_inl (x y : V R) : g (x, 0) (J (y, 0)) = 0 := by
  obtain ⟨α, hα⟩ := h.exists_alpha
  suffices α = 0 by rw [hα, this, zero_dotProduct]
  have h1 : ∀ y z, dotProduct α (crossProduct (P J y) z + crossProduct y (P J z)) = 0 := by
    intro y z
    have h2 : g (J (y, 0)) (J (z, 0)) = -g (y, 0) (J (J (z, 0))) := h.skew _ _
    have h3 : g (P J y, 0) (J (z, 0)) + g (0, Q J y) (J (z, 0)) =
        -(g (y, 0) (J (P J z, 0)) + g (y, 0) (J (0, Q J z))) := by
      rw [← map_add, ← map_add, ← J_inl, ← h2, J_inl y, map_add, LinearMap.add_apply]
    have h4 : g (0, Q J y) (J (z, 0)) = M g J z (Q J y) := by rw [h.symm]; rfl
    have h5 := h.M_eq y (Q J z)
    rw [hκ] at h5
    rw [h4, hκ, hα, hα, dotProduct_comm z y] at h3
    rw [dotProduct_add]
    linear_combination h3 - h5
  have h6 : ∀ y z, M g J α (crossProduct (Q J y) (Q J z)) = 0 := fun y z => by
    rw [h.M_cross hκ, h1, mul_zero]
  obtain ⟨m, hm⟩ := exists_form (M g J α)
  have h7 : m = 0 := h.eq_zero_of_dot_cross hκ fun x y => by rw [← hm, h6]
  have h9 : M g J α (Q J α) = 0 := by rw [hm, h7, zero_dotProduct]
  rw [hκ] at h9
  exact dot_self_eq_zero ((mul_eq_zero.1 h9).resolve_left (h.kappa_pos hκ).ne')

theorem g_inl' (x y : V R) : g (x, 0) (y, 0) = κ * dotProduct x y := by
  rw [h.g_inl x y κ hκ, h.form_inl hκ, sub_zero]

omit hκ in
theorem form_inr (x y : V R) : g (0, x) (J (0, y)) = 0 := by
  obtain ⟨κ', -, hκ'⟩ := h.exists_kappa'
  exact h.swap.form_inl (κ := κ') (fun u x => by rw [h.M_swap, hκ', neg_neg]) x y

omit hκ in
theorem g_mixed (u y : V R) : g (u, 0) (0, y) = -M g J (P J u) y := by
  have h1 : g (J (u, 0)) (J (0, y)) = g (u, 0) (0, y) := by rw [h.skew, h.sq, map_neg, neg_neg]
  rw [← h1, J_inl, map_add, LinearMap.add_apply, h.form_inr, add_zero, h.M_eq, neg_neg]

theorem g_mixed_Q (u z : V R) : g (u, 0) (0, Q J z) = -(κ * dotProduct u (P J z)) := by
  have h1 : g (u, 0) (J (J (0, Q J z))) = -g (u, 0) (0, Q J z) := by rw [h.sq, map_neg]
  rw [h.J_Q, map_sub, map_neg, map_sub, map_neg, h.sq, h.form_inl hκ, map_neg, h.g_inl' hκ] at h1
  linear_combination h1

theorem P_symm (x z : V R) : dotProduct (P J x) z = dotProduct x (P J z) := by
  have h1 := h.g_mixed x (Q J z)
  rw [h.g_mixed_Q hκ, hκ, neg_inj] at h1
  exact (mul_left_cancel₀ (h.kappa_pos hκ).ne' h1).symm

theorem self_P (x z : V R) : dotProduct (crossProduct x (P J x)) (P J z) = 0 := by
  have h1 := h.self (x, 0) (0, Q J z)
  have e1 : br (x, 0) (J (x, 0)) = (crossProduct x (P J x), 0) := by
    rw [J_inl, br_apply]; simp
  have e2 : br ((x, 0) : V R × V R) (0, Q J z) = 0 := by rw [br_apply]; simp
  have e3 : br (J (x, 0)) (0, Q J z) = (0, crossProduct (Q J x) (Q J z)) := by
    rw [J_inl, br_apply]; simp
  have e4 : br (x, 0) (J (0, Q J z)) = (crossProduct x (J (0, Q J z)).1, 0) := by
    rw [br_apply]; simp
  have e5 : dotProduct x (crossProduct x (J (0, Q J z)).1) = 0 := by
    simp only [dot_apply]; simp [cross_apply]; ring
  rw [e1, e2, e3, e4, h.g_mixed_Q hκ, h.g_mixed, h.M_cross hκ, h.g_inl' hκ, e5, map_zero,
    mul_zero, mul_zero, zero_add, add_zero] at h1
  have e6 : dotProduct (P J x) (crossProduct (P J x) z + crossProduct x (P J z)) =
      -dotProduct (crossProduct x (P J x)) (P J z) := by
    simp only [dot_apply]; simp [cross_apply]; ring
  rw [e6] at h1
  have h2 : κ * dotProduct (crossProduct x (P J x)) (P J z) = 0 := by linarith
  exact (mul_eq_zero.1 h2).resolve_left (h.kappa_pos hκ).ne'

theorem P_cross_self (x : V R) : crossProduct x (P J x) = 0 := by
  have k0 := h.kappa_pos hκ
  have hP : ∀ x, P J (crossProduct x (P J x)) = 0 := fun x => ext_dot fun u => by
    rw [← h.P_symm hκ, dotProduct_comm, h.self_P hκ, dotProduct_zero]
  have hP' : ∀ x z, P J (crossProduct x (P J z)) = P J (crossProduct (P J x) z) := fun x z => by
    have h1 := hP (x + z)
    simp only [map_add, LinearMap.add_apply, hP, zero_add, add_zero] at h1
    rw [cross_skew (P J x) z, map_neg]
    exact eq_neg_of_add_eq_zero_right (by rw [← h1])
  set w := crossProduct x (P J x) with hw
  have hw0 : P J w = 0 := hP x
  have h2 : P J (crossProduct (P J x) w) = 0 := by
    rw [← hP', hw0, map_zero, map_zero]
  have h3 : crossProduct (Q J w) (Q J (crossProduct (P J x) w)) = 0 := h.eq_zero_of_M fun u => by
    rw [h.M_cross hκ, hw0, h2]; simp
  have h4 : ∀ v, dotProduct (Q J w) v • crossProduct w (crossProduct (P J x) w) = 0 := fun v => by
    have h5 : dotProduct (Q J w) v • crossProduct (P J x) w -
        dotProduct (Q J (crossProduct (P J x) w)) v • w = 0 := h.Q_inj hκ (by
      rw [map_sub, map_smul, map_smul]
      generalize Q J (crossProduct (P J x) w) = b at h3 ⊢
      generalize Q J w = a at h3 ⊢
      have h6 : crossProduct (crossProduct a b) v = 0 := by rw [h3]; simp
      rw [← h6]
      ext i; fin_cases i <;> simp [cross_apply, dot_apply] <;> ring)
    have h6 := congrArg (crossProduct w) h5
    rwa [map_sub, map_smul, map_smul, cross_self, smul_zero, sub_zero, map_zero] at h6
  have h5 : dotProduct w (P J x) = 0 := by
    rw [hw]; simp only [dot_apply]; simp [cross_apply]; ring
  have h6 : crossProduct w (crossProduct (P J x) w) = dotProduct w w • P J x := by
    have : crossProduct w (crossProduct (P J x) w) =
        dotProduct w w • P J x - dotProduct w (P J x) • w := by
      ext i; fin_cases i <;> simp [cross_apply, dot_apply] <;> ring
    rw [this, h5, zero_smul, sub_zero]
  by_contra hne
  have h7 : Q J w ≠ 0 := fun h0 => hne (h.Q_inj hκ h0)
  have h8 := h4 (Q J w)
  rw [h6, smul_smul] at h8
  have h9 := (smul_eq_zero.1 h8).resolve_left (mul_pos (dot_pos h7) (dot_pos hne)).ne'
  exact hne (by rw [hw, h9, map_zero])

omit hκ in
/-- The blocks of `J` on the first factor: a scalar, and a multiple of an endomorphism of the cross
product. -/
theorem exists_blocks : ∃ p : R, (∀ x, P J x = p • x) ∧
    ∀ x y, crossProduct (Q J x) (Q J y) = (2 * p) • Q J (crossProduct x y) := by
  obtain ⟨κ, hκ⟩ := h.exists_kappa
  obtain ⟨p, hp⟩ := exists_eigen (h.P_cross_self hκ)
  refine ⟨p, hp, fun x y => h.ext_M fun u => ?_⟩
  rw [h.M_cross hκ, map_smul, hκ, hp, hp, map_smul, map_smul, LinearMap.smul_apply, dotProduct_add,
    dotProduct_smul, smul_eq_mul, smul_eq_mul]
  ring

omit hκ in
/-- **Uniqueness.** The endomorphism `J` and the metric `g` are determined by a scalar `p` with
`3 p² = 1`, a scale `κ > 0`, and an injective linear map `Q` with `Q x × Q y = 2 p Q (x × y)`. -/
theorem normal_form : ∃ p κ : R, 3 * p ^ 2 = 1 ∧ 0 < κ ∧
    (∀ x y, crossProduct (Q J x) (Q J y) = (2 * p) • Q J (crossProduct x y)) ∧
    (∀ x, J (x, 0) = (p • x, Q J x)) ∧
    (∀ x, J (0, Q J x) = (-(4 * p ^ 2) • x, -p • Q J x)) ∧
    (∀ x y, g (x, 0) (y, 0) = κ * dotProduct x y) ∧
    (∀ x y, g (x, 0) (0, Q J y) = -(κ * p * dotProduct x y)) ∧
    ∀ x y, g (0, Q J x) (0, Q J y) = 4 * p ^ 2 * κ * dotProduct x y := by
  obtain ⟨κ, hκ⟩ := h.exists_kappa
  obtain ⟨p, hp, hQ⟩ := h.exists_blocks
  obtain ⟨s, hs, hR⟩ := h.swap.exists_blocks
  have h1 : ∀ x, J (0, Q J x) = (-(1 + p ^ 2) • x, -p • Q J x) := fun x => by
    rw [h.J_Q, J_inl]
    simp only [hp, map_smul]
    ext i
    · simp; ring
    · simp
  have hRQ : ∀ x, Q (sw ∘ₗ J ∘ₗ sw) (Q J x) = -(1 + p ^ 2) • x := fun x =>
    congrArg Prod.fst (h1 x)
  have hSQ : ∀ x, P (sw ∘ₗ J ∘ₗ sw) (Q J x) = -p • Q J x := fun x => congrArg Prod.snd (h1 x)
  have he : (![0, 0, 1] : V R) ≠ 0 := fun h0 => one_ne_zero (congrFun h0 2)
  have hsp : s = -p := by
    have h2 := hs (Q J ![0, 0, 1])
    rw [hSQ, ← sub_eq_zero, ← sub_smul] at h2
    have h3 := (smul_eq_zero.1 h2).resolve_right fun h0 => he (h.Q_inj hκ h0)
    linear_combination -h3
  have h3 : 3 * p ^ 2 = 1 := by
    have h4 := hR (Q J ![1, 0, 0]) (Q J ![0, 1, 0])
    rw [hQ, hRQ, hRQ, (Q (sw ∘ₗ J ∘ₗ sw)).map_smul, hRQ, hsp] at h4
    have h5 := congrFun h4 2
    simp [cross_apply] at h5
    have h6 : (1 + p ^ 2) * (3 * p ^ 2 - 1) = 0 := by linear_combination -h5
    have h7 : 1 + p ^ 2 ≠ 0 := by positivity
    linear_combination (mul_eq_zero.1 h6).resolve_left h7
  refine ⟨p, κ, h3, h.kappa_pos hκ, hQ, fun x => ?_, fun x => ?_, h.g_inl' hκ, fun x y => ?_,
    fun x y => ?_⟩
  · rw [J_inl, hp]; simp
  · rw [h1]; congr 2; linear_combination h3
  · rw [h.g_mixed_Q hκ, hp, dotProduct_smul, smul_eq_mul]; ring
  · have h4 : g (J (x, 0)) (J (y, 0)) = g (x, 0) (y, 0) := by rw [h.skew, h.sq, map_neg, neg_neg]
    rw [J_inl, J_inl, hp, hp] at h4
    simp only [map_add, LinearMap.add_apply] at h4
    rw [h.g_inl' hκ, h.g_mixed_Q hκ, h.symm (0, Q J x), h.g_mixed_Q hκ, h.g_inl' hκ, hp, hp] at h4
    simp only [smul_dotProduct, dotProduct_smul, smul_eq_mul, dotProduct_comm y x] at h4
    linear_combination h4 - κ * dotProduct x y * h3

end IsNK

end order

end MathlibExt.CrossSquare

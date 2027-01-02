import MathlibExt.BringWeierstrassPoints

/-!
# 120 tritangent planes of Bring's curve

Bring's curve is a canonical curve of degree 6 in `ℙ³ = {Σ xₖ = 0} ⊂ ℙ⁴`, so a plane meets it in 6
points with multiplicity. A plane is tritangent when it meets the curve in three points and
contains the tangent line at each of them. Then each of the three multiplicities is 2.

Let `α`, `β`, `γ` be the roots of `X³ + 2X² + 3X + 4`. This file proves that the following planes
are tritangent, that they are 120 different planes, and that `S₅` has four orbits on them.

* `planeOne β γ`, the plane `β x₃ = γ x₄`. Its points of contact are `[1 : 1 : α : γ : β]` and the
  two other orders of the first three coordinates (`isTritangent_planeOne`). They are points of
  contact of order 4 of the curve, that is, Weierstrass points. The three choices of the two roots
  give three orbits of 20 planes.
* `planeTwo α β γ`, the plane `h(α) x₂ + h(β) x₃ + h(γ) x₄ = 0` with `h(X) = (X - 1)(X + 4)`. Its
  points of contact are `[1 : 1 : α : β : γ]` and `[u : v : g(α) : g(β) : g(γ)]`,
  `[v : u : g(α) : g(β) : g(γ)]`, with `g(X) = X² + X + 1` and `u`, `v` the roots of `X² - X + 4`
  (`isTritangent_planeTwo`). Only the first is a Weierstrass point. This is one orbit of 60 planes.

## Why

A plane contains the tangent line at `p` when its linear form is `Σ q(pₖ) xₖ` for a polynomial `q`
of degree at most 2. For the first plane `q` is a multiple of `(X - 1)(X - α)`. For the second it is
`h` at the first point and `-(X² - X + 4)` at the other two.

A point of the second plane has last coordinates `s (α, β, γ) + t (g(α), g(β), g(γ))`. The first two
coordinates are determined up to their order by the linear and the quadratic equation, and the
cubic equation becomes `75 s² t = 0`.

Two planes are equal when their forms differ by a scalar and by a multiple of `Σ xₖ`
(`exists_of_plane_eq`). The number of equal coefficients shows that the multiple is zero, and the
sum of the coefficients shows that the scalar is 1.

## Why a field

The points of contact are projective points: a point of the curve on a plane is a scalar multiple
of one of the listed points, and the scalar is a quotient of two coordinates. Over a domain that is
not a field the scalar need not exist, so the statement needs `K` to be a field.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §5.2.
-- Ref: [edge-1981] Edge, Tritangent planes of Bring's curve, J. London Math. Soc. 23 (1981).
-/

set_option autoImplicit false

namespace BringTritangentPlanes

open Equiv Finset BringCyclicFixedPoints BringWeierstrassPoints

variable {K : Type*} [CommRing K] [IsDomain K]

/-- The plane `Σ lₖ xₖ = 0` contains the tangent line of the curve at `p`. -/
def TangentAt {K : Type*} [CommRing K] (l p : Fin 5 → K) : Prop :=
  ∀ x : Fin 5 → K, ∑ k, x k = 0 → ∑ k, p k * x k = 0 → ∑ k, p k ^ 2 * x k = 0 → ∑ k, l k * x k = 0

/-- The plane `Σ lₖ xₖ = 0` meets Bring's curve exactly in the three different points `[w 0]`,
`[w 1]`, `[w 2]`, and contains the tangent line at each of them. -/
structure IsTritangent (l : Fin 5 → K) (w : Fin 3 → Fin 5 → K) : Prop where
  ne : ¬ ∃ m, ∀ k, l k = m
  onBring : ∀ i, OnBring (w i)
  ne_zero : ∀ i, w i ≠ 0
  mem : ∀ i, ∑ k, l k * w i k = 0
  tangent : ∀ i, TangentAt l (w i)
  distinct : ∀ i j (c : K), (∀ k, w i k = c * w j k) → i = j
  all : ∀ p, p ≠ 0 → OnBring p → ∑ k, l k * p k = 0 → ∃ i c, ∀ k, p k = c * w i k

theorem forall_five {P : Fin 5 → Prop} (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) (h4 : P 4) :
    ∀ k, P k
  | 0 => h0
  | 1 => h1
  | 2 => h2
  | 3 => h3
  | 4 => h4

theorem TangentAt.comp {l p : Fin 5 → K} (h : TangentAt l p) (τ : Perm (Fin 5)) :
    TangentAt (fun k => l (τ k)) fun k => p (τ k) := by
  intro x h0 h1 h2
  have e := h (fun k => x (τ⁻¹ k)) ((Equiv.sum_comp τ⁻¹ x).trans h0)
    ((Equiv.sum_comp τ _).symm.trans (by simpa using h1))
    ((Equiv.sum_comp τ _).symm.trans (by simpa using h2))
  rw [← Equiv.sum_comp τ] at e
  simpa using e

theorem IsTritangent.comp {l : Fin 5 → K} {w : Fin 3 → Fin 5 → K} (h : IsTritangent l w)
    (τ : Perm (Fin 5)) : IsTritangent (fun k => l (τ k)) fun i k => w i (τ k) where
  ne := fun ⟨m, hm⟩ => h.ne ⟨m, fun k => by simpa using hm (τ⁻¹ k)⟩
  onBring := fun i => (h.onBring i).comp τ
  ne_zero := fun i h0 => h.ne_zero i (funext fun k => by simpa using congrFun h0 (τ⁻¹ k))
  mem := fun i => (Equiv.sum_comp τ fun k => l k * w i k).trans (h.mem i)
  tangent := fun i => (h.tangent i).comp τ
  distinct := fun i j c hc => h.distinct i j c fun k => by simpa using hc (τ⁻¹ k)
  all := fun p hp hB hl => by
    obtain ⟨i, c, hc⟩ := h.all (fun k => p (τ⁻¹ k))
      (fun h0 => hp (funext fun k => by simpa using congrFun h0 (τ k))) (hB.comp τ⁻¹)
      ((Equiv.sum_comp τ _).symm.trans (by simpa using hl))
    exact ⟨i, c, fun k => by simpa using hc (τ k)⟩

/-! ## The two kinds of planes -/

/-- The form `β x₃ - γ x₄`. -/
def planeOne {K : Type*} [CommRing K] (β γ : K) : Fin 5 → K := ![0, 0, 0, β, -γ]

/-- The form `h(α) x₂ + h(β) x₃ + h(γ) x₄` with `h(X) = (X - 1)(X + 4)`. -/
def planeTwo {K : Type*} [CommRing K] (α β γ : K) : Fin 5 → K :=
  ![0, 0, (α - 1) * (α + 4), (β - 1) * (β + 4), (γ - 1) * (γ + 4)]

/-- The points of contact of `planeOne β γ`. -/
def contactOne (α β γ : K) : Fin 3 → Fin 5 → K :=
  ![![1, 1, α, γ, β], ![1, α, 1, γ, β], ![α, 1, 1, γ, β]]

/-- The points of contact of `planeTwo α β γ`. -/
def contactTwo (u v α β γ : K) : Fin 3 → Fin 5 → K :=
  ![![1, 1, α, β, γ], ![u, v, α ^ 2 + α + 1, β ^ 2 + β + 1, γ ^ 2 + γ + 1],
    ![v, u, α ^ 2 + α + 1, β ^ 2 + β + 1, γ ^ 2 + γ + 1]]

theorem IsRoots.root {α β γ : K} (h : IsRoots 1 α β γ) :
    α ^ 3 + 2 * α ^ 2 + 3 * α + 4 = 0 ∧ β ^ 3 + 2 * β ^ 2 + 3 * β + 4 = 0 ∧
      γ ^ 3 + 2 * γ ^ 2 + 3 * γ + 4 = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination -h.eval α
  · linear_combination -h.eval β
  · linear_combination -h.eval γ

theorem IsRoots.rotate {c α β γ : K} (h : IsRoots c α β γ) : IsRoots c β γ α :=
  ⟨by linear_combination h.e1, by linear_combination h.e2, by linear_combination h.e3⟩

/-- The identities between the roots that are used below. -/
theorem IsRoots.identities {α β γ : K} (h : IsRoots 1 α β γ) :
    γ * ((γ - 1) * (γ - α)) + β * ((β - 1) * (β - α)) = 0 ∧
    β ^ 3 + γ ^ 3 = -2 - α ^ 3 ∧
    α ^ 2 + β ^ 2 + γ ^ 2 = -2 ∧
    α * (α ^ 2 + α + 1) + β * (β ^ 2 + β + 1) + γ * (γ ^ 2 + γ + 1) = -6 ∧
    (α ^ 2 + α + 1) ^ 2 + (β ^ 2 + β + 1) ^ 2 + (γ ^ 2 + γ + 1) ^ 2 = 7 ∧
    (α - 1) * (α + 4) + (β - 1) * (β + 4) + (γ - 1) * (γ + 4) = -20 := by
  obtain ⟨e1, e2, e3⟩ := h
  have hg : γ = -2 - α - β := by linear_combination e1
  subst hg
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

/-- The sums of the cubes of `s α + t g(α)`. -/
theorem IsRoots.cubes {α β γ : K} (h : IsRoots 1 α β γ) :
    α ^ 3 + β ^ 3 + γ ^ 3 = -2 ∧
    α ^ 2 * (α ^ 2 + α + 1) + β ^ 2 * (β ^ 2 + β + 1) + γ ^ 2 * (γ ^ 2 + γ + 1) = 14 ∧
    α * (α ^ 2 + α + 1) ^ 2 + β * (β ^ 2 + β + 1) ^ 2 + γ * (γ ^ 2 + γ + 1) ^ 2 = 2 ∧
    (α ^ 2 + α + 1) ^ 3 + (β ^ 2 + β + 1) ^ 3 + (γ ^ 2 + γ + 1) ^ 3 = 11 := by
  obtain ⟨e1, e2, e3⟩ := h
  have hg : γ = -2 - α - β := by linear_combination e1
  subst hg
  refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

/-- The plane form of the second kind is `-(X² - X + 4)` at `g(X)`. -/
theorem tangent_value {x : K} (hx : x ^ 3 + 2 * x ^ 2 + 3 * x + 4 = 0) :
    (x ^ 2 + x + 1) ^ 2 - (x ^ 2 + x + 1) + 4 = -((x - 1) * (x + 4)) := by
  linear_combination x * hx

variable (h30 : (30 : K) ≠ 0) {α β γ : K} (h : IsRoots 1 α β γ)
include h30

theorem two_ne : (2 : K) ≠ 0 := fun h0 => h30 (by linear_combination 15 * h0)
theorem three_ne : (3 : K) ≠ 0 := fun h0 => h30 (by linear_combination 10 * h0)
theorem five_ne : (5 : K) ≠ 0 := fun h0 => h30 (by linear_combination 6 * h0)
theorem ten_ne : (10 : K) ≠ 0 := fun h0 => h30 (by linear_combination 3 * h0)
theorem four_ne : (4 : K) ≠ 0 := fun h0 => mul_ne_zero (two_ne h30) (two_ne h30)
  (by linear_combination h0)

include h

theorem root_ne : α ≠ 0 ∧ α ≠ 1 := by
  obtain ⟨a, -, -⟩ := IsRoots.root h
  refine ⟨fun e => four_ne h30 ?_, fun e => ten_ne h30 ?_⟩ <;> rw [e] at a <;>
    linear_combination a

/-- **The planes of the first kind are tritangent.** -/
theorem isTritangent_planeOne (hcU : IsUnit γ) : IsTritangent (planeOne β γ) (contactOne α β γ) := by
  obtain ⟨hab, hac, hbc⟩ := h.ne (ten_ne h30) one_ne_zero
  obtain ⟨a0, a1⟩ := root_ne h30 h
  obtain ⟨b0, b1⟩ := root_ne h30 (IsRoots.rotate h)
  obtain ⟨c0, c1⟩ := root_ne h30 (IsRoots.rotate (IsRoots.rotate h))
  have hB : OnBring ![1, 1, α, γ, β] := onBring_doublePoint (c := 1)
    ⟨by linear_combination h.e1, by linear_combination h.e2, by linear_combination h.e3⟩
  have m0 : ∀ x y z : K, ∑ k, planeOne β γ k * (![x, y, z, γ, β] : Fin 5 → K) k = 0 := by
    intro x y z
    simp [Fin.sum_univ_five, planeOne]
    ring
  have t1 : TangentAt (planeOne β γ) ![1, 1, α, γ, β] := by
    intro x h0 h1 h2
    simp [Fin.sum_univ_five, planeOne] at h0 h1 h2 ⊢
    have n : β * ((β - 1) * (β - α)) ≠ 0 :=
      mul_ne_zero b0 (mul_ne_zero (sub_ne_zero.2 b1) (sub_ne_zero.2 hab.symm))
    apply mul_left_cancel₀ n
    have k := (IsRoots.identities h).1
    linear_combination β * γ * (- h2 + (1 + α) * h1 - α * h0) + β * x 3 * k
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro ⟨m, hm⟩
    have e := (hm 3).trans (hm 0).symm
    exact b0 e
  · intro i
    fin_cases i
    · exact hB
    · convert hB.comp (swap 1 2) using 1
      funext k; fin_cases k <;> rfl
    · convert hB.comp (swap 0 2) using 1
      funext k; fin_cases k <;> rfl
  · intro i h0
    fin_cases i <;> exact c0 (congrFun h0 3)
  · intro i
    match i with
    | 0 => exact m0 _ _ _
    | 1 => exact m0 _ _ _
    | 2 => exact m0 _ _ _
  · intro i
    fin_cases i
    · exact t1
    · convert t1.comp (swap 1 2) using 1 <;> funext k <;> fin_cases k <;> rfl
    · convert t1.comp (swap 0 2) using 1 <;> funext k <;> fin_cases k <;> rfl
  · intro i j c hc
    have c' : c = 1 := by
      have e : γ = c * γ := by
        have := hc 3
        fin_cases i <;> fin_cases j <;> exact this
      exact mul_right_cancel₀ c0 (by rw [← e, one_mul])
    subst c'
    have b : α = 1 * 1 → False := fun e => a1 (e.trans (one_mul 1))
    have b' : 1 = 1 * α → False := fun e => a1 ((one_mul α).symm.trans e.symm)
    match i, j, hc with
    | 0, 0, _ => rfl
    | 1, 1, _ => rfl
    | 2, 2, _ => rfl
    | 0, 1, hc => exact (b' (hc 1)).elim
    | 0, 2, hc => exact (b' (hc 0)).elim
    | 1, 0, hc => exact (b (hc 1)).elim
    | 1, 2, hc => exact (b' (hc 0)).elim
    | 2, 0, hc => exact (b (hc 0)).elim
    | 2, 1, hc => exact (b (hc 0)).elim
  · intro p hp ⟨s1, s2, s3⟩ hl
    simp [Fin.sum_univ_five, planeOne] at s1 s2 s3 hl
    obtain ⟨t, h3⟩ : ∃ t, p 3 = t * γ :=
      ⟨p 3 * Ring.inverse γ, by rw [mul_assoc, Ring.inverse_mul_cancel _ hcU, mul_one]⟩
    have h4 : p 4 = t * β := by
      apply mul_left_cancel₀ c0
      rw [h3] at hl
      linear_combination -hl
    rw [h3, h4] at s1 s2 s3
    obtain ⟨e1, e2, e3⟩ := h
    have e : p 0 + p 1 + p 2 = t * (2 + α) := by linear_combination s1 - t * e1
    have e' : p 0 * p 1 + p 0 * p 2 + p 1 * p 2 = t ^ 2 * (1 + 2 * α) := by
      apply mul_left_cancel₀ (two_ne h30)
      have q : β ^ 2 + γ ^ 2 = -2 - α ^ 2 := by
        linear_combination (α + β + γ - 2) * e1 - 2 * e2
      linear_combination (p 0 + p 1 + p 2 + t * (2 + α)) * e - s2 + t ^ 2 * q
    have e'' : p 0 * p 1 * p 2 = t ^ 3 * α := by
      apply mul_left_cancel₀ (three_ne h30)
      have q := (IsRoots.identities ⟨e1, e2, e3⟩).2.1
      have n : p 0 ^ 3 + p 1 ^ 3 + p 2 ^ 3 = (p 0 + p 1 + p 2) ^ 3 -
        3 * (p 0 + p 1 + p 2) * (p 0 * p 1 + p 0 * p 2 + p 1 * p 2) + 3 * (p 0 * p 1 * p 2) := by
        ring
      rw [e, e'] at n
      linear_combination s3 - t ^ 3 * q - n
    have fin : ∀ x y z : K, x = t → x + y + z = t * (2 + α) →
        x * y + x * z + y * z = t ^ 2 * (1 + 2 * α) → (y = t ∧ z = t * α) ∨ (y = t * α ∧ z = t) := by
      intro x y z hx f1 f2
      have hz : z = t * (1 + α) - y := by linear_combination f1 - hx
      have : (y - t) * (y - t * α) = 0 := by
        rw [hx, hz] at f2
        linear_combination -f2
      rcases mul_eq_zero.1 this with g | g
      · exact Or.inl ⟨by linear_combination g, by linear_combination hz - g⟩
      · exact Or.inr ⟨by linear_combination g, by linear_combination hz - g⟩
    have m : (p 0 - t) * (p 1 - t) * (p 2 - t) = 0 := by
      linear_combination e'' - t * e' + t ^ 2 * e
    have w0 : p 0 = t → p 1 = t → p 2 = t * α → ∃ i c, ∀ k, p k = c * contactOne α β γ i k :=
      fun x0 x1 x2 => ⟨0, t, forall_five (x0.trans (mul_one t).symm) (x1.trans (mul_one t).symm)
        (x2) h3 h4⟩
    have w1 : p 0 = t → p 1 = t * α → p 2 = t → ∃ i c, ∀ k, p k = c * contactOne α β γ i k :=
      fun x0 x1 x2 => ⟨1, t, forall_five (x0.trans (mul_one t).symm) (x1)
        (x2.trans (mul_one t).symm) h3 h4⟩
    have w2 : p 0 = t * α → p 1 = t → p 2 = t → ∃ i c, ∀ k, p k = c * contactOne α β γ i k :=
      fun x0 x1 x2 => ⟨2, t, forall_five (x0) (x1.trans (mul_one t).symm)
        (x2.trans (mul_one t).symm) h3 h4⟩
    rcases mul_eq_zero.1 m with m | m
    · rcases mul_eq_zero.1 m with m | m
      · have x := sub_eq_zero.1 m
        rcases fin _ _ _ x e e' with ⟨y, z⟩ | ⟨y, z⟩
        · exact w0 x y z
        · exact w1 x y z
      · have x := sub_eq_zero.1 m
        rcases fin _ (p 0) (p 2) x (by linear_combination e) (by linear_combination e') with
          ⟨y, z⟩ | ⟨y, z⟩
        · exact w0 y x z
        · exact w2 y x z
    · have x := sub_eq_zero.1 m
      rcases fin _ (p 0) (p 1) x (by linear_combination e) (by linear_combination e') with
        ⟨y, z⟩ | ⟨y, z⟩
      · exact w1 y z x
      · exact w2 y z x

/-- **The planes of the second kind are tritangent.** -/
theorem isTritangent_planeTwo (hDU : IsUnit ((β - α) * (α * β - 1)))
    {u v : K} (huv : u + v = 1) (huv' : u * v = 4) :
    IsTritangent (planeTwo α β γ) (contactTwo u v α β γ) := by
  obtain ⟨hab, hac, hbc⟩ := h.ne (ten_ne h30) one_ne_zero
  obtain ⟨a0, a1⟩ := root_ne h30 h
  obtain ⟨ra, rb, rc⟩ := IsRoots.root h
  have h4 : ∀ x : K, x ^ 3 + 2 * x ^ 2 + 3 * x + 4 = 0 → (x - 1) * (x + 4) ≠ 0 := fun x hx => by
    refine mul_ne_zero (fun e => ten_ne h30 ?_) fun e => ?_
    · have : x = 1 := by linear_combination e
      rw [this] at hx; linear_combination hx
    · have : x = -4 := by linear_combination e
      rw [this] at hx
      exact mul_ne_zero (four_ne h30) (ten_ne h30) (by linear_combination -hx)
  obtain ⟨-, -, q1, q2, q3, q4⟩ := IsRoots.identities h
  obtain ⟨c1, c2, c3, c4⟩ := IsRoots.cubes h
  have e1 : α + β + γ = -2 := by linear_combination h.e1
  have uv : u ≠ v := fun e => mul_ne_zero (three_ne h30) (five_ne h30) (by
    linear_combination -(u - v) * e + (u + v + 1) * huv - 4 * huv')
  have hu : ∀ {u v : K}, u + v = 1 → u * v = 4 →
      OnBring ![u, v, α ^ 2 + α + 1, β ^ 2 + β + 1, γ ^ 2 + γ + 1] ∧
      TangentAt (planeTwo α β γ) ![u, v, α ^ 2 + α + 1, β ^ 2 + β + 1, γ ^ 2 + γ + 1] ∧
      ∑ k, planeTwo α β γ k *
        (![u, v, α ^ 2 + α + 1, β ^ 2 + β + 1, γ ^ 2 + γ + 1] : Fin 5 → K) k = 0 := by
    intro u v h1 h2
    refine ⟨⟨?_, ?_, ?_⟩, fun x x0 x1 x2 => ?_, ?_⟩
    · simp [Fin.sum_univ_five]
      linear_combination h1 + q1 + e1
    · simp [Fin.sum_univ_five]
      linear_combination (u + v + 1) * h1 - 2 * h2 + q3
    · simp [Fin.sum_univ_five]
      linear_combination ((u + v) ^ 2 + (u + v) + 1 - 3 * (u * v)) * h1 - 3 * h2 + c4
    · simp [Fin.sum_univ_five, planeTwo] at x0 x1 x2 ⊢
      have ru : u ^ 2 - u + 4 = 0 := by linear_combination u * h1 - h2
      have rv : v ^ 2 - v + 4 = 0 := by linear_combination v * h1 - h2
      linear_combination -x2 + x1 - 4 * x0 + x 0 * ru + x 1 * rv + x 2 * tangent_value ra +
        x 3 * tangent_value rb + x 4 * tangent_value rc
    · simp [Fin.sum_univ_five, planeTwo]
      linear_combination α * ra + β * rb + γ * rc + 2 * (ra + rb + rc) - 7 * q1 - 11 * e1
  have m0 : ∑ k, planeTwo α β γ k * (![1, 1, α, β, γ] : Fin 5 → K) k = 0 := by
    simp [Fin.sum_univ_five, planeTwo]
    linear_combination ra + rb + rc + q1 - 7 * e1
  have t0 : TangentAt (planeTwo α β γ) ![1, 1, α, β, γ] := by
    intro x x0 x1 x2
    simp [Fin.sum_univ_five, planeTwo] at x0 x1 x2 ⊢
    linear_combination x2 + 3 * x1 - 4 * x0
  obtain ⟨o1, o2, o3⟩ := hu huv huv'
  obtain ⟨o1', o2', o3'⟩ := hu (by rw [add_comm]; exact huv) (by rw [mul_comm]; exact huv')
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro ⟨m, hm⟩
    exact h4 α ra ((hm 2).trans (hm 0).symm)
  · intro i
    fin_cases i
    · exact onBring_doublePoint h
    · exact o1
    · exact o1'
  · have u0 : u ≠ 0 := fun e => four_ne h30 (by rw [← huv', e, zero_mul])
    have v0 : v ≠ 0 := fun e => four_ne h30 (by rw [← huv', e, mul_zero])
    intro i h0
    fin_cases i
    · exact one_ne_zero (congrFun h0 0)
    · exact u0 (congrFun h0 0)
    · exact v0 (congrFun h0 0)
  · intro i
    fin_cases i
    · exact m0
    · exact o3
    · exact o3'
  · intro i
    fin_cases i
    · exact t0
    · exact o2
    · exact o2'
  · have s1 : ∀ c : K, c * u = 1 → c * v = 1 → False := fun c h1 h2 => by
      have c0 : c ≠ 0 := by rintro rfl; simp at h1
      exact uv (mul_left_cancel₀ c0 (h1.trans h2.symm))
    have s2 : ∀ c : K, u = c * v → v = c * u → α ^ 2 + α + 1 = c * (α ^ 2 + α + 1) →
        β ^ 2 + β + 1 = c * (β ^ 2 + β + 1) → γ ^ 2 + γ + 1 = c * (γ ^ 2 + γ + 1) → False :=
      fun c h1 h2 h3 h4 h5 => uv (by
        have : c = 1 := by linear_combination h3 + h4 + h5 - (1 - c) * (q1 + e1)
        rw [h1, this, one_mul])
    have s3 : ∀ c : K, u = c * 1 → v = c * 1 → False := fun c h1 h2 => uv (h1.trans h2.symm)
    intro i j c hc
    match i, j, hc with
    | 0, 0, _ => rfl
    | 1, 1, _ => rfl
    | 2, 2, _ => rfl
    | 0, 1, hc => exact (s1 c (hc 0).symm (hc 1).symm).elim
    | 0, 2, hc => exact (s1 c (hc 1).symm (hc 0).symm).elim
    | 1, 0, hc => exact (s3 c (hc 0) (hc 1)).elim
    | 1, 2, hc => exact (s2 c (hc 0) (hc 1) (hc 2) (hc 3) (hc 4)).elim
    | 2, 0, hc => exact (s3 c (hc 1) (hc 0)).elim
    | 2, 1, hc => exact (s2 c (hc 1) (hc 0) (hc 2) (hc 3) (hc 4)).elim
  · intro p hp ⟨s1, s2, s3⟩ hl
    simp [Fin.sum_univ_five, planeTwo] at s1 s2 s3 hl
    have hD : (β - α) * (α * β - 1) ≠ 0 := by
      refine mul_ne_zero (sub_ne_zero.2 hab.symm) fun e => ?_
      have : γ = -4 := by linear_combination h.e3 - γ * e
      rw [this] at rc
      exact mul_ne_zero (four_ne h30) (ten_ne h30) (by linear_combination -rc)
    obtain ⟨s, t, h2, h3⟩ : ∃ s t, p 2 = s * α + t * (α ^ 2 + α + 1) ∧
        p 3 = s * β + t * (β ^ 2 + β + 1) := by
      have eD : (β - α) * (α * β - 1) * Ring.inverse ((β - α) * (α * β - 1)) = 1 :=
        Ring.mul_inverse_cancel _ hDU
      refine ⟨(p 2 * (β ^ 2 + β + 1) - p 3 * (α ^ 2 + α + 1)) * Ring.inverse ((β - α) * (α * β - 1)),
        (α * p 3 - β * p 2) * Ring.inverse ((β - α) * (α * β - 1)), ?_, ?_⟩
      · linear_combination -p 2 * eD
      · linear_combination -p 3 * eD
    have h4 : p 4 = s * γ + t * (γ ^ 2 + γ + 1) := by
      apply mul_left_cancel₀ (h4 γ rc)
      rw [h2, h3] at hl
      have k1 : (α - 1) * (α + 4) * α + (β - 1) * (β + 4) * β + (γ - 1) * (γ + 4) * γ = 0 := by
        linear_combination ra + rb + rc + q1 - 7 * e1
      have k2 := o3
      simp [Fin.sum_univ_five, planeTwo] at k2
      linear_combination hl - s * k1 - t * k2
    rw [h2, h3, h4] at s1 s2 s3
    have f1 : p 0 + p 1 = 2 * s + t := by linear_combination s1 - s * e1 - t * (q1 + e1)
    have f2 : p 0 * p 1 = s ^ 2 - 4 * s * t + 4 * t ^ 2 := by
      apply mul_left_cancel₀ (two_ne h30)
      linear_combination (p 0 + p 1 + 2 * s + t) * f1 - s2 + s ^ 2 * q1 + 2 * s * t * q2 +
        t ^ 2 * q3
    have f3 : s ^ 2 * t = 0 := by
      have : (3 : K) * 5 * 5 ≠ 0 :=
        mul_ne_zero (mul_ne_zero (three_ne h30) (five_ne h30)) (five_ne h30)
      apply mul_left_cancel₀ this
      have n : p 0 ^ 3 + p 1 ^ 3 = (p 0 + p 1) ^ 3 - 3 * (p 0 + p 1) * (p 0 * p 1) := by ring
      rw [f1, f2] at n
      linear_combination  (s3 - n - s ^ 3 * c1 - 3 * s ^ 2 * t * c2 - 3 * s * t ^ 2 * c3 -
        t ^ 3 * c4)
    rcases mul_eq_zero.1 f3 with f | f
    · have f : s = 0 := pow_eq_zero_iff (by norm_num) |>.1 f
      subst f
      have : (p 0 - t * u) * (p 0 - t * v) = 0 := by
        linear_combination p 0 * f1 - f2 - p 0 * t * huv + t ^ 2 * huv'
      have z : ∀ x y : K, (0 : K) * x + t * y = t * y := fun x y => by ring
      rw [z] at h2 h3 h4
      rcases mul_eq_zero.1 this with g | g
      · have g0 : p 0 = t * u := by linear_combination g
        have g1 : p 1 = t * v := by linear_combination f1 - g - t * huv
        exact ⟨1, t, forall_five g0 g1 h2 h3 h4⟩
      · have g0 : p 0 = t * v := by linear_combination g
        have g1 : p 1 = t * u := by linear_combination f1 - g - t * huv
        exact ⟨2, t, forall_five g0 g1 h2 h3 h4⟩
    · subst f
      have : (p 0 - s) ^ 2 = 0 := by linear_combination p 0 * f1 - f2
      have g0 : p 0 = s := sub_eq_zero.1 (pow_eq_zero_iff (by norm_num) |>.1 this)
      have g1 : p 1 = s := by linear_combination f1 - g0
      have z : ∀ x y : K, s * x + (0 : K) * y = s * x := fun x y => by ring
      rw [z] at h2 h3 h4
      exact ⟨0, s, forall_five (g0.trans (mul_one s).symm) (g1.trans (mul_one s).symm) h2 h3 h4⟩

end BringTritangentPlanes

import QOU.Nuclear.AlphaPauliWeight
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# Two ceilings on α formation

* `formation_le`: a parent state built from allowed nucleon states overlaps the α channel with a
  probability at most the norm eigenvalue. So the un-normalised formation probability at 22 quanta is
  at most `22! / (5!² 6!² 4²²)`, for every configuration and every interaction.
* `formation_attained`: the bound is reached inside the open shells. No higher shell is needed for it.
* `form_dot_pow`: `⟨(z·z)^n, (z·z)^n⟩ = (2n+1)!` in three dimensions.
* `radial_pairs_share`: if the two centres that make up the cluster each have zero angular momentum,
  with `2i` and `2j` quanta, the share of the normalised formation probability they can reach is
  `(2n+1) / ((2i+1)(2j+1))`, `n = i + j`. For a proton pair with 10 quanta and a neutron pair with 12
  this is `23/143`: pairs of like nucleons with zero angular momentum cannot build the full α.

Ordered commutative rings for the inequality, commutative rings for the identities. No measured value
appears.
-/

namespace QOU.Nuclear.AlphaNormOperator

open MvPolynomial Finset

section Form

variable {R : Type*} [CommRing R] {α : Type*}

theorem form_eq_sum (g f : MvPolynomial α R) (s : Finset (α →₀ ℕ)) (hs : f.support ⊆ s) :
    form g f = ∑ d ∈ s, coeff d f * (coeff d g * d.prod fun _ k => (k.factorial : R)) := by
  conv_lhs => rw [f.as_sum]
  rw [map_sum, sum_congr rfl fun d _ => form_monomial g d _]
  refine sum_subset hs fun d _ hd => ?_
  rw [notMem_support_iff.1 hd, zero_mul]

theorem form_comm (g f : MvPolynomial α R) : form g f = form f g := by
  classical
  rw [form_eq_sum g f _ subset_union_left, form_eq_sum f g _ (subset_union_right (s₁ := f.support))]
  exact sum_congr rfl fun d _ => by ring

/-- Cauchy–Schwarz for the oscillator form. -/
theorem form_sq_le [LinearOrder R] [IsStrictOrderedRing R] (g f : MvPolynomial α R) :
    form g f ^ 2 ≤ form g g * form f f := by
  classical
  have hw : ∀ d : α →₀ ℕ, 0 ≤ d.prod fun _ k => (k.factorial : R) := fun d =>
    prod_nonneg fun _ _ => Nat.cast_nonneg _
  rw [form_eq_sum g f _ (subset_union_right (s₁ := g.support)),
    form_eq_sum g g _ (subset_union_left (s₂ := f.support)),
    form_eq_sum f f _ (subset_union_right (s₁ := g.support))]
  refine sum_sq_le_sum_mul_sum_of_sq_eq_mul _ (fun d _ => ?_) (fun d _ => ?_) fun d _ => ?_
  · rw [← mul_assoc]; exact mul_nonneg (mul_self_nonneg _) (hw d)
  · rw [← mul_assoc]; exact mul_nonneg (mul_self_nonneg _) (hw d)
  · ring

end Form

section Allowed

variable {R : Type*} [CommRing R] {ι σ : Type*} [Fintype ι] [DecidableEq ι]

omit [Fintype ι] in
theorem coeff_part (n : ι →₀ ℕ) (f : MvPolynomial (ι × σ) R) (d : ι × σ →₀ ℕ) :
    coeff d (part n f) = if shells d = n then coeff d f else 0 := by
  classical
  induction f using MvPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, coeff_add, hp, hq, coeff_add]; split_ifs <;> simp
  | monomial e r =>
    rw [part_monomial]
    by_cases h : e = d
    · subst h; split_ifs <;> simp
    · split_ifs <;> simp [coeff_monomial, h]

theorem coeff_allowedPart (m : ι → ℕ) (N : ℕ) (f : MvPolynomial (ι × σ) R) (d : ι × σ →₀ ℕ) :
    coeff d (allowedPart m N f) = if ⇑(shells d) ∈ allowed m N then coeff d f else 0 := by
  classical
  rw [allowedPart, LinearMap.sum_apply, coeff_sum]
  simp only [coeff_part]
  have h : ∀ n : ι → ℕ, shells d = Finsupp.equivFunOnFinite.symm n ↔ n = ⇑(shells d) := fun n =>
    ⟨fun h => by rw [h]; rfl, fun h => by subst h; ext; rfl⟩
  simp only [h]
  rw [sum_ite_eq']

theorem allowedPart_idem (m : ι → ℕ) (N : ℕ) (f : MvPolynomial (ι × σ) R) :
    allowedPart m N (allowedPart m N f) = allowedPart m N f := by
  ext d
  simp only [coeff_allowedPart]
  split_ifs <;> rfl

theorem form_allowedPart (m : ι → ℕ) (N : ℕ) (g f : MvPolynomial (ι × σ) R) :
    form (allowedPart m N g) f = form g (allowedPart m N f) := by
  classical
  have hs : (allowedPart m N f).support ⊆ f.support := fun d hd => by
    rw [mem_support_iff, coeff_allowedPart] at hd
    rw [mem_support_iff]
    intro h; simp [h] at hd
  rw [form_eq_sum _ f _ (Subset.refl _), form_eq_sum _ _ _ hs]
  refine sum_congr rfl fun d _ => ?_
  rw [coeff_allowedPart, coeff_allowedPart]
  split_ifs <;> ring

/-- The weight of the allowed part itself. -/
theorem form_allowed_self (m : ι → ℕ) {N : ℕ} {p : MvPolynomial σ R} (hp : p.IsHomogeneous N) :
    form (allowedPart m N (spread (ι := ι) p)) (allowedPart m N (spread p)) =
      weight m N * form p p := by
  rw [form_allowedPart, allowedPart_idem, form_allowed_spread m p hp]

/-- **Pauli ceiling.** An allowed state `ψ` overlaps the cluster channel with at most the weight that
the daughter leaves. -/
theorem formation_le [LinearOrder R] [IsStrictOrderedRing R] (m : ι → ℕ) {N : ℕ}
    {p : MvPolynomial σ R} (hp : p.IsHomogeneous N) {ψ : MvPolynomial (ι × σ) R}
    (hψ : allowedPart m N ψ = ψ) :
    form (spread p) ψ ^ 2 ≤ weight m N * form p p * form ψ ψ := by
  rw [← form_allowed_self m hp, ← hψ, ← form_allowedPart, hψ]
  exact form_sq_le _ _

/-- The ceiling is reached by the allowed part of the cluster state, inside the open shells. -/
theorem formation_attained (m : ι → ℕ) {N : ℕ} {p : MvPolynomial σ R} (hp : p.IsHomogeneous N) :
    form (spread p) (allowedPart m N (spread (ι := ι) p)) ^ 2 =
      weight m N * form p p *
        form (allowedPart m N (spread (ι := ι) p)) (allowedPart m N (spread p)) := by
  rw [form_allowed_self m hp, form_allowed_spread m p hp]
  ring

end Allowed

section Radial

variable {R : Type*} [CommRing R] {α : Type*}

/-- `z · z` for the three coordinates `e s`. -/
noncomputable def dot (e : Fin 3 → α) : MvPolynomial α R := ∑ s, X (e s) * X (e s)

theorem pderiv_dot {e : Fin 3 → α} (he : e.Injective) (s : Fin 3) :
    pderiv (e s) (dot (R := R) e) = 2 * X (e s) := by
  classical
  rw [dot, map_sum, sum_eq_single s]
  · rw [Derivation.leibniz, pderiv_X_self, smul_eq_mul, mul_one, two_mul]
  · intro t _ ht
    rw [Derivation.leibniz, pderiv_X_of_ne (he.ne ht)]
    simp
  · simp

theorem pderiv_natCast (a : α) (n : ℕ) : pderiv a (n : MvPolynomial α R) = 0 := by
  rw [← map_natCast (C (σ := α) (R := R)), pderiv_C]

theorem pderiv_dot_pow {e : Fin 3 → α} (he : e.Injective) (n : ℕ) (s : Fin 3) :
    pderiv (e s) (dot (R := R) e ^ n) =
      (n : MvPolynomial α R) * dot e ^ (n - 1) * (2 * X (e s)) := by
  rw [Derivation.leibniz_pow, pderiv_dot he, nsmul_eq_mul, smul_eq_mul, mul_assoc]

/-- The Laplacian of a power of `z · z`, times a factor without `z`. -/
theorem laplacian_dot_pow {e : Fin 3 → α} (he : e.Injective) (k : ℕ) (g : MvPolynomial α R)
    (hg : ∀ s, pderiv (e s) g = 0) :
    ∑ s, pderiv (e s) (pderiv (e s) (dot e ^ (k + 1) * g)) =
      (((2 * k + 2) * (2 * k + 3) : ℕ) : MvPolynomial α R) * (dot e ^ k * g) := by
  have h2 : ∀ s, pderiv (e s) (pderiv (e s) (dot (R := R) e ^ (k + 1) * g)) =
      ((2 * (k + 1) : ℕ) : MvPolynomial α R) * (dot e ^ k * g) +
        ((4 * (k + 1) * k : ℕ) : MvPolynomial α R) *
          (dot e ^ (k - 1) * (X (e s) * X (e s)) * g) := fun s => by
    have h1 : pderiv (e s) (dot (R := R) e ^ (k + 1) * g) =
        ((2 * (k + 1) : ℕ) : MvPolynomial α R) * (dot e ^ k * X (e s) * g) := by
      rw [Derivation.leibniz, hg, pderiv_dot_pow he, Nat.add_sub_cancel]
      simp only [smul_eq_mul]; push_cast; ring
    rw [h1, Derivation.leibniz, pderiv_natCast, Derivation.leibniz, Derivation.leibniz, hg,
      pderiv_dot_pow he, pderiv_X_self]
    simp only [smul_eq_mul]; push_cast; ring
  rw [sum_congr rfl fun s _ => h2 s, sum_add_distrib, sum_const, card_univ, Fintype.card_fin,
    ← mul_sum, ← sum_mul, ← mul_sum]
  change _ + _ * (dot e ^ (k - 1) * dot e * g) = _
  rcases k with _ | k
  · simp; ring
  · rw [Nat.add_sub_cancel, ← pow_succ]
    simp only [nsmul_eq_mul]; push_cast; ring

/-- Two quanta of zero angular momentum fewer on both sides. -/
theorem form_dot_step {e : Fin 3 → α} (he : e.Injective) (k : ℕ) (g f : MvPolynomial α R)
    (hg : ∀ s, pderiv (e s) g = 0) :
    form (dot e ^ (k + 1) * g) (f * dot e) =
      (((2 * k + 2) * (2 * k + 3) : ℕ) : R) * form (dot e ^ k * g) f := by
  have h : f * dot e = ∑ s, f * X (e s) * X (e s) := by rw [dot, mul_sum]; simp only [mul_assoc]
  rw [h, map_sum]
  simp only [form_X_mul]
  have h2 : ∑ s, form (pderiv (e s) (pderiv (e s) (dot (R := R) e ^ (k + 1) * g))) f =
      form (∑ s, pderiv (e s) (pderiv (e s) (dot e ^ (k + 1) * g))) f := by
    rw [form_comm, map_sum]; exact sum_congr rfl fun s _ => form_comm _ _
  rw [h2, laplacian_dot_pow he k g hg, form_comm, ← nsmul_eq_mul, map_nsmul, nsmul_eq_mul, form_comm]

theorem factorial_step (k : ℕ) :
    (2 * (k + 1) + 1).factorial = (2 * k + 2) * (2 * k + 3) * (2 * k + 1).factorial := by
  rw [show 2 * (k + 1) + 1 = (2 * k + 1 + 1) + 1 by ring, Nat.factorial_succ, Nat.factorial_succ]
  ring

/-- `⟨(z·z)^n, (z·z)^n⟩ = (2n+1)!`. -/
theorem form_dot_pow {e : Fin 3 → α} (he : e.Injective) (n : ℕ) :
    form (dot (R := R) e ^ n) (dot e ^ n) = ((2 * n + 1).factorial : ℕ) := by
  induction n with
  | zero => simp [form_one]
  | succ k ih =>
    have := form_dot_step he k 1 (dot (R := R) e ^ k) fun s => by simp
    rw [mul_one, mul_one, ← pow_succ] at this
    rw [this, ih, factorial_step]; push_cast; ring

/-- `z · z` for one of two centres. -/
noncomputable def sq (a : Fin 2) : MvPolynomial (Fin 2 × Fin 3) R := dot fun s => (a, s)

/-- `z · z` for the centre of the whole cluster. -/
noncomputable def radial : MvPolynomial (Fin 3) R := dot id

theorem form_radial (n : ℕ) :
    form (radial (R := R) ^ n) (radial ^ n) = ((2 * n + 1).factorial : ℕ) :=
  form_dot_pow Function.injective_id n

/-- `⟨(z₀·z₀)^i (z₁·z₁)^j, itself⟩ = (2i+1)! (2j+1)!`. -/
theorem form_sq_pow_mul (i j : ℕ) :
    form (sq (R := R) 0 ^ i * sq 1 ^ j) (sq 0 ^ i * sq 1 ^ j) =
      (((2 * i + 1).factorial * (2 * j + 1).factorial : ℕ) : R) := by
  have hi : ∀ a : Fin 2, Function.Injective fun s : Fin 3 => (a, s) := fun a _ _ h =>
    (Prod.ext_iff.1 h).2
  have hz : ∀ s, pderiv ((0 : Fin 2), s) (sq (R := R) 1 ^ j) = 0 := by
    intro s
    have : pderiv ((0 : Fin 2), s) (sq (R := R) 1) = 0 := by
      rw [sq, dot, map_sum]
      refine sum_eq_zero fun t _ => ?_
      rw [Derivation.leibniz, pderiv_X_of_ne (by simp)]
      simp
    rw [Derivation.leibniz_pow, this]; simp
  induction i with
  | zero => simpa using form_dot_pow (R := R) (hi 1) j
  | succ i ih =>
    have := form_dot_step (hi 0) i (sq (R := R) 1 ^ j) (sq 0 ^ i * sq 1 ^ j) hz
    change form (sq 0 ^ (i + 1) * sq 1 ^ j) (sq 0 ^ i * sq 1 ^ j * sq 0) = _ at this
    rw [show sq (R := R) 0 ^ i * sq 1 ^ j * sq 0 = sq 0 ^ (i + 1) * sq 1 ^ j by ring] at this
    rw [this]
    change _ * form (sq 0 ^ i * sq 1 ^ j) _ = _
    rw [ih, factorial_step]; push_cast; ring

/-- The amplitude of the channel in two centres of zero angular momentum. -/
theorem form_spread_radial (i j : ℕ) :
    form (spread (radial (R := R) ^ (i + j))) (sq 0 ^ i * sq 1 ^ j) =
      ((2 * (i + j) + 1).factorial : ℕ) := by
  have h : ∀ a : Fin 2, collapse (sq (R := R) a) = radial := fun a => by
    simp [sq, dot, collapse, radial]
  rw [form_spread, map_mul, map_pow, map_pow, h, h, ← pow_add, form_radial]

/-- **Pairs without angular momentum miss part of the cluster.** Left: amplitude squared times
`(2i+1)(2j+1)`. Right: `2n+1` times the ceiling `C(2n, 2i) ⟨p, p⟩ ⟨ψ, ψ⟩`. -/
theorem radial_pairs_share (i j : ℕ) :
    (((2 * i + 1) * (2 * j + 1) : ℕ) : R) *
        form (spread (radial (R := R) ^ (i + j))) (sq 0 ^ i * sq 1 ^ j) ^ 2 =
      ((2 * (i + j) + 1 : ℕ) : R) * ((2 * (i + j)).choose (2 * i) *
        form (radial (R := R) ^ (i + j)) (radial ^ (i + j)) *
        form (sq (R := R) 0 ^ i * sq 1 ^ j) (sq 0 ^ i * sq 1 ^ j)) := by
  rw [form_spread_radial, form_radial, form_sq_pow_mul]
  have h : (2 * (i + j)).choose (2 * i) * (2 * i).factorial * (2 * j).factorial =
      (2 * (i + j)).factorial := by
    rw [show 2 * (i + j) = 2 * j + 2 * i by ring, ← Nat.add_choose_mul_factorial_mul_factorial]
    ring
  have h' : ((2 * i + 1) * (2 * j + 1)) * (2 * (i + j) + 1).factorial ^ 2 =
      (2 * (i + j) + 1) * ((2 * (i + j)).choose (2 * i) * (2 * (i + j) + 1).factorial *
        ((2 * i + 1).factorial * (2 * j + 1).factorial)) := by
    simp only [Nat.factorial_succ]; rw [← h]; ring
  exact_mod_cast congrArg (Nat.cast (R := R)) h'

/-- For a proton pair with 10 quanta and a neutron pair with 12 the share is `23/143`. -/
theorem alpha_pairs_share :
    ((143 : ℕ) : R) * form (spread (radial (R := R) ^ 11)) (sq 0 ^ 5 * sq 1 ^ 6) ^ 2 =
      ((23 : ℕ) : R) * ((22).choose 10 * form (radial (R := R) ^ 11) (radial ^ 11) *
        form (sq (R := R) 0 ^ 5 * sq 1 ^ 6) (sq 0 ^ 5 * sq 1 ^ 6)) :=
  radial_pairs_share 5 6

end Radial

end QOU.Nuclear.AlphaNormOperator

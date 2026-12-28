import QOU.LiftingDescent.FormalGroupPoints

/-!
# The inverse of a formal group law

Every formal group law `G` over a commutative ring, in any finite dimension and commutative or not,
has exactly one inverse: a tuple `inv` of power series without constant term with
`G(x, inv(x)) = 0` (`existsUnique_inverse`). It is also a left inverse (`inverse_left`). More
generally, the points of `G` in the maximal ideal of a ring of power series form a group
(`Pt.group`).

*Proof.* Let `𝔪 n` be the ideal of the power series without terms of degree less than `n`. If
`b ≡ b'` modulo `𝔪 n`, then `G(a, b) - G(a, b') ≡ b - b'` modulo `𝔪 (n + 1)`: this difference
is a sum of the terms of `G(a, b)` that contain a variable of `a`, because `G(0, b) = b`, and in
such a term the factor from `a` lies in `𝔪 1` and the change of the factor from `b` in `𝔪 n`
(`subst2_congr`). So the sequence `b ↦ b - G(a, b)` gains one degree in each step. Its limit
solves `G(a, b) = 0`, and two solutions agree modulo each `𝔪 n`. An element with a right inverse
in a monoid in which every element has a right inverse is invertible. ∎

-- Ref: [leitner2005] Def. 4.1.1.5 and the remark after it (an inverse exists and is unique).
-/

set_option autoImplicit false

namespace FormalGroups

open MvPowerSeries

noncomputable section

variable {R : Type*} [CommRing R] {ι : Type*} {τ : Type*}

/-- The ideal of the power series without terms of degree less than `n`. -/
def degIdeal (R τ : Type*) [CommRing R] (n : ℕ) : Ideal (MvPowerSeries τ R) where
  carrier := {f | ∀ d : τ →₀ ℕ, d.degree < n → coeff d f = 0}
  add_mem' hf hg d hd := by rw [map_add, hf d hd, hg d hd, add_zero]
  zero_mem' d _ := map_zero _
  smul_mem' c f hf d hd := by
    classical
    rw [smul_eq_mul, coeff_mul]
    refine Finset.sum_eq_zero fun p hp => ?_
    have h := Finset.mem_antidiagonal.1 hp
    rw [hf p.2 (lt_of_le_of_lt ?_ hd), mul_zero]
    rw [← h, Finsupp.degree_add]; exact Nat.le_add_left _ _

theorem mem_degIdeal {n : ℕ} {f : MvPowerSeries τ R} :
    f ∈ degIdeal R τ n ↔ ∀ d : τ →₀ ℕ, d.degree < n → coeff d f = 0 := Iff.rfl

theorem mul_mem_degIdeal {m n : ℕ} {f g : MvPowerSeries τ R} (hf : f ∈ degIdeal R τ m)
    (hg : g ∈ degIdeal R τ n) : f * g ∈ degIdeal R τ (m + n) := fun d hd => by
  classical
  rw [coeff_mul]
  refine Finset.sum_eq_zero fun p hp => ?_
  have h := Finset.mem_antidiagonal.1 hp
  rw [← h, Finsupp.degree_add] at hd
  rcases lt_or_ge p.1.degree m with h1 | h1
  · rw [hf p.1 h1, zero_mul]
  · rw [hg p.2 (by omega), mul_zero]

theorem mem_degIdeal_one {f : MvPowerSeries τ R} (h : constantCoeff f = 0) :
    f ∈ degIdeal R τ 1 := fun d hd => by
  have : d = 0 := (Finsupp.degree_eq_zero_iff d).1 (by omega)
  rw [this]; exact h

theorem eq_of_forall_sub_mem {f g : MvPowerSeries τ R} (h : ∀ n, f - g ∈ degIdeal R τ n) :
    f = g := by
  ext d
  have := h (d.degree + 1) d (Nat.lt_succ_self _)
  rwa [map_sub, sub_eq_zero] at this

section Congr

variable [Finite ι]

/-- **The key congruence.** Changing `b` modulo `𝔪 n` changes `f(a, b) - f(0, b)` modulo
`𝔪 (n + 1)`. -/
theorem subst2_congr {a b b' : ι → MvPowerSeries τ R} (ha : NoConst a) (hb : NoConst b)
    (hb' : NoConst b') {n : ℕ} (h : ∀ j, b j - b' j ∈ degIdeal R τ n)
    (f : MvPowerSeries (Fin 2 × ι) R) :
    (subst2 a b f - subst2 0 b f) - (subst2 a b' f - subst2 0 b' f) ∈ degIdeal R τ (n + 1) := by
  classical
  have : Fintype ι := Fintype.ofFinite ι
  have key : ∀ d : Fin 2 × ι →₀ ℕ,
      ((d.prod fun p e => (![a, b] : Fin 2 → ι → MvPowerSeries τ R) p.1 p.2 ^ e) -
        (d.prod fun p e => (![0, b] : Fin 2 → ι → MvPowerSeries τ R) p.1 p.2 ^ e)) -
      ((d.prod fun p e => (![a, b'] : Fin 2 → ι → MvPowerSeries τ R) p.1 p.2 ^ e) -
        (d.prod fun p e => (![0, b'] : Fin 2 → ι → MvPowerSeries τ R) p.1 p.2 ^ e)) ∈
        degIdeal R τ (n + 1) := by
    intro d
    have e : ∀ u v : ι → MvPowerSeries τ R,
        (d.prod fun p e => (![u, v] : Fin 2 → ι → MvPowerSeries τ R) p.1 p.2 ^ e) =
          (∏ j, u j ^ d (0, j)) * ∏ j, v j ^ d (1, j) := fun u v => by
      rw [Finsupp.prod_fintype _ _ fun _ => pow_zero _, Fintype.prod_prod_type, Fin.prod_univ_two]
      rfl
    have pc : ∀ (I : Ideal (MvPowerSeries τ R)) (u v : ι → MvPowerSeries τ R) (k : ι → ℕ),
        (∀ j, u j - v j ∈ I) → (∏ j, u j ^ k j) - ∏ j, v j ^ k j ∈ I := fun I u v k h => by
      rw [← Ideal.Quotient.eq]
      simp only [map_prod, map_pow]
      exact Finset.prod_congr rfl fun j _ => by rw [Ideal.Quotient.eq.2 (h j)]
    rw [e, e, e, e]
    have h1 := pc (degIdeal R τ 1) a 0 (fun j => d (0, j)) fun j => by
      rw [Pi.zero_apply, sub_zero]; exact mem_degIdeal_one (ha j)
    have h2 := pc (degIdeal R τ n) b b' (fun j => d (1, j)) h
    have h3 := mul_mem_degIdeal h1 h2
    rw [add_comm 1 n] at h3
    convert h3 using 1
    ring
  intro c hc
  have hab := hasSubst2 ha hb
  have h0b := hasSubst2 (noConst_zero (R := R) (ι := ι) (τ := τ)) hb
  have hab' := hasSubst2 ha hb'
  have h0b' := hasSubst2 (noConst_zero (R := R) (ι := ι) (τ := τ)) hb'
  simp only [map_sub]
  rw [subst2, subst2, subst2, subst2, coeff_subst hab, coeff_subst h0b, coeff_subst hab',
    coeff_subst h0b',
    ← finsum_sub_distrib (coeff_subst_finite hab f c) (coeff_subst_finite h0b f c),
    ← finsum_sub_distrib (coeff_subst_finite hab' f c) (coeff_subst_finite h0b' f c),
    ← finsum_sub_distrib ?_ ?_]
  · refine finsum_eq_zero_of_forall_eq_zero fun d => ?_
    have := key d c hc
    simp only [map_sub] at this
    rw [← smul_sub, ← smul_sub, ← smul_sub, this, smul_zero]
  · exact ((coeff_subst_finite hab f c).union (coeff_subst_finite h0b f c)).subset
      (Function.support_sub _ _)
  · exact ((coeff_subst_finite hab' f c).union (coeff_subst_finite h0b' f c)).subset
      (Function.support_sub _ _)

variable (G : FormalGroupLaw R ι)

/-- `G(a, b) - G(a, b') ≡ b - b'` modulo `𝔪 (n + 1)` if `b ≡ b'` modulo `𝔪 n`. -/
theorem law_congr {a b b' : ι → MvPowerSeries τ R} (ha : NoConst a) (hb : NoConst b)
    (hb' : NoConst b') {n : ℕ} (h : ∀ j, b j - b' j ∈ degIdeal R τ n) (j : ι) :
    (subst2 a b (G.F j) - subst2 a b' (G.F j)) - (b j - b' j) ∈ degIdeal R τ (n + 1) := by
  have h1 : ∀ {c : ι → MvPowerSeries τ R}, NoConst c → subst2 0 c (G.F j) = c j := fun {c} hc =>
    congrFun (congrArg Pt.val (one_mul (⟨c, hc⟩ : Pt G τ))) j
  have := subst2_congr ha hb hb' h (G.F j)
  rw [h1 hb, h1 hb'] at this
  convert this using 1
  ring

/-- The approximations `b₀ = 0`, `bₖ₊₁ = bₖ - G(a, bₖ)` of the inverse of `a`. -/
def approx (a : Pt G τ) : ℕ → Pt G τ
  | 0 => 1
  | k + 1 => ⟨fun j => (approx a k).val j - (a * approx a k).val j, fun j => by
      rw [map_sub, (approx a k).noConst j, (a * approx a k).noConst j, sub_zero]⟩

theorem approx_step (a : Pt G τ) (k : ℕ) (j : ι) :
    (a * approx G a k).val j ∈ degIdeal R τ (k + 1) := by
  induction k generalizing j with
  | zero => exact mem_degIdeal_one ((a * approx G a 0).noConst j)
  | succ k ih =>
    have h := law_congr G a.noConst (approx G a (k + 1)).noConst (approx G a k).noConst
      (n := k + 1) (fun i => by
        rw [show (approx G a (k + 1)).val i - (approx G a k).val i =
          -(a * approx G a k).val i by simp only [approx]; ring]
        exact neg_mem (ih i)) j
    rw [← Pt.mul_val, ← Pt.mul_val] at h
    convert h using 1
    simp only [approx]; ring

theorem approx_sub (a : Pt G τ) {k m : ℕ} (h : k ≤ m) (j : ι) :
    (approx G a m).val j - (approx G a k).val j ∈ degIdeal R τ (k + 1) := by
  induction m, h using Nat.le_induction with
  | base => rw [sub_self]; exact zero_mem _
  | succ m hm ih =>
    have h1 : (a * approx G a m).val j ∈ degIdeal R τ (k + 1) := fun d hd =>
      approx_step G a m j d (by omega)
    convert sub_mem ih h1 using 1
    simp only [approx]; ring

/-- The inverse of `a`: its coefficient of degree `k` is that of the `k`-th approximation. -/
def inverse (a : Pt G τ) : Pt G τ where
  val j d := coeff d ((approx G a d.degree).val j)
  noConst j := (approx G a (0 : τ →₀ ℕ).degree).noConst j

theorem mul_inverse (a : Pt G τ) : a * inverse G a = 1 := by
  have hc : ∀ k j, (inverse G a).val j - (approx G a k).val j ∈ degIdeal R τ (k + 1) :=
    fun k j d hd => by
      have h := approx_sub G a (Nat.lt_succ_iff.1 hd) j d (Nat.lt_succ_self _)
      rw [map_sub] at h ⊢
      rw [show coeff d ((inverse G a).val j) = coeff d ((approx G a d.degree).val j) from rfl,
        ← neg_sub, h, neg_zero]
  refine Pt.ext (funext fun j => eq_of_forall_sub_mem fun n => ?_)
  rw [Pt.one_val, Pi.zero_apply, sub_zero]
  have h1 := law_congr G a.noConst (inverse G a).noConst (approx G a n).noConst (hc n) j
  rw [← Pt.mul_val] at h1
  have le : ∀ {m} {f : MvPowerSeries τ R}, n ≤ m → f ∈ degIdeal R τ m → f ∈ degIdeal R τ n :=
    fun hm hf d hd => hf d (hd.trans_le hm)
  have h2 := add_mem (add_mem (le (by omega) h1) (le (by omega) (hc n j)))
    (le (by omega) (approx_step G a n j))
  convert h2 using 1
  rw [Pt.mul_val, Pt.mul_val]; ring

end Congr

namespace Pt

variable [Finite ι] {G : FormalGroupLaw R ι}

/-- The points of a formal group law form a group. -/
instance group : Group (Pt G τ) :=
  { (inferInstance : Monoid (Pt G τ)) with
    inv := inverse G
    inv_mul_cancel := fun a => by
      have h : a = inverse G (inverse G a) := by
        calc a = a * (inverse G a * inverse G (inverse G a)) := by rw [mul_inverse, mul_one]
          _ = _ := by rw [← mul_assoc, mul_inverse, one_mul]
      calc inverse G a * a = inverse G a * inverse G (inverse G a) :=
            congrArg (inverse G a * ·) h
        _ = 1 := mul_inverse G _ }

end Pt

variable [Finite ι]

/-- **A formal group law has exactly one inverse**: a tuple `inv` of power series without constant
term with `G(x, inv(x)) = 0`. -/
theorem existsUnique_inverse (G : FormalGroupLaw R ι) :
    ∃! inv : ι → MvPowerSeries (Fin 1 × ι) R, NoConst inv ∧
      ∀ j, subst2 (coords 0) inv (G.F j) = 0 := by
  let x : Pt G (Fin 1 × ι) := ⟨coords 0, noConst_coords 0⟩
  refine ⟨(x⁻¹).val, ⟨(x⁻¹).noConst, fun j => ?_⟩, fun v hv => ?_⟩
  · exact congrFun (congrArg Pt.val (mul_inv_cancel x)) j
  · have h : x * ⟨v, hv.1⟩ = 1 := Pt.ext (funext hv.2)
    exact congrArg Pt.val (eq_inv_of_mul_eq_one_right h)

/-- The inverse is also a left inverse. -/
theorem inverse_left (G : FormalGroupLaw R ι) {inv : ι → MvPowerSeries (Fin 1 × ι) R}
    (h0 : NoConst inv) (h : ∀ j, subst2 (coords 0) inv (G.F j) = 0) (j : ι) :
    subst2 inv (coords 0) (G.F j) = 0 := by
  have h1 : (⟨coords 0, noConst_coords 0⟩ : Pt G (Fin 1 × ι)) * ⟨inv, h0⟩ = 1 :=
    Pt.ext (funext h)
  have h2 : (⟨inv, h0⟩ : Pt G (Fin 1 × ι)) * ⟨coords 0, noConst_coords 0⟩ = 1 := by
    rw [eq_inv_of_mul_eq_one_left h1, mul_inv_cancel]
  exact congrFun (congrArg Pt.val h2) j

end

end FormalGroups

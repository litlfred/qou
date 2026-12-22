import HeckeTemperleyLieb.Bialternant
import Mathlib.Algebra.Order.Antidiag.Pi

/-!
# Weighted walks on alternants

Let `u : ℤ → R` satisfy, for nonzero arguments,

`u t + u (−t) = 1`,  `u s · u t + u (s + t) · u (−t) = u s · u (s + t)`,

as `u t = 1 / (1 − Q^{−t})` does. A step `α ↦ α + e_j` on exponent vectors has the content `α_j`, and a
step of content `c'` after a step of content `c` has the weight `u (c' − c)`.

* `sum_prod_erase`: `∑_j u(e_j − d) ∏_{i ≠ j} u(e_i − e_j) = ∏_j u(e_j − d)`, and `= 1` without the
  factors `u(e_j − d)`. It is the partial-fraction expansion, proved from the two relations.
* `walk`, `walkStart`: closed forms for the sum over all walks of `k` steps from `α`, weighted by the
  alternant at the end point. `walk_succ` and `walkStart_succ` are the first-step recursions, and
  `walk_of_tie` says that the sum vanishes when `α` has two equal entries.
* `walkStart_eq`: `walkStart k α = a_α · ∑_{|κ| = k} g^{k − ℓ(κ)} x^κ`, `g = u 1`.

This is the combinatorial half of the Frobenius formula for the characters of the Hecke algebra.

-- Ref: [ram1991-frobenius-formula] A. Ram, *A Frobenius formula for the characters of the Hecke
-- algebras*, Invent. Math. 106 (1991), Thm. 4.14.
-/

set_option autoImplicit false

namespace QOU.Mathlib.AlternantWalk

open Finset QOU.Mathlib.Bialternant

variable {R : Type*} [CommRing R]

/-- The two relations of the step weights. -/
structure StepWeight (u : ℤ → R) : Prop where
  add_neg : ∀ t, t ≠ 0 → u t + u (-t) = 1
  three : ∀ s t, s ≠ 0 → t ≠ 0 → s + t ≠ 0 → u s * u t + u (s + t) * u (-t) = u s * u (s + t)

section Fractions

variable {ι : Type*} [DecidableEq ι] {u : ℤ → R} (hu : StepWeight u)

include hu

/-- **Partial fractions.** -/
theorem sum_prod_erase (S : Finset ι) (hS : S.Nonempty) (e : ι → ℤ) (he : Set.InjOn e S) :
    (∑ j ∈ S, ∏ i ∈ S.erase j, u (e i - e j) = 1) ∧
      ∀ d, (∀ j ∈ S, e j ≠ d) →
        ∑ j ∈ S, u (e j - d) * ∏ i ∈ S.erase j, u (e i - e j) = ∏ j ∈ S, u (e j - d) := by
  induction hS using Finset.Nonempty.cons_induction with
  | singleton a => simp
  | cons m S hm hS ih =>
    have heS : Set.InjOn e S := he.mono (by simp)
    obtain ⟨ih1, ih2⟩ := ih heS
    have hne : ∀ j ∈ S, e j ≠ e m := fun j hj h =>
      hm (he (by simp [hj]) (by simp) h ▸ hj)
    have hm' := ih2 (e m) hne
    have hprod : ∀ j ∈ S, ∏ i ∈ (S.cons m hm).erase j, u (e i - e j) =
        u (e m - e j) * ∏ i ∈ S.erase j, u (e i - e j) := by
      intro j hj
      have : (S.cons m hm).erase j = (S.erase j).cons m (fun h => hm (mem_of_mem_erase h)) := by
        ext i
        simp only [mem_erase, mem_cons]
        constructor
        · rintro ⟨h1, h2 | h2⟩
          · exact Or.inl h2
          · exact Or.inr ⟨h1, h2⟩
        · rintro (h | ⟨h1, h2⟩)
          · exact ⟨fun h' => hm (h ▸ h' ▸ hj), Or.inl h⟩
          · exact ⟨h1, Or.inr h2⟩
      rw [this, prod_cons]
    have herase : (S.cons m hm).erase m = S := by
      ext i; simp only [mem_erase, mem_cons]
      exact ⟨fun ⟨h1, h2⟩ => h2.resolve_left h1, fun h => ⟨fun h' => hm (h' ▸ h), Or.inr h⟩⟩
    constructor
    · rw [sum_cons, herase, ← hm', ← sum_add_distrib, ← ih1]
      refine sum_congr rfl fun j hj => ?_
      rw [hprod j hj, ← add_mul]
      have := hu.add_neg (e j - e m) (sub_ne_zero.2 (hne j hj))
      rw [neg_sub] at this
      rw [this, one_mul]
    · intro d hd
      have hdS : ∀ j ∈ S, e j ≠ d := fun j hj => hd j (by simp [hj])
      have hdm : e m ≠ d := hd m (by simp)
      rw [sum_cons, herase, ← hm', prod_cons, ← ih2 d hdS, mul_sum, mul_sum, ← sum_add_distrib]
      refine sum_congr rfl fun j hj => ?_
      rw [hprod j hj]
      have h3 := hu.three (e j - d) (e m - e j) (sub_ne_zero.2 (hdS j hj))
        (sub_ne_zero.2 (hne j hj).symm) (by rw [sub_add_sub_cancel']; exact sub_ne_zero.2 hdm)
      rw [sub_add_sub_cancel', neg_sub] at h3
      linear_combination (∏ i ∈ S.erase j, u (e i - e j)) * h3

end Fractions

section Walk

variable {N : ℕ} (u : ℤ → R) (x : Fin N → R)

/-- The support of a step vector. -/
def supp (κ : Fin N → ℕ) : Finset (Fin N) := univ.filter fun j => κ j ≠ 0

/-- `∏_{κ_j > 0} g^{κ_j − 1}` with `g = u 1`: the steps inside one row. -/
def rowPart (κ : Fin N → ℕ) : R := ∏ j ∈ supp κ, u 1 ^ (κ j - 1)

/-- The sum over all walks of `k` steps from `α`, after a step of content `d`. -/
def walk (k : ℕ) (d : ℤ) (α : Fin N → ℕ) : R :=
  ∑ κ ∈ piAntidiag univ k, rowPart u κ * (∏ j ∈ supp κ, u (α j - d)) * alt x (α + κ)

/-- The sum over all walks of `k` steps from `α`; the first step has weight `1`. -/
def walkStart (k : ℕ) (α : Fin N → ℕ) : R :=
  ∑ κ ∈ piAntidiag univ k, rowPart u κ * alt x (α + κ)

theorem supp_zero : supp (0 : Fin N → ℕ) = ∅ := by simp [supp]

theorem walk_zero (d : ℤ) (α : Fin N → ℕ) : walk u x 0 d α = alt x α := by
  simp [walk, rowPart, supp_zero]

theorem supp_comp (κ : Fin N → ℕ) (σ : Equiv.Perm (Fin N)) :
    supp (κ ∘ σ) = (supp κ).map σ.symm.toEmbedding := by
  ext j; simp [supp]

theorem rowPart_comp (κ : Fin N → ℕ) (σ : Equiv.Perm (Fin N)) :
    rowPart u (κ ∘ σ) = rowPart u κ := by
  rw [rowPart, rowPart, supp_comp, prod_map]
  exact prod_congr rfl fun j _ => by simp

theorem comp_mem (k : ℕ) (σ : Equiv.Perm (Fin N)) {κ : Fin N → ℕ} (h : κ ∈ piAntidiag univ k) :
    κ ∘ σ ∈ piAntidiag univ k := by
  rw [mem_piAntidiag] at h ⊢
  exact ⟨(Equiv.sum_comp σ κ).trans h.1, fun _ _ => mem_univ _⟩

/-- An alternant with two equal exponents is `0`. -/
theorem alt_of_tie (α : Fin N → ℕ) {a b : Fin N} (hab : a ≠ b) (h : α a = α b) : alt x α = 0 := by
  rw [alt_eq_sum]
  refine sum_involution (fun σ _ => σ * Equiv.swap a b) (fun σ _ => ?_) (fun σ _ _ => ?_)
    (fun _ _ => mem_univ _) (fun σ _ => ?_)
  · have : ∏ j, x ((σ * Equiv.swap a b) j) ^ α j = ∏ j, x (σ j) ^ α j := by
      rw [← Equiv.prod_comp (Equiv.swap a b)]
      refine prod_congr rfl fun j _ => ?_
      rw [Equiv.Perm.mul_apply, Equiv.swap_apply_self]
      congr 1
      rcases eq_or_ne j a with rfl | hja
      · rw [Equiv.swap_apply_left, h]
      · rcases eq_or_ne j b with rfl | hjb
        · rw [Equiv.swap_apply_right, h]
        · rw [Equiv.swap_apply_of_ne_of_ne hja hjb]
    rw [this, Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hab]
    push_cast
    ring
  · intro h1
    exact hab ((Equiv.swap_eq_one_iff).1 (mul_eq_left.1 h1))
  · show σ * Equiv.swap a b * Equiv.swap a b = σ
    rw [mul_assoc, Equiv.swap_mul_self, mul_one]

/-- Two equal exponents: the sum over walks vanishes. -/
theorem walk_of_tie (k : ℕ) (d : ℤ) (α : Fin N → ℕ) {a b : Fin N} (hab : a ≠ b) (h : α a = α b) :
    walk u x k d α = 0 := by
  have hα : α ∘ Equiv.swap a b = α := by
    funext j
    rcases eq_or_ne j a with rfl | hja
    · rw [Function.comp_apply, Equiv.swap_apply_left, h]
    · rcases eq_or_ne j b with rfl | hjb
      · rw [Function.comp_apply, Equiv.swap_apply_right, h]
      · rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hja hjb]
  refine sum_involution (fun κ _ => κ ∘ Equiv.swap a b) (fun κ _ => ?_) (fun κ _ hne h1 => hne ?_)
    (fun κ hκ => comp_mem k _ hκ) (fun κ _ => ?_)
  · have h1 : ∏ j ∈ supp (κ ∘ Equiv.swap a b), u (α j - d) = ∏ j ∈ supp κ, u (α j - d) := by
      rw [supp_comp, prod_map]
      refine prod_congr rfl fun j _ => ?_
      rw [Equiv.coe_toEmbedding, Equiv.symm_swap, show α (Equiv.swap a b j) = α j from congrFun hα j]
    have h2 : α + κ ∘ Equiv.swap a b = (α + κ) ∘ Equiv.swap a b := by
      conv_lhs => rw [← hα]
      rfl
    rw [rowPart_comp, h1, h2, alt_perm, Equiv.Perm.sign_swap hab]
    push_cast
    ring
  · have : κ a = κ b := by
      have h2 : κ (Equiv.swap a b a) = κ a := congrFun h1 a
      rw [Equiv.swap_apply_left] at h2
      exact h2.symm
    rw [alt_of_tie x (α + κ) hab (by simp [h, this]), mul_zero]
  · funext j
    simp

/-- An alternant times a symmetric weighted sum of monomials. -/
theorem alt_mul_sum (c : (Fin N → ℕ) → R) (hc : ∀ κ (σ : Equiv.Perm (Fin N)), c (κ ∘ σ) = c κ)
    (k : ℕ) (α : Fin N → ℕ) :
    ∑ κ ∈ piAntidiag univ k, c κ * alt x (α + κ) =
      alt x α * ∑ κ ∈ piAntidiag univ k, c κ * ∏ j, x j ^ κ j := by
  simp only [alt_eq_sum, mul_sum, sum_mul]
  rw [sum_comm]
  refine Eq.trans ?_ sum_comm
  refine sum_congr rfl fun σ _ => ?_
  refine sum_bij' (fun κ _ => κ ∘ σ.symm) (fun κ _ => κ ∘ σ) (fun κ h => comp_mem k _ h)
    (fun κ h => comp_mem k _ h) (fun κ _ => by funext j; simp) (fun κ _ => by funext j; simp)
    fun κ _ => ?_
  have h1 : ∏ j, x j ^ (κ ∘ σ.symm) j = ∏ j, x (σ j) ^ κ j := by
    rw [← Equiv.prod_comp σ]
    exact prod_congr rfl fun j _ => by simp
  rw [hc, h1]
  simp only [Pi.add_apply, pow_add, prod_mul_distrib]
  ring

/-- `∑_{|κ| = k} g^{k − ℓ(κ)} x^κ`. -/
def hookSum (k : ℕ) : R := ∑ κ ∈ piAntidiag univ k, rowPart u κ * ∏ j, x j ^ κ j

/-- **The walks from `α` multiply the alternant by a symmetric polynomial.** -/
theorem walkStart_eq (k : ℕ) (α : Fin N → ℕ) :
    walkStart u x k α = alt x α * hookSum u x k :=
  alt_mul_sum x (rowPart u) (rowPart_comp u) k α

/-- Splitting off one box: a composition of `k + 1` with a marked row. -/
theorem sum_split (k : ℕ) (F : Fin N → (Fin N → ℕ) → R) :
    ∑ j, ∑ κ ∈ piAntidiag univ k, F j (Pi.single j 1 + κ) =
      ∑ κ ∈ piAntidiag univ (k + 1), ∑ j ∈ supp κ, F j κ := by
  rw [sum_sigma', sum_sigma']
  refine sum_bij' (fun p _ => ⟨Pi.single p.1 1 + p.2, p.1⟩)
    (fun p _ => ⟨p.2, p.1 - Pi.single p.2 1⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨j, κ⟩ h
    simp only [mem_sigma, mem_univ, true_and, mem_piAntidiag, supp, mem_filter] at h ⊢
    refine ⟨⟨?_, fun _ _ => trivial⟩, by simp⟩
    simp only [Pi.add_apply, sum_add_distrib, h.1, sum_pi_single', mem_univ, if_true]
    omega
  · rintro ⟨κ, j⟩ h
    simp only [mem_sigma, mem_univ, true_and, mem_piAntidiag, supp, mem_filter] at h ⊢
    refine ⟨?_, fun _ _ => trivial⟩
    have h1 : κ = (κ - Pi.single j 1 : Fin N → ℕ) + Pi.single j 1 := by
      funext i
      rcases eq_or_ne i j with rfl | hij
      · simp only [Pi.add_apply, Pi.single_eq_same, Pi.sub_apply]
        have := h.2
        omega
      · simp [Pi.single_eq_of_ne hij]
    have h2 : ∑ i, κ i = ∑ i, (κ - Pi.single j 1 : Fin N → ℕ) i + 1 := by
      conv_lhs => rw [h1]
      simp only [Pi.add_apply, sum_add_distrib, sum_pi_single', mem_univ, if_true]
    have h3 : ∑ i, κ i = k + 1 := h.1.1
    show ∑ i, (κ - Pi.single j 1 : Fin N → ℕ) i = k
    omega
  · rintro ⟨j, κ⟩ _
    simp only [Sigma.mk.injEq, heq_eq_eq, true_and]
    funext i
    simp
  · rintro ⟨κ, j⟩ h
    simp only [mem_sigma, supp, mem_filter, mem_univ, true_and] at h
    simp only [Sigma.mk.injEq, heq_eq_eq, and_true]
    funext i
    rcases eq_or_ne i j with rfl | hij
    · simp only [Pi.add_apply, Pi.single_eq_same, Pi.sub_apply]
      have := h.2
      omega
    · simp [Pi.single_eq_of_ne hij]
  · rintro ⟨j, κ⟩ _
    rfl

/-- The weight of a walk after its first step, which goes to row `j`. -/
theorem weight_step (α κ : Fin N → ℕ) (j : Fin N) :
    rowPart u κ * ∏ i ∈ supp κ, u (((α + Pi.single j 1 : Fin N → ℕ) i : ℕ) - (α j : ℤ)) =
      rowPart u (Pi.single j 1 + κ) *
        ∏ i ∈ (supp (Pi.single j 1 + κ)).erase j, u (α i - (α j : ℤ)) := by
  set κ' := Pi.single j 1 + κ with hκ'
  have hi : ∀ i, i ≠ j → κ' i = κ i := fun i h => by simp [hκ', Pi.single_eq_of_ne h]
  have hj : κ' j = κ j + 1 := by simp [hκ', add_comm]
  have he : (supp κ').erase j = (supp κ).erase j := by
    ext i
    simp only [mem_erase, supp, mem_filter, mem_univ, true_and]
    exact ⟨fun h => ⟨h.1, hi i h.1 ▸ h.2⟩, fun h => ⟨h.1, (hi i h.1).symm ▸ h.2⟩⟩
  have hjs : j ∈ supp κ' := by simp [supp, hj]
  have hp : ∏ i ∈ (supp κ).erase j, u (((α + Pi.single j 1 : Fin N → ℕ) i : ℕ) - (α j : ℤ)) =
      ∏ i ∈ (supp κ).erase j, u (α i - (α j : ℤ)) :=
    prod_congr rfl fun i h => by simp [Pi.single_eq_of_ne (ne_of_mem_erase h)]
  have hr : ∏ i ∈ (supp κ).erase j, u 1 ^ (κ' i - 1) = ∏ i ∈ (supp κ).erase j, u 1 ^ (κ i - 1) :=
    prod_congr rfl fun i h => by rw [hi i (ne_of_mem_erase h)]
  rw [he, rowPart, rowPart, ← mul_prod_erase (supp κ') _ hjs, he, hr, hj, Nat.add_sub_cancel]
  by_cases h0 : κ j = 0
  · have hn : j ∉ supp κ := by simp [supp, h0]
    rw [h0, pow_zero, one_mul, ← hp, erase_eq_of_notMem hn]
  · have hn : j ∈ supp κ := by simp [supp, h0]
    rw [← mul_prod_erase (supp κ) _ hn, ← mul_prod_erase (supp κ) _ hn, hp]
    have e1 : u (((α + Pi.single j 1 : Fin N → ℕ) j : ℕ) - (α j : ℤ)) = u 1 := by
      congr 1; simp
    rw [e1]
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h0
    rw [hm, Nat.succ_sub_one, pow_succ]
    ring

variable {u} (hu : StepWeight u)

include hu

/-- **First step of a walk** after a step of content `d`. -/
theorem walk_succ (k : ℕ) (d : ℤ) (α : Fin N → ℕ) (hα : Function.Injective α)
    (hd : ∀ j, (α j : ℤ) ≠ d) :
    walk u x (k + 1) d α =
      ∑ j, u (α j - d) * walk u x k (α j) (α + Pi.single j 1) := by
  have h := sum_split k fun j κ => u (α j - d) *
    (rowPart u κ * (∏ i ∈ (supp κ).erase j, u (α i - (α j : ℤ))) * alt x (α + κ))
  simp only [walk, mul_sum]
  refine Eq.trans ?_ (h.symm.trans (sum_congr rfl fun j _ => sum_congr rfl fun κ _ => ?_))
  · refine sum_congr rfl fun κ hκ => ?_
    have hne : (supp κ).Nonempty := by
      by_contra h0
      have h1 : ∀ j, κ j = 0 := fun j => by
        by_contra h2
        exact h0 ⟨j, by simp [supp, h2]⟩
      have := (mem_piAntidiag.1 hκ).1
      simp [h1] at this
    rw [← (sum_prod_erase hu (supp κ) hne (fun j => (α j : ℤ))
      (fun a _ b _ h => hα (Int.ofNat.inj h))).2 d fun j _ => hd j, mul_sum, sum_mul]
    exact sum_congr rfl fun j _ => by ring
  · rw [← weight_step, add_assoc]

/-- **First step of a walk** without a previous step. -/
theorem walkStart_succ (k : ℕ) (α : Fin N → ℕ) (hα : Function.Injective α) :
    walkStart u x (k + 1) α = ∑ j, walk u x k (α j) (α + Pi.single j 1) := by
  have h := sum_split k fun j κ =>
    rowPart u κ * (∏ i ∈ (supp κ).erase j, u (α i - (α j : ℤ))) * alt x (α + κ)
  simp only [walkStart, walk]
  refine Eq.trans ?_ (h.symm.trans (sum_congr rfl fun j _ => sum_congr rfl fun κ _ => ?_))
  · refine sum_congr rfl fun κ hκ => ?_
    have hne : (supp κ).Nonempty := by
      by_contra h0
      have h1 : ∀ j, κ j = 0 := fun j => by
        by_contra h2
        exact h0 ⟨j, by simp [supp, h2]⟩
      have := (mem_piAntidiag.1 hκ).1
      simp [h1] at this
    conv_lhs => rw [← mul_one (rowPart u κ), ← (sum_prod_erase hu (supp κ) hne (fun j => (α j : ℤ))
      (fun a _ b _ h => hα (Int.ofNat.inj h))).1, mul_sum, sum_mul]
  · rw [← weight_step, add_assoc]

end Walk

end QOU.Mathlib.AlternantWalk

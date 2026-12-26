import QOU.MathlibExt.FunctionFieldGenus.CoordinateChange
import QOU.MathlibExt.RiemannRoch.Main

/-!
# The Weierstrass gap theorem

Let `p` be a place of degree one of a function field `F / k` of genus `g` in which `k` is
algebraically closed, and `ℓ(n) = dim_k L(n p)`. Then `ℓ(0) = 1`, each step `ℓ(n + 1) - ℓ(n)` is
`0` or `1`, and `ℓ(n) = n + 1 - g` once `n ≥ 2g - 1`. So exactly `g` of the numbers
`1, …, 2g - 1` are gaps (`ℓ(n) = ℓ(n - 1)`), and no larger number is one.

* `gap_count`: the counting, for any sequence with these three properties.
* `pointDiv p n`: the divisor `n p`.
* `finrank_L_pointDiv_zero`, `finrank_L_pointDiv_le_succ`, `finrank_L_pointDiv_succ_le`,
  `finrank_L_pointDiv_large`: the three properties, from Riemann–Roch.
* `card_gaps`, `not_gap_of_large`: **the gap theorem.**
* `weierstrassWeight p`: `Σ gaps - g(g+1)/2`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

section counting

/-- Among `1, …, m` the steps that are not gaps number `ℓ(m) - ℓ(0)`. -/
theorem card_steps (ℓ : ℕ → ℕ) (hmono : ∀ n, ℓ n ≤ ℓ (n + 1)) (hstep : ∀ n, ℓ (n + 1) ≤ ℓ n + 1)
    (m : ℕ) : ((Finset.Icc 1 m).filter fun n => ¬ ℓ n = ℓ (n - 1)).card + ℓ 0 = ℓ m := by
  induction m with
  | zero => simp
  | succ m ih =>
    have e : Finset.Icc 1 (m + 1) = insert (m + 1) (Finset.Icc 1 m) := by
      ext x; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
    rw [e, Finset.filter_insert]
    have hnot : m + 1 ∉ (Finset.Icc 1 m).filter fun n => ¬ ℓ n = ℓ (n - 1) := by simp
    have h1 := hmono m
    have h2 := hstep m
    simp only [Nat.add_sub_cancel]
    split_ifs with h <;> first | omega | (rw [Finset.card_insert_of_notMem hnot]; omega)

/-- **Gap counting.** If `ℓ(0) = 1`, the steps are `0` or `1` and `ℓ(n) = n + 1 - g` for
`n ≥ 2g - 1`, then exactly `g` of `1, …, 2g - 1` are gaps. -/
theorem gap_count (ℓ : ℕ → ℕ) (g : ℕ) (h0 : ℓ 0 = 1) (hmono : ∀ n, ℓ n ≤ ℓ (n + 1))
    (hstep : ∀ n, ℓ (n + 1) ≤ ℓ n + 1) (hlarge : ∀ n : ℕ, 2 * g ≤ n + 1 → (ℓ n : ℤ) = n + 1 - g) :
    ((Finset.Icc 1 (2 * g - 1)).filter fun n => ℓ n = ℓ (n - 1)).card = g := by
  have hs := card_steps ℓ hmono hstep (2 * g - 1)
  have hsplit := Finset.filter_card_add_filter_neg_card_eq_card (s := Finset.Icc 1 (2 * g - 1))
    (fun n => ℓ n = ℓ (n - 1))
  rw [Nat.card_Icc] at hsplit
  rcases Nat.eq_zero_or_pos g with rfl | hg
  · simp
  · have hl := hlarge (2 * g - 1) (by omega)
    push_cast [show 1 ≤ 2 * g by omega] at hl
    rw [h0] at hs
    have : ℓ (2 * g - 1) = g := by omega
    omega

end counting

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

variable (k F) in
/-- The divisor `n p`. -/
noncomputable def pointDiv (p : Place (chart₁ k F) (chart₂ k F)) (n : ℤ) :
    Divisor (chart₁ k F) (chart₂ k F) :=
  divEquiv k F (Finsupp.single p n)

theorem pointDiv_add (p : Place (chart₁ k F) (chart₂ k F)) (a b : ℤ) :
    pointDiv k F p (a + b) = pointDiv k F p a + pointDiv k F p b := by
  rw [pointDiv, pointDiv, pointDiv, Finsupp.single_add, map_add]

theorem pointDiv_zero (p : Place (chart₁ k F) (chart₂ k F)) : pointDiv k F p 0 = 0 := by
  rw [pointDiv, Finsupp.single_zero, map_zero]

theorem pointDiv_mono (p : Place (chart₁ k F) (chart₂ k F)) {a b : ℤ} (h : a ≤ b) :
    pointDiv k F p a ≤ pointDiv k F p b := by
  rw [dcoeff_le]
  intro q
  rw [pointDiv, pointDiv, dcoeff_divEquiv, dcoeff_divEquiv]
  by_cases hq : q = p
  · subst hq; rw [Finsupp.single_eq_same, Finsupp.single_eq_same]; exact h
  · rw [Finsupp.single_eq_of_ne hq, Finsupp.single_eq_of_ne hq]

theorem deg_pointDiv (p : Place (chart₁ k F) (chart₂ k F)) (n : ℤ) :
    deg k (pointDiv k F p n) = n * placeDeg k (chart₁ k F) (chart₂ k F) p :=
  deg_divEquiv_single p n

variable (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
  {p : Place (chart₁ k F) (chart₂ k F)} (hp : placeDeg k (chart₁ k F) (chart₂ k F) p = 1)

include hk in
theorem finrank_L_pointDiv_zero : Module.finrank k (L k F (pointDiv k F p 0)) = 1 := by
  rw [pointDiv_zero]; exact finrank_L_zero k F hk

theorem finrank_L_le_of_le {D D' : Divisor (chart₁ k F) (chart₂ k F)} (h : D ≤ D') :
    Module.finrank k (L k F D) ≤ Module.finrank k (L k F D') := by
  haveI : FiniteDimensional k (L k F D') := (riemann k F D').1
  exact Submodule.finrank_mono (L_mono h)

theorem finrank_L_pointDiv_le_succ (n : ℤ) :
    Module.finrank k (L k F (pointDiv k F p n)) ≤ Module.finrank k (L k F (pointDiv k F p (n + 1))) :=
  finrank_L_le_of_le (pointDiv_mono p (by omega))

include hk hp in
/-- **Steps of at most one.** By Riemann–Roch, `ℓ(D + p) - ℓ(D) = 1 - (ℓ(W - D) - ℓ(W - D - p))`. -/
theorem finrank_L_pointDiv_succ_le (n : ℤ) :
    Module.finrank k (L k F (pointDiv k F p (n + 1))) ≤
      Module.finrank k (L k F (pointDiv k F p n)) + 1 := by
  obtain ⟨W, hRR, -, -⟩ := riemannRoch k F hk
  have h1 := hRR (pointDiv k F p (n + 1))
  have h2 := hRR (pointDiv k F p n)
  have h3 : Module.finrank k (L k F (W - pointDiv k F p (n + 1))) ≤
      Module.finrank k (L k F (W - pointDiv k F p n)) :=
    finrank_L_le_of_le (by
      have h := pointDiv_mono (k := k) (F := F) p (show n ≤ n + 1 by omega)
      exact ⟨sub_le_sub_left h.1 W.1, sub_le_sub_left h.2 W.2⟩)
  rw [deg_pointDiv, hp] at h1 h2
  push_cast at h1 h2
  omega

include hk hp in
/-- **Large multiples.** For `n ≥ 2g - 1`, `ℓ(n p) = n + 1 - g`. -/
theorem finrank_L_pointDiv_large (n : ℤ) (hn : 2 * (genus k F : ℤ) - 1 ≤ n) :
    (Module.finrank k (L k F (pointDiv k F p n)) : ℤ) = n + 1 - genus k F := by
  obtain ⟨W, hRR, hW, -⟩ := riemannRoch k F hk
  have h1 := hRR (pointDiv k F p n)
  have h0 : L k F (W - pointDiv k F p n) = ⊥ := by
    refine L_eq_bot_of_deg_neg _ (riemann k F) ?_
    rw [sub_eq_add_neg, deg_add, deg_neg, deg_pointDiv, hp, hW]
    push_cast; omega
  rw [h0, finrank_bot, deg_pointDiv, hp] at h1
  push_cast at h1
  omega

include hk hp in
/-- **The Weierstrass gap theorem.** At a place of degree one exactly `g` of `1, …, 2g - 1`
are gaps. -/
theorem card_gaps :
    ((Finset.Icc 1 (2 * genus k F - 1)).filter fun n : ℕ =>
      Module.finrank k (L k F (pointDiv k F p n)) =
        Module.finrank k (L k F (pointDiv k F p ((n - 1 : ℕ) : ℤ)))).card = genus k F := by
  refine gap_count (fun n : ℕ => Module.finrank k (L k F (pointDiv k F p n))) _
    (finrank_L_pointDiv_zero hk) (fun n => ?_) (fun n => ?_) (fun n hn => ?_)
  · push_cast; exact finrank_L_pointDiv_le_succ n
  · push_cast; exact finrank_L_pointDiv_succ_le hk hp n
  · exact finrank_L_pointDiv_large hk hp n (by omega)

include hk hp in
/-- No number `n ≥ 2g` is a gap: `ℓ((n + 1) p) = ℓ(n p) + 1` once `n + 1 ≥ 2g`. -/
theorem not_gap_of_large (n : ℕ) (hn : 2 * genus k F ≤ n + 1) :
    Module.finrank k (L k F (pointDiv k F p (n + 1))) =
      Module.finrank k (L k F (pointDiv k F p n)) + 1 := by
  have hn' : (2 * genus k F : ℤ) ≤ n + 1 := by exact_mod_cast hn
  have h1 := finrank_L_pointDiv_large hk hp ((n : ℤ) + 1) (by linarith)
  have h2 := finrank_L_pointDiv_large hk hp (n : ℤ) (by linarith)
  have : (Module.finrank k (L k F (pointDiv k F p (n + 1))) : ℤ) =
      Module.finrank k (L k F (pointDiv k F p n)) + 1 := by
    rw [h1, h2]; ring
  exact_mod_cast this

variable (k F) in
/-- The Weierstrass weight `Σ_{gaps} n - g(g+1)/2` of a place. -/
noncomputable def weierstrassWeight (p : Place (chart₁ k F) (chart₂ k F)) : ℕ :=
  (∑ n ∈ Finset.Icc 1 (2 * genus k F - 1),
    if Module.finrank k (L k F (pointDiv k F p n)) =
        Module.finrank k (L k F (pointDiv k F p ((n - 1 : ℕ) : ℤ))) then n else 0) -
    genus k F * (genus k F + 1) / 2

end RiemannRoch

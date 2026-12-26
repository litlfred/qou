import BraidKnotOctonion.HeckeCharacterTable
import BraidKnotOctonion.JimboCoproductCommute

/-!
# The trace of the Hecke algebra on tensor space (Ram 1991, Theorem 3.8)

`H_{n+1}(q)` acts on `V^{⊗(n+1)}`, `V = R^N`, by the Jimbo braiding (`jimboEnd`), and
`D = diag(x_1, …, x_N)^{⊗(n+1)}` commutes with the action. For every `h`,

`tr(D h) = ∑_{λ ⊢ n+1} χ^λ(h) s_λ(x_1, …, x_N)`.

The base ring is commutative, `q` a unit with the `1 − q^m`, `m ≠ 0`, units; Ram works over `ℂ(q)`.
His generators are `g_i = q σ_i`, and his parameter is `q²`.

* `diagSum`: `∑_c x_{c_0} ⋯ x_{c_{n-1}} w(c_n) h_{cc}` over the colourings `c` of the strands.
* `diagSum_word`: for a product of distinct generators the last strand can be summed out. This
  replaces the weight `w` by `a ↦ x_a ∑_b j(a, b) w(b)` (`step`), `j` the diagonal of the braiding,
  if the last generator occurs, and splits off the factor `∑_b w(b)` if not.
* `sum_step_iterate`: after `k` steps the weight has the sum `q̃_{k+1}(x)`.
* `trace_diag_word`: so `tr(D σ_S) = ∏_i q̃_{μ_i}(x)`, Ram's Theorem 4.2 with 4.13(a).
* `trace_diag_eq`: the theorem. Both sides are trace functions, and they agree on the words of the
  Frobenius formula, which determine a trace function (`trace_ext`).

-- Ref: [ram1991-frobenius-formula] A. Ram, *A Frobenius formula for the characters of the Hecke
-- algebras*, Invent. Math. 106 (1991), Thm. 3.8, 4.2, 4.13.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeTensorFrobenius

open Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeDeltaQ QOU.SchurWeyl.HeckeInclusion
open QOU.Mathlib.RSSYTSchur QOU.Mathlib.AlternantWalk QOU.Braiding.JimboCoproduct
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {R : Type*} [CommRing R] {q qi : R} {n N : ℕ}

/-! ## The polynomials `q̃_r` one letter at a time -/

/-- `w ↦ (a ↦ x_a ∑_b j(a, b) w(b))`, `j` the diagonal of the braiding. -/
def step (q qi : R) (x : Fin N → R) (w : Fin N → R) (a : Fin N) : R :=
  x a * ∑ b, jimboDiag q qi a b * w b

/-- The term of `κ` in `q̃_r`. -/
def term (q qi : R) (x : Fin N → R) (r : ℕ) (κ : Fin N → ℕ) : R :=
  q ^ (r - (supp κ).card) * (q - qi) ^ ((supp κ).card - 1) * ∏ j, x j ^ κ j

/-- The compositions of `r` with the first nonzero entry at `a`. -/
def first (r : ℕ) (a : Fin N) : Finset (Fin N → ℕ) :=
  (piAntidiag univ r).filter fun κ => κ a ≠ 0 ∧ ∀ j < a, κ j = 0

theorem mem_first {r : ℕ} {a : Fin N} {κ : Fin N → ℕ} :
    κ ∈ first r a ↔ ∑ j, κ j = r ∧ κ a ≠ 0 ∧ ∀ j < a, κ j = 0 := by
  simp [first, mem_piAntidiag]

theorem exists_first {r : ℕ} (hr : r ≠ 0) {κ : Fin N → ℕ} (h : ∑ j, κ j = r) :
    ∃ a, κ a ≠ 0 ∧ ∀ j < a, κ j = 0 := by
  have hne : (supp κ).Nonempty := by
    by_contra hc
    refine hr (h ▸ sum_eq_zero fun j _ => ?_)
    by_contra hj
    exact hc ⟨j, by simpa [supp] using hj⟩
  refine ⟨(supp κ).min' hne, ?_, fun j hj => ?_⟩
  · simpa [supp] using (supp κ).min'_mem hne
  · by_contra hc
    exact absurd ((supp κ).min'_le j (by simpa [supp] using hc)) (not_le.2 hj)

theorem first_unique {r s : ℕ} {a b : Fin N} {κ : Fin N → ℕ} (h : κ ∈ first r a)
    (h' : κ ∈ first s b) : a = b := by
  obtain ⟨-, h1, h2⟩ := mem_first.1 h
  obtain ⟨-, h3, h4⟩ := mem_first.1 h'
  rcases lt_trichotomy a b with hab | hab | hab
  · exact absurd (h4 a hab) h1
  · exact hab
  · exact absurd (h2 b hab) h3

theorem sum_first (f : (Fin N → ℕ) → R) {r : ℕ} (hr : r ≠ 0) :
    ∑ a, ∑ κ ∈ first r a, f κ = ∑ κ ∈ piAntidiag univ r, f κ := by
  rw [← sum_biUnion fun a _ b _ hab => disjoint_left.2 fun κ h h' => hab (first_unique h h')]
  refine sum_congr (ext fun κ => ?_) fun _ _ => rfl
  simp only [mem_biUnion, mem_univ, true_and, mem_first, mem_piAntidiag]
  constructor
  · rintro ⟨a, h, -⟩
    exact ⟨h, fun _ _ => trivial⟩
  · rintro ⟨h, -⟩
    obtain ⟨a, ha⟩ := exists_first hr h
    exact ⟨a, h, ha⟩

/-- One more letter `a` in front of a composition whose first nonzero entry is at `b ≥ a`. -/
theorem term_add_single (x : Fin N → R) {r : ℕ} {a b : Fin N} (hab : a ≤ b) {κ : Fin N → ℕ}
    (h : κ ∈ first (r + 1) b) :
    term q qi x (r + 2) (κ + Pi.single a 1) =
      x a * (jimboDiag q qi a b * term q qi x (r + 1) κ) := by
  obtain ⟨h1, h2, h3⟩ := mem_first.1 h
  have hx : ∏ j, x j ^ (κ + Pi.single a 1 : Fin N → ℕ) j = x a * ∏ j, x j ^ κ j := by
    simp only [Pi.add_apply, pow_add, prod_mul_distrib]
    rw [mul_comm, prod_eq_single a (fun j _ hj => by simp [hj]) (by simp)]
    simp
  have hc : (supp κ).card ≤ r + 1 := by
    rw [← h1, card_eq_sum_ones]
    refine (sum_le_sum fun j hj => ?_).trans (sum_le_univ_sum_of_nonneg fun _ => Nat.zero_le _)
    exact Nat.one_le_iff_ne_zero.2 (by simpa [supp] using hj)
  have hpos : 0 < (supp κ).card := card_pos.2 ⟨b, by simpa [supp] using h2⟩
  rcases hab.eq_or_lt with rfl | hlt
  · have hs : supp (κ + Pi.single a 1) = supp κ := by
      ext j
      by_cases hj : j = a
      · subst hj; simp [supp, h2]
      · simp [supp, hj]
    rw [term, hs, hx, jimboDiag_self, term,
      show r + 2 - (supp κ).card = r + 1 - (supp κ).card + 1 by omega, pow_succ]
    ring
  · have ha : a ∉ supp κ := by simp [supp, h3 a hlt]
    have hs : supp (κ + Pi.single a 1) = insert a (supp κ) := by
      ext j
      by_cases hj : j = a
      · subst hj; simp [supp]
      · simp [supp, hj]
    rw [term, hs, card_insert_of_notMem ha, hx, jimboDiag_of_lt q qi hlt, term,
      show r + 2 - ((supp κ).card + 1) = r + 1 - (supp κ).card by omega,
      show (supp κ).card + 1 - 1 = (supp κ).card - 1 + 1 by omega, pow_succ]
    ring

theorem sum_first_succ (x : Fin N → R) (r : ℕ) (a : Fin N) :
    ∑ κ ∈ first (r + 2) a, term q qi x (r + 2) κ =
      x a * ∑ b, jimboDiag q qi a b * ∑ κ ∈ first (r + 1) b, term q qi x (r + 1) κ := by
  have h1 : ∀ b, x a * (jimboDiag q qi a b * ∑ κ ∈ first (r + 1) b, term q qi x (r + 1) κ) =
      ∑ κ ∈ first (r + 1) b,
        if a ≤ b then term q qi x (r + 2) (κ + Pi.single a 1) else 0 := fun b => by
    rw [mul_sum, mul_sum]
    refine sum_congr rfl fun κ hκ => ?_
    split_ifs with hab
    · rw [term_add_single x hab hκ]
    · rw [jimboDiag_of_gt q qi (not_le.1 hab)]; ring
  rw [mul_sum, sum_congr rfl fun b _ => h1 b, sum_sigma']
  symm
  refine sum_bij_ne_zero (fun p _ _ => p.2 + Pi.single a 1) (fun p hp h => ?_)
    (fun p hp h p' hp' h' e => ?_) (fun κ hκ h => ?_) (fun p hp h => ?_)
  · have hab : a ≤ p.1 := by by_contra hc; exact h (if_neg hc)
    obtain ⟨h1, h2, h3⟩ := mem_first.1 (mem_sigma.1 hp).2
    refine mem_first.2 ⟨by simp [sum_add_distrib, h1], by simp, fun j hj => ?_⟩
    simp [h3 j (hj.trans_le hab), hj.ne]
  · have e2 : p.2 = p'.2 := add_right_cancel e
    have h1 := (mem_sigma.1 hp).2
    have h2 := (mem_sigma.1 hp').2
    rw [← e2] at h2
    exact Sigma.ext (first_unique h1 h2) (heq_of_eq e2)
  · obtain ⟨h1, h2, h3⟩ := mem_first.1 hκ
    have hle : Pi.single a 1 ≤ κ := fun j => by
      by_cases hj : j = a
      · subst hj; simpa using Nat.one_le_iff_ne_zero.2 h2
      · simp [hj]
    have e : κ - Pi.single a 1 + Pi.single a 1 = κ :=
      funext fun j => Nat.sub_add_cancel (hle j)
    have hs : ∑ j, (κ - Pi.single a 1 : Fin N → ℕ) j = r + 1 := by
      have := congrArg (fun κ : Fin N → ℕ => ∑ j, κ j) e
      simp only [Pi.add_apply, sum_add_distrib, h1] at this
      simpa using this
    obtain ⟨b, hb⟩ := exists_first (Nat.succ_ne_zero r) hs
    have hab : a ≤ b := by
      by_contra hc
      have hba : b ≠ a := (not_le.1 hc).ne
      refine hb.1 ?_
      simp [h3 b (not_le.1 hc)]
    refine ⟨⟨b, κ - Pi.single a 1⟩, mem_sigma.2 ⟨mem_univ _, mem_first.2 ⟨hs, hb⟩⟩, ?_, e⟩
    rw [if_pos hab, e]; exact h
  · exact if_pos (by by_contra hc; exact h (if_neg hc))

theorem step_iterate (x : Fin N → R) (k : ℕ) (a : Fin N) :
    ((step q qi x)^[k] x) a = ∑ κ ∈ first (k + 1) a, term q qi x (k + 1) κ := by
  induction k generalizing a with
  | zero =>
    have h : first 1 a = {Pi.single a 1} := by
      ext κ
      rw [mem_first, mem_singleton]
      constructor
      · rintro ⟨h1, h2, h3⟩
        have h4 := add_sum_erase univ κ (mem_univ a)
        have h5 : ∑ j ∈ univ.erase a, κ j = 0 := by omega
        funext j
        by_cases hj : j = a
        · subst hj; simp; omega
        · simpa [hj] using (sum_eq_zero_iff.1 h5) j (mem_erase.2 ⟨hj, mem_univ _⟩)
      · rintro rfl
        exact ⟨by simp, by simp, fun j hj => by simp [hj.ne]⟩
    have hs : supp (Pi.single a 1 : Fin N → ℕ) = {a} := by
      ext j; by_cases hj : j = a <;> simp [supp, hj]
    rw [Function.iterate_zero, id, h, sum_singleton, term, hs, card_singleton,
      prod_eq_single a (fun j _ hj => by simp [hj]) (by simp)]
    simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', step, sum_first_succ]
    simp only [ih]

/-- After `k` steps the weight `x` has the sum `q̃_{k+1}(x)`. -/
theorem sum_step_iterate (x : Fin N → R) (k : ℕ) :
    ∑ a, ((step q qi x)^[k] x) a = ramPoly q qi (k + 1) x := by
  simp only [step_iterate]
  exact sum_first _ (Nat.succ_ne_zero k)

/-! ## Summing out the last strand -/

/-- The vector of the colouring `c`. -/
abbrev vec (c : ColorConfig n N) : Vec R n N := Pi.single c 1

/-- `∑_c x_{c_0} ⋯ x_{c_{n-1}} w(c_n) h_{cc}`. -/
noncomputable def diagSum (hqi : q * qi = 1) (x w : Fin N → R) (h : Hecke R q qi n) : R :=
  ∑ c : ColorConfig n N, (∏ i : Fin n, x (c i.castSucc)) * w (c (Fin.last n)) *
    jimboEnd hqi h (vec c) c

/-- The algebra of the first strands acts on the first strands. -/
theorem jimboEnd_incl (hqi : q * qi = 1) (h : Hecke R q qi n) (v : Vec R (n + 1) N)
    (c : ColorConfig n N) (a : Fin N) :
    jimboEnd hqi (heckeIncl R q qi n h) v (Fin.snoc c a : Fin (n + 2) → Fin N) =
      jimboEnd hqi h (fun c' => v (Fin.snoc c' a : Fin (n + 2) → Fin N)) c := by
  have hx : h ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi n)) := by
    rw [adjoin_range_σ_eq_top R q qi n]; trivial
  induction hx using Algebra.adjoin_induction generalizing v c with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    have hs : swapAt i.castSucc (Fin.snoc c a : Fin (n + 2) → Fin N) = Fin.snoc (swapAt i c) a := by
      funext m
      refine Fin.lastCases ?_ (fun m => ?_) m
      · rw [swapAt_apply, Fin.snoc_last, Equiv.swap_apply_of_ne_of_ne, Fin.snoc_last]
        · exact (Fin.castSucc_lt_last _).ne'
        · rw [Fin.succ_castSucc]; exact (Fin.castSucc_lt_last _).ne'
      · rw [swapAt_apply, Fin.snoc_castSucc, swapAt_apply, Fin.succ_castSucc,
          ← (Fin.castSucc_injective _).map_swap, Fin.snoc_castSucc]
    rw [heckeIncl_σ, jimboEnd_σ, jimboEnd_σ]
    change braidOp q qi i.castSucc v (Fin.snoc c a) =
      braidOp q qi i (fun c' => v (Fin.snoc c' a : Fin (n + 2) → Fin N)) c
    simp only [braidOp, hs, Fin.succ_castSucc, Fin.snoc_castSucc]
  | algebraMap r => simp only [AlgHom.commutes, Module.algebraMap_end_apply, Pi.smul_apply]
  | add y z _ _ hy hz =>
    simp only [map_add, LinearMap.add_apply, Pi.add_apply, hy, hz]
  | mul y z _ _ hy hz =>
    simp only [map_mul, Module.End.mul_apply, hy, hz]

theorem vec_snoc (c c' : ColorConfig n N) (a b : Fin N) :
    vec (R := R) (n := n + 1) (Fin.snoc c a) (Fin.snoc c' b) = if a = b then vec c c' else 0 := by
  simp only [vec, Pi.single_apply]
  by_cases hab : a = b
  · subst hab
    simp only [if_true]
    exact if_congr ⟨fun h => (Fin.snoc_injective2 h).1, fun h => by rw [h]⟩ rfl rfl
  · rw [if_neg hab, if_neg fun h => hab (Fin.snoc_injective2 h).2.symm]

/-- The diagonal entry of an element of the first strands. -/
theorem incl_vec (hqi : q * qi = 1) (h : Hecke R q qi n) (c c' : ColorConfig n N) (a b : Fin N) :
    jimboEnd hqi (heckeIncl R q qi n h) (vec (n := n + 1) (Fin.snoc c a)) (Fin.snoc c' b) =
      if a = b then jimboEnd hqi h (vec c) c' else 0 := by
  rw [jimboEnd_incl]
  simp only [vec_snoc]
  split_ifs
  · rfl
  · exact congrFun (map_zero (jimboEnd hqi h)) c'

theorem swapAt_last (c : ColorConfig n N) (a : Fin N) :
    swapAt (Fin.last n) (Fin.snoc c a : Fin (n + 2) → Fin N) =
      Fin.snoc (Function.update c (Fin.last n) a) (c (Fin.last n)) := by
  funext m
  refine Fin.lastCases ?_ (fun m => ?_) m
  · rw [swapAt_apply, ← Fin.succ_last, Equiv.swap_apply_right, Fin.succ_last, Fin.snoc_castSucc,
      Fin.snoc_last]
  · rw [swapAt_apply, Fin.snoc_castSucc]
    by_cases hm : m = Fin.last n
    · subst hm
      rw [Equiv.swap_apply_left, Fin.succ_last, Fin.snoc_last, Function.update_self]
    · rw [Equiv.swap_apply_of_ne_of_ne, Fin.snoc_castSucc, Function.update_of_ne hm]
      · exact fun e => hm (Fin.castSucc_injective _ e)
      · rw [Fin.succ_last]; exact (Fin.castSucc_lt_last _).ne

/-- The diagonal entry when the last generator is on the left. -/
theorem left_vec (hqi : q * qi = 1) (h : Hecke R q qi n) (c : ColorConfig n N) (a : Fin N) :
    jimboEnd hqi (Hecke.σ R q qi (n + 1) (Fin.last n) * heckeIncl R q qi n h)
        (vec (n := n + 1) (Fin.snoc c a)) (Fin.snoc c a) =
      jimboDiag q qi (c (Fin.last n)) a * jimboEnd hqi h (vec c) c := by
  rw [map_mul, Module.End.mul_apply, jimboEnd_σ]
  change braidOp q qi (Fin.last n) _ _ = _
  rw [braidOp, swapAt_last, incl_vec, incl_vec, if_pos rfl, Fin.snoc_castSucc, Fin.succ_last,
    Fin.snoc_last]
  by_cases hc : c (Fin.last n) = a
  · rw [if_pos hc, add_zero]
  · rw [if_neg hc, if_neg (Ne.symm hc), add_zero]

/-- The diagonal entry when the last generator is on the right. -/
theorem right_vec (hqi : q * qi = 1) (h : Hecke R q qi n) (c : ColorConfig n N) (a : Fin N) :
    jimboEnd hqi (heckeIncl R q qi n h * Hecke.σ R q qi (n + 1) (Fin.last n))
        (vec (n := n + 1) (Fin.snoc c a)) (Fin.snoc c a) =
      jimboDiag q qi (c (Fin.last n)) a * jimboEnd hqi h (vec c) c := by
  rw [map_mul, Module.End.mul_apply, jimboEnd_σ, jimboEnd_incl]
  have e : (fun c' => braidOpₗ q qi (Fin.last n) (vec (R := R) (n := n + 1) (Fin.snoc c a))
      (Fin.snoc c' a : Fin (n + 2) → Fin N)) = jimboDiag q qi (c (Fin.last n)) a • vec c := by
    funext c'
    change braidOp q qi (Fin.last n) _ _ = _
    rw [braidOp, swapAt_last, vec_snoc, vec_snoc, if_pos rfl, Fin.snoc_castSucc, Fin.succ_last,
      Fin.snoc_last, Pi.smul_apply, smul_eq_mul]
    have h2 : (if c' (Fin.last n) = a then (0 : R) else if a = c' (Fin.last n) then
        vec c (Function.update c' (Fin.last n) a) else 0) = 0 := by
      split_ifs with h1 h2
      · rfl
      · exact absurd h2.symm h1
      · rfl
    rw [h2, add_zero]
    by_cases hc : c' = c
    · rw [hc]
    · simp [vec, hc]
  rw [e, map_smul, Pi.smul_apply, smul_eq_mul]

theorem sum_snoc (f : ColorConfig (n + 1) N → R) :
    ∑ c, f c = ∑ c : ColorConfig n N, ∑ a, f (Fin.snoc c a : Fin (n + 2) → Fin N) := by
  rw [← (Fin.snocEquiv fun _ : Fin (n + 2) => Fin N).sum_comp, Fintype.sum_prod_type, sum_comm]
  rfl

theorem diagSum_incl (hqi : q * qi = 1) (x w : Fin N → R) (h : Hecke R q qi n) :
    diagSum hqi x w (heckeIncl R q qi n h) = diagSum hqi x x h * ∑ a, w a := by
  rw [diagSum, diagSum, sum_snoc, sum_mul]
  refine sum_congr rfl fun c _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun a _ => ?_
  rw [incl_vec, if_pos rfl, Fin.snoc_last, Fin.prod_univ_castSucc]
  simp only [Fin.snoc_castSucc]
  ring

theorem diagSum_gen (hqi : q * qi = 1) (x w : Fin N → R) (h : Hecke R q qi n)
    (y : Hecke R q qi (n + 1)) (hy : ∀ (c : ColorConfig n N) (a : Fin N),
      jimboEnd hqi y (vec (n := n + 1) (Fin.snoc c a)) (Fin.snoc c a) =
        jimboDiag q qi (c (Fin.last n)) a * jimboEnd hqi h (vec c) c) :
    diagSum hqi x w y = diagSum hqi x (step q qi x w) h := by
  rw [diagSum, diagSum, sum_snoc]
  refine sum_congr rfl fun c _ => ?_
  rw [step, mul_sum, mul_sum, sum_mul]
  refine sum_congr rfl fun a _ => ?_
  rw [hy, Fin.snoc_last, Fin.prod_univ_castSucc]
  simp only [Fin.snoc_castSucc]
  ring

/-- **The trace on a product of distinct generators**, with `k` more generators in the last run. -/
theorem diagSum_word (hqi : q * qi = 1) (x : Fin N → R) (left b : ℕ → Bool) (n k : ℕ) :
    diagSum hqi x ((step q qi x)^[k] x) (word q qi left b n) = runProd q qi x b n k := by
  induction n generalizing k with
  | zero =>
    rw [word, runProd, ← sum_step_iterate, diagSum,
      ← (Equiv.funUnique (Fin 1) (Fin N)).symm.sum_comp]
    refine sum_congr rfl fun a _ => ?_
    rw [map_one, Module.End.one_apply]
    simp [vec]
  | succ n ih =>
    rw [word, runProd]
    cases hb : b n with
    | false =>
      have e : (if left n then nextGen qi n false * heckeIncl R q qi n (word q qi left b n)
          else heckeIncl R q qi n (word q qi left b n) * nextGen qi n false) =
          heckeIncl R q qi n (word q qi left b n) := by
        split_ifs <;> simp [nextGen]
      rw [e, diagSum_incl, sum_step_iterate, if_neg (by simp)]
      exact congrArg (· * _) (ih 0)
    | true =>
      rw [if_pos rfl, ← ih, Function.iterate_succ_apply']
      refine diagSum_gen hqi x _ _ _ fun c a => ?_
      split_ifs
      · exact left_vec hqi _ c a
      · exact right_vec hqi _ c a

/-! ## The theorem -/

theorem trace_eq_diagSum (hqi : q * qi = 1) (x : Fin N → R) (h : Hecke R q qi n) :
    LinearMap.trace R (Vec R n N) (diagOpₗ x * jimboEnd hqi h) = diagSum hqi x x h := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R _)]
  refine sum_congr rfl fun c _ => ?_
  change LinearMap.toMatrix _ _ _ c c = _
  rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr, Module.End.mul_apply]
  change (∏ m, x (c m)) * _ = _
  rw [Fin.prod_univ_castSucc]

theorem commute_diag (hqi : q * qi = 1) (x : Fin N → R) (h : Hecke R q qi n) :
    Commute (jimboEnd hqi h) (diagOpₗ x) :=
  jimboEnd_commute hqi _ (fun k => LinearMap.ext fun w => braidOp_diagOp x k w) h

/-- **The trace of `D` times a product of generators** (Ram 1991, Theorems 4.2 and 4.13(a)): on
blocks with `m_1, …, m_ℓ` consecutive generators, `tr(D γ_μ) = ∏_i q̃_{μ_i}(x)`, `μ_i = m_i + 1`. -/
theorem trace_diag_word (hqi : q * qi = 1) (x : Fin N → R) (left : ℕ → Bool) (l : List ℕ)
    (hl : size l = n + 1) :
    LinearMap.trace R (Vec R n N) (diagOpₗ x * jimboEnd hqi (word q qi left (bits l) n)) =
      (l.map fun m => ramPoly q qi (m + 1) x).prod := by
  rw [trace_eq_diagSum, ← runProd_blocks x q qi l n hl]
  exact diagSum_word hqi x left (bits l) n 0

/-- **Ram 1991, Theorem 3.8.** Let `H_{n+1}(q)` act on `V^{⊗(n+1)}`, `V = R^N`, by the Jimbo
braiding, and let `D = diag(x_1, …, x_N)^{⊗(n+1)}`. For every `h` in `H_{n+1}(q)`,
`tr(D h) = ∑_{λ ⊢ n+1} χ^λ(h) s_λ(x_1, …, x_N)`.
Ref: [ram1991-frobenius-formula] Theorem 3.8.
Cited result: ram1991-frobenius-formula#theorem:3.8 -/
theorem trace_diag_eq (hqi : q * qi = 1) (hq : GenericUnits q) (x : Fin N → R)
    (h : Hecke R q qi n) :
    LinearMap.trace R (Vec R n N) (diagOpₗ x * jimboEnd hqi h) =
      ∑ lam : Nat.Partition (n + 1), character qi hqi hq n (partitionShape_card_succ lam) h *
        bsum (partitionShape lam) N x := by
  let τ : Hecke R q qi n →ₗ[R] R := LinearMap.trace R (Vec R n N) ∘ₗ
    LinearMap.mulLeft R (diagOpₗ x) ∘ₗ (jimboEnd hqi).toLinearMap
  let τ' : Hecke R q qi n →ₗ[R] R :=
    Fintype.linearCombination R (fun lam => bsum (partitionShape lam) N x) ∘ₗ deltaQ qi hqi hq n
  have e : τ = τ' := by
    refine trace_ext qi hqi hq n (fun a b => ?_) (fun a b => ?_) fun μ => ?_
    · change LinearMap.trace R _ (diagOpₗ x * jimboEnd hqi (a * b)) =
        LinearMap.trace R _ (diagOpₗ x * jimboEnd hqi (b * a))
      rw [map_mul (jimboEnd hqi), map_mul (jimboEnd hqi), ← mul_assoc, LinearMap.trace_mul_comm,
        ← mul_assoc, (commute_diag hqi x b).eq, mul_assoc]
    · change Fintype.linearCombination R _ (deltaQ qi hqi hq n (a * b)) =
        Fintype.linearCombination R _ (deltaQ qi hqi hq n (b * a))
      rw [deltaQ_mul_comm]
    · refine (trace_diag_word hqi x _ _ (size_blockList μ)).trans ?_
      rw [← deltaQ_frobenius qi hqi hq n (fun _ => false) _ (size_blockList μ) x]
      rfl
  exact LinearMap.congr_fun e h

end QOU.SchurWeyl.HeckeTensorFrobenius

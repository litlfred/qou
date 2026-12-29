import QOU.StandardModel.TorusPlaquetteCharge

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The terms of the plaquette charge are orthogonal without a weight (S6, `qou-f2xg`)

The charge is a sum of `3 L⁴` terms, one for each site `y` and each way `n` of splitting the four
directions into two planes. A term contains eight links: `(y, i)` and `(y + e (σ i), i)`, where
`σ` swaps the two directions of each plane. For `L ≥ 2`:

* two different terms never contain the same eight links. If the sites differ, `y = y' + e (σ' i)`
  can hold for one `i` only, so one of the links at `y` is missing from the other term. If the
  sites agree, the splittings differ, and the link `(y + e 0, n + 1)` is missing from the other;
* a term is linear in each of its links, so its average over the moves of one link vanishes
  (`sum_termAt`), and so does the average of its product with a term that does not contain that
  link (`sum_termAt_mul`);
* the average of the square, over two links in turn, is `(1 / 24) (16 / 3) = 2 / 9`
  (`sum_termAt_sq`, `sum_hs_skew_magnetic`).

So the mean of `charge²` for an invariant mean is `3 L⁴ (2 / 9) = (2 / 3) L⁴`.
-/

namespace QOU.StandardModel.TorusPlaquetteCharge

open Finset UnitaryDesign

variable {L : ℕ} {G : Type*} [Group G] {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]
  [StarModule ℂ A] (t : Trace A) (ρ : G →* A)

/-- The term of the charge at the site `p.1`, for the splitting `p.2`. -/
noncomputable def termAt (p : Site L × Fin 3) (U : Link L → G) : ℝ :=
  term t ρ (pl U (p.1, p.2, true)) (pl U (p.1, p.2, false)) p.2

theorem charge_eq_sum [NeZero L] (U : Link L → G) : charge t ρ U = ∑ p, termAt t ρ p U := by
  rw [charge, Fintype.sum_prod_type]; rfl

/-- The partner of a direction in its plane. -/
def partner (n : Fin 3) : Fin 4 → Fin 4 := ![![1, 0, 3, 2], ![2, 3, 0, 1], ![3, 2, 1, 0]] n

/-- The first direction of the plane that does not contain `0`. -/
def mag (n : Fin 3) : Fin 4 := ![2, 1, 1] n

variable (U : Link L → G)

theorem e_ne_zero (hL : 1 < L) (i : Fin 4) : e L i ≠ 0 := fun h => by
  haveI : Fact (1 < L) := ⟨hL⟩
  have := congrFun h i
  simp [e] at this

theorem e_injective (hL : 1 < L) {i j : Fin 4} (h : e L i = e L j) : i = j := by
  haveI : Fact (1 < L) := ⟨hL⟩
  by_contra hij
  have := congrFun h i
  simp [e, Pi.single_eq_of_ne hij] at this

theorem add_e_ne (hL : 1 < L) (y : Site L) (i : Fin 4) : y + e L i ≠ y := fun h =>
  e_ne_zero hL i (add_eq_left.1 h)

/-- A link outside the eight links of a term does not change its plaquettes. -/
theorem pl_avoid {l : Link L} {p : Site L × Fin 3} (h1 : ∀ i, (p.1, i) ≠ l)
    (h2 : ∀ i, (p.1 + e L (partner p.2 i), i) ≠ l) (a : G) (b : Bool) :
    pl (moveOne l a U) (p.1, p.2, b) = pl U (p.1, p.2, b) := by
  obtain ⟨y, n⟩ := p
  have key : ∀ i j, partner n i = j → partner n j = i →
      plaq (moveOne l a U) y i j = plaq U y i j := fun i j hi hj => by
    have a1 := h2 i; have a2 := h2 j
    rw [hi] at a1; rw [hj] at a2
    rw [plaq, plaq, moveOne_ne U a (h1 i), moveOne_ne U a a2, moveOne_ne U a a1,
      moveOne_ne U a (h1 j)]
  cases b
  · match n with
    | 0 => exact key 2 3 rfl rfl
    | 1 => exact key 1 3 rfl rfl
    | 2 => exact key 1 2 rfl rfl
  · match n with
    | 0 => exact key 0 1 rfl rfl
    | 1 => exact key 0 2 rfl rfl
    | 2 => exact key 0 3 rfl rfl

theorem termAt_avoid {l : Link L} {p : Site L × Fin 3} (h1 : ∀ i, (p.1, i) ≠ l)
    (h2 : ∀ i, (p.1 + e L (partner p.2 i), i) ≠ l) (a : G) :
    termAt t ρ p (moveOne l a U) = termAt t ρ p U := by
  rw [termAt, termAt, pl_avoid U h1 h2, pl_avoid U h1 h2]

/-- A plaquette in the plane `(i, j)` does not change with a link in another direction. -/
theorem plaq_dir {i j k : Fin 4} (hi : i ≠ k) (hj : j ≠ k) (y z : Site L) (a : G) :
    plaq (moveOne (z, k) a U) y i j = plaq U y i j := by
  have h : ∀ (w : Site L) (m : Fin 4), m ≠ k → moveOne (z, k) a U (w, m) = U (w, m) :=
    fun w m hm => moveOne_ne U a fun h => hm (congrArg Prod.snd h)
  rw [plaq, plaq, h _ _ hi, h _ _ hj, h _ _ hi, h _ _ hj]

/-- The first link of a plaquette. -/
theorem plaq_first (hL : 1 < L) {i j : Fin 4} (hij : j ≠ i) (y : Site L) (a : G) :
    plaq (moveOne (y, i) a U) y i j = a * plaq U y i j := by
  have h : ∀ w : Site L, moveOne (y, i) a U (w, j) = U (w, j) :=
    fun w => moveOne_ne U a fun h => hij (congrArg Prod.snd h)
  rw [plaq, plaq, h, h, moveOne_self, moveOne_ne U a fun h => add_e_ne hL y j (congrArg Prod.fst h)]
  simp only [mul_assoc]

/-- The second link of a plaquette. -/
theorem plaq_second (hL : 1 < L) {i j : Fin 4} (hij : i ≠ j) (y : Site L) (a : G) :
    plaq (moveOne (y + e L i, j) a U) y i j = U (y, i) * a * ((U (y, i))⁻¹ * plaq U y i j) := by
  have h : ∀ w : Site L, moveOne (y + e L i, j) a U (w, i) = U (w, i) :=
    fun w => moveOne_ne U a fun h => hij (congrArg Prod.snd h)
  rw [plaq, plaq, h, h, moveOne_self,
    moveOne_ne U a fun h => add_e_ne hL y i (congrArg Prod.fst h).symm]
  simp only [mul_assoc, inv_mul_cancel_left]

theorem mag_facts : ∀ n : Fin 3, mag n ≠ 0 ∧ n.succ ≠ mag n ∧ ![3, 3, 2] n ≠ mag n ∧
    (![3, 3, 2] n : Fin 4) ≠ 0 ∧ (![3, 3, 2] n : Fin 4) ≠ n.succ := by decide

theorem partner_facts : ∀ n : Fin 3, partner n 0 = n.succ ∧ partner n (mag n) ≠ partner n 0 := by
  decide

theorem partner_succ : ∀ m n : Fin 3, n ≠ m → partner m n.succ ≠ 0 := by decide

theorem pl_true (V : Link L → G) (y : Site L) (n : Fin 3) :
    pl V (y, n, true) = plaq V y 0 n.succ := rfl

theorem pl_mag (V : Link L → G) (y : Site L) (n : Fin 3) :
    pl V (y, n, false) = plaq V y (mag n) (![3, 3, 2] n) := rfl

/-- For two different terms, one of three links of the first is not in the second. -/
theorem exists_avoid (hL : 1 < L) {p q : Site L × Fin 3} (hpq : p ≠ q) :
    ∃ l ∈ ({(p.1, 0), (p.1, mag p.2), (p.1 + e L 0, p.2.succ)} : Set (Link L)),
      (∀ i, (q.1, i) ≠ l) ∧ ∀ i, (q.1 + e L (partner q.2 i), i) ≠ l := by
  by_cases hy : q.1 = p.1
  · have hn : p.2 ≠ q.2 := fun h => hpq (Prod.ext hy.symm h)
    refine ⟨_, Or.inr (Or.inr rfl), fun i h => ?_, fun i h => ?_⟩
    · exact add_e_ne hL p.1 0 ((congrArg Prod.fst h).symm.trans hy)
    · have h1 := congrArg Prod.fst h
      have h2 : i = p.2.succ := congrArg Prod.snd h
      change q.1 + _ = p.1 + _ at h1
      rw [hy, h2] at h1
      exact partner_succ q.2 p.2 hn (e_injective hL (add_left_cancel h1))
  · by_cases h0 : q.1 + e L (partner q.2 0) = p.1
    · refine ⟨_, Or.inr (Or.inl rfl), fun i h => hy (Prod.ext_iff.1 h).1, fun i h => ?_⟩
      have h1 : q.1 + e L (partner q.2 i) = p.1 := congrArg Prod.fst h
      have h2 : i = mag p.2 := congrArg Prod.snd h
      rw [h2, ← h0] at h1
      have h3 := e_injective hL (add_left_cancel h1)
      revert h3
      generalize q.2 = m; generalize p.2 = n
      revert m n; decide
    · refine ⟨_, Or.inl rfl, fun i h => hy (Prod.ext_iff.1 h).1, fun i h => h0 ?_⟩
      have h2 : i = 0 := congrArg Prod.snd h
      rw [← h2]; exact congrArg Prod.fst h

theorem term_comm (P P' : G) (n : Fin 3) : term t ρ P P' n = term t ρ P' P n := by
  rw [term, term, t.comm]

theorem term_eq (P P' : G) (n : Fin 3) :
    term t ρ P P' n = -(1 / 2) * sgn n * (t.τ (ρ P * t.skew (ρ P'))).re := by
  rw [term, t.re_skew_mul _ _ (t.star_skew _) (t.τ_skew _)]; ring

variable {t} {ι : Type*} [Fintype ι] (d : Design t ι) {g : ι → G} (hg : ∀ i, ρ (g i) = d.h i)

include hg in
theorem sum_term (u v P' : G) (n : Fin 3) : ∑ i, term t ρ (u * g i * v) P' n = 0 := by
  have h : ∀ i, term t ρ (u * g i * v) P' n = -(1 / 2) * sgn n *
      (t.τ (d.h i * (ρ v * t.skew (ρ P') * ρ u))).re := fun i => by
    rw [term_eq, map_mul ρ, map_mul ρ, hg, mul_assoc (ρ u), mul_assoc (ρ u), t.comm]
    simp only [mul_assoc]
  rw [sum_congr rfl fun i _ => h i, ← mul_sum, d.sum_re, mul_zero]

include hg in
/-- **The average of a term over the moves of any of the three links vanishes.** -/
theorem sum_termAt (hL : 1 < L) (p : Site L × Fin 3) {l : Link L}
    (hl : l ∈ ({(p.1, 0), (p.1, mag p.2), (p.1 + e L 0, p.2.succ)} : Set (Link L))) :
    ∑ i, termAt t ρ p (moveOne l (g i) U) = 0 := by
  obtain ⟨y, n⟩ := p
  obtain ⟨m0, m1, m2, m3, m4⟩ := mag_facts n
  have s0 : n.succ ≠ 0 := Fin.succ_ne_zero n
  rcases hl with rfl | rfl | rfl
  · refine (sum_congr rfl fun i _ => ?_).trans (sum_term ρ d hg 1 (pl U (y, n, true))
      (pl U (y, n, false)) n)
    rw [termAt, pl_true, pl_mag, plaq_first U hL s0, plaq_dir U m0 m3, one_mul]; rfl
  · refine (sum_congr rfl fun i _ => ?_).trans (sum_term ρ d hg 1 (pl U (y, n, false))
      (pl U (y, n, true)) n)
    rw [termAt, term_comm, pl_true, pl_mag, plaq_first U hL m2, plaq_dir U m0.symm m1, one_mul]; rfl
  · refine (sum_congr rfl fun i _ => ?_).trans (sum_term ρ d hg (U (y, 0))
      ((U (y, 0))⁻¹ * pl U (y, n, true)) (pl U (y, n, false)) n)
    rw [termAt, pl_true, pl_mag, plaq_second U hL s0.symm, plaq_dir U m1.symm m4]; rfl

include hg in
/-- **Different terms are orthogonal.** -/
theorem sum_termAt_mul (hL : 1 < L) {p q : Site L × Fin 3} (hpq : p ≠ q) :
    ∃ l : Link L, ∀ U : Link L → G,
      ∑ i, termAt t ρ p (moveOne l (g i) U) * termAt t ρ q (moveOne l (g i) U) = 0 := by
  obtain ⟨l, hl, h1, h2⟩ := exists_avoid hL hpq
  refine ⟨l, fun U => ?_⟩
  rw [sum_congr rfl fun i _ => by rw [termAt_avoid t ρ U h1 h2], ← sum_mul,
    sum_termAt ρ U d hg hL p hl, zero_mul]

variable (hρ : ∀ a : G, star (ρ a) = ρ a⁻¹)

include hg hρ in
/-- The average of the square of a term over its first link. -/
theorem sum_termAt_sq (hL : 1 < L) (p : Site L × Fin 3) :
    ∑ i, termAt t ρ p (moveOne (p.1, 0) (g i) U) ^ 2 =
      Fintype.card ι * (1 / 24 * t.hs (t.skew (ρ (pl U (p.1, p.2, false))))) := by
  obtain ⟨y, n⟩ := p
  obtain ⟨m0, m1, m2, m3, m4⟩ := mag_facts n
  have u1 : ∀ a, star (ρ a) * ρ a = 1 := fun a => by rw [hρ, ← map_mul, inv_mul_cancel, map_one]
  have hs2 : sgn n ^ 2 = 1 := by fin_cases n <;> simp [sgn]
  have h : ∀ i, termAt t ρ (y, n) (moveOne (y, 0) (g i) U) ^ 2 =
      (-(1 / 2) * sgn n * (t.τ (d.h i * (ρ (pl U (y, n, true)) *
        t.skew (ρ (pl U (y, n, false)))))).re + 0) ^ 2 := fun i => by
    rw [termAt, pl_true, pl_mag, plaq_first U hL (Fin.succ_ne_zero n), plaq_dir U m0 m3, term_eq,
      map_mul ρ, hg, add_zero, mul_assoc (d.h i)]; rfl
  change ∑ i, termAt t ρ (y, n) (moveOne (y, 0) (g i) U) ^ 2 = _
  rw [sum_congr rfl fun i _ => h i, d.sum_sq, t.hs_unitary_mul (u1 _), mul_pow, hs2]
  ring

include hg hρ in
/-- The average of `‖skew P'‖²` over the first link of `P'`. -/
theorem sum_hs_skew_magnetic (hL : 1 < L) (p : Site L × Fin 3) :
    ∑ i, t.hs (t.skew (ρ (pl (moveOne (p.1, mag p.2) (g i) U) (p.1, p.2, false)))) =
      Fintype.card ι * (16 / 3) := by
  have u1 : ∀ a, star (ρ a) * ρ a = 1 := fun a => by rw [hρ, ← map_mul, inv_mul_cancel, map_one]
  have u2 : ∀ a, ρ a * star (ρ a) = 1 := fun a => by rw [hρ, ← map_mul, mul_inv_cancel, map_one]
  have o : star (1 : A) * 1 = 1 := by rw [star_one, mul_one]
  have o' : (1 : A) * star 1 = 1 := by rw [star_one, mul_one]
  rw [← d.sum_hs_skew o o' (u1 (pl U (p.1, p.2, false))) (u2 _)]
  refine sum_congr rfl fun i _ => ?_
  rw [pl_mag, plaq_first U hL (mag_facts p.2).2.2.1, map_mul, hg, one_mul]; rfl

end QOU.StandardModel.TorusPlaquetteCharge

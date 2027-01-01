import BraidKnotOctonion.QuantumPairRelations
import BraidKnotOctonion.QuantumMatrixHighestWeight

/-!
# A stable submodule contains a highest weight vector, modulo a maximal ideal

Let `I` be a maximal ideal and let `N` be a submodule of `S^{μ₁} ⊗ S^{μ₂}` that the generators map
to itself. If `N` is not zero modulo `I`, then `N` contains one of the vectors `highVec` modulo `I`
(`exists_highVec`).

*Why it holds.*
* `exists_weight`: the operators `colActH χ` separate the weights, because the differences
  `χ s - χ t` are units. So `N` contains a vector of one weight that is not zero modulo `I`.
* `exists_killed`: the operators `E_p` lower `∑ l ν_l`. So `N` contains such a vector `y` that every
  `E_p` kills modulo `I`.
* `weight_two`: the equations `E_p y = 0` move the exponents of a monomial of `y` from one factor to
  the other. This shows that the weight is `(μ₁ + μ₂ - i, i, 0, …)` with `i ≤ min(μ₁, μ₂)`.
* The equation `E_0 y = 0` then fixes the coefficients up to a common factor.

-- Ref: [toledano-laredo2000] Lemma 6.1
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {q qi : R} {n : ℕ}

/-! ### Coefficients -/

/-- The coefficient of `x^a ⊗ x^b`. -/
noncomputable def pairCoef (a b : Fin (n + 1) → ℕ) : Fock R n ⊗[R] Fock R n →ₗ[R] R :=
  (rowBasis R n).coord (a, b)

theorem coef_rowMon (a b c d : Fin (n + 1) → ℕ) :
    pairCoef c d (rowMon R a b) = (if a = c then (1 : R) else 0) * if b = d then 1 else 0 :=
  repr_rowMon a b c d

theorem row_coef {p : ℕ} (hp : p + 1 < n + 1) (a c : Fin (n + 1) → ℕ) :
    qintOf q qi (ev (p + 1) a) * (if up p (dn (p + 1) a) = c then (1 : R) else 0) =
      (if ev p c = 0 then 0 else qintOf q qi (ev (p + 1) c + 1)) *
        if a = up (p + 1) (dn p c) then 1 else 0 := by
  have hp0 : p < n + 1 := by omega
  by_cases h0 : ev (p + 1) a = 0
  · rw [h0, qintOf_zero, zero_mul]
    by_cases h1 : a = up (p + 1) (dn p c)
    · rw [h1, ev_up _ hp, if_pos rfl] at h0; omega
    · rw [if_neg h1, mul_zero]
  by_cases h1 : ev p c = 0
  · rw [if_pos h1, zero_mul]
    by_cases h2 : up p (dn (p + 1) a) = c
    · rw [← h2, ev_up _ hp0, if_pos rfl] at h1; omega
    · rw [if_neg h2, mul_zero]
  rw [if_neg h1]
  by_cases h2 : up p (dn (p + 1) a) = c
  · rw [if_pos h2, ← h2, dn_up_self, up_dn_self _ hp h0, if_pos rfl, ev_left _ hp,
      if_neg (by omega), if_pos rfl, Nat.sub_add_cancel (Nat.pos_of_ne_zero h0)]
  · rw [if_neg h2, if_neg fun h => h2 (by rw [h, dn_up_self, up_dn_self _ hp0 h1]), mul_zero,
      mul_zero]

/-- The coefficients of `E_p y`. -/
theorem coef_colActE {p : ℕ} (hp : p + 1 < n + 1) (c d : Fin (n + 1) → ℕ)
    (y : Fock R n ⊗[R] Fock R n) :
    pairCoef c d (colActE q qi n p y) =
      (if ev p c = 0 then 0 else qintOf q qi (ev (p + 1) c + 1)) *
          (q ^ ev p d * qi ^ ev (p + 1) d) * pairCoef (up (p + 1) (dn p c)) d y +
        (if ev p d = 0 then 0 else qintOf q qi (ev (p + 1) d + 1)) *
          pairCoef c (up (p + 1) (dn p d)) y := by
  have h : (pairCoef c d).comp (colActE q qi n p) =
      ((if ev p c = 0 then 0 else qintOf q qi (ev (p + 1) c + 1)) *
          (q ^ ev p d * qi ^ ev (p + 1) d)) • pairCoef (up (p + 1) (dn p c)) d +
        (if ev p d = 0 then 0 else qintOf q qi (ev (p + 1) d + 1)) •
          pairCoef c (up (p + 1) (dn p d)) := ext_rowMon fun a b => by
    simp only [LinearMap.comp_apply, colActE_rowMon, map_add, map_smul, LinearMap.add_apply,
      LinearMap.smul_apply, smul_eq_mul, coef_rowMon]
    have h1 := row_coef (q := q) (qi := qi) hp a c
    have h2 := row_coef (q := q) (qi := qi) hp b d
    have h3 : (q ^ ev p b * qi ^ ev (p + 1) b) * (if b = d then (1 : R) else 0) =
        (q ^ ev p d * qi ^ ev (p + 1) d) * if b = d then 1 else 0 := by
      split_ifs with h
      · rw [h]
      · rw [mul_zero, mul_zero]
    linear_combination qintOf q qi (ev (p + 1) a) *
      (if up p (dn (p + 1) a) = c then (1 : R) else 0) * h3 +
      (q ^ ev p d * qi ^ ev (p + 1) d) * (if b = d then (1 : R) else 0) * h1 +
      (if a = c then (1 : R) else 0) * h2
  exact LinearMap.congr_fun h y

theorem coef_colActH (χ : ℕ → R) (l : ℕ) (a b : Fin (n + 1) → ℕ) (y : Fock R n ⊗[R] Fock R n) :
    pairCoef a b (colActH χ n l y) = χ (ev l a + ev l b) * pairCoef a b y := by
  have h : (pairCoef a b).comp (colActH χ n l) = χ (ev l a + ev l b) • pairCoef a b :=
    ext_rowMon fun c d => by
      simp only [LinearMap.comp_apply, colActH_rowMon, map_smul, LinearMap.smul_apply, smul_eq_mul,
        coef_rowMon]
      by_cases h1 : c = a
      · by_cases h2 : d = b
        · rw [h1, h2]
        · simp [h2]
      · simp [h1]
  exact LinearMap.congr_fun h y

theorem finite_coef (y : Fock R n ⊗[R] Fock R n) :
    {p : (Fin (n + 1) → ℕ) × (Fin (n + 1) → ℕ) | pairCoef p.1 p.2 y ≠ 0}.Finite :=
  ((rowBasis R n).repr y).support.finite_toSet.subset fun _ hp => Finsupp.mem_support_iff.2 hp

/-! ### One weight -/

/-- The weights of `y` modulo `I`. -/
def pairWts (I : Ideal R) (y : Fock R n ⊗[R] Fock R n) : Set (Fin (n + 1) → ℕ) :=
  {ν | ∃ a b, pairCoef a b y ∉ I ∧ ν = fun l => a l + b l}

theorem finite_wts (I : Ideal R) (y : Fock R n ⊗[R] Fock R n) : (pairWts I y).Finite := by
  refine ((finite_coef y).image fun p l => p.1 l + p.2 l).subset ?_
  rintro _ ⟨a, b, h, rfl⟩
  exact ⟨(a, b), fun h0 => h (h0 ▸ I.zero_mem), rfl⟩

variable {I : Ideal R}

theorem exists_weight (hI : I.IsPrime) {χ : ℕ → R} (hχ : ∀ s t, s ≠ t → IsUnit (χ s - χ t))
    {N : Submodule R (Fock R n ⊗[R] Fock R n)}
    (hN : ∀ l, l < n + 1 → ∀ x ∈ N, colActH χ n l x ∈ N) :
    ∀ (m : ℕ) (x : Fock R n ⊗[R] Fock R n), x ∈ N → (pairWts I x).ncard ≤ m →
      (pairWts I x).Nonempty →
      ∃ y ∈ N, ∃ ν, pairWts I y = {ν} := by
  intro m
  induction m with
  | zero =>
    intro x _ h h'
    exact absurd ((Set.ncard_eq_zero (finite_wts I x)).1 (Nat.le_zero.1 h)) h'.ne_empty
  | succ m ih =>
    intro x hx h ⟨ν, hν⟩
    by_cases h1 : ∃ ν' ∈ pairWts I x, ν' ≠ ν
    · obtain ⟨ν', hν', hne⟩ := h1
      obtain ⟨l, hl⟩ := Function.ne_iff.1 hne
      have hc : ∀ a b, pairCoef a b (colActH χ n l x - χ (ν l) • x) =
          (χ (a l + b l) - χ (ν l)) * pairCoef a b x := fun a b => by
        rw [map_sub, map_smul, coef_colActH, ev_eq a l.2, ev_eq b l.2, smul_eq_mul, sub_mul]
      have hsub : pairWts I (colActH χ n l x - χ (ν l) • x) ⊆ pairWts I x := by
        rintro _ ⟨a, b, h2, rfl⟩
        rw [hc] at h2
        exact ⟨a, b, fun h3 => h2 (I.mul_mem_left _ h3), rfl⟩
      refine ih _ (N.sub_mem (hN l l.2 x hx) (N.smul_mem _ hx)) (Nat.le_of_lt_succ
        ((Set.ncard_lt_ncard (hsub.ssubset_of_ne fun e => ?_) (finite_wts I x)).trans_le h)) ?_
      · rw [← e] at hν
        obtain ⟨a, b, h2, e2⟩ := hν
        rw [hc, e2, sub_self, zero_mul] at h2
        exact h2 I.zero_mem
      · obtain ⟨a, b, h2, rfl⟩ := hν'
        refine ⟨_, a, b, fun h3 => ?_, rfl⟩
        rw [hc] at h3
        exact (hI.mem_or_mem h3).elim
          (fun h4 => hI.ne_top (I.eq_top_of_isUnit_mem h4 (hχ _ _ hl))) h2
    · push_neg at h1
      exact ⟨x, hx, ν, Set.Subset.antisymm (fun ν' h' => h1 ν' h') (Set.singleton_subset_iff.2 hν)⟩

/-! ### Killed by every `E_p` -/

/-- `∑ l ν_l`. -/
def height (ν : Fin (n + 1) → ℕ) : ℕ := ∑ l : Fin (n + 1), (l : ℕ) * ν l

theorem height_up {i : ℕ} (hi : i < n + 1) (a : Fin (n + 1) → ℕ) :
    height (up i a) = height a + i := by
  have h : ∀ l : Fin (n + 1), (l : ℕ) * up i a l =
      l * a l + if l = ⟨i, hi⟩ then i else 0 := fun l => by
    by_cases h : l = ⟨i, hi⟩
    · subst h; rw [if_pos rfl, up, if_pos rfl]; ring
    · rw [if_neg h, up, if_neg fun e => h (Fin.ext e), add_zero]
  rw [height, sum_congr rfl fun l _ => h l, sum_add_distrib, sum_ite_eq' univ, if_pos (mem_univ _)]
  rfl

/-- A coefficient of `E_p y` that is not zero comes from one of two monomials of `y`. -/
theorem wts_colActE {p : ℕ} (hp : p + 1 < n + 1) {y : Fock R n ⊗[R] Fock R n}
    {ν : Fin (n + 1) → ℕ} (hy : pairWts I y = {ν}) {ν' : Fin (n + 1) → ℕ}
    (h : ν' ∈ pairWts I (colActE q qi n p y)) :
    ν' = up p (dn (p + 1) ν) ∧ height ν' < height ν := by
  have hp0 : p < n + 1 := by omega
  have key : ev p ν' ≠ 0 ∧ up (p + 1) (dn p ν') = ν := by
    obtain ⟨c, d, h, rfl⟩ := h
    have hsum : ev p (fun l => c l + d l) = ev p c + ev p d := by
      rw [ev_eq _ hp0, ev_eq _ hp0, ev_eq _ hp0]
    rw [coef_colActE hp] at h
    by_cases h1 : ev p c ≠ 0 ∧ pairCoef (up (p + 1) (dn p c)) d y ∉ I
    · refine ⟨by omega, ?_⟩
      have h2 : (fun l => up (p + 1) (dn p c) l + d l) ∈ pairWts I y := ⟨_, _, h1.2, rfl⟩
      rw [hy] at h2
      rw [← Set.mem_singleton_iff.1 h2]
      have h3 := h1.1
      rw [ev_eq _ hp0] at h3
      funext l
      have h4 : (l : ℕ) = p → c l ≠ 0 := fun e => by rwa [show l = ⟨p, hp0⟩ from Fin.ext e]
      simp only [up, dn]; split_ifs <;> omega
    · have h1' : (if ev p c = 0 then 0 else qintOf q qi (ev (p + 1) c + 1)) *
          (q ^ ev p d * qi ^ ev (p + 1) d) * pairCoef (up (p + 1) (dn p c)) d y ∈ I := by
        by_cases h2 : ev p c = 0
        · rw [if_pos h2, zero_mul, zero_mul]; exact I.zero_mem
        · exact I.mul_mem_left _ (not_not.1 fun h3 => h1 ⟨h2, h3⟩)
      have h2 : ev p d ≠ 0 := fun h2 => h (by
        rw [if_pos h2, zero_mul, add_zero]; exact h1')
      have h3 : pairCoef c (up (p + 1) (dn p d)) y ∉ I := fun h3 =>
        h (I.add_mem h1' (I.mul_mem_left _ h3))
      refine ⟨by omega, ?_⟩
      have h4 : (fun l => c l + up (p + 1) (dn p d) l) ∈ pairWts I y := ⟨_, _, h3, rfl⟩
      rw [hy] at h4
      rw [← Set.mem_singleton_iff.1 h4]
      rw [ev_eq _ hp0] at h2
      funext l
      have h5 : (l : ℕ) = p → d l ≠ 0 := fun e => by rwa [show l = ⟨p, hp0⟩ from Fin.ext e]
      simp only [up, dn]; split_ifs <;> omega
  obtain ⟨h1, h2⟩ := key
  have h3 := up_dn_self _ hp0 h1
  refine ⟨by rw [← h2, dn_up_self, h3], ?_⟩
  rw [← h2, height_up hp]
  conv_lhs => rw [← h3]
  rw [height_up hp0]
  omega

/-- Every `E_p` maps `y` to `0` modulo `I`. -/
def Killed (q qi : R) (I : Ideal R) (y : Fock R n ⊗[R] Fock R n) : Prop :=
  ∀ p, p + 1 < n + 1 → ∀ a b, pairCoef a b (colActE q qi n p y) ∈ I

theorem exists_killed {N : Submodule R (Fock R n ⊗[R] Fock R n)}
    (hN : ∀ p, p + 1 < n + 1 → ∀ x ∈ N, colActE q qi n p x ∈ N) :
    ∀ (m : ℕ) (x : Fock R n ⊗[R] Fock R n) (ν : Fin (n + 1) → ℕ), x ∈ N → pairWts I x = {ν} →
      height ν ≤ m → ∃ y ∈ N, Killed q qi I y ∧ ∃ ν, pairWts I y = {ν} := by
  intro m
  induction m with
  | zero =>
    intro x ν hx h h0
    refine ⟨x, hx, fun p hp a b => ?_, ν, h⟩
    by_contra h1
    have := (wts_colActE hp h ⟨a, b, h1, rfl⟩).2
    omega
  | succ m ih =>
    intro x ν hx h h0
    by_cases h1 : Killed q qi I x
    · exact ⟨x, hx, h1, ν, h⟩
    · obtain ⟨p, h1⟩ := not_forall.1 h1
      obtain ⟨hp, h1⟩ := not_forall.1 h1
      obtain ⟨a, h1⟩ := not_forall.1 h1
      obtain ⟨b, h1⟩ := not_forall.1 h1
      have h2 : (fun l => a l + b l) ∈ pairWts I (colActE q qi n p x) := ⟨a, b, h1, rfl⟩
      refine ih _ (up p (dn (p + 1) ν)) (hN p hp x hx) (Set.eq_singleton_iff_unique_mem.2
        ⟨(wts_colActE hp h h2).1 ▸ h2, fun ν' h' => (wts_colActE hp h h').1⟩) ?_
      have h3 := wts_colActE hp h h2
      rw [← h3.1]; omega

/-! ### The weight -/

section

variable {y : Fock R n ⊗[R] Fock R n}

/-- A monomial with `a_{p+1} ≠ 0` gives the monomial with `a - ε_{p+1} + ε_p`, `b - ε_p + ε_{p+1}`.
-/
theorem move_left (hI : I.IsPrime) (hq : q * qi = 1) (hu : ∀ r, IsUnit (qintOf q qi (r + 1)))
    (hy : Killed q qi I y) {p : ℕ} (hp : p + 1 < n + 1) {a b : Fin (n + 1) → ℕ}
    (h : pairCoef a b y ∉ I) (ha : ev (p + 1) a ≠ 0) :
    ev p b ≠ 0 ∧ pairCoef (up p (dn (p + 1) a)) (up (p + 1) (dn p b)) y ∉ I := by
  have hp0 : p < n + 1 := by omega
  have h1 := hy p hp (up p (dn (p + 1) a)) b
  rw [coef_colActE hp, dn_up_self, up_dn_self _ hp ha,
    if_neg (by rw [ev_up _ hp0, if_pos rfl]; omega)] at h1
  have h2 : (qintOf q qi (ev (p + 1) (up p (dn (p + 1) a)) + 1) *
      (q ^ ev p b * qi ^ ev (p + 1) b)) * pairCoef a b y ∉ I :=
      fun h3 => (hI.mem_or_mem h3).elim (fun h4 => hI.ne_top
        (I.eq_top_of_isUnit_mem h4 ((hu _).mul (((IsUnit.of_mul_eq_one (a := _) _ hq).pow
          _).mul ((IsUnit.of_mul_eq_one (a := _) _ ((mul_comm _ _).trans hq)).pow _))))) h
  constructor
  · intro h3
    rw [if_pos h3, zero_mul, add_zero] at h1
    exact h2 h1
  · exact fun h3 => h2 ((I.add_mem_iff_left (I.mul_mem_left _ h3)).1 h1)

theorem move_right (hI : I.IsPrime) (hu : ∀ r, IsUnit (qintOf q qi (r + 1)))
    (hy : Killed q qi I y) {p : ℕ} (hp : p + 1 < n + 1) {a b : Fin (n + 1) → ℕ}
    (h : pairCoef a b y ∉ I) (hb : ev (p + 1) b ≠ 0) :
    ev p a ≠ 0 ∧ pairCoef (up (p + 1) (dn p a)) (up p (dn (p + 1) b)) y ∉ I := by
  have hp0 : p < n + 1 := by omega
  have h1 := hy p hp a (up p (dn (p + 1) b))
  rw [coef_colActE hp, dn_up_self, up_dn_self _ hp hb, if_neg (c := ev p (up p _) = 0)
    (by rw [ev_up _ hp0, if_pos rfl]; omega)] at h1
  have h2 : qintOf q qi (ev (p + 1) (up p (dn (p + 1) b)) + 1) * pairCoef a b y ∉ I := fun h3 =>
    (hI.mem_or_mem h3).elim (fun h4 => hI.ne_top
      (I.eq_top_of_isUnit_mem h4 (hu _))) h
  constructor
  · intro h3
    rw [if_pos h3, zero_mul, zero_mul, zero_add] at h1
    exact h2 h1
  · exact fun h3 => h2 ((I.add_mem_iff_right (I.mul_mem_left _ h3)).1 h1)

theorem drain_left (hI : I.IsPrime) (hq : q * qi = 1) (hu : ∀ r, IsUnit (qintOf q qi (r + 1)))
    (hy : Killed q qi I y) {p : ℕ} (hp : p + 1 < n + 1) : ∀ (m : ℕ) (a b : Fin (n + 1) → ℕ),
    ev (p + 1) a = m → pairCoef a b y ∉ I → ∃ a' b', pairCoef a' b' y ∉ I ∧ ev (p + 1) a' = 0 ∧
      ∀ l, l ≠ p → l ≠ p + 1 → ev l b' = ev l b := by
  intro m
  induction m with
  | zero => exact fun a b h h' => ⟨a, b, h', h, fun _ _ _ => rfl⟩
  | succ m ih =>
    intro a b h h'
    obtain ⟨-, h2⟩ := move_left hI hq hu hy hp h' (by omega)
    obtain ⟨a', b', h3, h4, h5⟩ := ih _ _
      (by rw [ev_left _ hp, if_neg (by omega), if_pos rfl]; omega) h2
    exact ⟨a', b', h3, h4, fun l h6 h7 => by rw [h5 l h6 h7, ev_right _ hp, if_neg h7, if_neg h6]⟩

theorem drain_right (hI : I.IsPrime) (hu : ∀ r, IsUnit (qintOf q qi (r + 1)))
    (hy : Killed q qi I y) {p : ℕ} (hp : p + 1 < n + 1) : ∀ (m : ℕ) (a b : Fin (n + 1) → ℕ),
    ev (p + 1) b = m → pairCoef a b y ∉ I → ∃ a' b', pairCoef a' b' y ∉ I ∧ ev (p + 1) b' = 0 := by
  intro m
  induction m with
  | zero => exact fun a b h h' => ⟨a, b, h', h⟩
  | succ m ih =>
    intro a b h h'
    obtain ⟨-, h2⟩ := move_right hI hu hy hp h' (by omega)
    exact ih _ _ (by rw [ev_left _ hp, if_neg (by omega), if_pos rfl]; omega) h2

/-- **The weight of a vector that every `E_p` kills** is `(μ₁ + μ₂ - i, i, 0, …, 0)`. -/
theorem weight_two (hI : I.IsPrime) (hq : q * qi = 1) (hu : ∀ r, IsUnit (qintOf q qi (r + 1)))
    (hn : 1 ≤ n) (hy : Killed q qi I y) {ν : Fin (n + 1) → ℕ} (hν : pairWts I y = {ν}) {μ₁ μ₂ : ℕ}
    (hW : ∀ a b, pairCoef a b y ∉ I → ∑ l, a l = μ₁ ∧ ∑ l, b l = μ₂) :
    ∃ i, i ≤ μ₁ ∧ i ≤ μ₂ ∧ ν = twoExp n (μ₁ + μ₂ - i) i := by
  have hw : ∀ a b, pairCoef a b y ∉ I → ∀ l, ev l a + ev l b = ev l ν := fun a b h =>
    ev_add_ev fun l => by
      have h2 : (fun l => a l + b l) ∈ pairWts I y := ⟨a, b, h, rfl⟩
      rw [hν] at h2
      exact congrFun (Set.mem_singleton_iff.1 h2) l
  obtain ⟨a, b, h, -⟩ : ν ∈ pairWts I y := hν ▸ Set.mem_singleton ν
  have le : ∀ (a : Fin (n + 1) → ℕ) l, l < n + 1 → ev l a ≤ ∑ l, a l := fun a l hl => by
    rw [ev_eq a hl]; exact single_le_sum (fun _ _ => Nat.zero_le _) (mem_univ _)
  have hge : ∀ l, 2 ≤ l → l < n + 1 → ev l ν = 0 := by
    intro l h2 hl
    obtain ⟨p, rfl⟩ := Nat.exists_eq_add_of_le' h2
    by_contra h0
    change ev (p + 1 + 1) ν ≠ 0 at h0
    obtain ⟨a₁, b₁, h1, h3, -⟩ := drain_left hI hq hu hy (p := p + 1) hl _ a b rfl h
    obtain ⟨a₂, b₂, h4, h5, h6⟩ := drain_left hI hq hu hy (p := p) (by omega) _ a₁ b₁ rfl h1
    have h7 := h6 (p + 1 + 1) (by omega) (by omega)
    have h8 := hw _ _ h1 (p + 1 + 1)
    exact (move_right hI hu hy (p := p + 1) hl h4 (by omega)).1 h5
  obtain ⟨a₁, b₁, h1, h3, -⟩ := drain_left hI hq hu hy (p := 0) (by omega) _ a b rfl h
  obtain ⟨a₂, b₂, h4, h5⟩ := drain_right hI hu hy (p := 0) (by omega) _ a b rfl h
  have e1 := hw _ _ h1 (0 + 1)
  have e2 := hw _ _ h4 (0 + 1)
  have l1 := le b₁ (0 + 1) (by omega)
  have l2 := le a₂ (0 + 1) (by omega)
  rw [(hW _ _ h1).2] at l1
  rw [(hW _ _ h4).1] at l2
  refine ⟨ev 1 ν, by simp only [zero_add] at *; omega, by simp only [zero_add] at *; omega, ?_⟩
  have h9 : ∑ l, ν l = μ₁ + μ₂ := by
    rw [← (hW _ _ h).1, ← (hW _ _ h).2, ← sum_add_distrib]
    refine sum_congr rfl fun l _ => ?_
    have := hw _ _ h l
    rw [ev_eq _ l.2, ev_eq _ l.2, ev_eq _ l.2] at this
    exact this.symm
  have h10 : ∑ l, ν l = ev 0 ν + ev 1 ν := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    rw [Fin.sum_univ_succ, Fin.sum_univ_succ, sum_eq_zero fun l _ => ?_, add_zero,
      ev_eq ν (by omega : 0 < m + 1 + 1), ev_eq ν (by omega : 1 < m + 1 + 1)]
    · rfl
    · have := hge (l + 2) (by omega) (by omega)
      rw [ev_eq ν (by omega : (l : ℕ) + 2 < m + 1 + 1)] at this
      exact this
  funext l
  have h11 : ∀ k, (l : ℕ) = k → ev k ν = ν l := fun k e => by subst e; exact ev_eq ν l.2
  unfold twoExp; split_ifs with h12 h13
  · have := h11 0 h12; omega
  · exact (h11 1 h13).symm
  · exact (h11 l rfl).symm.trans (hge l (by omega) l.2)

end

/-! ### The coefficients -/

theorem coef_highVec {μ₁ μ₂ i k : ℕ} (hn : 1 ≤ n) (hk : k ≤ i) :
    pairCoef (twoExp n (μ₁ - i + k) (i - k)) (twoExp n (μ₂ - k) k) (highVec q qi n μ₁ μ₂ i) =
      highCoeff q qi μ₂ i k := by
  rw [highVec, map_sum, sum_eq_single k]
  · rw [map_smul, pairMon, coef_rowMon, if_pos rfl, if_pos rfl, one_mul, smul_eq_mul, mul_one]
  · intro j _ hj
    rw [map_smul, pairMon, coef_rowMon, if_neg (fun e : twoExp n (μ₂ - j) j = twoExp n (μ₂ - k) k =>
      hj (by simpa [twoExp] using congrFun e ⟨1, by omega⟩)), mul_zero, smul_zero]
  · exact fun h => absurd (mem_range.2 (Nat.lt_succ_of_le hk)) h

theorem coef_highVec_of_ne {μ₁ μ₂ i : ℕ} {a b : Fin (n + 1) → ℕ}
    (h : ∀ k ≤ i, ¬ (a = twoExp n (μ₁ - i + k) (i - k) ∧ b = twoExp n (μ₂ - k) k)) :
    pairCoef a b (highVec q qi n μ₁ μ₂ i) = 0 := by
  rw [highVec, map_sum]
  refine sum_eq_zero fun k hk => ?_
  rw [map_smul, pairMon, coef_rowMon]
  have h1 := h k (Nat.lt_succ_iff.1 (mem_range.1 hk))
  by_cases h2 : twoExp n (μ₁ - i + k) (i - k) = a
  · rw [if_neg (c := twoExp n (μ₂ - k) k = b) fun h3 => h1 ⟨h2.symm, h3.symm⟩, mul_zero, smul_zero]
  · rw [if_neg h2, zero_mul, smul_zero]

/-- The monomials of weight `(μ₁ + μ₂ - i, i, 0, …)` and degrees `μ₁`, `μ₂`. -/
theorem eq_twoExp (hn : 1 ≤ n) {μ₁ μ₂ i : ℕ} (h1 : i ≤ μ₁) {a b : Fin (n + 1) → ℕ}
    (ha : ∑ l, a l = μ₁) (hb : ∑ l, b l = μ₂) (h : ∀ l, a l + b l = twoExp n (μ₁ + μ₂ - i) i l) :
    ∃ k ≤ i, a = twoExp n (μ₁ - i + k) (i - k) ∧ b = twoExp n (μ₂ - k) k := by
  have l0 : (0 : ℕ) < n + 1 := by omega
  have l1 : (1 : ℕ) < n + 1 := by omega
  have e1 : a ⟨1, l1⟩ + b ⟨1, l1⟩ = i := by simpa [twoExp] using h ⟨1, l1⟩
  have two : ∀ c : Fin (n + 1) → ℕ, (∀ l : Fin (n + 1), (l : ℕ) ≠ 0 → (l : ℕ) ≠ 1 → c l = 0) →
      c = twoExp n (c ⟨0, l0⟩) (c ⟨1, l1⟩) := fun c hc => funext fun l => by
    unfold twoExp; split_ifs with h3 h4
    · exact congrArg c (Fin.ext h3)
    · exact congrArg c (Fin.ext h4)
    · exact hc l h3 h4
  have hz : ∀ l : Fin (n + 1), (l : ℕ) ≠ 0 → (l : ℕ) ≠ 1 → a l = 0 ∧ b l = 0 := fun l h3 h4 => by
    have := h l
    rw [twoExp, if_neg h3, if_neg h4] at this
    omega
  have ea := two a fun l h3 h4 => (hz l h3 h4).1
  have eb := two b fun l h3 h4 => (hz l h3 h4).2
  have sa : a ⟨0, l0⟩ + a ⟨1, l1⟩ = μ₁ := by rw [← ha, ← sum_twoExp hn, ← ea]
  have sb : b ⟨0, l0⟩ + b ⟨1, l1⟩ = μ₂ := by rw [← hb, ← sum_twoExp hn, ← eb]
  refine ⟨b ⟨1, l1⟩, by omega, ?_, ?_⟩
  · rw [← show a ⟨0, l0⟩ = μ₁ - i + b ⟨1, l1⟩ by omega, ← show a ⟨1, l1⟩ = i - b ⟨1, l1⟩ by omega]
    exact ea
  · rw [← show b ⟨0, l0⟩ = μ₂ - b ⟨1, l1⟩ by omega]
    exact eb

theorem dn_up_twoExp (x y : ℕ) : up (0 + 1) (dn 0 (twoExp n x y)) = twoExp n (x - 1) (y + 1) :=
  funext fun l => by simp only [up, dn, twoExp]; split_ifs <;> omega

/-- A vector of weight `(μ₁ + μ₂ - i, i, 0, …)` that `E_0` kills modulo `I` is a multiple of
`highVec` modulo `I`. -/
theorem sub_highVec_mem (hq : q * qi = 1) (hu : ∀ r, IsUnit (qintOf q qi (r + 1))) (hn : 1 ≤ n)
    {y : Fock R n ⊗[R] Fock R n} (hy : Killed q qi I y) {μ₁ μ₂ i : ℕ} (h1 : i ≤ μ₁) (h2 : i ≤ μ₂)
    (hν : pairWts I y = {twoExp n (μ₁ + μ₂ - i) i})
    (hW : ∀ a b, pairCoef a b y ∉ I → ∑ l, a l = μ₁ ∧ ∑ l, b l = μ₂) :
    ∃ c : R, ∀ a b, pairCoef a b (y - c • highVec q qi n μ₁ μ₂ i) ∈ I := by
  set c : ℕ → R := fun k => pairCoef (twoExp n (μ₁ - i + k) (i - k)) (twoExp n (μ₂ - k) k) y with hc
  have hrec : ∀ k < i, c k * (qintOf q qi (i - k) * (q ^ (μ₂ - k) * qi ^ k)) +
      c (k + 1) * qintOf q qi (k + 1) ∈ I := fun k hk => by
    have h := hy 0 (by omega) (twoExp n (μ₁ - i + k + 1) (i - k - 1)) (twoExp n (μ₂ - k) k)
    have e0 : ∀ x y, ev 0 (twoExp n x y) = x := fun x y => ev_twoExp x y 0 (by omega)
    have e1 : ∀ x y, ev (0 + 1) (twoExp n x y) = y := fun x y => ev_twoExp x y 1 (by omega)
    rw [coef_colActE (by omega), e0, e0, e1, e1, if_neg (by omega), if_neg (by omega), dn_up_twoExp,
      dn_up_twoExp, show μ₁ - i + k + 1 - 1 = μ₁ - i + k by omega,
      show i - k - 1 + 1 = i - k by omega,
      show i - k - 1 = i - (k + 1) by omega, show μ₂ - k - 1 = μ₂ - (k + 1) by omega] at h
    convert h using 1
    simp only [hc, ← add_assoc]
    ring
  have key : ∀ k, k ≤ i → c k - c 0 * highCoeff q qi μ₂ i k ∈ I := by
    intro k
    induction k with
    | zero => intro _; rw [highCoeff, pow_zero, qbinomOf_zero, zero_mul, pow_zero]; simp
    | succ k ih =>
      intro hk
      have h3 : (c (k + 1) - c 0 * highCoeff q qi μ₂ i (k + 1)) * qintOf q qi (k + 1) ∈ I := by
        have h4 := I.sub_mem (hrec k hk)
          (I.mul_mem_right (qintOf q qi (i - k) * (q ^ (μ₂ - k) * qi ^ k)) (ih (by omega)))
        convert h4 using 1
        linear_combination (-c 0) * highCoeff_succ hq h2 hk
      obtain ⟨u, hu'⟩ := hu k
      have h5 := I.mul_mem_right (↑u⁻¹ : R) h3
      rwa [mul_assoc, ← hu', Units.mul_inv, mul_one] at h5
  refine ⟨c 0, fun a b => ?_⟩
  rw [map_sub, map_smul, smul_eq_mul]
  by_cases h : ∃ k ≤ i, a = twoExp n (μ₁ - i + k) (i - k) ∧ b = twoExp n (μ₂ - k) k
  · obtain ⟨k, hk, rfl, rfl⟩ := h
    rw [coef_highVec hn hk]
    exact key k hk
  · rw [coef_highVec_of_ne fun k hk h3 => h ⟨k, hk, h3⟩, mul_zero, sub_zero]
    by_contra h3
    have h4 : (fun l => a l + b l) ∈ pairWts I y := ⟨a, b, h3, rfl⟩
    rw [hν] at h4
    exact h (eq_twoExp hn h1 (hW a b h3).1 (hW a b h3).2 (congrFun (Set.mem_singleton_iff.1 h4)))

/-- **A stable submodule that is not zero modulo the maximal ideal `I` contains some `highVec`
modulo `I`.** -/
theorem exists_highVec (hI : I.IsMaximal) (hq : q * qi = 1)
    (hu : ∀ r, IsUnit (qintOf q qi (r + 1))) {χ : ℕ → R} (hχ : ∀ s t, s ≠ t → IsUnit (χ s - χ t))
    (hn : 1 ≤ n) {μ₁ μ₂ : ℕ} {N : Submodule R (Fock R n ⊗[R] Fock R n)}
    (hE : ∀ p, p + 1 < n + 1 → ∀ x ∈ N, colActE q qi n p x ∈ N)
    (hH : ∀ l, l < n + 1 → ∀ x ∈ N, colActH χ n l x ∈ N)
    (hW : ∀ x ∈ N, ∀ a b, pairCoef a b x ≠ 0 → ∑ l, a l = μ₁ ∧ ∑ l, b l = μ₂)
    (h0 : ∃ x ∈ N, ∃ a b, pairCoef a b x ∉ I) :
    ∃ i, i ≤ μ₁ ∧ i ≤ μ₂ ∧ ∃ z ∈ N, ∀ a b, pairCoef a b (highVec q qi n μ₁ μ₂ i - z) ∈ I := by
  obtain ⟨x, hx, a, b, h⟩ := h0
  obtain ⟨y, hy, ν, hν⟩ := exists_weight hI.isPrime hχ hH _ x hx le_rfl ⟨_, a, b, h, rfl⟩
  obtain ⟨y, hy, hk, ν, hν⟩ := exists_killed (q := q) (qi := qi) hE _ y ν hy hν le_rfl
  have hWy : ∀ a b, pairCoef a b y ∉ I → ∑ l, a l = μ₁ ∧ ∑ l, b l = μ₂ := fun a b h1 =>
    hW y hy a b fun h2 => h1 (h2 ▸ I.zero_mem)
  obtain ⟨i, h1, h2, rfl⟩ := weight_two hI.isPrime hq hu hn hk hν hWy
  obtain ⟨c, hc⟩ := sub_highVec_mem hq hu hn hk h1 h2 hν hWy
  have hcI : c ∉ I := fun h3 => by
    obtain ⟨a, b, h4, -⟩ : twoExp n (μ₁ + μ₂ - i) i ∈ pairWts I y := hν ▸ Set.mem_singleton _
    have h5 := hc a b
    rw [map_sub, map_smul, smul_eq_mul] at h5
    exact h4 ((I.sub_mem_iff_left (I.mul_mem_right _ h3)).1 h5)
  obtain ⟨r, j, hj, hr⟩ := hI.exists_inv hcI
  refine ⟨i, h1, h2, r • y, N.smul_mem r hy, fun a b => ?_⟩
  have h6 := I.sub_mem (I.mul_mem_right (pairCoef a b (highVec q qi n μ₁ μ₂ i)) hj)
    (I.mul_mem_left r (hc a b))
  convert h6 using 1
  simp only [map_sub, map_smul, smul_eq_mul]
  linear_combination (-(pairCoef a b (highVec q qi n μ₁ μ₂ i))) * hr

end QOU.Mass.QuantumSl2.Alg

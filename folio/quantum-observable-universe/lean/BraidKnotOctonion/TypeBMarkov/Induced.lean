import BraidKnotOctonion.TypeBMarkov.Algebra

/-!
# The induced module, and the action of `H_{n+1}` on it

`H_{n+1}` is a free right module over `H_n` with the `2 n + 2` words `word s n j` as a basis. We
take the free module with this basis and define the action of the generators by the product rules of
the words (`op`). `action` is the action of `H_{n+1}`: the relations are checked on each coordinate.

-- Ref: [geck-lambropoulou-2004] arXiv:math/0405508, §2.
-/

set_option autoImplicit false

namespace TypeBMarkov

variable {R : Type*} [CommRing R] {P : Params R} {A : Type*} [Ring A] [Algebra R A]

/-- The coordinates of `s i * ∑ word s n j * f j`. -/
def op (P : Params R) (s : ℕ → A) (n i : ℕ) (f : ℕ → A) (j : ℕ) : A :=
  if j + i = n then P.const i • f (j + 1)
  else if j + i = n + 1 then f (j - 1) + P.lin i • f j
  else if j = n + i then P.const i • f (j + 1)
  else if j = n + i + 1 then f (j - 1) + P.lin i • f j
  else if n + 1 < j + i ∧ j < n + i then s (i - 1) * f j
  else s i * f j

section Rules

variable (s : ℕ → A) {n i j : ℕ} (f : ℕ → A)

theorem op_lower (h : j + i = n ∨ j = n + i) : op P s n i f j = P.const i • f (j + 1) := by
  unfold op
  split_ifs <;> first | rfl | omega

theorem op_upper (h : j + i = n ∨ j = n + i) :
    op P s n i f (j + 1) = f j + P.lin i • f (j + 1) := by
  unfold op
  rw [Nat.add_sub_cancel]
  split_ifs <;> first | rfl | omega

theorem op_mid (h1 : n + 1 < j + i) (h2 : j < n + i) : op P s n i f j = s (i - 1) * f j := by
  unfold op
  split_ifs <;> first | rfl | omega

theorem op_out (h : j + i < n ∨ n + i + 1 < j) : op P s n i f j = s i * f j := by
  unfold op
  split_ifs <;> first | rfl | omega

/-- The position of `j` relative to the generator `i`. -/
theorem position {n i : ℕ} (hi : i ≤ n) (j : ℕ) :
    (∃ m, (m + i = n ∨ m = n + i) ∧ (j = m ∨ j = m + 1)) ∨
    (n + 1 < j + i ∧ j < n + i) ∨ (j + i < n ∨ n + i + 1 < j) := by
  by_cases h1 : j + i = n
  · exact Or.inl ⟨j, Or.inl h1, Or.inl rfl⟩
  by_cases h2 : j + i = n + 1 ∧ 1 ≤ j
  · exact Or.inl ⟨j - 1, Or.inl (by omega), Or.inr (by omega)⟩
  by_cases h3 : j = n + i
  · exact Or.inl ⟨j, Or.inr h3, Or.inl rfl⟩
  by_cases h4 : j = n + i + 1
  · exact Or.inl ⟨j - 1, Or.inr (by omega), Or.inr (by omega)⟩
  · right
    by_cases h5 : j = 0
    · right; omega
    omega

end Rules

theorem op_congr (s : ℕ → A) {n i : ℕ} (hi : i ≤ n) {f f' : ℕ → A}
    (h : ∀ j ≤ 2 * n + 1, f j = f' j) {j : ℕ} (hj : j ≤ 2 * n + 1) :
    op P s n i f j = op P s n i f' j := by
  rcases position hi j with ⟨m, hm, rfl | rfl⟩ | h' | h'
  · rw [op_lower s f hm, op_lower s f' hm, h _ (by omega)]
  · rw [op_upper s f hm, op_upper s f' hm, h _ hj, h _ (by omega)]
  · rw [op_mid s f h'.1 h'.2, op_mid s f' h'.1 h'.2, h _ hj]
  · rw [op_out s f h', op_out s f' h', h _ hj]

section Relations

variable {s : ℕ → A} {n : ℕ} (hs : IsFamily P {i | i < n} s)
include hs

theorem op_quad {i j : ℕ} (hi : i ≤ n) (hj : j ≤ 2 * n + 1) (f : ℕ → A) :
    op P s n i (op P s n i f) j = P.lin i • op P s n i f j + P.const i • f j := by
  rcases position hi j with ⟨m, hm, rfl | rfl⟩ | h | h
  · rw [op_lower s _ hm, op_upper s _ hm, op_lower s _ hm]
    module
  · rw [op_upper s _ hm, op_upper s _ hm, op_lower s _ hm]
    module
  · have hq := hs.mul_mul_self (i := i - 1) (by change i - 1 < n; omega) (f j)
    have h1 : P.lin (i - 1) = P.lin i := by
      rw [Params.lin, Params.lin, if_neg (by omega), if_neg (by omega)]
    have h2 : P.const (i - 1) = P.const i := by
      rw [Params.const, Params.const, if_neg (by omega), if_neg (by omega)]
    rw [op_mid s _ h.1 h.2, op_mid s _ h.1 h.2, hq, h1, h2]
  · rw [op_out s _ h, op_out s _ h, hs.mul_mul_self (i := i) (by change i < n; omega)]

/-- The braid relation, on three coordinates that the two generators mix. -/
theorem triple {i m : ℕ} (hi : i + 1 < n)
    (h : m + (i + 2) = n ∨ m = n + (i + 1)) (f : ℕ → A) {j : ℕ}
    (hj : j = m ∨ j = m + 1 ∨ j = m + 2) :
    op P s n (i + 1) (op P s n (i + 2) (op P s n (i + 1) f)) j =
      op P s n (i + 2) (op P s n (i + 1) (op P s n (i + 2) f)) j := by
  have hq : ∀ x, s (i + 1) * (s (i + 1) * x) = P.a • (s (i + 1) * x) + (P.b : R) • x :=
    hs.mul_mul_self (i := i + 1) hi
  have l1 : P.lin (i + 1) = P.a := rfl
  have l2 : P.lin (i + 2) = P.a := rfl
  have c1 : P.const (i + 1) = P.b := rfl
  have c2 : P.const (i + 2) = P.b := rfl
  rcases h with h | h
  · have a0 : ∀ g, op P s n (i + 1) g m = s (i + 1) * g m := fun g => op_out s g (by omega)
    have a1 : ∀ g, op P s n (i + 1) g (m + 1) = (P.b : R) • g (m + 2) := fun g =>
      op_lower s g (by omega)
    have a2 : ∀ g, op P s n (i + 1) g (m + 2) = g (m + 1) + P.a • g (m + 2) := fun g =>
      op_upper s g (j := m + 1) (by omega)
    have b0 : ∀ g, op P s n (i + 2) g m = (P.b : R) • g (m + 1) := fun g => op_lower s g (by omega)
    have b1 : ∀ g, op P s n (i + 2) g (m + 1) = g m + P.a • g (m + 1) := fun g =>
      op_upper s g (by omega)
    have b2 : ∀ g, op P s n (i + 2) g (m + 2) = s (i + 1) * g (m + 2) := fun g =>
      op_mid s g (by omega) (by omega)
    rcases hj with rfl | rfl | rfl <;>
      simp only [a0, a1, a2, b0, b1, b2, mul_add, mul_smul_comm, hq] <;> module
  · have a0 : ∀ g, op P s n (i + 1) g m = (P.b : R) • g (m + 1) := fun g => op_lower s g (by omega)
    have a1 : ∀ g, op P s n (i + 1) g (m + 1) = g m + P.a • g (m + 1) := fun g =>
      op_upper s g (by omega)
    have a2 : ∀ g, op P s n (i + 1) g (m + 2) = s (i + 1) * g (m + 2) := fun g =>
      op_out s g (by omega)
    have b0 : ∀ g, op P s n (i + 2) g m = s (i + 1) * g m := fun g =>
      op_mid s g (by omega) (by omega)
    have b1 : ∀ g, op P s n (i + 2) g (m + 1) = (P.b : R) • g (m + 2) := fun g =>
      op_lower s g (by omega)
    have b2 : ∀ g, op P s n (i + 2) g (m + 2) = g (m + 1) + P.a • g (m + 2) := fun g =>
      op_upper s g (j := m + 1) (by omega)
    rcases hj with rfl | rfl | rfl <;>
      simp only [a0, a1, a2, b0, b1, b2, mul_add, mul_smul_comm, hq] <;> module

theorem op_braid {i j : ℕ} (hi : i + 2 ≤ n) (hj : j ≤ 2 * n + 1) (f : ℕ → A) :
    op P s n (i + 1) (op P s n (i + 2) (op P s n (i + 1) f)) j =
      op P s n (i + 2) (op P s n (i + 1) (op P s n (i + 2) f)) j := by
  by_cases h1 : j + (i + 2) < n ∨ n + (i + 2) + 1 < j
  · have a : ∀ g, op P s n (i + 1) g j = s (i + 1) * g j := fun g => op_out s g (by omega)
    have b : ∀ g, op P s n (i + 2) g j = s (i + 2) * g j := fun g => op_out s g (by omega)
    have hb := hs.braid i (by change i + 1 < n; omega) (by change i + 2 < n; omega)
    simp only [a, b, ← mul_assoc, hb]
  by_cases h2 : n + 1 < j + (i + 1) ∧ j < n + (i + 1)
  · obtain ⟨i, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    have a : ∀ g, op P s n (i + 1 + 1) g j = s (i + 1) * g j := fun g =>
      op_mid s g (by omega) (by omega)
    have b : ∀ g, op P s n (i + 1 + 2) g j = s (i + 2) * g j := fun g =>
      op_mid s g (by omega) (by omega)
    have hb := hs.braid i (by change i + 1 < n; omega) (by change i + 2 < n; omega)
    simp only [a, b, ← mul_assoc, hb]
  by_cases h3 : j ≤ n
  · exact triple hs (by omega) (m := n - (i + 2)) (by omega) f (by omega)
  · exact triple hs (by omega) (m := n + (i + 1)) (by omega) f (by omega)

theorem op_braid0 {j : ℕ} (hn : 1 ≤ n) (hj : j ≤ 2 * n + 1) (f : ℕ → A) :
    op P s n 0 (op P s n 1 (op P s n 0 (op P s n 1 f))) j =
      op P s n 1 (op P s n 0 (op P s n 1 (op P s n 0 f))) j := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  by_cases h1 : j < m ∨ m + 3 < j
  · have a : ∀ g, op P s (m + 1) 0 g j = s 0 * g j := fun g => op_out s g (by omega)
    have b : ∀ g, op P s (m + 1) 1 g j = s 1 * g j := fun g => op_out s g (by omega)
    have hb := hs.braid0 (by change 0 < m + 1; omega) (by change 1 < m + 1; omega)
    simp only [a, b, ← mul_assoc, hb]
  · have hq : ∀ x, s 0 * (s 0 * x) = P.c • (s 0 * x) + P.d • x := hs.mul_mul_self (i := 0) (by simp)
    have a0 : ∀ g, op P s (m + 1) 0 g m = s 0 * g m := fun g => op_out s g (by omega)
    have a1 : ∀ g, op P s (m + 1) 0 g (m + 1) = P.d • g (m + 2) := fun g => op_lower s g (by omega)
    have a2 : ∀ g, op P s (m + 1) 0 g (m + 2) = g (m + 1) + P.c • g (m + 2) := fun g =>
      op_upper s g (j := m + 1) (by omega)
    have a3 : ∀ g, op P s (m + 1) 0 g (m + 3) = s 0 * g (m + 3) := fun g => op_out s g (by omega)
    have b0 : ∀ g, op P s (m + 1) 1 g m = (P.b : R) • g (m + 1) := fun g => op_lower s g (by omega)
    have b1 : ∀ g, op P s (m + 1) 1 g (m + 1) = g m + P.a • g (m + 1) := fun g =>
      op_upper s g (by omega)
    have b2 : ∀ g, op P s (m + 1) 1 g (m + 2) = (P.b : R) • g (m + 3) := fun g =>
      op_lower s g (by omega)
    have b3 : ∀ g, op P s (m + 1) 1 g (m + 3) = g (m + 2) + P.a • g (m + 3) := fun g =>
      op_upper s g (j := m + 2) (by omega)
    obtain rfl | rfl | rfl | rfl : j = m ∨ j = m + 1 ∨ j = m + 2 ∨ j = m + 3 := by omega
    all_goals
      simp only [a0, a1, a2, a3, b0, b1, b2, b3, mul_add, mul_smul_comm, hq] <;> module

theorem op_comm {i k j : ℕ} (hik : i + 2 ≤ k) (hk : k ≤ n) (hj : j ≤ 2 * n + 1) (f : ℕ → A) :
    op P s n i (op P s n k f) j = op P s n k (op P s n i f) j := by
  have hc : ∀ i k, i + 2 ≤ k → k < n → ∀ x, s i * (s k * x) = s k * (s i * x) := by
    intro i k h1 h2 x
    rw [← mul_assoc, ← mul_assoc, hs.comm i k h1 (by change i < n; omega) h2]
  -- the coordinates that `i` mixes, when `k` multiplies them by the same element, and conversely
  have mix : ∀ i k m (u : A), (m + i = n ∨ m = n + i) → (∀ g, op P s n k g m = u * g m) →
      (∀ g, op P s n k g (m + 1) = u * g (m + 1)) → j = m ∨ j = m + 1 →
        op P s n i (op P s n k f) j = op P s n k (op P s n i f) j := by
    intro i k m u hm h1 h2 hj
    rcases hj with rfl | rfl
    · rw [op_lower s _ hm, h2, h1, op_lower s _ hm, mul_smul_comm]
    · rw [op_upper s _ hm, h2, h1, h2, op_upper s _ hm, mul_add, mul_smul_comm]
  rcases position (show i ≤ n by omega) j with ⟨m, hm, hj'⟩ | h | h
  · exact mix i k m _ hm (fun g => op_mid s g (by omega) (by omega))
      (fun g => op_mid s g (by omega) (by omega)) hj'
  · rw [op_mid s _ h.1 h.2, op_mid s _ (by omega) (by omega), op_mid s _ (by omega) (by omega),
      op_mid s _ h.1 h.2, hc _ _ (by omega) (by omega)]
  · rcases position hk j with ⟨m, hm, hj'⟩ | h' | h'
    · exact (mix k i m _ hm (fun g => op_out s g (by omega)) (fun g => op_out s g (by omega))
        hj').symm
    · rw [op_out s _ h, op_mid s _ h'.1 h'.2, op_mid s _ h'.1 h'.2, op_out s _ h,
        hc _ _ (by omega) (by omega)]
    · rw [op_out s _ h, op_out s _ h', op_out s _ h', op_out s _ h, hc _ _ (by omega) (by omega)]

end Relations

/-! ### The module -/

/-- The free module with `2 n + 2` coordinates. -/
abbrev Coord (A : Type*) (n : ℕ) : Type _ := Fin (2 * n + 2) → A

/-- The coordinates as a function on all natural numbers. -/
def ext {n : ℕ} (f : Coord A n) (j : ℕ) : A := if h : j < 2 * n + 2 then f ⟨j, h⟩ else 0

theorem ext_apply {n : ℕ} (f : Coord A n) (j : Fin (2 * n + 2)) : ext f j = f j := dif_pos j.2

/-- The action of a generator. -/
def act (P : Params R) (s : ℕ → A) (n i : ℕ) : Module.End R (Coord A n) where
  toFun f j := op P s n i (ext f) j
  map_add' f g := by
    funext j
    have h : ∀ j, ext (f + g) j = ext f j + ext g j := fun j => by
      unfold ext
      split_ifs
      · rfl
      · exact (add_zero _).symm
    simp only [Pi.add_apply, op, h]
    split_ifs <;> first | (rw [mul_add]) | module
  map_smul' r f := by
    funext j
    have h : ∀ j, ext (r • f) j = r • ext f j := fun j => by
      unfold ext
      split_ifs
      · rfl
      · exact (smul_zero _).symm
    simp only [Pi.smul_apply, op, h, RingHom.id_apply]
    split_ifs <;> first | (rw [mul_smul_comm]) | module

theorem ext_act (s : ℕ → A) {n i j : ℕ} (hj : j ≤ 2 * n + 1) (f : Coord A n) :
    ext (act P s n i f) j = op P s n i (ext f) j := dif_pos (by omega)

/-- The action of a generator is linear for the product with elements of `A` from the right. -/
theorem act_mul (s : ℕ → A) (n i : ℕ) (f : Coord A n) (x : A) :
    act P s n i (fun j => f j * x) = fun j => act P s n i f j * x := by
  funext j
  have h : ∀ j, ext (fun j => f j * x) j = ext f j * x := fun j => by
    unfold ext
    split_ifs
    · rfl
    · exact (zero_mul _).symm
  change op P s n i _ j = op P s n i _ j * x
  simp only [op, h]
  split_ifs <;> simp only [add_mul, smul_mul_assoc, mul_assoc]

theorem act_isFamily {s : ℕ → A} {n : ℕ} (hs : IsFamily P {i | i < n} s) :
    IsFamily P {i | i < n + 1} fun i => if i < n + 1 then act P s n i else 0 := by
  refine IsFamily.congr (s := act P s n) ?_ fun i hi => if_pos hi
  have hc : ∀ {i} (_ : i < n + 1) (k : ℕ) (f : Coord A n) (j : Fin (2 * n + 2)),
      act P s n i (act P s n k f) j = op P s n i (op P s n k (ext f)) j := fun hi k f j =>
    op_congr s (by omega) (fun j hj => ext_act s hj f) (by omega)
  have hc2 : ∀ {i k} (_ : i < n + 1) (_ : k < n + 1) (l : ℕ) (f : Coord A n) (j : Fin (2 * n + 2)),
      act P s n i (act P s n k (act P s n l f)) j =
        op P s n i (op P s n k (op P s n l (ext f))) j := fun hi hk l f j =>
    op_congr s (by omega) (fun j hj => (ext_act s hj _).trans
      (op_congr s (by omega) (fun j hj => ext_act s hj f) hj)) (by omega)
  have hc3 : ∀ {i k l} (_ : i < n + 1) (_ : k < n + 1) (_ : l < n + 1) (m : ℕ) (f : Coord A n)
      (j : Fin (2 * n + 2)), act P s n i (act P s n k (act P s n l (act P s n m f))) j =
        op P s n i (op P s n k (op P s n l (op P s n m (ext f)))) j := fun hi hk hl m f j =>
    op_congr s (by omega) (fun j hj => (ext_act s hj _).trans (op_congr s (by omega)
      (fun j hj => (ext_act s hj _).trans (op_congr s (by omega) (fun j hj => ext_act s hj f) hj))
        hj)) (by omega)
  constructor
  · intro i hi
    refine LinearMap.ext fun f => funext fun j => ?_
    have h := op_quad hs (Nat.lt_succ_iff.1 hi) (Nat.lt_succ_iff.1 j.2) (ext f)
    change act P s n i (act P s n i f) j = P.lin i • act P s n i f j + P.const i • f j
    rw [hc hi, h, ext_apply]
    rfl
  · intro i h1 h2
    refine LinearMap.ext fun f => funext fun j => ?_
    exact (hc2 h1 h2 _ f j).trans ((op_braid hs (Nat.lt_succ_iff.1 h2) (Nat.lt_succ_iff.1 j.2)
      (ext f)).trans (hc2 h2 h1 _ f j).symm)
  · intro h0 h1
    refine LinearMap.ext fun f => funext fun j => ?_
    exact (hc3 h0 h1 h0 _ f j).trans ((op_braid0 hs (Nat.lt_succ_iff.1 h1) (Nat.lt_succ_iff.1 j.2)
      (ext f)).trans (hc3 h1 h0 h1 _ f j).symm)
  · intro i k hik hi hk
    refine LinearMap.ext fun f => funext fun j => ?_
    exact (hc hi _ f j).trans ((op_comm hs hik (Nat.lt_succ_iff.1 hk) (Nat.lt_succ_iff.1 j.2)
      (ext f)).trans (hc hk _ f j).symm)

/-- **The action of `H_{n+1}` on the free `H_n`-module.** -/
def action (P : Params R) (n : ℕ) :
    H P {i | i < n + 1} →ₐ[R] Module.End R (Coord (H P {i | i < n}) n) :=
  lift (act_isFamily (gen_isFamily P {i | i < n})) fun _ hi => if_neg hi

theorem action_gen {n i : ℕ} (hi : i < n + 1) :
    action P n (gen P {i | i < n + 1} i) = act P (gen P {i | i < n}) n i := by
  rw [action, lift_gen, if_pos hi]

theorem action_mul {n : ℕ} (h : H P {i | i < n + 1}) (f : Coord (H P {i | i < n}) n)
    (x : H P {i | i < n}) :
    action P n h (fun j => f j * x) = fun j => action P n h f j * x := by
  induction h using induction_left generalizing f with
  | h1 => simp only [map_one, Module.End.one_apply]
  | ha y z hy hz =>
    simp only [map_add, LinearMap.add_apply, hy, hz, Pi.add_apply, add_mul]
    rfl
  | hr r y hy =>
    simp only [map_smul, LinearMap.smul_apply, hy, Pi.smul_apply, smul_mul_assoc]
    rfl
  | hg i hi y hy => rw [map_mul, Module.End.mul_apply, hy, action_gen hi, act_mul,
      Module.End.mul_apply]

end TypeBMarkov

import MathlibExt.ModularBranching.Socle

/-!
# Matching the labels of simple modules with a combinatorial crystal

`Family` is a system of labelled simple modules `D n μ`, `μ : I n`, of the affine Hecke algebras on
`n ≤ B` strands that contains, up to isomorphism, all simple submodules of its restrictions.
`IsTopOf c n μ m ν` says that the top part of `D n μ` for the eigenvalue `c` is `D m ν`.

* `Family.independent`: the multiplicity functions of the `D n μ` are linearly independent.
* `Family.label`: let `sig` be an injective map from labels to labels. Suppose that for every label
  `μ` some combination of multiplicity functions with leading term `D n μ` vanishes on the words
  with one more letter `c` than `sig` predicts, and has the leading term `D (sig μ)` after the
  letters `c` are removed. Then `sig μ` is the top part of `D n μ`.

The proof of the second statement needs no comparison of the order with the operators: the map from
`μ` to the label with top part `sig μ` is injective, and it does not increase labels, so it is the
identity.

-- Ref: [grojnowski-vazirani2001]; [ariki2007finite] S. Ariki, Proof of the modular branching rule
-- for cyclotomic Hecke algebras, J. Algebra 306
-/

set_option autoImplicit false

namespace ModularBranching

open Module Finset

universe u v

variable {k : Type u} [Field k] [DecidableEq k]

/-- A system of labelled simple modules. -/
structure Family (q : k) (S : Finset k) (N B : ℕ) (I : ℕ → Type) (D : ∀ n, I n → Type v)
    [∀ n μ, AddCommGroup (D n μ)] [∀ n μ, Module k (D n μ)] (T x : ∀ n μ, ℕ → End k (D n μ)) :
    Prop where
  aff : ∀ n ≤ B, ∀ μ, IsAffine q n (T n μ) (x n μ)
  good : ∀ n ≤ B, ∀ μ, Good S N (x n μ) n
  simp : ∀ n ≤ B, ∀ μ, Simp n (T n μ) (x n μ) ⊤
  label : ∀ n ≤ B, ∀ μ ν, (∃ f : D n μ ≃ₗ[k] D n ν,
    Eqv n (T n μ) (x n μ) (T n ν) (x n ν) f.toLinearMap) → μ = ν
  sub : ∀ n ≤ B, ∀ μ, ∀ m ≤ n, ∀ L, Simp m (T n μ) (x n μ) L →
    ∃ ν, ∃ f : D m ν →ₗ[k] D n μ, Function.Injective f ∧
      Eqv m (T m ν) (x m ν) (T n μ) (x n μ) f ∧ LinearMap.range f = L
  zero : Subsingleton (I 0)
  unit : ∀ c ∈ S, 1 + (q - 1) * c ≠ 0

namespace Family

variable {q : k} {S : Finset k} {N B : ℕ} {I : ℕ → Type} {D : ∀ n, I n → Type v}
  [∀ n μ, AddCommGroup (D n μ)] [∀ n μ, Module k (D n μ)] [∀ n μ, FiniteDimensional k (D n μ)]
  {T x : ∀ n μ, ℕ → End k (D n μ)}

/-- The top part of `D n μ` for the eigenvalue `c` is `D m ν`. -/
def IsTopOf (S : Finset k) (N : ℕ) (T x : ∀ n μ, ℕ → End k (D n μ)) (c : k) (n : ℕ) (μ : I n)
    (m : ℕ) (ν : I m) : Prop :=
  ∃ f : D m ν →ₗ[k] D n μ, Function.Injective f ∧
    Eqv m (T m ν) (x m ν) (T n μ) (x n μ) f ∧ Top S N n (T n μ) (x n μ) c m (LinearMap.range f)

/-- The multiplicity function of `D n μ`. -/
noncomputable def mult (S : Finset k) (N : ℕ) (x : ∀ n μ, ℕ → End k (D n μ)) (n : ℕ) (μ : I n)
    (w : ℕ → k) : ℕ := chS S N (x n μ) n w ⊤

variable (F : Family q S N B I D T x) {c : k} {n m : ℕ}

include F in
theorem exists_isTopOf (hn : n ≤ B) (c : k) (μ : I n) : ∃ m ≤ n, ∃ ν, IsTopOf S N T x c n μ m ν :=
    by
  obtain ⟨m, L, -, t⟩ := exists_top (F.aff n hn μ) (F.good n hn μ) c stab_top (F.simp n hn μ).ne_bot
  obtain ⟨ν, f, hf, e, rfl⟩ := F.sub n hn μ m t.le L t.simp
  exact ⟨m, t.le, ν, f, hf, e, t⟩

include F in
theorem isTopOf_inj (hn : n ≤ B) (hc : 1 + (q - 1) * c ≠ 0) {μ μ' : I n} {ν : I m}
    (h : IsTopOf S N T x c n μ m ν) (h' : IsTopOf S N T x c n μ' m ν) : μ = μ' := by
  obtain ⟨f, i, e, t⟩ := h
  obtain ⟨f', i', e', t'⟩ := h'
  exact F.label n hn μ μ' (iso_of_top (F.aff n hn μ) (F.aff n hn μ') (F.good n hn μ)
    (F.good n hn μ') hc (F.simp n hn μ) (F.simp n hn μ') i i' e e' t t')

include F in
theorem mult_isTopOf (hn : n ≤ B) (hc : 1 + (q - 1) * c ≠ 0) {μ : I n} {ν : I m}
    (h : IsTopOf S N T x c n μ m ν) {w : ℕ → k} (hw : ∀ l, m ≤ l → l < n → w l = c) :
    mult S N x n μ w = (n - m).factorial * mult S N x m ν w := by
  obtain ⟨f, i, e, t⟩ := h
  have hG := F.good n hn μ
  rw [mult, mult_top (F.aff n hn μ) hG hc (F.simp n hn μ) t hw, mult]
  congr 1
  rw [← chS_map i e.x w, Submodule.map_top, chS, chS]
  have h1 : (LinearMap.range f).map (pr S N (x n μ) n w) =
      (LinearMap.range f).map (pr S N (x n μ) m w) := by
    ext v; constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨u, hu, (pr_tow (F.aff n hn μ) t.base hG (r := 0) t.le hw u hu).symm⟩
    · rintro ⟨u, hu, rfl⟩
      exact ⟨u, hu, pr_tow (F.aff n hn μ) t.base hG (r := 0) t.le hw u hu⟩
  rw [h1]

include F in
theorem mult_isTopOf_zero (hn : n ≤ B) {μ : I n} {ν : I m}
    (h : IsTopOf S N T x c n μ m ν) (hm : 0 < m) {w : ℕ → k}
    (hw : ∀ l, m - 1 ≤ l → l < n → w l = c) : mult S N x n μ w = 0 := by
  obtain ⟨f, i, e, t⟩ := h
  exact mult_eq_zero (F.aff n hn μ) (F.good n hn μ) (F.simp n hn μ) t hm hw

include F in
theorem exists_mult_ne_zero (hn : n ≤ B) (μ : I n) : ∃ w, mult S N x n μ w ≠ 0 :=
  exists_chS_ne_zero (F.good n hn μ).ann (F.simp n hn μ).ne_bot

omit [∀ n μ, FiniteDimensional k (D n μ)] in
theorem mult_congr {μ : I n} {w w' : ℕ → k} (h : ∀ l < n, w l = w' l) :
    mult S N x n μ w = mult S N x n μ w' := chS_congr h _

include F in
/-- The level and the label of the top part are unique. -/
theorem isTopOf_unique (hn : n ≤ B) (hc : 1 + (q - 1) * c ≠ 0) {μ : I n} {m' : ℕ} {ν : I m}
    {ν' : I m'} (h : IsTopOf S N T x c n μ m ν) (h' : IsTopOf S N T x c n μ m' ν') :
    (⟨m, ν⟩ : Σ m, I m) = ⟨m', ν'⟩ := by
  have key : ∀ {m m' : ℕ} {ν : I m} {ν' : I m'}, IsTopOf S N T x c n μ m ν →
      IsTopOf S N T x c n μ m' ν' → m' ≤ m := by
    intro m m' ν ν' h h'
    by_contra hlt
    push_neg at hlt
    obtain ⟨w, hw⟩ := F.exists_mult_ne_zero (h.choose_spec.2.2.le.trans hn) ν
    let w' : ℕ → k := fun l => if l < m then w l else c
    have h1 := F.mult_isTopOf hn hc h (w := w') fun l hl _ => if_neg (by omega)
    rw [F.mult_isTopOf_zero hn h' (by omega) fun l hl _ => if_neg (by omega),
      mult_congr (w' := w) fun l hl => if_pos hl] at h1
    exact Nat.mul_ne_zero (Nat.factorial_ne_zero _) hw h1.symm
  obtain rfl : m = m' := le_antisymm (key h' h) (key h h')
  obtain ⟨f, i, e, t⟩ := h
  obtain ⟨f', i', e', t'⟩ := h'
  have hr : LinearMap.range f ≤ LinearMap.range f' := fun v hv =>
    mem_of_scalar (F.aff n hn μ) t'.base (F.good n hn μ) hc (r := n - m)
      (by have := t.le; omega) (mem_small (F.aff n hn μ) (F.good n hn μ) hc (F.simp n hn μ) t'
        fun l hl hl' => nil_tow (F.aff n hn μ) t.base (F.good n hn μ) (r := 0) t.le hl hl' v hv)
      fun l hl hl' => t.base.scalar l hl hl' v hv
  have hr' := t'.simp.eq _ hr t.simp.stab t.simp.ne_bot
  let g : D m ν ≃ₗ[k] D m ν' := (LinearEquiv.ofInjective f i).trans
    ((LinearEquiv.ofEq _ _ hr').trans (LinearEquiv.ofInjective f' i').symm)
  have hg : ∀ v, f' (g v) = f v := fun v => by
    have := LinearEquiv.apply_symm_apply (LinearEquiv.ofInjective f' i')
      (LinearEquiv.ofEq _ _ hr' (LinearEquiv.ofInjective f i v))
    exact congrArg Subtype.val this
  rw [F.label m (t.le.trans hn) ν ν' ⟨g, fun j hj v => i' (by
    rw [e'.T j hj]; erw [hg, hg, e.T j hj]), fun l hl v => i' (by
    rw [e'.x l hl]; erw [hg, hg, e.x l hl])⟩]

variable [∀ n, Fintype (I n)] [∀ n, LinearOrder (I n)]

include F in
/-- Removing the letters `c` from a combination of multiplicity functions. -/
theorem peel (hn : n ≤ B) (hc : 1 + (q - 1) * c ≠ 0) (a : I n → ℤ)
    (ha : ∀ μ, a μ ≠ 0 → ∀ m' ν, IsTopOf S N T x c n μ m' ν → m ≤ m') :
    ∃ b : I m → ℤ, (∀ w : ℕ → k, (∀ l, m ≤ l → l < n → w l = c) →
        ∑ μ, a μ * mult S N x n μ w = (n - m).factorial * ∑ ν, b ν * mult S N x m ν w) ∧
      (∀ μ ν, IsTopOf S N T x c n μ m ν → b ν = a μ) ∧
      ∀ ν, b ν ≠ 0 → ∃ μ, IsTopOf S N T x c n μ m ν ∧ a μ ≠ 0 := by
  have h1 : ∀ μ, ∃ β : I m → ℤ, (∀ w : ℕ → k, (∀ l, m ≤ l → l < n → w l = c) →
        a μ * mult S N x n μ w = (n - m).factorial * ∑ ν, β ν * mult S N x m ν w) ∧
      (∀ ν, IsTopOf S N T x c n μ m ν → β ν = a μ) ∧
      ∀ ν, β ν ≠ 0 → IsTopOf S N T x c n μ m ν ∧ a μ ≠ 0 := by
    intro μ
    by_cases h : ∃ ν, IsTopOf S N T x c n μ m ν
    · obtain ⟨ν, hν⟩ := h
      refine ⟨Pi.single ν (a μ), fun w hw => ?_, fun ν' h' => ?_, fun ν' h' => ?_⟩
      · rw [sum_eq_single ν, Pi.single_eq_same, F.mult_isTopOf hn hc hν hw]
        · push_cast; ring
        · intro ν' _ h2; rw [Pi.single_eq_of_ne h2, zero_mul]
        · intro h2; exact absurd (mem_univ _) h2
      · have := F.isTopOf_unique hn hc hν h'
        simp only [Sigma.mk.injEq, heq_eq_eq, true_and] at this
        rw [this, Pi.single_eq_same]
      · by_cases h2 : ν' = ν
        · rw [h2, Pi.single_eq_same] at h'; exact ⟨h2 ▸ hν, h'⟩
        · rw [Pi.single_eq_of_ne h2] at h'; exact absurd rfl h'
    · refine ⟨0, fun w hw => ?_, fun ν h' => absurd ⟨ν, h'⟩ h, fun ν h' => absurd rfl h'⟩
      by_cases h0 : a μ = 0
      · simp [h0]
      · obtain ⟨m', hm', ν', hν'⟩ := F.exists_isTopOf hn c μ
        have h2 := ha μ h0 m' ν' hν'
        have h3 : m < m' := lt_of_le_of_ne h2 fun h3 => h (by subst h3; exact ⟨ν', hν'⟩)
        rw [F.mult_isTopOf_zero hn hν' (by omega) fun l hl hl' => hw l (by omega) hl']
        simp
  choose β b1 b2 b3 using h1
  refine ⟨fun ν => ∑ μ, β μ ν, fun w hw => ?_, fun μ ν h => ?_, fun ν h => ?_⟩
  · simp only [sum_mul]
    rw [sum_congr rfl fun μ _ => b1 μ w hw, ← mul_sum, sum_comm]
  · show ∑ μ', β μ' ν = a μ
    rw [sum_eq_single μ, b2 μ ν h]
    · intro μ' _ hne
      by_contra h2
      exact hne (F.isTopOf_inj hn hc (b3 μ' ν h2).1 h)
    · intro h2; exact absurd (mem_univ _) h2
  · obtain ⟨μ, -, h2⟩ := exists_ne_zero_of_sum_ne_zero h
    exact ⟨μ, b3 μ ν h2⟩

omit [∀ n, Fintype (I n)] [∀ n, LinearOrder (I n)] in
include F in
theorem letter_mem (hn : n ≤ B) {μ : I n} {w : ℕ → k} (hw : mult S N x n μ w ≠ 0) {l : ℕ}
    (hl : l < n) : w l ∈ S := by
  by_contra h
  refine hw (Submodule.finrank_eq_zero.2 ((Submodule.eq_bot_iff _).2 ?_))
  rintro _ ⟨v, -, rfl⟩
  have h1 := aeval_idem_apply_of_pow (pow_pr (F.good n hn μ) w v l hl) ((F.good n hn μ).ann l hl)
  rw [idem_of_notMem S N h, map_zero] at h1
  exact h1.symm

include F in
/-- **Independence.** The multiplicity functions of the modules `D n μ` are linearly independent. -/
theorem independent (hn : n ≤ B) (a : I n → ℤ)
    (h : ∀ w : ℕ → k, ∑ μ, a μ * mult S N x n μ w = 0) : a = 0 := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  by_contra hne
  obtain ⟨μ₀, h0⟩ := Function.ne_iff.1 hne
  obtain ⟨w₀, hw₀⟩ := F.exists_mult_ne_zero hn μ₀
  rcases Nat.eq_zero_or_pos n with rfl | hpos
  · have := F.zero
    have h1 := h w₀
    rw [sum_eq_single μ₀ (fun ν _ h2 => absurd (Subsingleton.elim ν μ₀) h2)
      fun h2 => absurd (mem_univ _) h2] at h1
    exact (mul_ne_zero h0 (Nat.cast_ne_zero.2 hw₀)) h1
  set c := w₀ (n - 1) with hc'
  have hc := F.unit c (F.letter_mem hn hw₀ (by omega))
  obtain ⟨m₀, hm₀, ν₀, t₀⟩ := F.exists_isTopOf hn c μ₀
  have hlt : m₀ < n := by
    refine lt_of_le_of_ne hm₀ fun h1 => hw₀ (F.mult_isTopOf_zero hn t₀
        (by omega) fun l hl hl' => ?_)
    rw [hc']; congr 1; omega
  obtain ⟨m, ⟨μ₁, ν₁, h1, t₁⟩, hmin⟩ := WellFounded.has_min
    (wellFounded_lt : WellFounded ((· < ·) : ℕ → ℕ → Prop))
    {m | ∃ μ ν, a μ ≠ 0 ∧ IsTopOf S N T x c n μ m ν} ⟨m₀, μ₀, ν₀, h0, t₀⟩
  have hmn : m < n := lt_of_le_of_lt (not_lt.1 (hmin m₀ ⟨μ₀, ν₀, h0, t₀⟩)) hlt
  obtain ⟨b, b1, b2, -⟩ := F.peel hn hc a (m := m) fun μ hμ m' ν hν =>
    not_lt.1 (hmin m' ⟨μ, ν, hμ, hν⟩)
  have h3 : b = 0 := ih m hmn (by omega) b fun w => by
    have h4 := b1 (fun l => if l < m then w l else c) fun l hl _ => if_neg (by omega)
    rw [h] at h4
    have h5 := (mul_eq_zero.1 h4.symm).resolve_left (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _))
    rw [← h5]
    exact sum_congr rfl fun ν _ => by rw [mult_congr fun l hl => (if_pos hl).symm]
  exact h1 (by rw [← b2 μ₁ ν₁ t₁, h3]; rfl)

include F in
/-- **Labels.** The map `sig` gives the top parts when, for every `μ`, a combination of
multiplicity functions with leading term `D n μ` has the leading term `D (sig μ)` after the letters
`c` are removed, and has no words with more letters `c`. -/
theorem isTopOf_of_leading (hn : n ≤ B) (hc : 1 + (q - 1) * c ≠ 0) (sig : I n → Σ m, I m)
    (hsig : Function.Injective sig) (hle : ∀ μ, (sig μ).1 ≤ n) (A : I n → I n → ℤ)
    (hA : ∀ μ ν, A μ ν ≠ 0 → ν ≤ μ) (A' : ∀ μ, I (sig μ).1 → ℤ) (hA' : ∀ μ, A' μ (sig μ).2 ≠ 0)
    (h1 : ∀ μ, ∀ w : ℕ → k, (∀ l, (sig μ).1 ≤ l → l < n → w l = c) →
      ∑ ν, A μ ν * mult S N x n ν w =
        (n - (sig μ).1).factorial * ∑ ν, A' μ ν * mult S N x (sig μ).1 ν w)
    (h2 : ∀ μ, 0 < (sig μ).1 → ∀ w : ℕ → k, (∀ l, (sig μ).1 - 1 ≤ l → l < n → w l = c) →
      ∑ ν, A μ ν * mult S N x n ν w = 0) (μ : I n) :
    IsTopOf S N T x c n μ (sig μ).1 (sig μ).2 := by
  -- from `Σ b ν D ν = 0` on the words with a tail of letters `c` to `b = 0`
  have ind : ∀ {m : ℕ}, m ≤ n → ∀ b : I m → ℤ,
      (∀ w : ℕ → k, (∀ l, m ≤ l → l < n → w l = c) → ∑ ν, b ν * mult S N x m ν w = 0) →
      b = 0 := fun {m} hm b hb => F.independent (hm.trans hn) b fun w => by
    rw [← hb (fun l => if l < m then w l else c) fun l hl _ => if_neg (by omega)]
    refine sum_congr rfl fun ν _ => ?_
    rw [mult_congr (w' := fun l => if l < m then w l else c) fun l hl => (if_pos hl).symm]
  have key : ∀ μ, ∃ μ', μ' ≤ μ ∧ IsTopOf S N T x c n μ' (sig μ).1 (sig μ).2 := by
    intro μ
    set m := (sig μ).1 with hm
    have hmin : ∀ ν, A μ ν ≠ 0 → ∀ m' ν', IsTopOf S N T x c n ν m' ν' → m ≤ m' := by
      by_contra hcon
      push_neg at hcon
      obtain ⟨ν₀, a0, m₀, ν₀', t₀, hlt⟩ := hcon
      obtain ⟨m₁, ⟨ν₁, ν₁', a1, t₁⟩, hmin⟩ := WellFounded.has_min
        (wellFounded_lt : WellFounded ((· < ·) : ℕ → ℕ → Prop))
        {m | ∃ ν ν', A μ ν ≠ 0 ∧ IsTopOf S N T x c n ν m ν'} ⟨m₀, ν₀, ν₀', a0, t₀⟩
      have h3 : m₁ < m := lt_of_le_of_lt (not_lt.1 (hmin m₀ ⟨ν₀, ν₀', a0, t₀⟩)) hlt
      have h4 := hle μ
      obtain ⟨b, b1, b2, -⟩ := F.peel hn hc (A μ) (m := m₁) fun ν hν m' ν' hν' =>
        not_lt.1 (hmin m' ⟨ν, ν', hν, hν'⟩)
      have h5 : b = 0 := ind (by omega) b fun w hw => by
        have h6 := b1 w hw
        rw [h2 μ (by omega) w fun l hl hl' => hw l (by omega) hl'] at h6
        exact (mul_eq_zero.1 h6.symm).resolve_left
          (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _))
      exact a1 (by rw [← b2 ν₁ ν₁' t₁, h5]; rfl)
    obtain ⟨b, b1, -, b3⟩ := F.peel hn hc (A μ) hmin
    have h5 : b - A' μ = 0 := ind (hle μ) _ fun w hw => by
      have h6 := (b1 w hw).symm.trans (h1 μ w hw)
      have h7 := mul_left_cancel₀ (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)) h6
      simp only [Pi.sub_apply, sub_mul, sum_sub_distrib]
      rw [h7, sub_self]
    obtain ⟨μ', t, a⟩ := b3 (sig μ).2 (by rw [sub_eq_zero.1 h5]; exact hA' μ)
    exact ⟨μ', hA μ μ' a, t⟩
  choose g g1 g2 using key
  have ginj : Function.Injective g := fun μ μ' h => hsig
    (F.isTopOf_unique hn hc (g2 μ) (h ▸ g2 μ'))
  have gid : ∀ μ, g μ = μ := by
    intro μ
    induction μ using WellFoundedLT.induction with
    | _ μ ih =>
    by_contra h
    exact h (ginj (ih (g μ) (lt_of_le_of_ne (g1 μ) h)))
  have := g2 μ
  rwa [gid μ] at this

omit [∀ n, Fintype (I n)] [∀ n, LinearOrder (I n)] in
include F in
/-- **Branching.** If `D (n + 1) μ` and `D n κ` have the same top part, then `D n κ` is the only
simple submodule, for `n` strands, of the generalised `c`-eigenspace of `x n` on `D (n + 1) μ`. -/
theorem socle_label (hn : n + 1 ≤ B) (hc : 1 + (q - 1) * c ≠ 0) {μ : I (n + 1)} {κ : I n}
    {ν : I m} (h : IsTopOf S N T x c (n + 1) μ m ν) (h' : IsTopOf S N T x c n κ m ν) :
    ∃ f : D n κ →ₗ[k] D (n + 1) μ, Function.Injective f ∧
      Eqv n (T n κ) (x n κ) (T (n + 1) μ) (x (n + 1) μ) f ∧
      (∀ v, ((x (n + 1) μ n - algebraMap k (End k (D (n + 1) μ)) c) ^ N) (f v) = 0) ∧
      ∀ V, Simp n (T (n + 1) μ) (x (n + 1) μ) V →
        (∀ v ∈ V, ((x (n + 1) μ n - algebraMap k (End k (D (n + 1) μ)) c) ^ N) v = 0) →
        V = LinearMap.range f := by
  have hm : m ≤ n := h'.choose_spec.2.2.le
  obtain ⟨f₀, i₀, e₀, t₀⟩ := h
  have H := F.aff _ hn μ
  have G := F.good _ hn μ
  have M := F.simp _ hn μ
  set y := x (n + 1) μ n - algebraMap k (End k (D (n + 1) μ)) c with hy
  have yc : ∀ {g : End k (D (n + 1) μ)}, (∀ v, g (x (n + 1) μ n v) = x (n + 1) μ n (g v)) →
      ∀ v ∈ LinearMap.ker (y ^ N), g v ∈ LinearMap.ker (y ^ N) := by
    intro g hg v hv
    have h1 : Commute (y ^ N) g :=
      (Commute.sub_left (show Commute (x (n + 1) μ n) g from LinearMap.ext fun v => (hg v).symm)
        (Algebra.commutes c g)).pow_left N
    have h2 := LinearMap.congr_fun h1 v
    rw [Module.End.mul_apply, Module.End.mul_apply, LinearMap.mem_ker.1 hv, map_zero] at h2
    exact h2
  have sK : Stab n (T (n + 1) μ) (x (n + 1) μ) (LinearMap.ker (y ^ N)) :=
    ⟨fun j hj => yc fun v => H.Tx_far j n (by omega) (by omega) (by omega) (by omega) v,
      fun l hl => yc fun v => H.xx l (by omega) n (by omega) v⟩
  have hL : LinearMap.range f₀ ≤ LinearMap.ker (y ^ N) := fun v hv =>
    nil_tow H t₀.base G (r := 0) t₀.le hm n.lt_succ_self v hv
  obtain ⟨V, hVK, hV⟩ := exists_simp sK fun h0 => t₀.simp.ne_bot (eq_bot_iff.2 (h0 ▸ hL))
  obtain ⟨κ', f, i, e, rfl⟩ := F.sub _ hn μ n n.le_succ V hV
  have hLV := (le_of_simple hc H G M t₀ hV hVK).2
  -- the top part of the submodule
  let g : D m ν →ₗ[k] D n κ' := (LinearEquiv.ofInjective f i).symm.toLinearMap ∘ₗ
    f₀.codRestrict (LinearMap.range f) fun v => hLV ⟨v, rfl⟩
  have hg : ∀ v, f (g v) = f₀ v := fun v => congrArg Subtype.val
    ((LinearEquiv.ofInjective f i).apply_symm_apply
      (f₀.codRestrict (LinearMap.range f) (fun v => hLV ⟨v, rfl⟩) v))
  have eg : Eqv m (T m ν) (x m ν) (T n κ') (x n κ') g :=
    ⟨fun j hj v => i (by rw [e.T j (by omega), hg, hg, e₀.T j hj]),
      fun l hl v => i (by rw [e.x l (by omega), hg, hg, e₀.x l hl])⟩
  have ig : Function.Injective g := fun v v' h => i₀ (by rw [← hg, ← hg, h])
  have rg : (LinearMap.range g).map f = LinearMap.range f₀ := by
    rw [← LinearMap.range_comp]; congr 1; exact LinearMap.ext hg
  have sg : Simp m (T n κ') (x n κ') (LinearMap.range g) :=
    Simp.of_injective i (e.mono hm) (by rw [rg]; exact t₀.simp)
  have cg : ∀ l, m ≤ l → l < n → ∀ v ∈ LinearMap.range g, x n κ' l v = c • v :=
    fun l hl hl' v hv => i (by
      rw [e.x l hl', map_smul]
      exact t₀.base.scalar l hl (by omega) _ (rg ▸ ⟨v, hv, rfl⟩))
  have bn : Base n (T (n + 1) μ) (x (n + 1) μ) c m (LinearMap.range f₀) :=
    ⟨t₀.base.T_mem, fun l hl => t₀.base.x_mem l (by omega),
      fun l hl hl' => t₀.base.scalar l hl (by omega)⟩
  have top' : IsTopOf S N T x c n κ' m ν := by
    refine ⟨g, ig, eg, hm, ⟨sg.stab.1, fun l hl v hv => ?_, cg⟩, sg, fun w hm0 hw => ?_⟩
    · rcases Nat.lt_or_ge l m with h1 | h1
      · exact sg.stab.2 l h1 v hv
      · rw [cg l h1 hl v hv]; exact Submodule.smul_mem _ _ hv
    · rw [← chS_map i e.x w, rg]
      by_contra hne
      have hwc : ∀ l, m ≤ l → l < n → w l = c := fun l hl hl' =>
        word_of_scalar (G.mono n.le_succ) bn.x_mem hl' (bn.scalar l hl hl') hne
      have h1 := t₀.free (fun l => if l < n then w l else c) hm0
        (by simp only [show m - 1 < n by omega, if_true]; exact hw)
      refine hne (Submodule.finrank_eq_zero.2 ((Submodule.eq_bot_iff _).2 ?_))
      rintro _ ⟨v, hv, rfl⟩
      have h2 := pr_eq_zero_of_chS h1 hv
      rw [pr_tow H t₀.base G (r := 0) t₀.le (fun l hl hl' => by
        by_cases h3 : l < n
        · simp only [h3, if_true]; exact hwc l hl h3
        · simp only [h3, if_false]) v hv] at h2
      rw [pr_tow (H.mono n.le_succ) bn (G.mono n.le_succ) (r := 0) hm hwc v hv, ← h2]
      exact LinearMap.congr_fun (pr_congr fun l hl =>
        (if_pos (show l < n by omega)).symm) v
  obtain rfl : κ' = κ := F.isTopOf_inj (by omega) hc top' h'
  exact ⟨f, i, e, fun v => hVK ⟨v, rfl⟩, fun W hW hWc => socle_unique hc H G M hW hV hWc hVK⟩

end Family

end ModularBranching

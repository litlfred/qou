import QOU.EightfoldWay.FermiPairWedge

/-!
# QOU.EightfoldWay.HeckeSignChannelIsFermi — the Hecke sign channel is Fermi exchange

`FermiPairWedge` takes **Fermi exchange** `f j i = -f i j` on a strand pair as an input. This
module replaces that input by a statement about the braiding.

Two strands labelled by `Fin n` carry a pair state `f : Fin n → Fin n → K`, the coefficients
of `Σ f k l · e_k ⊗ e_l`. The standard (Jimbo) braiding `braid q` acts by
`e_i ⊗ e_i ↦ q e_i ⊗ e_i`, `e_i ⊗ e_j ↦ e_j ⊗ e_i` and
`e_j ⊗ e_i ↦ e_i ⊗ e_j + (q - q⁻¹) e_j ⊗ e_i` for `i < j`.

* `braid_hecke` — `braid q` satisfies the Hecke relation `σ² = (q - q⁻¹) σ + 1`, so its
  eigenvalues are `q` and `-q⁻¹` (AGENTS.md §7a: symmetric and antisymmetric channels).
* `sign_iff` — for `q`, `q² + 1` units, a pair state is in the `-q⁻¹` channel iff it vanishes on
  equal labels and `f l k = -q⁻¹ f k l` for `k < l`. Equal labels are excluded for every such
  `q`, not only at `q = 1` (a `q`-Pauli exclusion).
* `sym_iff` — the `q` channel is `f l k = q f k l` for `k < l`, with the diagonal free.
* `sign_ext` — a sign-channel state is fixed by its values on `k < l` (the `q`-wedges).
* `sign_one_iff_fermi` — at `q = 1`, on `Fin 5` over `ℚ`, the sign channel is exactly
  `FermiPairWedge.IsFermi`. So every Fermi-pair result there is a result about the
  `-q⁻¹` eigenspace of the braiding.

* `sign_mirror_iff_rev` — the mirror `q ↦ q⁻¹` acts on pair states as index reversal and
  keeps the strand count. It cannot exchange the even and odd exterior parts, so the photon's
  handedness (a mirror datum) does not fix the even/odd choice (a complement datum).

## What stays an input

That a matter strand pair lives in the `-q⁻¹` channel and not the `q` channel. The braiding
supplies the two channels and their content; it does not choose between them. Spin–statistics
is still not derived.

Base ring: a generic commutative ring `K` (§7c); the specialisation is over `ℚ`. No empirical input.
-/

namespace QOU.EightfoldWay.HeckeSignChannelIsFermi

variable {K : Type*} [CommRing K] {n : ℕ}

/-! Over a commutative ring, `q⁻¹` is `Ring.inverse q` (the inverse over a field), and `q`,
`q² + 1` are units (over a field: `q ≠ 0`, `q² + 1 ≠ 0`). -/

/-- The Jimbo braiding on pair coefficients: `(braid q f) k l` is the coefficient of
`e_k ⊗ e_l` in `σ (Σ f i j e_i ⊗ e_j)`. -/
noncomputable def braid (q : K) (f : Fin n → Fin n → K) (k l : Fin n) : K :=
  if k = l then q * f k k
  else if k < l then f l k
  else f l k + (q - Ring.inverse q) * f k l

/-- Pair state in the `-q⁻¹` (sign) channel. -/
def IsSignState (q : K) (f : Fin n → Fin n → K) : Prop :=
  ∀ k l, braid q f k l = -Ring.inverse q * f k l

/-- Pair state in the `q` (symmetric) channel. -/
def IsSymState (q : K) (f : Fin n → Fin n → K) : Prop :=
  ∀ k l, braid q f k l = q * f k l

/-- The braiding satisfies the Hecke relation `σ² = (q - q⁻¹) σ + 1`. -/
theorem braid_hecke {q : K} (hq : IsUnit q) (f : Fin n → Fin n → K) (k l : Fin n) :
    braid q (braid q f) k l = (q - Ring.inverse q) * braid q f k l + f k l := by
  rcases lt_trichotomy k l with hkl | rfl | hkl
  · have h1 : k ≠ l := ne_of_lt hkl
    have h2 : l ≠ k := (ne_of_lt hkl).symm
    have h3 : ¬ l < k := not_lt.mpr hkl.le
    simp only [braid, h1, h2, h3, hkl, if_false, if_true]
    ring
  · have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
    simp only [braid, if_true]
    linear_combination (f k k) * h1
  · have h1 : k ≠ l := (ne_of_lt hkl).symm
    have h2 : l ≠ k := ne_of_lt hkl
    have h3 : ¬ k < l := not_lt.mpr hkl.le
    simp only [braid, h1, h2, h3, hkl, if_false, if_true]
    ring

private theorem two_unit {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    IsUnit (q + Ring.inverse q) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have : q * (q + Ring.inverse q) = q ^ 2 + 1 := by linear_combination h1
  exact isUnit_of_mul_isUnit_right (this ▸ h2)

/-- The sign channel: zero on equal labels, `f l k = -q⁻¹ f k l` above the diagonal. -/
theorem sign_iff {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (f : Fin n → Fin n → K) :
    IsSignState q f ↔ (∀ k, f k k = 0) ∧ ∀ k l, k < l → f l k = -Ring.inverse q * f k l := by
  constructor
  · intro h
    refine ⟨fun k => ?_, fun k l hkl => ?_⟩
    · have hk := h k k
      simp only [braid, if_true] at hk
      have : (q + Ring.inverse q) * f k k = 0 := by linear_combination hk
      exact (two_unit hq h2).mul_right_eq_zero.mp this
    · have hk := h k l
      simp only [braid, ne_of_lt hkl, hkl, if_false, if_true] at hk
      exact hk
  · rintro ⟨hd, ho⟩ k l
    rcases lt_trichotomy k l with hkl | rfl | hkl
    · simp only [braid, ne_of_lt hkl, hkl, if_false, if_true]
      exact ho k l hkl
    · simp only [braid, if_true, hd k, mul_zero]
    · have h1 : k ≠ l := (ne_of_lt hkl).symm
      have h3 : ¬ k < l := not_lt.mpr hkl.le
      simp only [braid, h1, h3, if_false]
      rw [ho l k hkl]
      have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
      linear_combination (-(f l k)) * h1

/-- The symmetric channel: `f l k = q f k l` above the diagonal, diagonal free. -/
theorem sym_iff {q : K} (hq : IsUnit q) (f : Fin n → Fin n → K) :
    IsSymState q f ↔ ∀ k l, k < l → f l k = q * f k l := by
  constructor
  · intro h k l hkl
    have hk := h k l
    simp only [braid, ne_of_lt hkl, hkl, if_false, if_true] at hk
    exact hk
  · intro ho k l
    rcases lt_trichotomy k l with hkl | rfl | hkl
    · simp only [braid, ne_of_lt hkl, hkl, if_false, if_true]
      exact ho k l hkl
    · simp only [braid, if_true]
    · have h1 : k ≠ l := (ne_of_lt hkl).symm
      have h3 : ¬ k < l := not_lt.mpr hkl.le
      simp only [braid, h1, h3, if_false]
      rw [ho l k hkl]
      have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
      linear_combination (-(f l k)) * hqi

/-- Every diagonal state `e_i ⊗ e_i` lies in the symmetric channel, for every `q`. -/
theorem diag_isSym (q : K) (i : Fin n) :
    IsSymState q (fun k l => if k = i ∧ l = i then (1 : K) else 0) := by
  intro k l
  rcases lt_trichotomy k l with hkl | rfl | hkl
  · have h1 : k ≠ l := ne_of_lt hkl
    simp only [braid, h1, hkl, if_false, if_true]
    by_cases hk : k = i
    · subst hk; simp [h1.symm]
    · simp [hk]
  · simp [braid]
  · have h1 : k ≠ l := (ne_of_lt hkl).symm
    have h3 : ¬ k < l := not_lt.mpr hkl.le
    simp only [braid, h1, h3, if_false]
    by_cases hk : k = i
    · subst hk; simp [h1.symm]
    · simp [hk]

/-- A sign-channel state is determined by its values on `k < l`. -/
theorem sign_ext {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) {f g : Fin n → Fin n → K}
    (hf : IsSignState q f) (hg : IsSignState q g) (h : ∀ k l, k < l → f k l = g k l) :
    f = g := by
  obtain ⟨fd, fo⟩ := (sign_iff hq h2 f).mp hf
  obtain ⟨gd, go⟩ := (sign_iff hq h2 g).mp hg
  funext k l
  rcases lt_trichotomy k l with hkl | rfl | hkl
  · exact h k l hkl
  · rw [fd, gd]
  · rw [fo l k hkl, go l k hkl, h l k hkl]

/-- At `q = 1`, on `Fin 5` over `ℚ`, the Hecke sign channel is exactly Fermi exchange. -/
theorem sign_one_iff_fermi (f : Fin 5 → Fin 5 → ℚ) :
    IsSignState (1 : ℚ) f ↔ FermiPairWedge.IsFermi f := by
  rw [sign_iff isUnit_one (by norm_num) f]
  constructor
  · rintro ⟨hd, ho⟩ i j
    rcases lt_trichotomy i j with hij | rfl | hij
    · rw [ho i j hij]; simp
    · rw [hd]; simp
    · rw [ho j i hij]; simp
  · intro hf
    refine ⟨FermiPairWedge.fermi_diag_zero hf, fun k l _ => ?_⟩
    rw [hf k l]; simp

/-- At `q = 1` the symmetric channel is `f j i = f i j`. -/
theorem sym_one_iff (f : Fin n → Fin n → ℚ) :
    IsSymState (1 : ℚ) f ↔ ∀ i j, f j i = f i j := by
  rw [sym_iff isUnit_one f]
  constructor
  · intro ho i j
    rcases lt_trichotomy i j with hij | rfl | hij
    · rw [ho i j hij, one_mul]
    · rfl
    · rw [ho j i hij, one_mul]
  · intro hs k l _
    rw [hs k l, one_mul]

/-- **The mirror `q ↦ q⁻¹` is index reversal, and keeps the strand count.**  A pair state is in
the `-q⁻¹` channel iff its index-reversed state is in the `-q` channel (the sign channel at
`q⁻¹`).  So the mirror maps a two-strand wedge to a two-strand wedge: it does not move a state
between degree `k` and degree `n - k`, and cannot exchange the even and odd exterior parts. -/
theorem sign_mirror_iff_rev {q : K} (hq : IsUnit q) (f : Fin n → Fin n → K) :
    IsSignState q f ↔ IsSignState (Ring.inverse q) (fun k l => f (Fin.rev k) (Fin.rev l)) := by
  obtain ⟨u, rfl⟩ := hq
  have hi : Ring.inverse (Ring.inverse (u : K)) = u := by
    rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  have h1 : (u : K) * Ring.inverse (u : K) = 1 := Ring.mul_inverse_cancel _ u.isUnit
  unfold IsSignState braid
  rw [hi]
  constructor
  · intro h k l
    have a := h (Fin.rev k) (Fin.rev l)
    have b := h (Fin.rev l) (Fin.rev k)
    simp only [Fin.rev_inj, Fin.rev_lt_rev] at a b
    rcases lt_trichotomy k l with c | rfl | c
    · simp only [c.ne, c.ne', c, c.not_gt, if_true, if_false] at a b ⊢
      linear_combination (u:K) * b - f (Fin.rev l) (Fin.rev k) * h1
    · simp only [if_true] at a ⊢; linear_combination a
    · simp only [c.ne, c.ne', c, c.not_gt, if_true, if_false] at a b ⊢
      linear_combination a
  · intro h k l
    have a := h (Fin.rev k) (Fin.rev l)
    have b := h (Fin.rev l) (Fin.rev k)
    simp only [Fin.rev_inj, Fin.rev_lt_rev, Fin.rev_rev] at a b
    rcases lt_trichotomy k l with c | rfl | c
    · simp only [c.ne, c.ne', c, c.not_gt, if_true, if_false] at a b ⊢
      linear_combination Ring.inverse (u:K) * b - f l k * h1
    · simp only [if_true] at a ⊢; linear_combination a
    · simp only [c.ne, c.ne', c, c.not_gt, if_true, if_false] at a b ⊢
      linear_combination a

/-- **The Hecke sign channel is Fermi exchange.** For the two-strand braiding `σ` on coefficients:
1. `σ² = (q - q⁻¹) σ + 1`, and both `q` and `-q⁻¹` occur: `e_i ⊗ e_i` is in the `q` channel and
   `e_k ⊗ e_l - q⁻¹ e_l ⊗ e_k` (`k < l`) in the `-q⁻¹` channel.
2. If `q² + 1` is a unit, `σ x = -q⁻¹ x` exactly when `f_{kk} = 0` and `f_{lk} = -q⁻¹ f_{kl}` for
   `k < l`.
3. `σ x = q x` exactly when `f_{lk} = q f_{kl}` for `k < l`.
4. At `q = 1` the sign channel is `f_{ji} = -f_{ij}`.
5. Index reversal exchanges the sign channels at `q` and at `q⁻¹`. -/
theorem hecke_sign_channel_is_fermi {q : K} (hq : IsUnit q) :
    ((∀ (f : Fin n → Fin n → K) (k l), braid q (braid q f) k l
        = (q - Ring.inverse q) * braid q f k l + f k l) ∧
      (∀ i : Fin n, IsSymState q (fun k l => if k = i ∧ l = i then (1 : K) else 0)) ∧
      ∀ i j : Fin n, i < j → IsSignState q (fun k l =>
        if k = i ∧ l = j then (1 : K) else if k = j ∧ l = i then -Ring.inverse q else 0)) ∧
    (IsUnit (q ^ 2 + 1) → ∀ f : Fin n → Fin n → K, IsSignState q f ↔
      (∀ k, f k k = 0) ∧ ∀ k l, k < l → f l k = -Ring.inverse q * f k l) ∧
    (∀ f : Fin n → Fin n → K, IsSymState q f ↔ ∀ k l, k < l → f l k = q * f k l) ∧
    (∀ f : Fin n → Fin n → K, IsSignState (1 : K) f ↔ ∀ i j, f j i = -f i j) ∧
    (∀ f : Fin n → Fin n → K, IsSignState q f ↔
      IsSignState (Ring.inverse q) (fun k l => f (Fin.rev k) (Fin.rev l))) := by
  refine ⟨⟨braid_hecke hq, diag_isSym q, fun i j hij k l => ?_⟩, fun h2 f => sign_iff hq h2 f,
    fun f => sym_iff hq f, fun f => ?_, fun f => sign_mirror_iff_rev hq f⟩
  · have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
    have hne := hij.ne
    unfold braid
    rcases lt_trichotomy k l with h | rfl | h
    · rw [if_neg h.ne, if_pos h]
      by_cases hk : k = i ∧ l = j
      · obtain ⟨rfl, rfl⟩ := hk
        simp [hne, hne.symm]
      · have h3 : ¬ (l = i ∧ k = j) := fun h' => by
          rw [h'.1, h'.2] at h; exact lt_asymm h hij
        have h4 : ¬ (k = j ∧ l = i) := fun h' => h3 ⟨h'.2, h'.1⟩
        have h5 : ¬ (l = j ∧ k = i) := fun h' => hk ⟨h'.2, h'.1⟩
        beta_reduce
        rw [if_neg h3, if_neg h5, if_neg hk, if_neg h4, mul_zero]
    · have h3 : ¬ (k = i ∧ k = j) := fun h' => hne (h'.1.symm.trans h'.2)
      have h4 : ¬ (k = j ∧ k = i) := fun h' => h3 ⟨h'.2, h'.1⟩
      simp only [if_true, if_neg h3, if_neg h4, mul_zero]
    · rw [if_neg h.ne', if_neg h.not_gt]
      by_cases hk : k = j ∧ l = i
      · obtain ⟨rfl, rfl⟩ := hk
        simp only [hne, hne.symm, and_self, if_true, if_false]
        linear_combination -h1
      · have h3 : ¬ (k = i ∧ l = j) := fun h' => by
          rw [h'.1, h'.2] at h; exact lt_asymm h hij
        have h4 : ¬ (l = i ∧ k = j) := fun h' => hk ⟨h'.2, h'.1⟩
        have h5 : ¬ (l = j ∧ k = i) := fun h' => h3 ⟨h'.2, h'.1⟩
        beta_reduce
        rw [if_neg h4, if_neg h5, if_neg h3, if_neg hk, mul_zero, mul_zero, add_zero]
  · refine forall₂_congr fun k l => ?_
    rw [Ring.inverse_one, neg_one_mul]
    refine Eq.congr_left ?_
    unfold braid
    rw [Ring.inverse_one, sub_self, zero_mul, add_zero, one_mul]
    rcases eq_or_ne k l with rfl | h
    · rw [if_pos rfl]
    · rw [if_neg h, ite_self]

end QOU.EightfoldWay.HeckeSignChannelIsFermi

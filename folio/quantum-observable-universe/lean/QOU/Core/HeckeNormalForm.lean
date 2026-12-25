import Mathlib.GroupTheory.Perm.Support
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# A computable normal form for the Hecke algebra `Hₙ(q)` (right regular action)

The Iwahori–Hecke algebra `H_{n+1}(q)` has the standard basis `T_u`, `u ∈ S_{n+1}`,
and right multiplication by a generator is given by the descent rule

  `T_u σᵢ = T_{u sᵢ}`                 if `u(i) < u(i+1)`,
  `T_u σᵢ = T_{u sᵢ} + h · T_u`        if `u(i) > u(i+1)`,

with `h = q − q⁻¹` (Iwahori 1964; Geck–Pfeiffer, *Characters of finite Coxeter
groups*, §4.4; Mathas, *Iwahori–Hecke algebras and Schur algebras*, §1.2). On a
coefficient vector `v : S_{n+1} → R` this reads

  `(v · σᵢ)(u) = v(u sᵢ) + [u(i) > u(i+1)] · h · v(u)`.

This file defines that action for every `n` over any commutative ring `R`, with
`h` a free parameter, and the normal form of a braid word as the action of the
word on `T_1`. It is computable whenever `R` is.

Proved here for all `n`:
* `ms_quad`: the quadratic relation `σᵢ² = h σᵢ + 1`;
* `ms_far`: far commutativity `σᵢ σⱼ = σⱼ σᵢ` for `|i − j| ≥ 2`;
* `ms_add`, `ms_smul`: the action is linear.

* `ms_braid`: the braid relation `σᵢ σᵢ₊₁ σᵢ = σᵢ₊₁ σᵢ σᵢ₊₁`.

So `nf` respects every defining relation of `H_{n+1}(q)`, and the action of a
braid word depends only on its image in the Hecke algebra. The basis property
(that the `T_u` are linearly independent, so `nf` is injective on `H_{n+1}(q)`)
is the classical theorem cited above and is not reproved here; for ranks 3
and 4 it is proved by explicit tables in `MassTheory/HeckeThreeBasis` and
`MassTheory/MTower/HeckeH4Model`.
-/

set_option autoImplicit false

namespace QOU.Core.HeckeNormalForm

variable {R : Type*} [CommRing R]

/-- The simple transposition `sᵢ = (i  i+1)` in `S_{n+1}`. -/
def s {n : ℕ} (i : Fin n) : Equiv.Perm (Fin (n + 1)) :=
  Equiv.swap i.castSucc i.succ

/-- `u` has a right descent at `i`: `u(i) > u(i+1)`. -/
def desc {n : ℕ} (i : Fin n) (u : Equiv.Perm (Fin (n + 1))) : Prop :=
  u i.succ < u i.castSucc

instance {n : ℕ} (i : Fin n) (u : Equiv.Perm (Fin (n + 1))) : Decidable (desc i u) := by
  unfold desc; infer_instance

/-- Right action of `σᵢ` on coefficient vectors over `S_{n+1}`. -/
def ms {n : ℕ} (h : R) (i : Fin n) (v : Equiv.Perm (Fin (n + 1)) → R) :
    Equiv.Perm (Fin (n + 1)) → R :=
  fun u => v (u * s i) + if desc i u then h * v u else 0

/-- Right action along a word in the generators. -/
def act {n : ℕ} (h : R) (v : Equiv.Perm (Fin (n + 1)) → R) :
    List (Fin n) → Equiv.Perm (Fin (n + 1)) → R
  | [] => v
  | i :: l => act h (ms h i v) l

/-- The basis vector `T_1`. -/
def one {n : ℕ} : Equiv.Perm (Fin (n + 1)) → R := fun u => if u = 1 then 1 else 0

/-- Normal form of a braid word in the generators: its coordinates in the
basis `T_u`. -/
def nf {n : ℕ} (h : R) (l : List (Fin n)) : Equiv.Perm (Fin (n + 1)) → R :=
  act h one l

theorem s_mul_self {n : ℕ} (i : Fin n) : s i * s i = 1 := by
  simp [s]

theorem castSucc_ne_succ {n : ℕ} (i : Fin n) : i.castSucc ≠ i.succ :=
  Fin.castSucc_lt_succ (i := i) |>.ne

theorem mul_s_apply_castSucc {n : ℕ} (i : Fin n) (u : Equiv.Perm (Fin (n + 1))) :
    (u * s i) i.castSucc = u i.succ := by
  simp [s, Equiv.Perm.mul_apply, Equiv.swap_apply_left]

theorem mul_s_apply_succ {n : ℕ} (i : Fin n) (u : Equiv.Perm (Fin (n + 1))) :
    (u * s i) i.succ = u i.castSucc := by
  simp [s, Equiv.Perm.mul_apply, Equiv.swap_apply_right]

/-- Multiplying by `sᵢ` toggles the descent at `i`. -/
theorem desc_mul_s {n : ℕ} (i : Fin n) (u : Equiv.Perm (Fin (n + 1))) :
    desc i (u * s i) ↔ ¬ desc i u := by
  unfold desc
  rw [mul_s_apply_castSucc, mul_s_apply_succ]
  have hne : u i.castSucc ≠ u i.succ := fun h => castSucc_ne_succ i (u.injective h)
  constructor
  · intro h1 h2; exact absurd (lt_trans h1 h2) (lt_irrefl _)
  · intro h1; exact lt_of_le_of_ne (not_lt.mp h1) hne

theorem ms_add {n : ℕ} (h : R) (i : Fin n) (v w : Equiv.Perm (Fin (n + 1)) → R) :
    ms h i (v + w) = ms h i v + ms h i w := by
  funext u; simp only [ms, Pi.add_apply]; split_ifs <;> ring

theorem ms_smul {n : ℕ} (h c : R) (i : Fin n) (v : Equiv.Perm (Fin (n + 1)) → R) :
    ms h i (c • v) = c • ms h i v := by
  funext u; simp only [ms, Pi.smul_apply, smul_eq_mul]; split_ifs <;> ring

/-- The quadratic relation `σᵢ² = h σᵢ + 1`, for every `n`. -/
theorem ms_quad {n : ℕ} (h : R) (i : Fin n) (v : Equiv.Perm (Fin (n + 1)) → R) :
    ms h i (ms h i v) = h • ms h i v + v := by
  funext u
  have hu := desc_mul_s i u
  simp only [ms, Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_assoc, s_mul_self, mul_one]
  by_cases hd : desc i u
  · have : ¬ desc i (u * s i) := fun h' => (hu.mp h') hd
    simp only [if_neg this, if_pos hd]; ring
  · have : desc i (u * s i) := hu.mpr hd
    simp only [if_pos this, if_neg hd]; ring

/-- Indices at distance at least two give commuting transpositions. -/
theorem s_comm_far {n : ℕ} (i j : Fin n) (hij : i.val + 2 ≤ j.val) :
    s i * s j = s j * s i := by
  have hval : ∀ a b : Fin (n + 1), a.val ≠ b.val → a ≠ b := fun a b h e => h (congrArg Fin.val e)
  have h1 : i.castSucc ≠ j.castSucc := hval _ _ (by simp; omega)
  have h2 : i.castSucc ≠ j.succ := hval _ _ (by simp; omega)
  have h3 : i.succ ≠ j.castSucc := hval _ _ (by simp; omega)
  have h4 : i.succ ≠ j.succ := hval _ _ (by simp; omega)
  refine (Equiv.Perm.Disjoint.commute ?_).eq
  intro x
  by_cases hx : x = i.castSucc ∨ x = i.succ
  · right
    rcases hx with rfl | rfl
    · exact Equiv.swap_apply_of_ne_of_ne h1 h2
    · exact Equiv.swap_apply_of_ne_of_ne h3 h4
  · left
    push_neg at hx
    exact Equiv.swap_apply_of_ne_of_ne hx.1 hx.2

/-- `sⱼ` fixes `i` and `i + 1` when `i` and `j` are at distance at least two. -/
theorem s_fix_far {n : ℕ} (i j : Fin n) (hij : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    s j i.castSucc = i.castSucc ∧ s j i.succ = i.succ := by
  have hval : ∀ a b : Fin (n + 1), a.val ≠ b.val → a ≠ b :=
    fun a b h e => h (congrArg Fin.val e)
  unfold s
  constructor
  · exact Equiv.swap_apply_of_ne_of_ne (hval _ _ (by simp; omega)) (hval _ _ (by simp; omega))
  · exact Equiv.swap_apply_of_ne_of_ne (hval _ _ (by simp; omega)) (hval _ _ (by simp; omega))

/-- Multiplying by a far transposition does not change the descent at `i`. -/
theorem desc_mul_s_far {n : ℕ} (i j : Fin n) (hij : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val)
    (u : Equiv.Perm (Fin (n + 1))) : desc i (u * s j) ↔ desc i u := by
  obtain ⟨h1, h2⟩ := s_fix_far i j hij
  unfold desc
  simp only [Equiv.Perm.mul_apply, h1, h2]

/-- Far commutativity `σᵢ σⱼ = σⱼ σᵢ` for `|i − j| ≥ 2`, for every `n`. -/
theorem ms_far {n : ℕ} (h : R) (i j : Fin n) (hij : i.val + 2 ≤ j.val)
    (v : Equiv.Perm (Fin (n + 1)) → R) :
    ms h j (ms h i v) = ms h i (ms h j v) := by
  funext u
  have hc : s j * s i = s i * s j := (s_comm_far i j hij).symm
  have dij := desc_mul_s_far i j (Or.inl hij) u
  have dji := desc_mul_s_far j i (Or.inr hij) u
  simp only [ms, mul_assoc, hc]
  by_cases hi : desc i u <;> by_cases hj : desc j u <;>
    simp only [hi, hj, dij, dji, if_true, if_false] <;> ring

/-- Act along a word in the generators, appended. -/
theorem act_append {n : ℕ} (h : R) (l₁ l₂ : List (Fin n)) :
    ∀ v : Equiv.Perm (Fin (n + 1)) → R, act h v (l₁ ++ l₂) = act h (act h v l₁) l₂ := by
  induction l₁ with
  | nil => intro v; rfl
  | cons i l ih => intro v; exact ih (ms h i v)

/-- Normal forms respect the quadratic relation inside any word. -/
theorem nf_quad {n : ℕ} (h : R) (l₁ l₂ : List (Fin n)) (i : Fin n) :
    nf h (l₁ ++ [i, i] ++ l₂) = act h (h • act h (nf h l₁) [i] + nf h l₁) l₂ := by
  unfold nf
  rw [act_append, act_append]
  congr 1
  show ms h i (ms h i (act h one l₁)) = _
  rw [ms_quad]
  rfl

section Braid

variable {n : ℕ} (i j : Fin n) (hj : j.val = i.val + 1)
include hj

theorem succ_eq_castSucc_of_adj : i.succ = j.castSucc := by
  apply Fin.ext; simp [hj]

theorem castSucc_ne_succ_of_adj : i.castSucc ≠ j.succ := by
  intro e; have := congrArg Fin.val e; simp at this; omega

/-- The braid relation `sᵢ sⱼ sᵢ = sⱼ sᵢ sⱼ` for adjacent `j = i + 1`. -/
theorem s_braid : s i * s j * s i = s j * s i * s j := by
  have e := succ_eq_castSucc_of_adj i j hj
  have n02 := castSucc_ne_succ_of_adj i j hj
  have n01 := castSucc_ne_succ i
  have n12 := castSucc_ne_succ j
  unfold s
  rw [e] at n01 ⊢
  -- `p0 = i.castSucc`, `p1 = j.castSucc`, `p2 = j.succ`
  have L : Equiv.swap i.castSucc j.castSucc * Equiv.swap j.castSucc j.succ *
      Equiv.swap i.castSucc j.castSucc = Equiv.swap i.castSucc j.succ := by
    rw [Equiv.swap_comm i.castSucc j.castSucc, Equiv.swap_comm j.castSucc j.succ]
    exact Equiv.swap_mul_swap_mul_swap (Ne.symm n12) (Ne.symm n02)
  have Rr : Equiv.swap j.castSucc j.succ * Equiv.swap i.castSucc j.castSucc *
      Equiv.swap j.castSucc j.succ = Equiv.swap i.castSucc j.succ := by
    rw [Equiv.swap_mul_swap_mul_swap n01 n02, Equiv.swap_comm]
  rw [L, Rr]

/-- The braid relation `σᵢ σⱼ σᵢ = σⱼ σᵢ σⱼ` for adjacent `j = i + 1`, for every `n`. -/
theorem ms_braid (h : R) (v : Equiv.Perm (Fin (n + 1)) → R) :
    ms h i (ms h j (ms h i v)) = ms h j (ms h i (ms h j v)) := by
  have e := succ_eq_castSucc_of_adj i j hj
  have n02 := castSucc_ne_succ_of_adj i j hj
  have n01 := castSucc_ne_succ i
  have n12 := castSucc_ne_succ j
  rw [e] at n01
  have sa0 : s i i.castSucc = j.castSucc := by unfold s; rw [e]; exact Equiv.swap_apply_left _ _
  have sa1 : s i j.castSucc = i.castSucc := by unfold s; rw [e]; exact Equiv.swap_apply_right _ _
  have sa2 : s i j.succ = j.succ := by
    unfold s; rw [e]; exact Equiv.swap_apply_of_ne_of_ne (Ne.symm n02) (Ne.symm n12)
  have sb0 : s j i.castSucc = i.castSucc := by
    unfold s; exact Equiv.swap_apply_of_ne_of_ne n01 n02
  have sb1 : s j j.castSucc = j.succ := by unfold s; exact Equiv.swap_apply_left _ _
  have sb2 : s j j.succ = j.castSucc := by unfold s; exact Equiv.swap_apply_right _ _
  have di : ∀ w : Equiv.Perm (Fin (n + 1)), desc i w ↔ w j.castSucc < w i.castSucc := by
    intro w; unfold desc; rw [e]
  have dj : ∀ w : Equiv.Perm (Fin (n + 1)), desc j w ↔ w j.succ < w j.castSucc := by
    intro w; rfl
  have hb : s i * (s j * s i) = s j * (s i * s j) := by
    simpa only [mul_assoc] using s_braid i j hj
  have ii : s i * s i = 1 := s_mul_self i
  have jj : s j * s j = 1 := s_mul_self j
  funext u
  have u01 : u i.castSucc ≠ u j.castSucc := fun h' => n01 (u.injective h')
  have u02 : u i.castSucc ≠ u j.succ := fun h' => n02 (u.injective h')
  have u12 : u j.castSucc ≠ u j.succ := fun h' => n12 (u.injective h')
  simp only [ms, di, dj, Equiv.Perm.mul_apply, sa0, sa1, sa2, sb0, sb1, sb2, mul_assoc, hb,
    ii, jj, mul_one]
  generalize u i.castSucc = x at *
  generalize u j.castSucc = y at *
  generalize u j.succ = z at *
  rcases lt_or_gt_of_ne u01 with hxy | hxy <;>
  rcases lt_or_gt_of_ne u02 with hxz | hxz <;>
  rcases lt_or_gt_of_ne u12 with hyz | hyz <;>
  simp only [hxy, hxz, hyz, lt_asymm, if_true, if_false] <;>
  first
    | ring1
    | (exfalso; rw [Fin.lt_def] at hxy hxz hyz; omega)

end Braid

/-- The normal form is computable: over `ℤ` with `h = 3`, `σ₀² = 3σ₀ + 1` in `H₃`,
checked coordinate by coordinate by evaluation. -/
example : nf (n := 2) (3 : ℤ) [0, 0] = fun u => if u = 1 then 1 else if u = s 0 then 3 else 0 := by
  decide

/-- The braid relation on `T_1` at `h = 2`, evaluated in `H₄` (24 coordinates). -/
example : nf (n := 3) (2 : ℤ) [1, 2, 1] = nf (n := 3) (2 : ℤ) [2, 1, 2] := by
  decide

end QOU.Core.HeckeNormalForm

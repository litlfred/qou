/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.AdjointUnits
import Mathlib.GroupTheory.Perm.Fin

/-!
# The quantum adjoint representation: stable submodules are ideals

Let `R` be a commutative ring, `q` a unit of `R` and `V` a module with a basis `b 0, …, b m`, the
vector representation of `U_q(sl_{m+1})`:

`E i = unit i (i+1)`, `F i = unit (i+1) i`, `K i = diag (…, 1, q, q⁻¹, 1, …)`.

With `Δ E = E ⊗ 1 + K ⊗ E`, `Δ F = F ⊗ K⁻¹ + 1 ⊗ F`, the adjoint action on `End V = V ⊗ V*` is

`ad K x = K x K⁻¹`, `ad E x = E x - (K x K⁻¹) E`, `ad F x = (F x - x F) K`,

and the invariant functional is `qtr x = ∑ a, q^{2a} x_{aa}`, a unit multiple of the evaluation.

`quantum_stable_iff` : if `q³ - 1`, `q⁴ - 1` and `∑ a, q^{2a}` are units of `R`, the submodules of
`ker qtr` stable under this action are exactly the `I • ⊤ ⊓ ker qtr`, `I` an ideal of `R`. Over a
field (`quantum_irreducible`) `ker qtr` is therefore irreducible. For `m + 1 = 3` it is the octet.

The proof splits a stable submodule into weight spaces by the `K i`. On the root vectors the
adjacent transpositions act through `E i` and `F i`, and they generate a group that is transitive
on pairs `a ≠ c`.
-/

set_option autoImplicit false

open Module

namespace MathlibExt.Adjoint

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

section Diag

variable {ι : Type*} [DecidableEq ι] (b : Basis ι R V)

/-- The endomorphism `b a ↦ d a • b a`. -/
noncomputable def diag (d : ι → R) : End R V := b.constr R fun a => d a • b a

omit [DecidableEq ι] in
theorem diag_apply (d : ι → R) (a : ι) : diag b d (b a) = d a • b a := by simp [diag]

omit [DecidableEq ι] in
@[simp] theorem coord_mul_diag (x : End R V) (d : ι → R) (a c : ι) :
    coord b (x * diag b d) a c = d c * coord b x a c := by
  simp [coord, diag_apply]

@[simp] theorem coord_diag_mul (x : End R V) (d : ι → R) (a c : ι) :
    coord b (diag b d * x) a c = d a * coord b x a c := by
  have h : ∀ v, b.repr (diag b d v) a = d a * b.repr v a := fun v => by
    have : (b.coord a) ∘ₗ diag b d = d a • b.coord a := by
      refine b.ext fun k => ?_
      by_cases hk : k = a
      · subst hk; simp [diag_apply]
      · simp [diag_apply, hk]
    exact LinearMap.congr_fun this v
  exact h _

/-- **Weight components.** Let `N` be a submodule stable under operators `T i` that multiply the
coordinate `p` by `w i p`. If every `p ∉ S` is separated from `S` by a unit `w i s - w i p` that
does not depend on `s ∈ S`, then `N` contains, for every `x ∈ N`, the element with the coordinates
of `x` on `S` and zero elsewhere. -/
theorem exists_component {κ : Type*} [Fintype ι] (N : Submodule R (End R V))
    (T : κ → End R V → End R V)
    (hT : ∀ i, ∀ x ∈ N, T i x ∈ N) (w : κ → ι × ι → R)
    (hw : ∀ i x p, coord b (T i x) p.1 p.2 = w i p * coord b x p.1 p.2) (S : ι × ι → Prop)
    (hS : ∀ p, ¬S p → ∃ i, ∃ u : Rˣ, ∀ s, S s → w i s - w i p = u)
    {x : End R V} (hx : x ∈ N) :
    ∃ y ∈ N, (∀ p, S p → coord b y p.1 p.2 = coord b x p.1 p.2) ∧
      ∀ p, ¬S p → coord b y p.1 p.2 = 0 := by
  have key : ∀ B : Finset (ι × ι), ∃ y ∈ N,
      (∀ p, S p → coord b y p.1 p.2 = coord b x p.1 p.2) ∧
        ∀ p ∈ B, ¬S p → coord b y p.1 p.2 = 0 := by
    intro B
    induction B using Finset.induction_on with
    | empty => exact ⟨x, hx, fun _ _ => rfl, by simp⟩
    | insert p B _ ih =>
      obtain ⟨y, hy, h1, h2⟩ := ih
      by_cases hp : S p
      · refine ⟨y, hy, h1, fun r hr hrS => ?_⟩
        rcases Finset.mem_insert.1 hr with rfl | hr
        · exact absurd hp hrS
        · exact h2 r hr hrS
      · obtain ⟨i, u, hu⟩ := hS p hp
        refine ⟨(↑u⁻¹ : R) • (T i y - w i p • y),
          N.smul_mem _ (N.sub_mem (hT i y hy) (N.smul_mem _ hy)), fun s hs => ?_, fun r hr hrS => ?_⟩
        · rw [coord_smul, coord_sub, coord_smul, hw, ← sub_mul, hu s hs, h1 s hs, ← mul_assoc,
            Units.inv_mul, one_mul]
        · rw [coord_smul, coord_sub, coord_smul, hw, ← sub_mul]
          rcases Finset.mem_insert.1 hr with rfl | hr
          · rw [sub_self, zero_mul, mul_zero]
          · rw [h2 r hr hrS, mul_zero, mul_zero]
  obtain ⟨y, hy, h1, h2⟩ := key Finset.univ
  exact ⟨y, hy, h1, fun p => h2 p (Finset.mem_univ p)⟩

end Diag

section Quantum

variable {m : ℕ} (b : Basis (Fin (m + 1)) R V) (q : Rˣ)

/-- The weight of `b a` under `K i`: `1` at `i`, `-1` at `i + 1`, `0` elsewhere. -/
def wt (i : Fin m) (a : Fin (m + 1)) : ℤ :=
  if a = i.castSucc then 1 else if a = i.succ then -1 else 0

theorem wt_castSucc (i : Fin m) : wt i i.castSucc = 1 := by simp [wt]

theorem wt_succ (i : Fin m) : wt i i.succ = -1 := by
  simp [wt, (Fin.castSucc_lt_succ (i := i)).ne']

/-- `K i` on the vector representation. -/
noncomputable def opK (i : Fin m) : End R V := diag b fun a => (↑(q ^ wt i a) : R)

/-- `K i⁻¹` on the vector representation. -/
noncomputable def opKinv (i : Fin m) : End R V := diag b fun a => (↑(q ^ (-wt i a)) : R)

/-- `ad K`. -/
noncomputable def adK (i : Fin m) (x : End R V) : End R V := opK b q i * x * opKinv b q i

/-- `ad E`. -/
noncomputable def adE (i : Fin m) (x : End R V) : End R V :=
  unit b i.castSucc i.succ * x - adK b q i x * unit b i.castSucc i.succ

/-- `ad F`. -/
noncomputable def adF (i : Fin m) (x : End R V) : End R V :=
  (unit b i.succ i.castSucc * x - x * unit b i.succ i.castSucc) * opK b q i

/-- The invariant functional `x ↦ ∑ a, q^{2a} x_{aa}`. -/
noncomputable def qtr : End R V →ₗ[R] R where
  toFun x := ∑ a : Fin (m + 1), (q : R) ^ (2 * (a : ℕ)) * coord b x a a
  map_add' x y := by simp [mul_add, Finset.sum_add_distrib]
  map_smul' r x := by simp [Finset.mul_sum, mul_left_comm]

theorem qtr_apply (x : End R V) : qtr b q x = ∑ a : Fin (m + 1), (q : R) ^ (2 * (a : ℕ)) * coord b x a a := rfl

theorem coord_adK (i : Fin m) (x : End R V) (a c : Fin (m + 1)) :
    coord b (adK b q i x) a c = (↑(q ^ (wt i a - wt i c)) : R) * coord b x a c := by
  rw [adK, opKinv, coord_mul_diag, opK, coord_diag_mul, ← mul_assoc, ← Units.val_mul, ← zpow_add,
    neg_add_eq_sub]

theorem coord_adE (i : Fin m) (x : End R V) (a c : Fin (m + 1)) :
    coord b (adE b q i x) a c = (if a = i.castSucc then coord b x i.succ c else 0)
      - if c = i.succ then (↑(q ^ (wt i a - 1)) : R) * coord b x a i.castSucc else 0 := by
  rw [adE, coord_sub, coord_unit_mul, coord_mul_unit, coord_adK, wt_castSucc]

theorem coord_adF (i : Fin m) (x : End R V) (a c : Fin (m + 1)) :
    coord b (adF b q i x) a c = (↑(q ^ wt i c) : R) *
      ((if a = i.succ then coord b x i.castSucc c else 0)
        - if c = i.castSucc then coord b x a i.succ else 0) := by
  rw [adF, opK, coord_mul_diag, coord_sub, coord_unit_mul, coord_mul_unit]

theorem qtr_adK (i : Fin m) (x : End R V) : qtr b q (adK b q i x) = qtr b q x := by
  simp [qtr_apply, coord_adK]

theorem qtr_adE (i : Fin m) (x : End R V) : qtr b q (adE b q i x) = 0 := by
  simp only [qtr_apply, coord_adE, mul_sub, mul_ite, mul_zero, Finset.sum_sub_distrib,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, wt_succ]
  have : (↑(q ^ (-1 - 1 : ℤ)) : R) * (q : R) ^ 2 = 1 := by
    rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add]; norm_num
  simp only [Fin.val_succ, Fin.coe_castSucc]
  linear_combination (-(q : R) ^ (2 * (i : ℕ)) * coord b x i.succ i.castSucc) * this

theorem qtr_adF (i : Fin m) (x : End R V) : qtr b q (adF b q i x) = 0 := by
  simp only [qtr_apply, coord_adF, mul_sub, mul_ite, mul_zero, Finset.sum_sub_distrib,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, wt_succ, wt_castSucc]
  have : (↑(q ^ (-1 : ℤ)) : R) * (q : R) = 1 := by simp
  simp only [Fin.val_succ, Fin.coe_castSucc, zpow_one]
  linear_combination ((q : R) ^ (2 * (i : ℕ) + 1) * coord b x i.castSucc i.succ) * this

/-- `N` is a submodule for the quantum adjoint action. -/
structure QStable (N : Submodule R (End R V)) : Prop where
  k : ∀ i, ∀ x ∈ N, adK b q i x ∈ N
  e : ∀ i, ∀ x ∈ N, adE b q i x ∈ N
  f : ∀ i, ∀ x ∈ N, adF b q i x ∈ N

variable {b q} {N : Submodule R (End R V)}

/-- `q^s - q^t` is a unit when `s ≠ t` and `|s - t| ≤ 4`. -/
theorem isUnit_zpow_sub (h3 : IsUnit ((q : R) ^ 3 - 1)) (h4 : IsUnit ((q : R) ^ 4 - 1))
    {s t : ℤ} (hst : s ≠ t) (h1 : s - t ≤ 4) (h2 : t - s ≤ 4) :
    IsUnit ((↑(q ^ s) : R) - ↑(q ^ t)) := by
  have hk : ∀ k : ℕ, 1 ≤ k → k ≤ 4 → IsUnit ((q : R) ^ k - 1) := by
    intro k hk1 hk4
    have h4' : IsUnit (((q : R) - 1) * ((q + 1) * (q ^ 2 + 1))) := by convert h4 using 1; ring
    have h4'' : IsUnit (((q : R) ^ 2 - 1) * (q ^ 2 + 1)) := by convert h4 using 1; ring
    interval_cases k
    · simpa using isUnit_of_mul_isUnit_left h4'
    · exact isUnit_of_mul_isUnit_left h4''
    · exact h3
    · exact h4
  have main : ∀ s t : ℤ, t < s → s - t ≤ 4 → IsUnit ((↑(q ^ s) : R) - ↑(q ^ t)) := by
    intro s t hlt hle
    obtain ⟨k, hk'⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.2 hlt.le)
    have e : (↑(q ^ s) : R) - ↑(q ^ t) = ↑(q ^ t) * ((q : R) ^ k - 1) := by
      have : s = t + k := by omega
      rw [this, zpow_add, Units.val_mul, zpow_natCast, Units.val_pow_eq_pow_val]; ring
    rw [e]
    exact (Units.isUnit _).mul (hk k (by omega) (by omega))
  rcases lt_or_gt_of_ne hst with h | h
  · rw [← neg_sub]; exact (main t s h h2).neg
  · exact main s t h h1

theorem wt_bound (i : Fin m) (a : Fin (m + 1)) : -1 ≤ wt i a ∧ wt i a ≤ 1 := by
  unfold wt; split_ifs <;> norm_num

/-- Pairs with the same weight have the same indicator difference. -/
theorem indicator_eq {a c a' c' : Fin (m + 1)}
    (h : ∀ i, wt i a - wt i c = wt i a' - wt i c') (k : Fin (m + 1)) :
    (if a = k then (1 : ℤ) else 0) + (if c' = k then 1 else 0)
      = (if c = k then 1 else 0) + if a' = k then 1 else 0 := by
  let g : Fin (m + 1) → ℤ := fun k => (if a = k then 1 else 0) - (if c = k then 1 else 0)
    - ((if a' = k then 1 else 0) - if c' = k then 1 else 0)
  have hw : ∀ (i : Fin m) (x : Fin (m + 1)),
      wt i x = (if x = i.castSucc then 1 else 0) - if x = i.succ then 1 else 0 := by
    intro i x
    have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
    unfold wt
    by_cases h1 : x = i.castSucc
    · subst h1; simp [hne]
    · by_cases h2 : x = i.succ
      · subst h2; simp [hne, Ne.symm hne]
      · simp [h1, h2]
  have hg : ∀ i : Fin m, g i.castSucc = g i.succ := fun i => by
    have := h i
    simp only [hw] at this
    simp only [g]; linarith
  have hc : ∀ k, g k = g 0 := fun k => by
    induction k using Fin.induction with
    | zero => rfl
    | succ i ih => rw [← hg, ih]
  have hs : ∑ k, g k = 0 := by simp [g, Finset.sum_sub_distrib]
  have h0 : g 0 = 0 := by
    rw [Finset.sum_congr rfl fun k _ => hc k, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, smul_eq_zero] at hs
    exact hs.resolve_left (Nat.succ_ne_zero m)
  have := (hc k).trans h0
  simp only [g] at this
  linarith

theorem wt_sep {a c a' c' : Fin (m + 1)} (hac : a ≠ c)
    (h : ∀ i, wt i a - wt i c = wt i a' - wt i c') : a' = a ∧ c' = c := by
  have h1 := indicator_eq h a
  have h2 := indicator_eq h c
  rw [if_pos rfl, if_neg (Ne.symm hac)] at h1
  rw [if_neg hac, if_pos rfl] at h2
  constructor
  · by_contra hn
    rw [if_neg hn] at h1
    split_ifs at h1 <;> omega
  · by_contra hn
    rw [if_neg hn] at h2
    split_ifs at h2 <;> omega

theorem wt_ne {a c : Fin (m + 1)} (hac : a ≠ c) : ∃ i, wt i a - wt i c ≠ 0 := by
  by_contra h
  push_neg at h
  have := indicator_eq (a := a) (c := c) (a' := a) (c' := a) (fun i => by rw [h i, sub_self]) a
  simp [Ne.symm hac] at this

variable (h3 : IsUnit ((q : R) ^ 3 - 1)) (h4 : IsUnit ((q : R) ^ 4 - 1)) (h : QStable b q N)

include h3 h4 h

/-- The root components of an element of `N` lie in `N`. -/
theorem QStable.root_mem {x : End R V} (hx : x ∈ N) {a c : Fin (m + 1)} (hac : a ≠ c) :
    coord b x a c • unit b a c ∈ N := by
  obtain ⟨y, hy, h1, h2⟩ := exists_component b N (adK b q) h.k
    (fun i p => (↑(q ^ (wt i p.1 - wt i p.2)) : R)) (fun i x p => coord_adK b q i x p.1 p.2)
    (fun p => p = (a, c)) (fun p hp => by
      have : ∃ i, wt i a - wt i c ≠ wt i p.1 - wt i p.2 := by
        by_contra hn
        push_neg at hn
        obtain ⟨e1, e2⟩ := wt_sep hac hn
        exact hp (Prod.ext e1 e2)
      obtain ⟨i, hi⟩ := this
      have b1 := wt_bound i a; have b2 := wt_bound i c
      have b3 := wt_bound i p.1; have b4 := wt_bound i p.2
      obtain ⟨u, hu⟩ := isUnit_zpow_sub h3 h4 hi (by omega) (by omega)
      exact ⟨i, u, fun s hs => by subst hs; exact hu.symm⟩) hx
  convert hy using 1
  refine coord_ext b fun k l => ?_
  rw [coord_smul, coord_unit]
  by_cases hkl : k = a ∧ l = c
  · rw [if_pos hkl, mul_one, hkl.1, hkl.2]; exact (h1 (a, c) rfl).symm
  · rw [if_neg hkl, mul_zero]
    exact (h2 (k, l) (fun e => hkl (Prod.mk.inj e))).symm

/-- The diagonal component of an element of `N` lies in `N`. -/
theorem QStable.diag_mem {x : End R V} (hx : x ∈ N) : diag b (fun a => coord b x a a) ∈ N := by
  obtain ⟨y, hy, h1, h2⟩ := exists_component b N (adK b q) h.k
    (fun i p => (↑(q ^ (wt i p.1 - wt i p.2)) : R)) (fun i x p => coord_adK b q i x p.1 p.2)
    (fun p => p.1 = p.2) (fun p hp => by
      obtain ⟨i, hi⟩ := wt_ne hp
      have b3 := wt_bound i p.1; have b4 := wt_bound i p.2
      obtain ⟨u, hu⟩ := isUnit_zpow_sub h3 h4 (Ne.symm hi) (by omega) (by omega)
      exact ⟨i, u, fun s hs => by change s.1 = s.2 at hs; beta_reduce; rw [hs, sub_self]; exact hu.symm⟩) hx
  convert hy using 1
  refine coord_ext b fun k l => ?_
  have e : coord b (diag b fun a => coord b x a a) k l = if k = l then coord b x l l else 0 := by
    rw [← one_mul (diag b _), coord_mul_diag, coord_one]; simp
  rw [e]
  by_cases hkl : k = l
  · rw [if_pos hkl]; subst hkl; exact (h1 (k, k) rfl).symm
  · rw [if_neg hkl]; exact (h2 (k, l) hkl).symm

omit h3 h4 h in
theorem adK_unit (i : Fin m) (a c : Fin (m + 1)) :
    adK b q i (unit b a c) = (↑(q ^ (wt i a - wt i c)) : R) • unit b a c := by
  refine coord_ext b fun k l => ?_
  rw [coord_adK, coord_smul, coord_unit]
  by_cases hkl : k = a ∧ l = c
  · rw [hkl.1, hkl.2]
  · rw [if_neg hkl, mul_zero, mul_zero]

omit h3 h4 h in
theorem adE_unit (i : Fin m) (a c : Fin (m + 1)) :
    adE b q i (unit b a c) = (if i.succ = a then unit b i.castSucc c else 0)
      - if c = i.castSucc then (↑(q ^ (wt i a - wt i c)) : R) • unit b a i.succ else 0 := by
  rw [adE, adK_unit, unit_mul_unit, smul_mul_assoc, unit_mul_unit, smul_ite, smul_zero]

omit h3 h4 h in
theorem adF_unit (i : Fin m) (a c : Fin (m + 1)) :
    adF b q i (unit b a c)
      = (if i.castSucc = a then (↑(q ^ wt i c) : R) • unit b i.succ c else 0)
        - if c = i.succ then (q : R) • unit b a i.castSucc else 0 := by
  have hK : ∀ k l, unit b k l * opK b q i = (↑(q ^ wt i l) : R) • unit b k l := fun k l => by
    refine coord_ext b fun k' l' => ?_
    rw [opK, coord_mul_diag, coord_smul, coord_unit]
    by_cases hkl : k' = k ∧ l' = l
    · rw [hkl.2]
    · rw [if_neg hkl, mul_zero, mul_zero]
  rw [adF, unit_mul_unit, unit_mul_unit, sub_mul]
  congr 1
  · split_ifs
    · rw [hK]
    · rw [zero_mul]
  · split_ifs
    · rw [hK, wt_castSucc, zpow_one]
    · rw [zero_mul]

omit h3 h4 h in
theorem adE_add_smul (i : Fin m) (r s : R) (x y : End R V) :
    adE b q i (r • x - s • y) = r • adE b q i x - s • adE b q i y := by
  refine coord_ext b fun k l => ?_
  simp only [coord_adE, coord_sub, coord_smul]
  split_ifs <;> ring

omit h3 h4 h in
theorem adF_add_smul (i : Fin m) (r s : R) (x y : End R V) :
    adF b q i (r • x - s • y) = r • adF b q i x - s • adF b q i y := by
  refine coord_ext b fun k l => ?_
  simp only [coord_adF, coord_sub, coord_smul]
  split_ifs <;> ring

omit h3 h4 h in
theorem adE_smul (i : Fin m) (r : R) (x : End R V) : adE b q i (r • x) = r • adE b q i x := by
  simpa using adE_add_smul (b := b) (q := q) i r 0 x 0

omit h3 h4 h in
theorem adF_smul (i : Fin m) (r : R) (x : End R V) : adF b q i (r • x) = r • adF b q i x := by
  simpa using adF_add_smul (b := b) (q := q) i r 0 x 0

omit h3 h4 h in
/-- Cancel a unit factor. -/
theorem mem_of_unit_smul {r : R} {u : R} (hu : IsUnit u) {x : End R V} (hx : r • u • x ∈ N) :
    r • x ∈ N := by
  obtain ⟨u, rfl⟩ := hu
  have := N.smul_mem (↑u⁻¹ : R) hx
  rwa [smul_smul, smul_smul, mul_right_comm, Units.inv_mul, one_mul] at this

omit h3 h4 in
theorem QStable.row {r : R} (i : Fin m) {c : Fin (m + 1)} (h1 : c ≠ i.castSucc)
    (h2 : c ≠ i.succ) : r • unit b i.castSucc c ∈ N ↔ r • unit b i.succ c ∈ N := by
  constructor
  · intro hx
    have := h.f i _ hx
    rw [adF_smul, adF_unit, if_pos rfl, if_neg h2, sub_zero] at this
    exact mem_of_unit_smul (Units.isUnit _) this
  · intro hx
    have := h.e i _ hx
    rwa [adE_smul, adE_unit, if_pos rfl, if_neg h1, sub_zero] at this

omit h3 h4 in
theorem QStable.col {r : R} (i : Fin m) {a : Fin (m + 1)} (h1 : a ≠ i.castSucc)
    (h2 : a ≠ i.succ) : r • unit b a i.castSucc ∈ N ↔ r • unit b a i.succ ∈ N := by
  constructor
  · intro hx
    have := N.neg_mem (h.e i _ hx)
    rw [adE_smul, adE_unit, if_neg (Ne.symm h2), if_pos rfl, zero_sub, smul_neg, neg_neg] at this
    exact mem_of_unit_smul (Units.isUnit _) this
  · intro hx
    have := N.neg_mem (h.f i _ hx)
    rw [adF_smul, adF_unit, if_neg (Ne.symm h1), if_pos rfl, zero_sub, smul_neg, neg_neg] at this
    exact mem_of_unit_smul (Units.isUnit _) this

omit h3 in
theorem QStable.cross {r : R} (i : Fin m) :
    r • unit b i.castSucc i.succ ∈ N ↔ r • unit b i.succ i.castSucc ∈ N := by
  have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
  have hq2 : IsUnit ((q : R) ^ 2 + 1) := by
    have h4' : IsUnit (((q : R) ^ 2 - 1) * (q ^ 2 + 1)) := by convert h4 using 1; ring
    exact isUnit_of_mul_isUnit_right h4'
  have hi : (↑(q ^ (-1 : ℤ)) : R) * (q : R) = 1 := by simp
  have hi2 : (↑(q ^ (-1 - 1 : ℤ)) : R) * (q : R) ^ 2 = 1 := by
    rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add]; norm_num
  constructor
  · intro hx
    have h1 := h.f i _ hx
    rw [adF_smul, adF_unit, if_pos rfl, if_pos rfl, wt_succ] at h1
    have h2 := N.neg_mem (h.f i _ h1)
    rw [adF_smul, adF_add_smul, adF_unit, adF_unit, if_neg hne, if_pos rfl, if_pos rfl,
      if_neg hne, wt_castSucc, zpow_one] at h2
    refine mem_of_unit_smul hq2 ?_
    convert h2 using 1
    linear_combination (norm := module) (-r) • hi • unit b i.succ i.castSucc
  · intro hx
    have h1 := h.e i _ hx
    rw [adE_smul, adE_unit, if_pos rfl, if_pos rfl, wt_succ, wt_castSucc,
      ← one_smul R (unit b i.castSucc i.castSucc)] at h1
    have h2 := N.neg_mem (h.e i _ h1)
    rw [adE_smul, adE_add_smul, adE_unit, adE_unit, if_neg (Ne.symm hne), if_pos rfl, if_pos rfl,
      if_neg (Ne.symm hne), wt_castSucc, sub_self, zpow_zero, Units.val_one] at h2
    refine mem_of_unit_smul hq2 ?_
    convert N.smul_mem ((q : R) ^ 2) h2 using 1
    linear_combination (norm := module) (-r) • hi2 • unit b i.castSucc i.succ

omit h3 in
/-- If `N` contains one `r • unit a c` with `a ≠ c`, it contains all of them. -/
theorem QStable.unit_all {r : R} {a c a' c' : Fin (m + 1)} (hac : a ≠ c) (hac' : a' ≠ c')
    (hx : r • unit b a c ∈ N) : r • unit b a' c' ∈ N := by
  have key : ∀ σ : Equiv.Perm (Fin (m + 1)), ∀ a c, a ≠ c → r • unit b a c ∈ N →
      r • unit b (σ a) (σ c) ∈ N := by
    intro σ
    have hσ : σ ∈ Submonoid.closure
        (Set.range fun i : Fin m => Equiv.swap i.castSucc i.succ) := by
      rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
    induction hσ using Submonoid.closure_induction with
    | one => intro a c _ hx; exact hx
    | mul σ τ _ _ h1 h2 =>
      intro a c hac hx
      exact h1 _ _ (τ.injective.ne hac) (h2 a c hac hx)
    | mem σ hσ =>
      obtain ⟨i, rfl⟩ := hσ
      intro a c hac hx
      have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
      beta_reduce
      by_cases a1 : a = i.castSucc
      · subst a1
        rw [Equiv.swap_apply_left]
        by_cases c2 : c = i.succ
        · subst c2; rw [Equiv.swap_apply_right]; exact (h.cross h4 i).1 hx
        · rw [Equiv.swap_apply_of_ne_of_ne (Ne.symm hac) c2]
          exact (h.row i (Ne.symm hac) c2).1 hx
      by_cases a2 : a = i.succ
      · subst a2
        rw [Equiv.swap_apply_right]
        by_cases c1 : c = i.castSucc
        · subst c1; rw [Equiv.swap_apply_left]; exact (h.cross h4 i).2 hx
        · rw [Equiv.swap_apply_of_ne_of_ne c1 (Ne.symm hac)]
          exact (h.row i c1 (Ne.symm hac)).2 hx
      rw [Equiv.swap_apply_of_ne_of_ne a1 a2]
      by_cases c1 : c = i.castSucc
      · subst c1; rw [Equiv.swap_apply_left]; exact (h.col i a1 a2).1 hx
      by_cases c2 : c = i.succ
      · subst c2; rw [Equiv.swap_apply_right]; exact (h.col i a1 a2).2 hx
      rw [Equiv.swap_apply_of_ne_of_ne c1 c2]; exact hx
  have h1 := key (Equiv.swap a a') a c hac hx
  rw [Equiv.swap_apply_left] at h1
  have hne : a' ≠ Equiv.swap a a' c := fun e => hac (by
    have := congrArg (Equiv.swap a a') e
    rwa [Equiv.swap_apply_right, Equiv.swap_apply_self] at this)
  have h2 := key (Equiv.swap (Equiv.swap a a' c) c') _ _ hne h1
  rwa [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hne hac'] at h2

omit h3 h4 h in
theorem qtr_unit (a c : Fin (m + 1)) :
    qtr b q (unit b a c) = if a = c then (q : R) ^ (2 * (a : ℕ)) else 0 := by
  rw [qtr_apply, Finset.sum_eq_single a]
  · by_cases hac : a = c <;> simp [hac]
  · intro k _ hk; simp [hk]
  · simp

omit h3 h4 h in
/-- `qtr` in terms of an ideal: `ker qtr` cut by an ideal is stable. -/
theorem qStable_ideal (I : Ideal R) :
    QStable b q (I • (⊤ : Submodule R (End R V)) ⊓ LinearMap.ker (qtr b q)) := by
  refine ⟨fun i x hx => ⟨?_, ?_⟩, fun i x hx => ⟨?_, qtr_adE b q i x⟩,
    fun i x hx => ⟨?_, qtr_adF b q i x⟩⟩
  · refine (mem_smul_top_iff b _ _).2 fun a c => ?_
    rw [coord_adK]
    exact I.mul_mem_left _ ((mem_smul_top_iff b _ x).1 hx.1 a c)
  · change qtr b q (adK b q i x) = 0
    rw [qtr_adK]; exact hx.2
  all_goals
    have h0 := (mem_smul_top_iff b _ x).1 hx.1
    refine (mem_smul_top_iff b _ _).2 fun a c => ?_
  · rw [coord_adE]
    refine I.sub_mem ?_ ?_ <;> split_ifs
    · exact h0 _ _
    · exact I.zero_mem
    · exact I.mul_mem_left _ (h0 _ _)
    · exact I.zero_mem
  · rw [coord_adF]
    refine I.mul_mem_left _ (I.sub_mem ?_ ?_) <;> split_ifs
    · exact h0 _ _
    · exact I.zero_mem
    · exact h0 _ _
    · exact I.zero_mem

/-- **Submodules of the quantum adjoint representation come from ideals.** -/
theorem QStable.eq_ideal (hn : IsUnit (∑ a : Fin (m + 1), (q : R) ^ (2 * (a : ℕ))))
    (hN : N ≤ LinearMap.ker (qtr b q)) :
    N = offIdeal b N • (⊤ : Submodule R (End R V)) ⊓ LinearMap.ker (qtr b q) := by
  set I := offIdeal b N with hI
  -- differences of simple root vectors
  have hd : ∀ r ∈ I, ∀ i : Fin m,
      r • (unit b i.castSucc i.castSucc - (↑(q ^ (-2 : ℤ)) : R) • unit b i.succ i.succ) ∈ N := by
    intro r hr i
    have hne : i.succ ≠ i.castSucc := (Fin.castSucc_lt_succ (i := i)).ne'
    have h1 := h.e i _ (hr i.succ i.castSucc hne)
    rw [adE_smul, adE_unit, if_pos rfl, if_pos rfl, wt_succ, wt_castSucc] at h1
    exact h1
  have hd' : ∀ r ∈ I, ∀ a : Fin (m + 1),
      r • (unit b a a - (q : R) ^ (2 * (a : ℕ)) • unit b 0 0) ∈ N := by
    intro r hr a
    induction a using Fin.induction with
    | zero => simp
    | succ i ih =>
      have h1 := N.smul_mem ((q : R) ^ 2) (N.sub_mem ih (hd r hr i))
      have hi2 : (q : R) ^ 2 * (↑(q ^ (-2 : ℤ)) : R) = 1 := by
        rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add]; norm_num
      convert h1 using 1
      simp only [Fin.val_succ, Fin.coe_castSucc]
      linear_combination (norm := module) (-r) • hi2 • unit b i.succ i.succ
  refine le_antisymm (fun x hx => ?_) fun x hx => ?_
  · have off : ∀ y ∈ N, ∀ a c, a ≠ c → coord b y a c ∈ I := fun y hy a c hac k l hkl =>
      h.unit_all h4 hac hkl (h.root_mem h3 h4 hy hac)
    have hs : ∀ i : Fin m, coord b x i.succ i.succ - coord b x i.castSucc i.castSucc ∈ I := by
      intro i
      have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
      have h1 := off _ (h.e i _ (h.diag_mem h3 h4 hx)) _ _ hne
      have e : ∀ k l, coord b (diag b fun a => coord b x a a) k l
          = if k = l then coord b x l l else 0 := fun k l => by
        rw [← one_mul (diag b _), coord_mul_diag, coord_one]; simp
      rw [coord_adE, if_pos rfl, if_pos rfl, wt_castSucc, sub_self, zpow_zero, Units.val_one,
        one_mul, e, e, if_pos rfl, if_pos rfl] at h1
      exact h1
    have h0 : ∀ a, coord b x a a - coord b x 0 0 ∈ I := fun a => by
      induction a using Fin.induction with
      | zero => simp
      | succ i ih => simpa using I.add_mem (hs i) ih
    have ht : qtr b q x = 0 := hN hx
    have h00 : coord b x 0 0 ∈ I := by
      have h1 := I.sum_mem (t := Finset.univ) fun (a : Fin (m + 1)) _ =>
        I.mul_mem_left ((q : R) ^ (2 * (a : ℕ))) (h0 a)
      simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul] at h1
      rw [← qtr_apply, ht, zero_sub, neg_mem_iff] at h1
      exact (Ideal.unit_mul_mem_iff_mem _ hn).1 h1
    refine ⟨(mem_smul_top_iff b _ x).2 fun a c => ?_, hN hx⟩
    by_cases hac : a = c
    · subst hac; simpa using I.add_mem (h0 a) h00
    · exact off x hx a c hac
  · have hc := (mem_smul_top_iff b _ x).1 hx.1
    have ht : qtr b q x = 0 := hx.2
    have e : x = ∑ a, ∑ c, coord b x a c •
        (unit b a c - if a = c then (q : R) ^ (2 * (a : ℕ)) • unit b 0 0 else 0) := by
      simp only [smul_sub, Finset.sum_sub_distrib]
      rw [← eq_sum_unit b x]
      have : ∑ a, ∑ c, coord b x a c •
          (if a = c then (q : R) ^ (2 * (a : ℕ)) • unit b 0 0 else 0)
          = qtr b q x • unit b 0 0 := by
        rw [qtr_apply, Finset.sum_smul]
        exact Finset.sum_congr rfl fun a _ => by simp [smul_smul, mul_comm]
      rw [this, ht, zero_smul, sub_zero]
    rw [e]
    refine Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun c _ => ?_
    by_cases hac : a = c
    · subst hac; rw [if_pos rfl]; exact hd' _ (hc a a) a
    · rw [if_neg hac, sub_zero]; exact hc a c a c hac

omit h

/-- **The submodules of the quantum octet.** For `q` a unit with `q³ - 1`, `q⁴ - 1` and
`∑ a, q^{2a}` units, the submodules of `ker qtr` stable under the adjoint action of
`U_q(sl_{m+1})` are exactly the `I • ⊤ ⊓ ker qtr`, `I` an ideal. -/
theorem quantum_stable_iff (hn : IsUnit (∑ a : Fin (m + 1), (q : R) ^ (2 * (a : ℕ)))) :
    (N ≤ LinearMap.ker (qtr b q) ∧ QStable b q N) ↔
      ∃ I : Ideal R, N = I • (⊤ : Submodule R (End R V)) ⊓ LinearMap.ker (qtr b q) := by
  constructor
  · rintro ⟨hN, h⟩; exact ⟨_, h.eq_ideal h3 h4 hn hN⟩
  · rintro ⟨I, rfl⟩; exact ⟨inf_le_right, qStable_ideal I⟩

/-- **The quantum adjoint representation is irreducible** over a field, when `q³ ≠ 1`, `q⁴ ≠ 1` and
`∑ a, q^{2a} ≠ 0`. -/
theorem quantum_irreducible (hR : IsField R)
    (hn : IsUnit (∑ a : Fin (m + 1), (q : R) ^ (2 * (a : ℕ))))
    (hN : N ≤ LinearMap.ker (qtr b q)) (h : QStable b q N) :
    N = ⊥ ∨ N = LinearMap.ker (qtr b q) := by
  letI := hR.toField
  have e := h.eq_ideal h3 h4 hn hN
  rcases Ideal.eq_bot_or_top (offIdeal b N) with hI | hI
  · left; rw [e, hI]; simp
  · right; rw [e, hI]; simp

omit h3 h4 in
/-- `ker qtr` has rank `(m + 1)² - 1`, over any nonzero commutative ring and for any unit `q`. -/
theorem finrank_ker_qtr [Nontrivial R] :
    finrank R (LinearMap.ker (qtr b q)) + 1 = (m + 1) ^ 2 := by
  have : Module.Finite R V := Module.Finite.of_basis b
  have : Module.Free R V := Module.Free.of_basis b
  have hV : finrank R V = m + 1 := by rw [finrank_eq_card_basis b, Fintype.card_fin]
  let d : Fin (m + 1) → R := fun a => (q : R) ^ (2 * (a : ℕ))
  let d' : Fin (m + 1) → R := fun a => (↑q⁻¹ : R) ^ (2 * (a : ℕ))
  have hd : ∀ a, d a * d' a = 1 := fun a => by simp [d, d', ← mul_pow]
  let φ : End R V ≃ₗ[R] End R V :=
    { toFun := fun x => x * diag b d
      map_add' := fun x y => add_mul x y _
      map_smul' := fun r x => smul_mul_assoc r x _
      invFun := fun x => x * diag b d'
      left_inv := fun x => coord_ext b fun i j => by
        rw [coord_mul_diag, coord_mul_diag, ← mul_assoc, mul_comm (d' j), hd, one_mul]
      right_inv := fun x => coord_ext b fun i j => by
        rw [coord_mul_diag, coord_mul_diag, ← mul_assoc, hd, one_mul] }
  have hφ : ∀ x, LinearMap.trace R V (φ x) = qtr b q x := fun x => by
    rw [trace_eq_sum b, qtr_apply]
    exact Finset.sum_congr rfl fun a _ => coord_mul_diag b x d a a
  have e : LinearMap.ker (qtr b q) ≃ₗ[R] LinearMap.ker (LinearMap.trace R V) :=
    φ.ofSubmodules _ _ (by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        exact (hφ y).trans hy
      · intro hx
        refine ⟨φ.symm x, ?_, φ.apply_symm_apply x⟩
        change qtr b q (φ.symm x) = 0
        rw [← hφ, φ.apply_symm_apply]; exact hx)
  rw [e.finrank_eq, ← hV]
  exact finrank_ker_trace (by rw [hV]; exact Nat.succ_ne_zero m)

end Quantum

end MathlibExt.Adjoint

import HeckeTemperleyLieb.PlancherelFirstMoment.OneBody
import Mathlib.Algebra.Algebra.Pi
import Mathlib.Algebra.Module.BigOperators
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.LinearCombination

/-!
# Weighted raising operators and their correlations in the vacuum

`vac` is the alternating function of the empty partition. For a unit `q` with inverse `q'` the
operator `cur q q' k` raises one coordinate by `k` with weight `q ^ position`, normalised so that
it is local: `cur q q' 0` is diagonal and kills the vacuum.

The correlations `corr n g` = (value at the empty partition of `lower^n g`) of one and of two such
operators are computed in closed form (`corr_cur`, `corr_cur_cur`).
-/

namespace QOU.PlancherelFirstMoment

open Finset Function

variable {R : Type*} [CommRing R] {N : ℕ}

/-! ## The vacuum -/

/-- The alternating function of the empty partition: `±1` on the arrangements of
`0, 1, …, N-1`, and zero elsewhere. -/
def vac : (Fin N → ℕ) → R := fun l =>
  ∑ σ : Equiv.Perm (Fin N), if ∀ i, l i = σ i then ((σ.sign : ℤ) : R) else 0

theorem vac_exists {l : Fin N → ℕ} (h : (vac l : R) ≠ 0) (j : Fin N) : ∃ i, l i = j := by
  obtain ⟨σ, _, hσ⟩ := exists_ne_zero_of_sum_ne_zero h
  have hl : ∀ i, l i = σ i := by
    by_contra hne
    exact hσ (if_neg hne)
  exact ⟨σ.symm j, by rw [hl, Equiv.apply_symm_apply]⟩

theorem vac_sum {l : Fin N → ℕ} (h : (vac l : R) ≠ 0) (g : ℕ → R) :
    ∑ i, g (l i) = ∑ r ∈ range N, g r := by
  choose s hs using vac_exists h
  have hinj : Injective s := fun a b e => Fin.ext ((hs a).symm.trans ((congrArg l e).trans (hs b)))
  rw [← Fin.sum_univ_eq_sum_range]
  refine (Fintype.sum_equiv (Equiv.ofBijective s (Finite.injective_iff_bijective.1 hinj)) _ _
    fun j => ?_).symm
  rw [Equiv.ofBijective_apply, hs]

theorem vac_homog : Homog 0 (vac : (Fin N → ℕ) → R) where
  swap l a b hab := by
    simp only [vac, ← sum_neg_distrib]
    refine Fintype.sum_equiv (Equiv.mulRight (Equiv.swap a b)) _ _ fun σ => ?_
    have e : (∀ i, (l ∘ Equiv.swap a b) i = σ i) ↔
        ∀ i, l i = (Equiv.mulRight (Equiv.swap a b) σ) i := by
      constructor
      · intro h i
        simpa using h (Equiv.swap a b i)
      · intro h i
        simpa using h (Equiv.swap a b i)
    by_cases h : ∀ i, (l ∘ Equiv.swap a b) i = σ i
    · rw [if_pos h, if_pos (e.1 h)]
      simp [Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hab]
    · rw [if_neg h, if_neg fun h' => h (e.2 h'), neg_zero]
  tie l a b hab h := by
    refine sum_eq_zero fun σ _ => if_neg fun hσ => hab (σ.injective (Fin.ext ?_))
    rw [← hσ a, ← hσ b, h]
  deg l h := by
    choose s hs using vac_exists h
    have hinj : Injective s :=
      fun a b e => Fin.ext ((hs a).symm.trans ((congrArg l e).trans (hs b)))
    rw [add_zero, ← Fin.sum_univ_eq_sum_range]
    refine (Fintype.sum_equiv (Equiv.ofBijective s (Finite.injective_iff_bijective.1 hinj)) _ _
      fun j => ?_).symm
    rw [Equiv.ofBijective_apply, hs]

/-- Value at the empty partition. -/
def ground (g : (Fin N → ℕ) → R) : R := g fun i => i

theorem ground_vac : ground (vac : (Fin N → ℕ) → R) = 1 := by
  unfold ground vac
  rw [sum_eq_single (1 : Equiv.Perm (Fin N))]
  · simp
  · intro σ _ hσ
    exact if_neg fun h => hσ (Equiv.ext fun i => (Fin.ext (h i)).symm)
  · intro h
    exact absurd (mem_univ _) h

theorem ground_raise {g : (Fin N → ℕ) → R} (hg : Alt g) (w : ℕ → R) (k : ℕ) :
    ground (raise w (k + 1) g) = 0 := by
  unfold ground
  rw [raise_apply]
  refine sum_eq_zero fun i _ => ?_
  split_ifs with h
  · have hi : (i : ℕ) - (k + 1) < N := by omega
    have hne : (⟨i - (k + 1), hi⟩ : Fin N) ≠ i := fun e => by
      have := congrArg Fin.val e; simp at this; omega
    rw [hg.tie _ _ i hne (by simp [update_of_ne hne]), mul_zero]
  · rfl

/-! ## Correlations -/

/-- `corr n g` is the value at the empty partition of `lower^n g`. -/
def corr (n : ℕ) (g : (Fin N → ℕ) → R) : R := ground (lower^[n] g)

theorem corr_zero (g : (Fin N → ℕ) → R) : corr 0 g = ground g := rfl

theorem corr_succ (n : ℕ) (g : (Fin N → ℕ) → R) : corr (n + 1) g = corr n (lower g) := by
  simp [corr, iterate_succ_apply]

theorem corr_add (n : ℕ) (f g : (Fin N → ℕ) → R) : corr n (f + g) = corr n f + corr n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih => rw [corr_succ, lower_add, ih, ← corr_succ, ← corr_succ]

theorem corr_smul (n : ℕ) (c : R) (g : (Fin N → ℕ) → R) : corr n (c • g) = c * corr n g := by
  induction n generalizing g with
  | zero => rfl
  | succ n ih => rw [corr_succ, lower_smul, ih, ← corr_succ]

theorem corr_zero_fun (n : ℕ) : corr n (0 : (Fin N → ℕ) → R) = 0 := by
  simpa using corr_smul n (0 : R) (0 : (Fin N → ℕ) → R)

theorem corr_sum {ι : Type*} (n : ℕ) (s : Finset ι) (g : ι → (Fin N → ℕ) → R) :
    corr n (∑ i ∈ s, g i) = ∑ i ∈ s, corr n (g i) := by
  exact map_sum (AddMonoidHom.mk' (corr n) (corr_add n)) g s

theorem raise_sum {ι : Type*} (w : ℕ → R) (k : ℕ) (s : Finset ι) (g : ι → (Fin N → ℕ) → R) :
    raise w k (∑ i ∈ s, g i) = ∑ i ∈ s, raise w k (g i) := by
  exact map_sum (AddMonoidHom.mk' (raise w k) (raise_add w k)) g s

theorem raise_zero_fun (w : ℕ → R) (k : ℕ) : raise w k (0 : (Fin N → ℕ) → R) = 0 := by
  simpa using raise_smul w k (0 : R) (0 : (Fin N → ℕ) → R)

theorem raise_zero_weight (k : ℕ) (f : (Fin N → ℕ) → R) : raise (fun _ => (0 : R)) k f = 0 := by
  simpa using raise_smul_weight (fun _ => (0 : R)) k (0 : R) f

theorem Homog.lower_pred {n : ℕ} {f : (Fin N → ℕ) → R} (hf : Homog n f) :
    Homog (n - 1) (PlancherelFirstMoment.lower f) := by
  cases n with
  | zero => rw [hf.lower_zero]; exact Homog.zero
  | succ n => exact hf.lower

/-- `power r` raises one coordinate by `r`: multiplication by the `r`-th power sum. -/
def power (r : ℕ) : ((Fin N → ℕ) → R) → (Fin N → ℕ) → R := raise (fun _ => 1) r

theorem lower_power {n : ℕ} {f : (Fin N → ℕ) → R} (hf : Homog n f) (r : ℕ) (hN : r + 1 + n < N) :
    lower (power (r + 2) f) = power (r + 2) (lower f) := by
  have h := lower_raise hf (fun _ => 1) (r + 1) hN
  simpa [power, raise_zero_weight] using h

theorem lower_one {n : ℕ} {f : (Fin N → ℕ) → R} (hf : Homog n f) (hN : n < N) :
    lower (power 1 f) = power 1 (lower f) + f := by
  have h := lower_raise hf (fun _ => 1) 0 (by omega)
  simpa [power, raise_zero_weight] using h

/-- Power sums of degree at least two are invisible to the vacuum correlations. -/
theorem corr_power {n : ℕ} (r k : ℕ) {f : (Fin N → ℕ) → R} (hf : Homog n f)
    (hN : r + 1 + n < N) : corr k (power (r + 2) f) = 0 := by
  induction k generalizing n f with
  | zero => exact ground_raise hf.alt (fun _ => 1) (r + 1)
  | succ k ih => rw [corr_succ, lower_power hf r hN, ih hf.lower_pred (by omega)]

theorem corr_one {n : ℕ} (k : ℕ) {f : (Fin N → ℕ) → R} (hf : Homog n f) (hN : n < N) :
    corr (k + 1) (power 1 f) = (k + 1) * corr k f := by
  induction k generalizing n f with
  | zero =>
    rw [corr_succ, lower_one hf hN, corr_add, corr_zero, power, ground_raise hf.lower_pred.alt]
    simp
  | succ k ih =>
    rw [corr_succ, lower_one hf hN, corr_add, ih hf.lower_pred (by omega), ← corr_succ]
    push_cast; ring

theorem Homog.iterate_one {n : ℕ} {f : (Fin N → ℕ) → R} (hf : Homog n f) (a : ℕ) :
    Homog (n + a) ((power 1)^[a] f) := by
  induction a with
  | zero => exact hf
  | succ a ih => rw [iterate_succ_apply']; exact ih.raise _ 1

theorem corr_iterate_one {n : ℕ} (k a : ℕ) {f : (Fin N → ℕ) → R} (hf : Homog n f)
    (hN : n + a ≤ N) :
    corr k ((power 1)^[a] f) = (k.descFactorial a : R) * corr (k - a) f := by
  induction a generalizing k with
  | zero => simp
  | succ a ih =>
    rw [iterate_succ_apply']
    cases k with
    | zero =>
      rw [corr_zero, show ground (power 1 ((power 1)^[a] f)) = 0 from
        ground_raise (hf.iterate_one a).alt _ 0]
      simp
    | succ k =>
      rw [corr_one k (hf.iterate_one a) (by omega), ih k (by omega), Nat.succ_descFactorial_succ,
        Nat.succ_sub_succ]
      push_cast; ring

/-! ## Weighted raising operators -/

variable (q q' : R)

/-- `cur q q' k` raises one coordinate by `k` with weight `q ^ position / q ^ N`; for `k = 0` its
vacuum value is subtracted. -/
def cur (k : ℕ) (f : (Fin N → ℕ) → R) : (Fin N → ℕ) → R :=
  raise (fun x => q' ^ N * q ^ x) k f -
    (if k = 0 then ∑ r ∈ range N, q' ^ N * q ^ r else 0) • f

variable {q q'}

theorem cur_succ (k : ℕ) (f : (Fin N → ℕ) → R) :
    cur q q' (k + 1) f = raise (fun x => q' ^ N * q ^ x) (k + 1) f := by
  simp [cur]

theorem cur_add (k : ℕ) (f g : (Fin N → ℕ) → R) :
    cur q q' k (f + g) = cur q q' k f + cur q q' k g := by
  simp only [cur, raise_add, smul_add]; abel

theorem cur_smul (k : ℕ) (c : R) (f : (Fin N → ℕ) → R) :
    cur q q' k (c • f) = c • cur q q' k f := by
  simp only [cur, raise_smul, smul_sub, smul_comm c]

theorem cur_zero_fun (k : ℕ) : cur q q' k (0 : (Fin N → ℕ) → R) = 0 := by
  simpa using cur_smul (q := q) (q' := q') k (0 : R) (0 : (Fin N → ℕ) → R)

theorem Homog.cur {n : ℕ} {f : (Fin N → ℕ) → R} (hf : Homog n f) (k : ℕ) :
    Homog (n + k) (cur q q' k f) := by
  cases k with
  | zero =>
    have : PlancherelFirstMoment.cur q q' 0 f =
        PlancherelFirstMoment.raise (fun x => q' ^ N * q ^ x) 0 f +
          (-(∑ r ∈ range N, q' ^ N * q ^ r)) • f := by
      simp [PlancherelFirstMoment.cur, sub_eq_add_neg]
    rw [this]
    exact (Homog.raise hf _ 0).add (hf.smul _)
  | succ k => rw [cur_succ]; exact Homog.raise hf _ _

theorem raise_zero_apply (w : ℕ → R) (f : (Fin N → ℕ) → R) (l : Fin N → ℕ) :
    raise w 0 f l = (∑ i, w (l i)) * f l := by
  simp [raise_apply, sum_mul]

/-- The diagonal operator kills the vacuum. -/
theorem cur_vac : cur q q' 0 (vac : (Fin N → ℕ) → R) = 0 := by
  funext l
  simp only [cur, if_true, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, raise_zero_apply,
    Pi.zero_apply]
  by_cases h : (vac l : R) = 0
  · rw [h]; ring
  · rw [vac_sum h fun x => q' ^ N * q ^ x, sub_self]

theorem lower_cur_two {n : ℕ} {f : (Fin N → ℕ) → R} (hf : Homog n f) (k : ℕ)
    (hN : k + 1 + n < N) :
    lower (cur q q' (k + 2) f) = cur q q' (k + 2) (lower f) + (q - 1) • cur q q' (k + 1) f := by
  rw [cur_succ, cur_succ, cur_succ, lower_raise hf _ (k + 1) hN, ← raise_smul_weight]
  simp only [Nat.add_eq_zero, one_ne_zero, and_false, if_false, zero_smul, add_zero]
  congr 2
  funext x; ring

theorem lower_cur_one (h : q * q' = 1) {n : ℕ} {f : (Fin N → ℕ) → R} (hf : Homog n f)
    (hN : n < N) :
    lower (cur q q' 1 f) = cur q q' 1 (lower f) + (q - 1) • cur q q' 0 f + f := by
  have hq : q' ^ N * q ^ N = 1 := by rw [← mul_pow, mul_comm, h, one_pow]
  have hc : (q - 1) * ∑ r ∈ range N, q' ^ N * q ^ r + q' ^ N = 1 := by
    have hg := mul_geom_sum q N
    rw [← mul_sum]
    linear_combination q' ^ N * hg + hq
  rw [cur_succ, cur_succ, lower_raise hf _ 0 (by omega)]
  have e : raise (fun x => q' ^ N * q ^ (x + 1) - q' ^ N * q ^ x) 0 f =
      (q - 1) • raise (fun x => q' ^ N * q ^ x) 0 f := by
    rw [← raise_smul_weight]; congr 1; funext x; ring
  rw [e]
  funext l
  simp only [cur, if_true, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  linear_combination f l * hc

/-- Moving a power sum out of a weighted raising operator. -/
theorem cur_power (h : q * q' = 1) (k r : ℕ) (f : (Fin N → ℕ) → R) :
    cur q q' k (power (r + 1) f) = power (r + 1) (cur q q' k f) +
      (1 - q' ^ (r + 1)) • cur q q' (k + (r + 1)) f := by
  have key := raise_raise (fun x => q' ^ N * q ^ x) (fun _ => 1) k (r + 1) f
  have e : raise (fun x => q' ^ N * q ^ x * 1 - 1 * (q' ^ N * q ^ (x - (r + 1)))) (k + (r + 1)) f =
      (1 - q' ^ (r + 1)) • raise (fun x => q' ^ N * q ^ x) (k + (r + 1)) f := by
    rw [← raise_smul_weight]
    refine raise_congr (fun x hx => ?_) f
    obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le (show r + 1 ≤ x by omega)
    have h1 : q ^ (r + 1) * q' ^ (r + 1) = 1 := by rw [← mul_pow, h, one_pow]
    rw [Nat.add_sub_cancel_left, pow_add]
    linear_combination q' ^ N * q ^ y * h1
  rw [e] at key
  have e2 : cur q q' (k + (r + 1)) f = raise (fun x => q' ^ N * q ^ x) (k + (r + 1)) f := by
    rw [← add_assoc, cur_succ]
  rw [e2]
  unfold cur power
  rw [key, sub_eq_add_neg (raise _ k f), raise_add, ← neg_smul, raise_smul, neg_smul]
  abel

/-- The commutator of the diagonal operator for `q` with a raising operator for `q⁻¹`. -/
theorem cur_zero_cur (h : q * q' = 1) (r : ℕ) (f : (Fin N → ℕ) → R) :
    cur q q' 0 (cur q' q (r + 1) f) = cur q' q (r + 1) (cur q q' 0 f) +
      (1 - q' ^ (r + 1)) • power (r + 1) f := by
  have key := raise_raise (fun x => q' ^ N * q ^ x) (fun x => q ^ N * q' ^ x) 0 (r + 1) f
  have e : raise (fun x => q' ^ N * q ^ x * (q ^ N * q' ^ (x - 0)) -
      q ^ N * q' ^ x * (q' ^ N * q ^ (x - (r + 1)))) (0 + (r + 1)) f =
      (1 - q' ^ (r + 1)) • power (r + 1) f := by
    rw [power, ← raise_smul_weight, zero_add]
    refine raise_congr (fun x hx => ?_) f
    obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hx
    have hp : ∀ n, q ^ n * q' ^ n = 1 := fun n => by rw [← mul_pow, h, one_pow]
    rw [Nat.add_sub_cancel_left, Nat.sub_zero]
    have h1 := hp N
    have h2 := hp (r + 1 + y)
    have h3 := hp y
    have h4 : q' ^ (r + 1 + y) = q' ^ (r + 1) * q' ^ y := pow_add _ _ _
    calc _ = (q ^ N * q' ^ N) * (q ^ (r + 1 + y) * q' ^ (r + 1 + y)) -
          (q ^ N * q' ^ N) * (q' ^ (r + 1) * (q ^ y * q' ^ y)) := by rw [h4]; ring
      _ = _ := by rw [h1, h2, h3]; ring
  rw [e] at key
  rw [cur_succ, cur_succ]
  unfold cur
  rw [key, sub_eq_add_neg (raise _ 0 f), raise_add, ← neg_smul, raise_smul, neg_smul]
  simp only [if_true]
  abel

/-! ## Correlations of one and two raising operators -/

/-- One raising operator. -/
theorem corr_cur (h : q * q' = 1) (k : ℕ) (hN : k + 1 < N) :
    corr (k + 1) (cur q q' (k + 1) (vac : (Fin N → ℕ) → R)) = (q - 1) ^ k := by
  induction k with
  | zero =>
    rw [corr_succ, lower_cur_one h vac_homog (by omega), vac_homog.lower_zero, cur_zero_fun,
      cur_vac, corr_zero, smul_zero, zero_add, zero_add, ground_vac, pow_zero]
  | succ k ih =>
    rw [corr_succ, lower_cur_two vac_homog k (by omega), vac_homog.lower_zero, cur_zero_fun,
      zero_add, corr_smul, ih (by omega), pow_succ']

/-- Two raising operators, with inverse weights. -/
theorem corr_cur_cur (h : q * q' = 1) (l r : ℕ) (hN : l + r + 2 < N) :
    corr (l + r + 2) (cur q q' (l + 1) (cur q' q (r + 1) (vac : (Fin N → ℕ) → R))) =
      (q - 1) ^ l * (q' - 1) ^ r *
        ((l + r + 2).choose (l + 1) - (q - 1) * (q' - 1) * (l + r).choose l) := by
  have h' : q' * q = 1 := by rw [mul_comm, h]
  -- lowering the inner operator
  have inner0 : lower (cur q' q 1 (vac : (Fin N → ℕ) → R)) = vac := by
    rw [lower_cur_one h' vac_homog (by omega), vac_homog.lower_zero, cur_zero_fun, cur_vac,
      smul_zero, zero_add, zero_add]
  have inner1 : ∀ r, r + 1 < N → lower (cur q' q (r + 2) (vac : (Fin N → ℕ) → R)) =
      (q' - 1) • cur q' q (r + 1) vac := by
    intro r hr
    rw [lower_cur_two vac_homog r (by omega), vac_homog.lower_zero, cur_zero_fun, zero_add]
  have hom : ∀ r, Homog (r + 1) (cur q' q (r + 1) (vac : (Fin N → ℕ) → R)) := fun r => by
    simpa using vac_homog.cur (q := q') (q' := q) (N := N) (r + 1)
  -- the diagonal operator on the outside
  have diag0 : corr 1 (cur q q' 0 (cur q' q 1 (vac : (Fin N → ℕ) → R))) = 1 - q' := by
    rw [cur_zero_cur h 0, cur_vac, cur_zero_fun, zero_add, corr_smul,
      corr_one 0 vac_homog (by omega), corr_zero, ground_vac]
    simp
  have diag1 : ∀ r m, r + 2 < N →
      corr m (cur q q' 0 (cur q' q (r + 2) (vac : (Fin N → ℕ) → R))) = 0 := by
    intro r m hr
    rw [cur_zero_cur h (r + 1), cur_vac, cur_zero_fun, zero_add, corr_smul,
      corr_power r m vac_homog (by omega), mul_zero]
  obtain ⟨m, hm⟩ : ∃ m, m = l + r := ⟨_, rfl⟩
  induction m generalizing l r with
  | zero =>
    obtain ⟨rfl, rfl⟩ : l = 0 ∧ r = 0 := by omega
    rw [show 0 + 0 + 2 = 1 + 1 from rfl, corr_succ, lower_cur_one h (hom 0) (by omega), inner0,
      corr_add, corr_add, corr_smul, corr_cur h 0 (by omega), corr_cur h' 0 (by omega), diag0]
    norm_num [Nat.choose]
    ring
  | succ m ih =>
    rcases l with _ | l
    · obtain ⟨r, rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
      have := ih 0 r (by omega) (by omega)
      rw [show 0 + r + 2 = r + 2 by omega] at this
      rw [show 0 + (r + 1) + 2 = (r + 2) + 1 by omega, corr_succ,
        lower_cur_one h (hom (r + 1)) (by omega), inner1 r (by omega), cur_smul, corr_add,
        corr_add, corr_smul, corr_smul, diag1 r _ (by omega), corr_cur h' (r + 1) (by omega), this]
      simp only [zero_add, Nat.choose_one_right, Nat.choose_zero_right]
      push_cast; ring
    · rcases r with _ | r
      · have := ih l 0 (by omega) (by omega)
        rw [show l + 0 + 2 = l + 2 by omega] at this
        rw [show l + 1 + 0 + 2 = (l + 2) + 1 by omega, corr_succ,
          lower_cur_two (hom 0) l (by omega), inner0, corr_add, corr_smul,
          corr_cur h (l + 1) (by omega), this]
        have e1 : (l + 2 + 1).choose (l + 1 + 1) = l + 3 := Nat.choose_succ_self_right _
        have e2 : (l + 2).choose (l + 1) = l + 2 := Nat.choose_succ_self_right _
        rw [e1, e2]
        simp only [add_zero, Nat.choose_self]
        push_cast; ring
      · have h1 := ih l (r + 1) (by omega) (by omega)
        have h2 := ih (l + 1) r (by omega) (by omega)
        rw [show l + (r + 1) + 2 = l + r + 3 by omega] at h1
        rw [show l + 1 + r + 2 = l + r + 3 by omega] at h2
        rw [show l + 1 + (r + 1) + 2 = (l + r + 3) + 1 by omega, corr_succ,
          lower_cur_two (hom (r + 1)) l (by omega), inner1 r (by omega), cur_smul, corr_add,
          corr_smul, corr_smul, h1, h2, Nat.choose_succ_succ' (l + r + 3) (l + 1),
          show l + (r + 1) = l + r + 1 by omega, show l + 1 + r = l + r + 1 by omega,
          show l + 1 + (r + 1) = l + r + 1 + 1 by omega, Nat.choose_succ_succ' (l + r + 1) l]
        push_cast; ring

end QOU.PlancherelFirstMoment

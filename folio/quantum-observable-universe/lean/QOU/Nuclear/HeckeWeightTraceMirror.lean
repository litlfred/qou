import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Weight-space traces of the Jimbo Hecke action are mirror symmetric, for every `q`

Thread "Prove the 3D binding network conjectures" (2026-12-15); probe
`computations/probes/charge_symmetry_hecke_mirror/` (preregistered, green for `A = 2..6`).
A second route to the Schur-free step of `conj:strong-charge-symmetric`, beside
`LoweringBijectiveEveryN.weightTrace_rev_adjoin` (bean `qou-i9et`), which needs `Generic q`.
Here no genericity is used: the half twist `Δ` (Garside, `delta_mul`) and the flip-reverse
permutation `F` give `Y = Δ⁻¹F`, which commutes with every generator and swaps the weights
`m ↔ −m`. The local `Ř` is left with free parameters `d₀` (the diagonal `q`) and `h`
(`q − q⁻¹`); its braid relation and invertibility are the cited input `JimboHecke`.
Ring-first, no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`.
-/

namespace QOU.Nuclear.HeckeWeightTraceMirror

section Garside

variable {M : Type*} [Monoid M] (s : ℕ → M)

/-- Artin's relations among the first `n` generators `s 0, …, s (n-1)`. -/
structure BraidRel (n : ℕ) : Prop where
  braid : ∀ i, i + 1 < n → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)
  far : ∀ i j, i + 2 ≤ j → j < n → s i * s j = s j * s i

/-- `cyc s k = s 0 * s 1 * ⋯ * s (k-1)`. -/
def cyc : ℕ → M
  | 0 => 1
  | k + 1 => cyc k * s k

/-- `sc s k = s 1 * s 2 * ⋯ * s k`, the shifted product. -/
def sc : ℕ → M
  | 0 => 1
  | k + 1 => sc k * s (k + 1)

/-- The half twist on the generators `s 0, …, s (k-1)`: `delta s (k+1) = cyc s (k+1) * delta s k`. -/
def delta : ℕ → M
  | 0 => 1
  | k + 1 => cyc s (k + 1) * delta k

variable {s} {n : ℕ} (h : BraidRel s n)
include h

theorem cyc_comm {j i : ℕ} (hji : j + 1 ≤ i) (hi : i < n) : cyc s j * s i = s i * cyc s j := by
  induction j with
  | zero => simp [cyc]
  | succ j ih =>
    simp only [cyc]
    rw [mul_assoc, h.far j i (by omega) hi, ← mul_assoc, ih (by omega), mul_assoc]

theorem delta_comm {j i : ℕ} (hji : j + 1 ≤ i) (hi : i < n) : delta s j * s i = s i * delta s j := by
  induction j with
  | zero => simp [delta]
  | succ j ih =>
    simp only [delta]
    rw [mul_assoc, ih (by omega), ← mul_assoc, cyc_comm h hji hi, mul_assoc]

/-- The shift: `cyc s k * s j = s (j+1) * cyc s k` for `j + 2 ≤ k`. -/
theorem cyc_shift {k j : ℕ} (hjk : j + 2 ≤ k) (hk : k ≤ n) :
    cyc s k * s j = s (j + 1) * cyc s k := by
  induction k with
  | zero => omega
  | succ k ih =>
    simp only [cyc]
    rcases Nat.lt_or_ge (j + 2) (k + 1) with hlt | hge
    · rw [mul_assoc, ← h.far j k (by omega) (by omega), ← mul_assoc, ih (by omega) (by omega),
        mul_assoc]
    · have hj : j + 1 = k := by omega
      subst hj
      cases j with
      | zero =>
        simp only [cyc, one_mul]
        rw [h.braid 0 (by omega), mul_assoc]
      | succ j =>
        have e1 : cyc s (j + 1 + 1) = cyc s (j + 1) * s (j + 1) := rfl
        rw [e1, mul_assoc, mul_assoc, ← mul_assoc (s (j + 1)),
          h.braid (j + 1) (by omega), ← mul_assoc, ← mul_assoc, ← mul_assoc,
          cyc_comm h (le_refl _) (by omega)]
        simp only [mul_assoc]

omit h in
theorem s0_sc (k : ℕ) : s 0 * sc s k = cyc s (k + 1) := by
  induction k with
  | zero => simp [sc, cyc]
  | succ k ih => rw [sc, ← mul_assoc, ih]; rfl

theorem cyc_mul_cyc {k j : ℕ} (hjk : j + 1 ≤ k) (hk : k ≤ n) :
    cyc s k * cyc s j = sc s j * cyc s k := by
  induction j with
  | zero => simp [cyc, sc]
  | succ j ih =>
    simp only [cyc, sc]
    rw [← mul_assoc, ih (by omega), mul_assoc, cyc_shift h (by omega) hk, ← mul_assoc]

/-- Step (ii): `c_{m+2}² = c_{m+1} c_{m+2} s_m`. -/
theorem cyc_sq_step (m : ℕ) (hm : m + 2 ≤ n) :
    cyc s (m + 2) * cyc s (m + 2) = cyc s (m + 1) * cyc s (m + 2) * s m := by
  have e2 : cyc s (m + 2) = cyc s m * s m * s (m + 1) := rfl
  have e1 : cyc s (m + 1) = cyc s m * s m := rfl
  have hc : s (m + 1) * cyc s m = cyc s m * s (m + 1) := (cyc_comm h (le_refl _) (by omega)).symm
  calc cyc s (m + 2) * cyc s (m + 2)
      = cyc s (m + 1) * (s (m + 1) * cyc s m) * s m * s (m + 1) := by
        rw [e2, e1]; simp only [mul_assoc]
    _ = cyc s (m + 1) * cyc s m * (s (m + 1) * s m * s (m + 1)) := by
        rw [hc]; simp only [mul_assoc]
    _ = cyc s (m + 1) * cyc s m * (s m * s (m + 1) * s m) := by
        rw [h.braid m (by omega)]
    _ = cyc s (m + 1) * cyc s (m + 2) * s m := by
        rw [e2]; simp only [mul_assoc]

/-- The key identity `c_k² = s_0 c_k c_{k-1}`, written for `k = m + 1`. -/
theorem cyc_sq (m : ℕ) (hm : m + 1 ≤ n) :
    cyc s (m + 1) * cyc s (m + 1) = s 0 * cyc s (m + 1) * cyc s m := by
  cases m with
  | zero => simp [cyc]
  | succ m =>
    rw [cyc_sq_step h m (by omega)]
    have hi : s 0 * cyc s (m + 2) * cyc s m = cyc s (m + 1) * cyc s (m + 2) := by
      rw [mul_assoc, cyc_mul_cyc h (by omega) (by omega), ← mul_assoc, s0_sc]
    rw [← hi]
    have e1 : cyc s (m + 1) = cyc s m * s m := rfl
    rw [e1]; simp only [mul_assoc]

/-- **Garside.** The half twist conjugates `s i` to `s (k-1-i)`. -/
theorem delta_mul {k : ℕ} (hk : k ≤ n) :
    ∀ i j, i + j + 1 = k → delta s k * s i = s j * delta s k := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro i j hij
    cases k with
    | zero => omega
    | succ k =>
      cases j with
      | succ j =>
        simp only [delta]
        rw [mul_assoc, ih k (by omega) (by omega) i j (by omega), ← mul_assoc,
          cyc_shift h (by omega) hk, mul_assoc]
      | zero =>
        have hi : i = k := by omega
        subst hi
        cases i with
        | zero => simp [delta, cyc]
        | succ m =>
          have ed : delta s (m + 2) = cyc s (m + 2) * cyc s (m + 1) * delta s m := by
            simp only [delta, mul_assoc]
          rw [ed, mul_assoc, delta_comm h (le_refl _) (by omega), ← mul_assoc,
            mul_assoc (cyc s (m + 2)), show cyc s (m + 1) * s (m + 1) = cyc s (m + 2) from rfl,
            cyc_sq h (m + 1) hk]
          simp only [mul_assoc]

end Garside

section Mirror

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

theorem delta_isUnit {G : ℕ → Matrix ι ι R} {n : ℕ} (hG : ∀ i, i < n → IsUnit (G i)) :
    ∀ k, k ≤ n → IsUnit (delta G k) := by
  have hc : ∀ k, k ≤ n → IsUnit (cyc G k) := by
    intro k; induction k with
    | zero => intro _; exact isUnit_one
    | succ k ih => intro hk; exact (ih (by omega)).mul (hG k (by omega))
  intro k; induction k with
  | zero => intro _; exact isUnit_one
  | succ k ih => intro hk; exact (hc (k + 1) hk).mul (ih (by omega))

theorem delta_commute {G : ℕ → Matrix ι ι R} {X : Matrix ι ι R} {n : ℕ}
    (hX : ∀ i, i < n → Commute X (G i)) : ∀ k, k ≤ n → Commute X (delta G k) := by
  have hc : ∀ k, k ≤ n → Commute X (cyc G k) := by
    intro k; induction k with
    | zero => intro _; exact Commute.one_right X
    | succ k ih => intro hk; exact (ih (by omega)).mul_right (hX k (by omega))
  intro k; induction k with
  | zero => intro _; exact Commute.one_right X
  | succ k ih => intro hk; exact (hc (k + 1) hk).mul_right (ih (by omega))

/-- **Weight-space traces of a braid-group image are mirror symmetric.** Let `G 0, …, G (k-1)`
be invertible matrices satisfying Artin's relations, `P m` matrices commuting with every `G i`
(weight projectors), and `F` an invertible matrix with `F G_i = G_{k-1-i} F` and
`F P_m = P_{-m} F` (flip every spin and reverse the strands). Then for every `h` in the algebra
generated by the `G i`, `tr(P_m h) = tr(P_{-m} h)`. No field, no semisimplicity: the half twist
`Δ` (Garside) turns `F` into `Y = Δ⁻¹F`, which commutes with every `G i` and exchanges `P_m`
with `P_{-m}`. -/
theorem trace_weight_mirror {G : ℕ → Matrix ι ι R} {k : ℕ} (hB : BraidRel G k)
    (hG : ∀ i, i < k → IsUnit (G i)) {P : ℤ → Matrix ι ι R}
    (hPG : ∀ m i, i < k → Commute (P m) (G i))
    {F : Matrix ι ι R} (hF : IsUnit F)
    (hFG : ∀ i j, i + j + 1 = k → F * G i = G j * F) (hFP : ∀ m, F * P m = P (-m) * F)
    (m : ℤ) {h : Matrix ι ι R} (hh : h ∈ Algebra.adjoin R (G '' {i | i < k})) :
    Matrix.trace (P m * h) = Matrix.trace (P (-m) * h) := by
  obtain ⟨D, hD⟩ := delta_isUnit hG k le_rfl
  obtain ⟨Fu, hFu⟩ := hF
  have hDG : ∀ i j, i + j + 1 = k → (D : Matrix ι ι R) * G i = G j * D := by
    intro i j hij; rw [hD]; exact delta_mul hB le_rfl i j hij
  have hDinv : ∀ i j, i + j + 1 = k →
      ((D⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R) * G j = G i * ((D⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R) := by
    intro i j hij
    calc ((D⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R) * G j
        = ((D⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R) * (G j * D) * ((D⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R) := by
          simp only [mul_assoc, Units.mul_inv, mul_one]
      _ = ((D⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R) * (D * G i) * ((D⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R) := by
          rw [hDG i j hij]
      _ = G i * ((D⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R) := by
          rw [← mul_assoc, Units.inv_mul, one_mul]
  have hPD : ∀ m, Commute (P m) ((D⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R) := by
    intro m
    have : Commute (P m) (D : Matrix ι ι R) := by
      rw [hD]; exact delta_commute (hPG m) k le_rfl
    exact this.units_inv_right
  set Y : (Matrix ι ι R)ˣ := D⁻¹ * Fu with hY
  have hYG : ∀ i, i < k → Commute (Y : Matrix ι ι R) (G i) := by
    intro i hi
    show (Y : Matrix ι ι R) * G i = G i * Y
    simp only [hY, Units.val_mul, mul_assoc, hFu]
    rw [hFG i (k - 1 - i) (by omega), ← mul_assoc, hDinv i (k - 1 - i) (by omega), mul_assoc]
  have hYP : (Y : Matrix ι ι R) * P m = P (-m) * Y := by
    simp only [hY, Units.val_mul, mul_assoc, hFu]
    rw [hFP m, ← mul_assoc, (hPD (-m)).eq.symm, mul_assoc]
  have hYh : Commute (Y : Matrix ι ι R) h := by
    have hle : Algebra.adjoin R (G '' {i | i < k}) ≤
        Subalgebra.centralizer R {(Y : Matrix ι ι R)} := by
      rw [Algebra.adjoin_le_iff]
      rintro _ ⟨i, hi, rfl⟩
      show G i ∈ Subalgebra.centralizer R _
      rw [Subalgebra.mem_centralizer_iff]
      intro g hg
      rw [Set.mem_singleton_iff] at hg
      subst hg
      exact (hYG i hi).eq
    have := hle hh
    rw [Subalgebra.mem_centralizer_iff] at this
    exact this _ (Set.mem_singleton _)
  calc Matrix.trace (P m * h)
      = Matrix.trace (((Y : Matrix ι ι R) * (P m * h)) * ((Y⁻¹ : (Matrix ι ι R)ˣ) : Matrix ι ι R)) := by
        rw [mul_assoc, Matrix.trace_mul_comm (Y : Matrix ι ι R), mul_assoc, Units.inv_mul, mul_one]
    _ = Matrix.trace (P (-m) * h) := by
        rw [← mul_assoc, hYP, mul_assoc, mul_assoc, ← mul_assoc (Y : Matrix ι ι R) h, hYh.eq,
          mul_assoc, Units.mul_inv, mul_one]

end Mirror

section Jimbo

variable {R : Type*} [CommRing R] (h : R) {A : ℕ}

/-- Read a spin word at a natural-number position (`false` = up outside the range). -/
def at' (x : Fin A → Bool) (k : ℕ) : Bool := if hk : k < A then x ⟨k, hk⟩ else false

/-- The local Jimbo `Ř` on `R² ⊗ R²`, entry (output `(a, b)`, input `(c, d)`), with `h = q − q⁻¹`
and the diagonal `q` written as `d₀`. Basis `false = ↑`, `true = ↓`. -/
def rloc (d₀ : R) : Bool → Bool → Bool → Bool → R
  | false, false, false, false => d₀
  | true, true, true, true => d₀
  | true, false, false, true => 1
  | false, true, true, false => 1
  | true, false, true, false => h
  | _, _, _, _ => 0

/-- `ρ(g_i)` on `(R²)^{⊗A}`: `Ř` on the factors `i, i+1`, identity elsewhere. -/
def gen (d₀ : R) (A i : ℕ) : Matrix (Fin A → Bool) (Fin A → Bool) R := fun x y =>
  if (∀ k : Fin A, k.val ≠ i → k.val ≠ i + 1 → x k = y k) then
    rloc h d₀ (at' x i) (at' x (i + 1)) (at' y i) (at' y (i + 1))
  else 0

/-- Flip every spin and reverse the order of the factors. -/
def flipRev (x : Fin A → Bool) : Fin A → Bool := fun k => !(x (Fin.rev k))

theorem flipRev_flipRev (x : Fin A → Bool) : flipRev (flipRev x) = x := by
  funext k; simp [flipRev]

/-- The permutation matrix of `flipRev`. -/
def flipRevMat (A : ℕ) : Matrix (Fin A → Bool) (Fin A → Bool) R := fun x y =>
  if x = flipRev y then 1 else 0

theorem rloc_flip (d₀ : R) (a b c d : Bool) :
    rloc h d₀ (!b) (!a) (!d) (!c) = rloc h d₀ a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem at'_flipRev (x : Fin A → Bool) {i j : ℕ} (hij : i + j + 2 = A) :
    at' (flipRev x) i = !(at' x (j + 1)) ∧ at' (flipRev x) (i + 1) = !(at' x j) := by
  have hi : i < A := by omega
  have hi1 : i + 1 < A := by omega
  have hj : j < A := by omega
  have hj1 : j + 1 < A := by omega
  simp only [at', hi, hi1, hj, hj1, dif_pos, flipRev]
  constructor <;> congr 2 <;> ext <;> simp [Fin.rev] <;> omega

/-- **L1, entrywise.** `ρ(g_i)` at flipped-and-reversed words is `ρ(g_j)`, `i + j + 2 = A`. -/
theorem gen_flipRev (d₀ : R) {i j : ℕ} (hij : i + j + 2 = A) (x y : Fin A → Bool) :
    gen h d₀ A i (flipRev x) (flipRev y) = gen h d₀ A j x y := by
  have hoff : (∀ k : Fin A, k.val ≠ i → k.val ≠ i + 1 → flipRev x k = flipRev y k) ↔
      (∀ k : Fin A, k.val ≠ j → k.val ≠ j + 1 → x k = y k) := by
    constructor
    · intro H k hk1 hk2
      have := H (Fin.rev k) (by simp [Fin.rev]; omega) (by simp [Fin.rev]; omega)
      simpa [flipRev] using this
    · intro H k hk1 hk2
      have := H (Fin.rev k) (by simp [Fin.rev]; omega) (by simp [Fin.rev]; omega)
      simp [flipRev, this]
  obtain ⟨hx1, hx2⟩ := at'_flipRev x hij
  obtain ⟨hy1, hy2⟩ := at'_flipRev y hij
  unfold gen
  rw [if_congr hoff rfl rfl, hx1, hx2, hy1, hy2, rloc_flip]

/-- **L1.** `F ρ(g_i) = ρ(g_j) F` for `i + j + 2 = A`. -/
theorem flipRevMat_mul_gen (d₀ : R) {i j : ℕ} (hij : i + j + 2 = A) :
    flipRevMat (R := R) A * gen h d₀ A i = gen h d₀ A j * flipRevMat A := by
  ext x y
  simp only [Matrix.mul_apply, flipRevMat]
  rw [Finset.sum_eq_single (flipRev x), Finset.sum_eq_single (flipRev y)]
  · simp only [flipRev_flipRev, if_true, one_mul, mul_one]
    rw [← gen_flipRev h d₀ hij, flipRev_flipRev]
  all_goals first
    | (intro z _ hz; have h1 : ¬ (x = flipRev z) := fun e => hz (by rw [e, flipRev_flipRev]); simp [h1])
    | (intro z _ hz; simp [hz])
    | simp

theorem flipRevMat_mul_self : flipRevMat (R := R) A * flipRevMat A = 1 := by
  ext x y
  simp only [Matrix.mul_apply, flipRevMat, Matrix.one_apply]
  rw [Finset.sum_eq_single (flipRev x)]
  · simp only [flipRev_flipRev, if_true, one_mul]
    by_cases hxy : x = y
    · subst hxy; simp
    · rw [if_neg (fun e => hxy (by simpa [flipRev_flipRev] using congrArg flipRev e)), if_neg hxy]
  · intro z _ hz; rw [if_neg (by intro e; exact hz (by rw [e, flipRev_flipRev])), zero_mul]
  · simp


/-- The weight `#↓ − #↑` of a spin word (`m = 2T_z` up to the sign convention). -/
def wt (x : Fin A → Bool) : ℤ := ∑ k, (if x k then 1 else -1)

theorem wt_flipRev (x : Fin A → Bool) : wt (flipRev x) = -wt x := by
  unfold wt flipRev
  rw [← Finset.sum_neg_distrib]
  refine Fintype.sum_equiv Fin.revPerm _ _ (fun k => ?_)
  simp only [Fin.revPerm_apply]
  rcases Bool.eq_false_or_eq_true (x k.rev) with hb | hb <;> simp [hb]

/-- The weight projector. -/
def wproj (A : ℕ) (m : ℤ) : Matrix (Fin A → Bool) (Fin A → Bool) R :=
  Matrix.diagonal fun x => if wt x = m then 1 else 0

theorem rloc_ne_zero (d₀ : R) {a b c d : Bool} (hne : rloc h d₀ a b c d ≠ 0) :
    (if a then (1:ℤ) else -1) + (if b then 1 else -1) =
      (if c then 1 else -1) + (if d then 1 else -1) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [rloc]

/-- `ρ(g_i)` keeps the weight. -/
theorem wt_eq_of_gen_ne_zero (d₀ : R) {i : ℕ} (hi : i + 1 < A) {x y : Fin A → Bool}
    (hne : gen h d₀ A i x y ≠ 0) : wt x = wt y := by
  unfold gen at hne
  by_cases hoff : ∀ k : Fin A, k.val ≠ i → k.val ≠ i + 1 → x k = y k
  swap
  · rw [if_neg hoff] at hne; exact (hne rfl).elim
  rw [if_pos hoff] at hne
  have hloc := rloc_ne_zero h d₀ hne
  set ki : Fin A := ⟨i, by omega⟩
  set kj : Fin A := ⟨i + 1, hi⟩
  have hkk : ki ≠ kj := by simp [ki, kj, Fin.ext_iff]
  have hsub : ∀ z : Fin A → Bool, wt z = ∑ k ∈ ({ki, kj} : Finset (Fin A)), (if z k then (1:ℤ) else -1)
      + ∑ k ∈ (Finset.univ \ {ki, kj}), (if z k then (1:ℤ) else -1) := by
    intro z; unfold wt
    rw [← Finset.sum_sdiff (Finset.subset_univ ({ki, kj} : Finset (Fin A))), add_comm]
  rw [hsub x, hsub y, Finset.sum_pair hkk, Finset.sum_pair hkk]
  have hrest : ∑ k ∈ (Finset.univ \ {ki, kj}), (if x k then (1:ℤ) else -1)
      = ∑ k ∈ (Finset.univ \ {ki, kj}), (if y k then (1:ℤ) else -1) := by
    refine Finset.sum_congr rfl fun k hk => ?_
    simp only [Finset.mem_sdiff, Finset.mem_insert, Finset.mem_singleton, not_or] at hk
    rw [hoff k (fun e => hk.2.1 (Fin.ext e)) (fun e => hk.2.2 (Fin.ext e))]
  have ex1 : at' x i = x ki := by simp [at', ki, show i < A by omega]
  have ex2 : at' x (i + 1) = x kj := by simp [at', kj, hi]
  have ey1 : at' y i = y ki := by simp [at', ki, show i < A by omega]
  have ey2 : at' y (i + 1) = y kj := by simp [at', kj, hi]
  rw [ex1, ex2, ey1, ey2] at hloc
  rw [hrest, hloc]

/-- **L0.** The weight projectors commute with every `ρ(g_i)`. -/
theorem wproj_commute_gen (d₀ : R) {i : ℕ} (hi : i + 1 < A) (m : ℤ) :
    Commute (wproj (R := R) A m) (gen h d₀ A i) := by
  show wproj A m * gen h d₀ A i = gen h d₀ A i * wproj A m
  ext x y
  simp only [wproj, Matrix.diagonal_mul, Matrix.mul_diagonal]
  by_cases hz : gen h d₀ A i x y = 0
  · simp [hz]
  · rw [wt_eq_of_gen_ne_zero h d₀ hi hz]; ring

/-- `F P_m = P_{−m} F`. -/
theorem flipRevMat_mul_wproj (m : ℤ) :
    flipRevMat (R := R) A * wproj A m = wproj A (-m) * flipRevMat A := by
  ext x y
  simp only [wproj, Matrix.diagonal_mul, Matrix.mul_diagonal, flipRevMat]
  by_cases hxy : x = flipRev y
  · subst hxy
    rw [wt_flipRev]
    simp only [if_true, one_mul, mul_one]
    congr 1
    exact propext ⟨fun e => by rw [e], fun e => neg_inj.mp e⟩
  · simp [hxy]

end Jimbo


section JimboMirror

variable {R : Type*} [CommRing R]

/-- **Cited input (Jimbo 1986; Kassel 1995, VIII.2).** The local matrices `gen h d₀ A i` with
`d₀ = q`, `h = q − q⁻¹` are invertible and satisfy Artin's relations on `(R²)^{⊗A}`. Stated as a
hypothesis in the pattern of `BridgeAAssembly.ArtinBraidRelations`; checked exactly for
`A = 2..6` by `computations/probes/charge_symmetry_hecke_mirror/`. -/
structure JimboHecke (h d₀ : R) (A : ℕ) : Prop where
  braid : BraidRel (gen h d₀ A) (A - 1)
  unit : ∀ i, i < A - 1 → IsUnit (gen h d₀ A i)

/-- **Strong charge symmetry of Hecke weight-space traces.** For every element `X` of the
algebra generated by the Jimbo matrices (every Hecke word, every cup-cap `q − g_i`, every
combination), the trace on the weight space `m = #↓ − #↑` equals the trace on `−m`. Ring-first:
no field, no semisimplicity, no Schur lemma, no value of `q`. -/
theorem jimbo_weight_trace_mirror {h d₀ : R} {A : ℕ} (hJ : JimboHecke h d₀ A) (m : ℤ)
    {X : Matrix (Fin A → Bool) (Fin A → Bool) R}
    (hX : X ∈ Algebra.adjoin R (gen h d₀ A '' {i | i < A - 1})) :
    Matrix.trace (wproj A m * X) = Matrix.trace (wproj A (-m) * X) := by
  refine trace_weight_mirror hJ.braid hJ.unit (fun m i hi => wproj_commute_gen h d₀ (by omega) m)
    (F := flipRevMat A) ⟨⟨flipRevMat A, flipRevMat A, flipRevMat_mul_self, flipRevMat_mul_self⟩, rfl⟩
    (fun i j hij => flipRevMat_mul_gen h d₀ (by omega)) flipRevMat_mul_wproj m hX

end JimboMirror

end QOU.Nuclear.HeckeWeightTraceMirror


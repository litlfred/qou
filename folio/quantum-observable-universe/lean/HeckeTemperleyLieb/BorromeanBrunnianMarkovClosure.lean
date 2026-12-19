/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Pi
import Mathlib.Data.Fin.Basic
import Mathlib.Data.List.Basic
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Closed-Braid Reidemeister–Markov Equivalence, Spin-`1/2` Quantum Trace, and Borromean Brunnianity

Constructs the Reidemeister–Markov equivalence relation `ClosedBraidEquiv` on closed braid words
across all strand counts `n : ℕ`, proves its soundness over an arbitrary commutative ring
`[CommRing R]` and invertible Kauffman parameter `A : Rˣ` via the spin-`1/2` Temperley–Lieb /
Kauffman–Jones quantum trace `jonesClosedBraid`, and unconditionally proves both halves of the
Brunnian property of the Borromean link `𝓑₃ = (σ₀ σ₁⁻¹)³`:

1. **Computable `[CommRing R]` Spin-`1/2` Tensor Space & Quantum Trace (§1–§3):**
   Defines `SpinSpace R n := (Fin n → Bool) → R`, the cup/cap Temperley–Lieb generators
   `spinTLOp R A n i` (`e_i² = (-A² - A⁻²) e_i`, planar snake identities
   `e_i e_{i+1} e_i = e_i` and `e_{i+1} e_i e_{i+1} = e_{i+1}`, far commutation `e_i e_j = e_j e_i`),
   Kauffman crossings `spinCrossPos = A • 1 + A⁻¹ • e_i` and `spinCrossNeg = A⁻¹ • 1 + A • e_i`
   (R2 inverses, R3 braid relation, far commutation), and recursive quantum trace `spinQTrace R A n`
   with diagonal weights `(-A², -A⁻²)`.
2. **Markov I & Markov II Invariance (§4–§5):**
   Proves weight-commuting trace cyclicity `spinQTrace R A n (f * g) = spinQTrace R A n (g * f)`
   (Markov I) and rightmost-strand partial quantum trace stabilization
   `spinQTrace R A (k + 2) (embEnd f * σ_k^{±1}) = (-A^{±3}) * spinQTrace R A (k + 1) f` (Markov II),
   yielding the writhe-normalized closed-braid invariant `jonesClosedBraid R A` and soundness
   theorem `jonesClosedBraid_eq_of_equiv`.
3. **Artin Pure-Braid Strand Deletion & Unconditional Borromean Brunnianity (§6–§7):**
   Implements strand-tracked pure-braid component deletion `forgetStrand`, proves that deleting
   each of the three strands `c ∈ Fin 3` of `borromeanSignedWord` yields an opposite-sign pair
   (`σ₀ σ₀⁻¹` for `c = 0, 2` and `σ₀⁻¹ σ₀` for `c = 1`) equivalent in one R2 move to the
   two-component unlink `unlinkClosedBraid 2`, while `jonesClosedBraid (ZMod 37) u2Mod37` separates
   `borromeanClosedBraid` (`4`) from `unlinkClosedBraid 3` (`14`), `hopfClosedBraid` (`30`) from
   `unlinkClosedBraid 2` (`25`), and `trefoilClosedBraid` (`31`) from `unlinkClosedBraid 1` (`5`).
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

/-! ## §1. Spin Configurations and Computable Basis Expansion -/

/-- Boolean spin configurations on `n` tensor factors. -/
abbrev SpinConfig (n : ℕ) : Type := Fin n → Bool

/-- Free `R`-module `(Fin n → Bool) → R` of rank `2^n`. -/
abbrev SpinSpace (R : Type*) (n : ℕ) : Type _ := SpinConfig n → R

/-- Restriction of a configuration on `m + 1` strands to the first `m` strands. -/
def initConfig {m : ℕ} (v : SpinConfig (m + 1)) : SpinConfig m :=
  fun i => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩

/-- Spin bit on the last strand `m` of an `(m + 1)`-strand configuration. -/
def lastBit {m : ℕ} (v : SpinConfig (m + 1)) : Bool :=
  v ⟨m, Nat.lt_succ_self m⟩

/-- Appends spin bit `b` at the rightmost position `m` of `u : SpinConfig m`. -/
def snocBool {m : ℕ} (u : SpinConfig m) (b : Bool) : SpinConfig (m + 1) :=
  fun k => if hk : k.val < m then u ⟨k.val, hk⟩ else b

/-- Evaluates `snocBool u b` at an index strictly below `m`. -/
@[simp]
theorem snocBool_lt {m : ℕ} (u : SpinConfig m) (b : Bool) {k : Fin (m + 1)} (hk : k.val < m) :
    snocBool u b k = u ⟨k.val, hk⟩ :=
  dif_pos hk

/-- Evaluates `snocBool u b` at the last index `m`. -/
@[simp]
theorem snocBool_last {m : ℕ} (u : SpinConfig m) (b : Bool) :
    snocBool u b ⟨m, Nat.lt_succ_self m⟩ = b :=
  dif_neg (Nat.lt_irrefl m)

/-- `initConfig` recovers `u` from `snocBool u b`. -/
@[simp]
theorem initConfig_snocBool {m : ℕ} (u : SpinConfig m) (b : Bool) :
    initConfig (snocBool u b) = u := by
  funext i
  exact dif_pos i.isLt

/-- `lastBit` recovers `b` from `snocBool u b`. -/
@[simp]
theorem lastBit_snocBool {m : ℕ} (u : SpinConfig m) (b : Bool) :
    lastBit (snocBool u b) = b :=
  snocBool_last u b

/-- Every `(m + 1)`-strand configuration reassembles from `initConfig` and `lastBit`. -/
@[simp]
theorem snocBool_init_last {m : ℕ} (v : SpinConfig (m + 1)) :
    snocBool (initConfig v) (lastBit v) = v := by
  funext ⟨k, hk⟩
  by_cases hkm : k < m
  · exact dif_pos hkm
  · have hkeq : k = m := by omega
    subst hkeq
    exact dif_neg (Nat.lt_irrefl k)

/-- Computable Boolean equality test on `SpinConfig n`. -/
def eqConfig : ∀ {n : ℕ}, SpinConfig n → SpinConfig n → Bool
  | 0, _, _ => true
  | _ + 1, v, w => eqConfig (initConfig v) (initConfig w) && (lastBit v == lastBit w)

/-- Reflexivity of `eqConfig`. -/
@[simp]
theorem eqConfig_refl : ∀ {n : ℕ} (v : SpinConfig n), eqConfig v v = true
  | 0, _ => rfl
  | _ + 1, v => by simp [eqConfig, eqConfig_refl (initConfig v)]

/-- `eqConfig v w = true` iff `v = w`. -/
theorem eqConfig_eq_true_iff : ∀ {n : ℕ} {v w : SpinConfig n}, eqConfig v w = true ↔ v = w
  | 0, v, w => by
      simp only [eqConfig, true_iff]
      funext i
      exact Fin.elim0 i
  | _ + 1, v, w => by
      simp only [eqConfig, Bool.and_eq_true, beq_iff_eq, eqConfig_eq_true_iff]
      constructor
      · rintro ⟨hinit, hlast⟩
        rw [← snocBool_init_last v, ← snocBool_init_last w, hinit, hlast]
      · rintro rfl
        exact ⟨rfl, rfl⟩

/-- Standard basis vector `δ_v` in `SpinSpace R n`. -/
def basisVec (R : Type*) [Zero R] [One R] {n : ℕ} (v : SpinConfig n) : SpinSpace R n :=
  fun w => if eqConfig v w then 1 else 0

/-- Recursive sum over all `2^n` spin configurations in `SpinConfig n`. -/
def sumConfigs {M : Type*} [AddCommMonoid M] : ∀ (n : ℕ), (SpinConfig n → M) → M
  | 0, g => g (fun i => Fin.elim0 i)
  | m + 1, g => sumConfigs m (fun u => g (snocBool u false) + g (snocBool u true))

/-- Pointwise congruence for `sumConfigs`. -/
theorem sumConfigs_congr {M : Type*} [AddCommMonoid M] {n : ℕ} {f g : SpinConfig n → M}
    (h : ∀ v, f v = g v) : sumConfigs n f = sumConfigs n g := by
  rw [funext h]

/-- `sumConfigs` of the zero function is zero. -/
@[simp]
theorem sumConfigs_zero {M : Type*} [AddCommMonoid M] :
    ∀ (n : ℕ), sumConfigs n (fun _ : SpinConfig n => (0 : M)) = 0
  | 0 => rfl
  | m + 1 => by simp [sumConfigs, sumConfigs_zero m]

/-- Additivity of `sumConfigs`. -/
theorem sumConfigs_add {M : Type*} [AddCommMonoid M] :
    ∀ (n : ℕ) (f g : SpinConfig n → M),
      sumConfigs n (fun v => f v + g v) = sumConfigs n f + sumConfigs n g
  | 0, _, _ => rfl
  | m + 1, f, g => by
      simp only [sumConfigs]
      rw [← sumConfigs_add m]
      refine sumConfigs_congr fun u => ?_
      abel

/-- Additive homomorphisms commute with `sumConfigs`. -/
theorem map_sumConfigs {M₁ M₂ : Type*} [AddCommMonoid M₁] [AddCommMonoid M₂]
    (L : M₁ →+ M₂) :
    ∀ (n : ℕ) (g : SpinConfig n → M₁),
      L (sumConfigs n g) = sumConfigs n (fun v => L (g v))
  | 0, _ => rfl
  | m + 1, g => by
      simp only [sumConfigs, map_sumConfigs L m, map_add]

/-- Pointwise evaluation commutes with `sumConfigs`. -/
theorem sumConfigs_eval {R : Type*} [AddCommMonoid R] (n : ℕ)
    (g : SpinConfig n → SpinSpace R n) (w : SpinConfig n) :
    (sumConfigs n g) w = sumConfigs n (fun v => g v w) := by
  let evalHom : SpinSpace R n →+ R :=
    { toFun := fun ψ => ψ w
      map_zero' := rfl
      map_add' := fun _ _ => rfl }
  exact map_sumConfigs evalHom n g

/-- Left scalar distributivity for `sumConfigs`. -/
theorem sumConfigs_mul_left {R : Type*} [Semiring R] :
    ∀ (n : ℕ) (c : R) (g : SpinConfig n → R),
      sumConfigs n (fun v => c * g v) = c * sumConfigs n g
  | 0, _, _ => rfl
  | m + 1, c, g => by
      simp only [sumConfigs, ← mul_add, sumConfigs_mul_left m]

/-- Right scalar distributivity for `sumConfigs`. -/
theorem sumConfigs_mul_right {R : Type*} [Semiring R] :
    ∀ (n : ℕ) (g : SpinConfig n → R) (c : R),
      sumConfigs n (fun v => g v * c) = sumConfigs n g * c
  | 0, _, _ => rfl
  | m + 1, g, c => by
      simp only [sumConfigs, ← add_mul, sumConfigs_mul_right m]

/-- Fubini commutation of nested `sumConfigs`. -/
theorem sumConfigs_comm {M : Type*} [AddCommMonoid M] :
    ∀ (m n : ℕ) (H : SpinConfig m → SpinConfig n → M),
      sumConfigs m (fun u => sumConfigs n (fun v => H u v)) =
        sumConfigs n (fun v => sumConfigs m (fun u => H u v))
  | 0, _, _ => rfl
  | m + 1, n, H => by
      simp only [sumConfigs]
      have hmerge : ∀ u : SpinConfig m,
          sumConfigs n (fun v => H (snocBool u false) v) +
            sumConfigs n (fun v => H (snocBool u true) v) =
          sumConfigs n (fun v => H (snocBool u false) v + H (snocBool u true) v) :=
        fun u => (sumConfigs_add n _ _).symm
      rw [sumConfigs_congr hmerge,
        sumConfigs_comm m n (fun u v => H (snocBool u false) v + H (snocBool u true) v)]

/-- Kronecker sifting identity for `basisVec` under `sumConfigs`. -/
theorem sumConfigs_basis_delta {R : Type*} [Semiring R] :
    ∀ (n : ℕ) (g : SpinConfig n → R) (w : SpinConfig n),
      sumConfigs n (fun v => g v * basisVec R v w) = g w
  | 0, g, w => by
      simp only [sumConfigs, basisVec, eqConfig, ↓reduceIte, mul_one]
      congr 1
      funext i
      exact Fin.elim0 i
  | m + 1, g, w => by
      rw [← snocBool_init_last w]
      cases lastBit w
      · rw [sumConfigs]
        have hstep : ∀ u : SpinConfig m,
            g (snocBool u false) * basisVec R (snocBool u false) (snocBool (initConfig w) false) +
              g (snocBool u true) * basisVec R (snocBool u true) (snocBool (initConfig w) false) =
            g (snocBool u false) * basisVec R u (initConfig w) := by
          intro u
          simp [basisVec, eqConfig]
        rw [sumConfigs_congr hstep]
        exact sumConfigs_basis_delta m (fun u => g (snocBool u false)) (initConfig w)
      · rw [sumConfigs]
        have hstep : ∀ u : SpinConfig m,
            g (snocBool u false) * basisVec R (snocBool u false) (snocBool (initConfig w) true) +
              g (snocBool u true) * basisVec R (snocBool u true) (snocBool (initConfig w) true) =
            g (snocBool u true) * basisVec R u (initConfig w) := by
          intro u
          simp [basisVec, eqConfig]
        rw [sumConfigs_congr hstep]
        exact sumConfigs_basis_delta m (fun u => g (snocBool u true)) (initConfig w)

/-- Standard basis expansion of any state `ψ : SpinSpace R n`. -/
theorem basisVec_expansion {R : Type*} [Semiring R] (n : ℕ) (ψ : SpinSpace R n) :
    sumConfigs n (fun v => ψ v • basisVec R v) = ψ := by
  funext w
  rw [sumConfigs_eval]
  exact sumConfigs_basis_delta n ψ w

/-- Matrix-element expansion of a linear endomorphism `f` on `SpinSpace R n`. -/
theorem linearMap_apply_basisVec {R : Type*} [CommRing R] (n : ℕ)
    (f : Module.End R (SpinSpace R n)) (ψ : SpinSpace R n) (w : SpinConfig n) :
    f ψ w = sumConfigs n (fun v => ψ v * f (basisVec R v) w) := by
  conv_lhs => rw [← basisVec_expansion n ψ]
  change (f.toAddMonoidHom (sumConfigs n (fun v => ψ v • basisVec R v))) w = _
  rw [map_sumConfigs f.toAddMonoidHom n, sumConfigs_eval]
  refine sumConfigs_congr fun v => ?_
  change (f (ψ v • basisVec R v)) w = _
  rw [map_smul]
  rfl

/-! ## §2. Cup/Cap Factorization & Spin-`1/2` Temperley–Lieb Operators -/

/-- Deletes adjacent positions `i` and `i + 1` from a spin configuration on `m + 2` strands. -/
def deletePair {m : ℕ} (i : Fin (m + 1)) (w : SpinConfig (m + 2)) : SpinConfig m :=
  fun k =>
    if k.val < i.val then
      w ⟨k.val, by omega⟩
    else
      w ⟨k.val + 2, by omega⟩

/-- Inserts spin bits `(a, b)` at adjacent positions `(i, i + 1)`. -/
def insertPair {m : ℕ} (i : Fin (m + 1)) (u : SpinConfig m) (a b : Bool) :
    SpinConfig (m + 2) :=
  fun k =>
    if _ : k.val < i.val then
      u ⟨k.val, by omega⟩
    else if _ : k.val = i.val then
      a
    else if _ : k.val = i.val + 1 then
      b
    else
      u ⟨k.val - 2, by omega⟩

/-- `deletePair` below `i`. -/
theorem deletePair_lt {m : ℕ} (i : Fin (m + 1)) (w : SpinConfig (m + 2))
    {k : Fin m} (hk : k.val < i.val) :
    deletePair i w k = w ⟨k.val, by omega⟩ :=
  if_pos hk

/-- `deletePair` at or above `i`. -/
theorem deletePair_ge {m : ℕ} (i : Fin (m + 1)) (w : SpinConfig (m + 2))
    {k : Fin m} (hk : i.val ≤ k.val) :
    deletePair i w k = w ⟨k.val + 2, by omega⟩ :=
  if_neg (by omega)

/-- `insertPair` below `i`. -/
theorem insertPair_lt {m : ℕ} (i : Fin (m + 1)) (u : SpinConfig m) (a b : Bool)
    {k : Fin (m + 2)} (hk : k.val < i.val) :
    insertPair i u a b k = u ⟨k.val, by omega⟩ :=
  dif_pos hk

/-- `insertPair` at `i`. -/
theorem insertPair_eq_first {m : ℕ} (i : Fin (m + 1)) (u : SpinConfig m) (a b : Bool)
    {k : Fin (m + 2)} (hk : k.val = i.val) :
    insertPair i u a b k = a := by
  unfold insertPair
  rw [dif_neg (by omega), dif_pos hk]

/-- `insertPair` at `i + 1`. -/
theorem insertPair_eq_second {m : ℕ} (i : Fin (m + 1)) (u : SpinConfig m) (a b : Bool)
    {k : Fin (m + 2)} (hk : k.val = i.val + 1) :
    insertPair i u a b k = b := by
  unfold insertPair
  rw [dif_neg (by omega), dif_neg (by omega), dif_pos hk]

/-- `insertPair` strictly above `i + 1`. -/
theorem insertPair_gt {m : ℕ} (i : Fin (m + 1)) (u : SpinConfig m) (a b : Bool)
    {k : Fin (m + 2)} (hk : i.val + 1 < k.val) :
    insertPair i u a b k = u ⟨k.val - 2, by omega⟩ := by
  unfold insertPair
  rw [dif_neg (by omega), dif_neg (by omega), dif_neg (by omega)]

/-- Deleting the newly inserted pair recovers `u`. -/
@[simp]
theorem deletePair_insertPair {m : ℕ} (i : Fin (m + 1)) (u : SpinConfig m) (a b : Bool) :
    deletePair i (insertPair i u a b) = u := by
  funext k
  by_cases hk : k.val < i.val
  · rw [deletePair_lt i _ hk, insertPair_lt i u a b hk]
  · rw [deletePair_ge i _ (by omega), insertPair_gt i u a b (by dsimp; omega)]
    exact congrArg u (Fin.ext (by dsimp; omega))

/-- Swaps spin values at positions `i0` and `i1`. -/
def flipPair {n : ℕ} (i0 i1 : Fin n) (w : SpinConfig n) : SpinConfig n :=
  fun k => if k = i0 then w i1 else if k = i1 then w i0 else w k

/-- Inserting `(w (i+1), w i)` into `deletePair i w` swaps positions `i` and `i + 1`. -/
theorem insertPair_deletePair_swap {m : ℕ} (i : Fin (m + 1)) (w : SpinConfig (m + 2)) :
    insertPair i (deletePair i w)
      (w ⟨i.val + 1, by omega⟩) (w ⟨i.val, by omega⟩) =
        flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w := by
  funext k
  by_cases h1 : k.val < i.val
  · rw [insertPair_lt i _ _ _ h1, deletePair_lt i w h1]
    unfold flipPair
    rw [if_neg (by intro he; have := congrArg Fin.val he; dsimp at this; omega),
        if_neg (by intro he; have := congrArg Fin.val he; dsimp at this; omega)]
  · by_cases h2 : k.val = i.val
    · rw [insertPair_eq_first i _ _ _ h2]
      unfold flipPair
      rw [if_pos (Fin.ext h2)]
    · by_cases h3 : k.val = i.val + 1
      · rw [insertPair_eq_second i _ _ _ h3]
        unfold flipPair
        rw [if_neg (by intro he; have := congrArg Fin.val he; dsimp at this; omega),
            if_pos (Fin.ext h3)]
      · have hkgt : i.val + 1 < k.val := by omega
        rw [insertPair_gt i _ _ _ hkgt, deletePair_ge i w (by dsimp; omega)]
        unfold flipPair
        rw [if_neg (by intro he; have := congrArg Fin.val he; dsimp at this; omega),
            if_neg (by intro he; have := congrArg Fin.val he; dsimp at this; omega)]
        exact congrArg w (Fin.ext (by dsimp; omega))

/-- Inserting `(w i, w (i+1))` into `deletePair i w` recovers `w`. -/
theorem insertPair_deletePair_self {m : ℕ} (i : Fin (m + 1)) (w : SpinConfig (m + 2)) :
    insertPair i (deletePair i w)
      (w ⟨i.val, by omega⟩) (w ⟨i.val + 1, by omega⟩) = w := by
  funext k
  by_cases h1 : k.val < i.val
  · rw [insertPair_lt i _ _ _ h1, deletePair_lt i w h1]
  · by_cases h2 : k.val = i.val
    · rw [insertPair_eq_first i _ _ _ h2]; exact congrArg w (Fin.ext h2.symm)
    · by_cases h3 : k.val = i.val + 1
      · rw [insertPair_eq_second i _ _ _ h3]; exact congrArg w (Fin.ext h3.symm)
      · have hkgt : i.val + 1 < k.val := by omega
        rw [insertPair_gt i _ _ _ hkgt, deletePair_ge i w (by dsimp; omega)]
        exact congrArg w (Fin.ext (by dsimp; omega))

/-- Quantum Temperley–Lieb loop scalar `-A² - A⁻²`. -/
def tlLoop (R : Type*) [CommRing R] (A : Rˣ) : R :=
  -(A.val ^ 2) - (A.inv ^ 2)

/-- Spin-`1/2` cup operator `V^{\otimes m} → V^{\otimes (m + 2)}` at strand `i`. -/
def cupSpin (R : Type*) [CommRing R] (A : Rˣ) (m : ℕ) (i : Fin (m + 1)) :
    SpinSpace R m →ₗ[R] SpinSpace R (m + 2) where
  toFun φ w :=
    match w ⟨i.val, by omega⟩, w ⟨i.val + 1, by omega⟩ with
    | false, true => A.val * φ (deletePair i w)
    | true, false => -(A.inv) * φ (deletePair i w)
    | _, _ => 0
  map_add' φ₁ φ₂ := by
    funext w
    simp only [Pi.add_apply]
    cases w ⟨i.val, by omega⟩ <;> cases w ⟨i.val + 1, by omega⟩ <;> dsimp only <;> ring
  map_smul' c φ := by
    funext w
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    cases w ⟨i.val, by omega⟩ <;> cases w ⟨i.val + 1, by omega⟩ <;> dsimp only <;> ring

/-- Spin-`1/2` cap operator `V^{\otimes (m + 2)} → V^{\otimes m}` at strand `i`. -/
def capSpin (R : Type*) [CommRing R] (A : Rˣ) (m : ℕ) (i : Fin (m + 1)) :
    SpinSpace R (m + 2) →ₗ[R] SpinSpace R m where
  toFun ψ u :=
    -(A.val) * ψ (insertPair i u false true) + A.inv * ψ (insertPair i u true false)
  map_add' ψ₁ ψ₂ := by funext u; simp; ring
  map_smul' c ψ := by funext u; simp; ring

/-- Closed-loop relation `cap_i ∘ cup_i = (-A² - A⁻²) · id`. -/
theorem capSpin_comp_cupSpin (R : Type*) [CommRing R] (A : Rˣ) (m : ℕ) (i : Fin (m + 1)) :
    (capSpin R A m i).comp (cupSpin R A m i) = tlLoop R A • LinearMap.id := by
  ext φ u
  have h01_0 : insertPair i u false true ⟨i.val, by omega⟩ = false :=
    insertPair_eq_first i u false true rfl
  have h01_1 : insertPair i u false true ⟨i.val + 1, by omega⟩ = true :=
    insertPair_eq_second i u false true rfl
  have h10_0 : insertPair i u true false ⟨i.val, by omega⟩ = true :=
    insertPair_eq_first i u true false rfl
  have h10_1 : insertPair i u true false ⟨i.val + 1, by omega⟩ = false :=
    insertPair_eq_second i u true false rfl
  simp only [LinearMap.comp_apply, capSpin, cupSpin, LinearMap.coe_mk, AddHom.coe_mk,
    h01_0, h01_1, h10_0, h10_1, deletePair_insertPair, LinearMap.smul_apply,
    LinearMap.id_apply, Pi.smul_apply, smul_eq_mul, tlLoop]
  ring

/-- Right planar snake identity `cap_{i+1} ∘ cup_i = id`. -/
theorem snake_right_spin (R : Type*) [CommRing R] (A : Rˣ) (m : ℕ) (i : Fin (m + 1)) :
    (capSpin R A (m + 1) i.succ).comp (cupSpin R A (m + 1) i.castSucc) = LinearMap.id := by
  ext ψ w
  have ha0 : insertPair i.succ w false true ⟨i.val, by omega⟩ = w ⟨i.val, by omega⟩ :=
    insertPair_lt i.succ w false true (by dsimp; omega)
  have ha1 : insertPair i.succ w false true ⟨i.val + 1, by omega⟩ = false :=
    insertPair_eq_first i.succ w false true rfl
  have hb0 : insertPair i.succ w true false ⟨i.val, by omega⟩ = w ⟨i.val, by omega⟩ :=
    insertPair_lt i.succ w true false (by dsimp; omega)
  have hb1 : insertPair i.succ w true false ⟨i.val + 1, by omega⟩ = true :=
    insertPair_eq_first i.succ w true false rfl
  simp only [LinearMap.comp_apply, capSpin, cupSpin, LinearMap.coe_mk, AddHom.coe_mk,
    Fin.coe_castSucc, ha0, ha1, hb0, hb1, LinearMap.id_apply]
  cases hw : w ⟨i.val, by omega⟩
  · have hdel : deletePair i.castSucc (insertPair i.succ w true false) = w := by
      funext k
      by_cases hk : k.val < i.val
      · rw [deletePair_lt i.castSucc _ hk, insertPair_lt i.succ w true false (by dsimp; omega)]
      · by_cases hkeq : k.val = i.val
        · rw [deletePair_ge i.castSucc _ (by dsimp; omega),
            insertPair_eq_second i.succ w true false (by dsimp; omega)]
          have hkw : w k = w ⟨i.val, by omega⟩ := congrArg w (Fin.ext hkeq)
          rw [hkw, hw]
        · rw [deletePair_ge i.castSucc _ (by dsimp; omega),
            insertPair_gt i.succ w true false (by dsimp; omega)]
          rfl
    dsimp only
    rw [hdel]
    have hinv : A.inv * A.val = 1 := Units.inv_mul A
    linear_combination (ψ w) * hinv
  · have hdel : deletePair i.castSucc (insertPair i.succ w false true) = w := by
      funext k
      by_cases hk : k.val < i.val
      · rw [deletePair_lt i.castSucc _ hk, insertPair_lt i.succ w false true (by dsimp; omega)]
      · by_cases hkeq : k.val = i.val
        · rw [deletePair_ge i.castSucc _ (by dsimp; omega),
            insertPair_eq_second i.succ w false true (by dsimp; omega)]
          have hkw : w k = w ⟨i.val, by omega⟩ := congrArg w (Fin.ext hkeq)
          rw [hkw, hw]
        · rw [deletePair_ge i.castSucc _ (by dsimp; omega),
            insertPair_gt i.succ w false true (by dsimp; omega)]
          rfl
    dsimp only
    rw [hdel]
    have hinv : A.val * A.inv = 1 := Units.mul_inv A
    linear_combination (ψ w) * hinv

/-- Left planar snake identity `cap_i ∘ cup_{i+1} = id`. -/
theorem snake_left_spin (R : Type*) [CommRing R] (A : Rˣ) (m : ℕ) (i : Fin (m + 1)) :
    (capSpin R A (m + 1) i.castSucc).comp (cupSpin R A (m + 1) i.succ) = LinearMap.id := by
  ext ψ w
  have ha0 : insertPair i.castSucc w false true ⟨i.val + 1, by omega⟩ = true :=
    insertPair_eq_second i.castSucc w false true rfl
  have ha1 : insertPair i.castSucc w false true ⟨i.val + 2, by omega⟩ = w ⟨i.val, by omega⟩ := by
    rw [insertPair_gt i.castSucc w false true (by dsimp; omega)]
    exact congrArg w (Fin.ext rfl)
  have hb0 : insertPair i.castSucc w true false ⟨i.val + 1, by omega⟩ = false :=
    insertPair_eq_second i.castSucc w true false rfl
  have hb1 : insertPair i.castSucc w true false ⟨i.val + 2, by omega⟩ = w ⟨i.val, by omega⟩ := by
    rw [insertPair_gt i.castSucc w true false (by dsimp; omega)]
    exact congrArg w (Fin.ext rfl)
  simp only [LinearMap.comp_apply, capSpin, cupSpin, LinearMap.coe_mk, AddHom.coe_mk,
    Fin.val_succ, ha0, ha1, hb0, hb1, LinearMap.id_apply]
  cases hw : w ⟨i.val, by omega⟩
  · have hdel : deletePair i.succ (insertPair i.castSucc w false true) = w := by
      funext k
      by_cases hk : k.val < i.val
      · rw [deletePair_lt i.succ _ (by dsimp; omega),
          insertPair_lt i.castSucc w false true hk]
      · by_cases hkeq : k.val = i.val
        · rw [deletePair_lt i.succ _ (by dsimp; omega),
            insertPair_eq_first i.castSucc w false true hkeq]
          have hkw : w k = w ⟨i.val, by omega⟩ := congrArg w (Fin.ext hkeq)
          rw [hkw, hw]
        · rw [deletePair_ge i.succ _ (by dsimp; omega),
            insertPair_gt i.castSucc w false true (by dsimp; omega)]
          rfl
    dsimp only
    rw [hdel]
    have hinv : A.val * A.inv = 1 := Units.mul_inv A
    linear_combination (ψ w) * hinv
  · have hdel : deletePair i.succ (insertPair i.castSucc w true false) = w := by
      funext k
      by_cases hk : k.val < i.val
      · rw [deletePair_lt i.succ _ (by dsimp; omega),
          insertPair_lt i.castSucc w true false hk]
      · by_cases hkeq : k.val = i.val
        · rw [deletePair_lt i.succ _ (by dsimp; omega),
            insertPair_eq_first i.castSucc w true false hkeq]
          have hkw : w k = w ⟨i.val, by omega⟩ := congrArg w (Fin.ext hkeq)
          rw [hkw, hw]
        · rw [deletePair_ge i.succ _ (by dsimp; omega),
            insertPair_gt i.castSucc w true false (by dsimp; omega)]
          rfl
    dsimp only
    rw [hdel]
    have hinv : A.inv * A.val = 1 := Units.inv_mul A
    linear_combination (ψ w) * hinv

/-! ## §3. Temperley–Lieb Generators, Kauffman Crossings, and Reidemeister II/III -/

/-- Spin-`1/2` Temperley–Lieb generator `e_i = cup_i ∘ cap_i` on `SpinSpace R n`. -/
def spinTLOp (R : Type*) [CommRing R] (A : Rˣ) :
    ∀ (n : ℕ), Fin (n - 1) → Module.End R (SpinSpace R n)
  | 0, i => Fin.elim0 i
  | 1, i => Fin.elim0 i
  | m + 2, i => (cupSpin R A m i).comp (capSpin R A m i)

/-- Explicit 4-branch action of `spinTLOp R A (m + 2) i` on `ψ : SpinSpace R (m + 2)`. -/
theorem spinTLOp_apply (R : Type*) [CommRing R] (A : Rˣ) (m : ℕ) (i : Fin (m + 1))
    (ψ : SpinSpace R (m + 2)) (w : SpinConfig (m + 2)) :
    spinTLOp R A (m + 2) i ψ w =
      match w ⟨i.val, by omega⟩, w ⟨i.val + 1, by omega⟩ with
      | false, true =>
          -(A.val ^ 2) * ψ w + ψ (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w)
      | true, false =>
          -(A.inv ^ 2) * ψ w + ψ (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w)
      | _, _ => 0 := by
  simp only [spinTLOp, LinearMap.comp_apply, cupSpin, capSpin, LinearMap.coe_mk, AddHom.coe_mk]
  cases hw0 : w ⟨i.val, by omega⟩ <;> cases hw1 : w ⟨i.val + 1, by omega⟩
  · rfl
  · dsimp only
    have hself := insertPair_deletePair_self i w
    have hswap := insertPair_deletePair_swap i w
    rw [hw0, hw1] at hself hswap
    rw [hself, hswap]
    have hinv : A.val * A.inv = 1 := Units.mul_inv A
    linear_combination (ψ (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w)) * hinv
  · dsimp only
    have hself := insertPair_deletePair_self i w
    have hswap := insertPair_deletePair_swap i w
    rw [hw0, hw1] at hself hswap
    rw [hself, hswap]
    have hinv : A.inv * A.val = 1 := Units.inv_mul A
    linear_combination (ψ (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w)) * hinv
  · rfl

/-- Temperley–Lieb quadratic relation `e_i * e_i = (-A² - A⁻²) • e_i`. -/
theorem spinTLOp_sq (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ) (i : Fin (n - 1)) :
    spinTLOp R A n i * spinTLOp R A n i = tlLoop R A • spinTLOp R A n i := by
  match n with
  | 0 => exact Fin.elim0 i
  | 1 => exact Fin.elim0 i
  | m + 2 =>
      change ((cupSpin R A m i).comp (capSpin R A m i)).comp
        ((cupSpin R A m i).comp (capSpin R A m i)) = _
      have hassoc :
          ((cupSpin R A m i).comp (capSpin R A m i)).comp
            ((cupSpin R A m i).comp (capSpin R A m i)) =
          (cupSpin R A m i).comp (((capSpin R A m i).comp (cupSpin R A m i)).comp
            (capSpin R A m i)) := rfl
      rw [hassoc, capSpin_comp_cupSpin, LinearMap.smul_comp, LinearMap.id_comp,
        LinearMap.comp_smul]
      rfl

/-- Adjacent Temperley–Lieb relation `e_i * e_{i+1} * e_i = e_i`. -/
theorem spinTLOp_adj_right (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (i : Fin (n - 1)) (hi : i.val + 1 < n - 1) :
    spinTLOp R A n i * spinTLOp R A n ⟨i.val + 1, hi⟩ * spinTLOp R A n i =
      spinTLOp R A n i := by
  match n with
  | 0 => exact Fin.elim0 i
  | 1 => exact Fin.elim0 i
  | 2 => exfalso; omega
  | m + 3 =>
      let i₀ : Fin (m + 1) := ⟨i.val, by omega⟩
      have hi_eq : i = i₀.castSucc := Fin.ext rfl
      have hj_eq : (⟨i.val + 1, hi⟩ : Fin (m + 3 - 1)) = i₀.succ := Fin.ext rfl
      rw [hj_eq, hi_eq]
      change (((cupSpin R A (m + 1) i₀.castSucc).comp (capSpin R A (m + 1) i₀.castSucc)).comp
        ((cupSpin R A (m + 1) i₀.succ).comp (capSpin R A (m + 1) i₀.succ))).comp
        ((cupSpin R A (m + 1) i₀.castSucc).comp (capSpin R A (m + 1) i₀.castSucc)) = _
      have hassoc :
          (((cupSpin R A (m + 1) i₀.castSucc).comp (capSpin R A (m + 1) i₀.castSucc)).comp
            ((cupSpin R A (m + 1) i₀.succ).comp (capSpin R A (m + 1) i₀.succ))).comp
            ((cupSpin R A (m + 1) i₀.castSucc).comp (capSpin R A (m + 1) i₀.castSucc)) =
          (cupSpin R A (m + 1) i₀.castSucc).comp
            (((capSpin R A (m + 1) i₀.castSucc).comp (cupSpin R A (m + 1) i₀.succ)).comp
              (((capSpin R A (m + 1) i₀.succ).comp (cupSpin R A (m + 1) i₀.castSucc)).comp
                (capSpin R A (m + 1) i₀.castSucc))) := rfl
      rw [hassoc, snake_left_spin, snake_right_spin, LinearMap.id_comp, LinearMap.id_comp]
      rfl

/-- Adjacent Temperley–Lieb relation `e_{i+1} * e_i * e_{i+1} = e_{i+1}`. -/
theorem spinTLOp_adj_left (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (i : Fin (n - 1)) (hi : i.val + 1 < n - 1) :
    spinTLOp R A n ⟨i.val + 1, hi⟩ * spinTLOp R A n i * spinTLOp R A n ⟨i.val + 1, hi⟩ =
      spinTLOp R A n ⟨i.val + 1, hi⟩ := by
  match n with
  | 0 => exact Fin.elim0 i
  | 1 => exact Fin.elim0 i
  | 2 => exfalso; omega
  | m + 3 =>
      let i₀ : Fin (m + 1) := ⟨i.val, by omega⟩
      have hi_eq : i = i₀.castSucc := Fin.ext rfl
      have hj_eq : (⟨i.val + 1, hi⟩ : Fin (m + 3 - 1)) = i₀.succ := Fin.ext rfl
      rw [hj_eq, hi_eq]
      change (((cupSpin R A (m + 1) i₀.succ).comp (capSpin R A (m + 1) i₀.succ)).comp
        ((cupSpin R A (m + 1) i₀.castSucc).comp (capSpin R A (m + 1) i₀.castSucc))).comp
        ((cupSpin R A (m + 1) i₀.succ).comp (capSpin R A (m + 1) i₀.succ)) = _
      have hassoc :
          (((cupSpin R A (m + 1) i₀.succ).comp (capSpin R A (m + 1) i₀.succ)).comp
            ((cupSpin R A (m + 1) i₀.castSucc).comp (capSpin R A (m + 1) i₀.castSucc))).comp
            ((cupSpin R A (m + 1) i₀.succ).comp (capSpin R A (m + 1) i₀.succ)) =
          (cupSpin R A (m + 1) i₀.succ).comp
            (((capSpin R A (m + 1) i₀.succ).comp (cupSpin R A (m + 1) i₀.castSucc)).comp
              (((capSpin R A (m + 1) i₀.castSucc).comp (cupSpin R A (m + 1) i₀.succ)).comp
                (capSpin R A (m + 1) i₀.succ))) := rfl
      rw [hassoc, snake_right_spin, snake_left_spin, LinearMap.id_comp, LinearMap.id_comp]
      rfl

/-- Far commutation `e_i * e_j = e_j * e_i` for `j + 2 ≤ i`. -/
theorem spinTLOp_comm (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (i j : Fin (n - 1)) (hij : j.val + 2 ≤ i.val) :
    spinTLOp R A n i * spinTLOp R A n j = spinTLOp R A n j * spinTLOp R A n i := by
  match n with
  | 0 => exact Fin.elim0 i
  | 1 => exact Fin.elim0 i
  | m + 2 =>
      ext ψ w
      let i0 : Fin (m + 2) := ⟨i.val, by omega⟩
      let i1 : Fin (m + 2) := ⟨i.val + 1, by omega⟩
      let j0 : Fin (m + 2) := ⟨j.val, by omega⟩
      let j1 : Fin (m + 2) := ⟨j.val + 1, by omega⟩
      have hji00 : j0 ≠ i0 := by intro h; have := congrArg Fin.val h; dsimp [i0, j0] at this; omega
      have hji01 : j0 ≠ i1 := by intro h; have := congrArg Fin.val h; dsimp [i1, j0] at this; omega
      have hji10 : j1 ≠ i0 := by intro h; have := congrArg Fin.val h; dsimp [i0, j1] at this; omega
      have hji11 : j1 ≠ i1 := by intro h; have := congrArg Fin.val h; dsimp [i1, j1] at this; omega
      have hfj_i0 : ∀ u : SpinConfig (m + 2), flipPair j0 j1 u i0 = u i0 := fun u => by
        change (if i0 = j0 then u j1 else if i0 = j1 then u j0 else u i0) = u i0
        rw [if_neg hji00.symm, if_neg hji10.symm]
      have hfj_i1 : ∀ u : SpinConfig (m + 2), flipPair j0 j1 u i1 = u i1 := fun u => by
        change (if i1 = j0 then u j1 else if i1 = j1 then u j0 else u i1) = u i1
        rw [if_neg hji01.symm, if_neg hji11.symm]
      have hfi_j0 : ∀ u : SpinConfig (m + 2), flipPair i0 i1 u j0 = u j0 := fun u => by
        change (if j0 = i0 then u i1 else if j0 = i1 then u i0 else u j0) = u j0
        rw [if_neg hji00, if_neg hji01]
      have hfi_j1 : ∀ u : SpinConfig (m + 2), flipPair i0 i1 u j1 = u j1 := fun u => by
        change (if j1 = i0 then u i1 else if j1 = i1 then u i0 else u j1) = u j1
        rw [if_neg hji10, if_neg hji11]
      have hfcomm : flipPair j0 j1 (flipPair i0 i1 w) = flipPair i0 i1 (flipPair j0 j1 w) := by
        funext k
        by_cases hk1 : k = j0
        · subst hk1
          change (if j0 = j0 then flipPair i0 i1 w j1 else _) =
            (if j0 = i0 then _ else if j0 = i1 then _ else flipPair j0 j1 w j0)
          rw [if_pos rfl, if_neg hji00, if_neg hji01, hfi_j1]
          unfold flipPair; rw [if_pos rfl]
        · by_cases hk2 : k = j1
          · subst hk2
            change (if j1 = j0 then _ else if j1 = j1 then flipPair i0 i1 w j0 else _) =
              (if j1 = i0 then _ else if j1 = i1 then _ else flipPair j0 j1 w j1)
            rw [if_neg hk1, if_pos rfl, if_neg hji10, if_neg hji11, hfi_j0]
            unfold flipPair; rw [if_neg hk1, if_pos rfl]
          · by_cases hk3 : k = i0
            · subst hk3
              change (if i0 = j0 then _ else if i0 = j1 then _ else flipPair i0 i1 w i0) =
                (if i0 = i0 then flipPair j0 j1 w i1 else _)
              rw [if_neg hk1, if_neg hk2, if_pos rfl, hfj_i1]
              unfold flipPair; rw [if_pos rfl]
            · by_cases hk4 : k = i1
              · subst hk4
                change (if i1 = j0 then _ else if i1 = j1 then _ else flipPair i0 i1 w i1) =
                  (if i1 = i0 then _ else if i1 = i1 then flipPair j0 j1 w i0 else _)
                rw [if_neg hk1, if_neg hk2, if_neg hk3, if_pos rfl, hfj_i0]
                unfold flipPair; rw [if_neg hk3, if_pos rfl]
              · unfold flipPair
                rw [if_neg hk1, if_neg hk2, if_neg hk3, if_neg hk4,
                    if_neg hk3, if_neg hk4, if_neg hk1, if_neg hk2]
      simp only [Module.End.mul_apply, spinTLOp_apply]
      change (match w i0, w i1 with
        | false, true =>
            -(A.val ^ 2) *
                (match w j0, w j1 with
                | false, true => -(A.val ^ 2) * ψ w + ψ (flipPair j0 j1 w)
                | true, false => -(A.inv ^ 2) * ψ w + ψ (flipPair j0 j1 w)
                | _, _ => 0) +
              (match flipPair i0 i1 w j0, flipPair i0 i1 w j1 with
              | false, true =>
                  -(A.val ^ 2) * ψ (flipPair i0 i1 w) + ψ (flipPair j0 j1 (flipPair i0 i1 w))
              | true, false =>
                  -(A.inv ^ 2) * ψ (flipPair i0 i1 w) + ψ (flipPair j0 j1 (flipPair i0 i1 w))
              | _, _ => 0)
        | true, false =>
            -(A.inv ^ 2) *
                (match w j0, w j1 with
                | false, true => -(A.val ^ 2) * ψ w + ψ (flipPair j0 j1 w)
                | true, false => -(A.inv ^ 2) * ψ w + ψ (flipPair j0 j1 w)
                | _, _ => 0) +
              (match flipPair i0 i1 w j0, flipPair i0 i1 w j1 with
              | false, true =>
                  -(A.val ^ 2) * ψ (flipPair i0 i1 w) + ψ (flipPair j0 j1 (flipPair i0 i1 w))
              | true, false =>
                  -(A.inv ^ 2) * ψ (flipPair i0 i1 w) + ψ (flipPair j0 j1 (flipPair i0 i1 w))
              | _, _ => 0)
        | _, _ => 0) =
        (match w j0, w j1 with
        | false, true =>
            -(A.val ^ 2) *
                (match w i0, w i1 with
                | false, true => -(A.val ^ 2) * ψ w + ψ (flipPair i0 i1 w)
                | true, false => -(A.inv ^ 2) * ψ w + ψ (flipPair i0 i1 w)
                | _, _ => 0) +
              (match flipPair j0 j1 w i0, flipPair j0 j1 w i1 with
              | false, true =>
                  -(A.val ^ 2) * ψ (flipPair j0 j1 w) + ψ (flipPair i0 i1 (flipPair j0 j1 w))
              | true, false =>
                  -(A.inv ^ 2) * ψ (flipPair j0 j1 w) + ψ (flipPair i0 i1 (flipPair j0 j1 w))
              | _, _ => 0)
        | true, false =>
            -(A.inv ^ 2) *
                (match w i0, w i1 with
                | false, true => -(A.val ^ 2) * ψ w + ψ (flipPair i0 i1 w)
                | true, false => -(A.inv ^ 2) * ψ w + ψ (flipPair i0 i1 w)
                | _, _ => 0) +
              (match flipPair j0 j1 w i0, flipPair j0 j1 w i1 with
              | false, true =>
                  -(A.val ^ 2) * ψ (flipPair j0 j1 w) + ψ (flipPair i0 i1 (flipPair j0 j1 w))
              | true, false =>
                  -(A.inv ^ 2) * ψ (flipPair j0 j1 w) + ψ (flipPair i0 i1 (flipPair j0 j1 w))
              | _, _ => 0)
        | _, _ => 0)
      rw [hfi_j0, hfi_j1, hfj_i0, hfj_i1, hfcomm]
      cases w i0 <;> cases w i1 <;> cases w j0 <;> cases w j1 <;> dsimp only <;> ring

/-- Positive Kauffman crossing operator `σ_i = A • 1 + A⁻¹ • e_i`. -/
def spinCrossPos (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ) (i : Fin (n - 1)) :
    Module.End R (SpinSpace R n) :=
  A.val • 1 + A.inv • spinTLOp R A n i

/-- Negative Kauffman crossing operator `σ_i⁻¹ = A⁻¹ • 1 + A • e_i`. -/
def spinCrossNeg (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ) (i : Fin (n - 1)) :
    Module.End R (SpinSpace R n) :=
  A.inv • 1 + A.val • spinTLOp R A n i

/-- Signed crossing operator (`true` for `σ_i`, `false` for `σ_i⁻¹`). -/
def spinCross (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ) (c : Fin (n - 1) × Bool) :
    Module.End R (SpinSpace R n) :=
  if c.2 then spinCrossPos R A n c.1 else spinCrossNeg R A n c.1

/-- Reidemeister II (`σ_i * σ_i⁻¹ = 1`). -/
theorem spinCrossPos_mul_neg (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ) (i : Fin (n - 1)) :
    spinCrossPos R A n i * spinCrossNeg R A n i = 1 := by
  simp only [spinCrossPos, spinCrossNeg, mul_add, add_mul, smul_mul_assoc, mul_smul_comm,
    one_mul, mul_one, spinTLOp_sq, smul_add, smul_smul]
  rw [add_assoc, ← add_smul, ← add_smul]
  have h1 : A.inv * A.val = 1 := Units.inv_mul A
  have hc : A.inv * A.inv + (A.val * A.val + A.val * (A.inv * tlLoop R A)) = 0 := by
    simp only [tlLoop]
    linear_combination -(A.val ^ 2 + A.inv ^ 2) * h1
  rw [h1, one_smul, hc, zero_smul, add_zero]

/-- Reidemeister II (`σ_i⁻¹ * σ_i = 1`). -/
theorem spinCrossNeg_mul_pos (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ) (i : Fin (n - 1)) :
    spinCrossNeg R A n i * spinCrossPos R A n i = 1 := by
  simp only [spinCrossPos, spinCrossNeg, mul_add, add_mul, smul_mul_assoc, mul_smul_comm,
    one_mul, mul_one, spinTLOp_sq, smul_add, smul_smul]
  rw [add_assoc, ← add_smul, ← add_smul]
  have h1 : A.val * A.inv = 1 := Units.mul_inv A
  have hc : A.val * A.val + (A.inv * A.inv + A.inv * (A.val * tlLoop R A)) = 0 := by
    simp only [tlLoop]
    linear_combination -(A.val ^ 2 + A.inv ^ 2) * h1
  rw [h1, one_smul, hc, zero_smul, add_zero]

/-- Reidemeister III (`σ_i * σ_{i+1} * σ_i = σ_{i+1} * σ_i * σ_{i+1}`). -/
theorem spinCrossPos_braid (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (i : Fin (n - 1)) (hi : i.val + 1 < n - 1) :
    let j : Fin (n - 1) := ⟨i.val + 1, hi⟩
    spinCrossPos R A n i * spinCrossPos R A n j * spinCrossPos R A n i =
      spinCrossPos R A n j * spinCrossPos R A n i * spinCrossPos R A n j := by
  intro j
  set e1 := spinTLOp R A n i
  set e2 := spinTLOp R A n j
  have he1_sq : e1 * e1 = tlLoop R A • e1 := spinTLOp_sq R A n i
  have he2_sq : e2 * e2 = tlLoop R A • e2 := spinTLOp_sq R A n j
  have he121 : e1 * e2 * e1 = e1 := spinTLOp_adj_right R A n i hi
  have he212 : e2 * e1 * e2 = e2 := spinTLOp_adj_left R A n i hi
  have hinv : A.val * A.inv = 1 := Units.mul_inv A
  have hc1 : A.inv * (A.val * A.val) = A.val := by linear_combination A.val * hinv
  have hc2 : A.val * (A.inv * A.inv) = A.inv := by linear_combination A.inv * hinv
  have hu2 : A.val * (A.inv * A.val) = A.val := by linear_combination A.val * hinv
  have hu3 : A.inv * (A.inv * A.val) = A.inv := by linear_combination A.inv * hinv
  have hsc : A.val + A.val + A.inv * tlLoop R A + A.inv * (A.inv * A.inv) = A.val := by
    simp only [tlLoop]
    linear_combination (-A.val) * hinv
  have he1_sum :
      A.val • e1 + A.val • e1 + (A.inv * tlLoop R A) • e1 + (A.inv * (A.inv * A.inv)) • e1 =
        A.val • e1 := by
    rw [← add_smul, ← add_smul, ← add_smul, hsc]
  have he2_sum :
      A.val • e2 + A.val • e2 + (A.inv * tlLoop R A) • e2 + (A.inv * (A.inv * A.inv)) • e2 =
        A.val • e2 := by
    rw [← add_smul, ← add_smul, ← add_smul, hsc]
  have hlhs :
      spinCrossPos R A n i * spinCrossPos R A n j * spinCrossPos R A n i =
        (A.val * (A.val * A.val)) • (1 : Module.End R (SpinSpace R n)) +
          A.val • e1 + A.val • e2 + A.inv • (e1 * e2 + e2 * e1) := by
    simp only [spinCrossPos, show spinTLOp R A n i = e1 from rfl,
      show spinTLOp R A n j = e2 from rfl, mul_add, add_mul, smul_mul_assoc, mul_smul_comm,
      one_mul, mul_one, smul_add, smul_smul, he1_sq, he121, hc1, hc2, hu2, hu3, hinv]
    calc
      (A.val * (A.val * A.val)) • (1 : Module.End R (SpinSpace R n)) + A.val • e1 +
          (A.val • e2 + A.inv • (e1 * e2)) +
          (A.val • e1 + (A.inv * tlLoop R A) • e1 +
            (A.inv • (e2 * e1) + (A.inv * (A.inv * A.inv)) • e1))
          = (A.val * (A.val * A.val)) • (1 : Module.End R (SpinSpace R n)) +
              (A.val • e1 + A.val • e1 + (A.inv * tlLoop R A) • e1 +
                (A.inv * (A.inv * A.inv)) • e1) +
              A.val • e2 + (A.inv • (e1 * e2) + A.inv • (e2 * e1)) := by abel
      _ = (A.val * (A.val * A.val)) • (1 : Module.End R (SpinSpace R n)) +
            A.val • e1 + A.val • e2 + (A.inv • (e1 * e2) + A.inv • (e2 * e1)) := by
            rw [he1_sum]
  have hrhs :
      spinCrossPos R A n j * spinCrossPos R A n i * spinCrossPos R A n j =
        (A.val * (A.val * A.val)) • (1 : Module.End R (SpinSpace R n)) +
          A.val • e1 + A.val • e2 + A.inv • (e1 * e2 + e2 * e1) := by
    simp only [spinCrossPos, show spinTLOp R A n i = e1 from rfl,
      show spinTLOp R A n j = e2 from rfl, mul_add, add_mul, smul_mul_assoc, mul_smul_comm,
      one_mul, mul_one, smul_add, smul_smul, he2_sq, he212, hc1, hc2, hu2, hu3, hinv]
    calc
      (A.val * (A.val * A.val)) • (1 : Module.End R (SpinSpace R n)) + A.val • e2 +
          (A.val • e1 + A.inv • (e2 * e1)) +
          (A.val • e2 + (A.inv * tlLoop R A) • e2 +
            (A.inv • (e1 * e2) + (A.inv * (A.inv * A.inv)) • e2))
          = (A.val * (A.val * A.val)) • (1 : Module.End R (SpinSpace R n)) +
              A.val • e1 +
              (A.val • e2 + A.val • e2 + (A.inv * tlLoop R A) • e2 +
                (A.inv * (A.inv * A.inv)) • e2) +
              (A.inv • (e1 * e2) + A.inv • (e2 * e1)) := by abel
      _ = (A.val * (A.val * A.val)) • (1 : Module.End R (SpinSpace R n)) +
            A.val • e1 + A.val • e2 + (A.inv • (e1 * e2) + A.inv • (e2 * e1)) := by
            rw [he2_sum]
  rw [hlhs, hrhs]

/-- Far commutation of signed Kauffman crossings (`j + 2 ≤ i`). -/
theorem spinCross_comm (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (i j : Fin (n - 1)) (hij : j.val + 2 ≤ i.val) (si sj : Bool) :
    spinCross R A n (i, si) * spinCross R A n (j, sj) =
      spinCross R A n (j, sj) * spinCross R A n (i, si) := by
  have he := spinTLOp_comm R A n i j hij
  cases si <;> cases sj <;>
    simp only [spinCross, ↓reduceIte, Bool.false_eq_true, spinCrossPos, spinCrossNeg,
      mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add,
      smul_smul, he, mul_comm A.val A.inv] <;>
    abel

/-! ## §4. Quantum Trace, Markov I Cyclicity, and Markov II Stabilization -/

/-- Per-strand quantum trace weight: `-A²` on `false`, `-A⁻²` on `true`. -/
def bitWeight {R : Type*} [CommRing R] (A : Rˣ) : Bool → R
  | false => -(A.val ^ 2)
  | true => -(A.inv ^ 2)

/-- Product quantum weight on `SpinConfig n`. -/
def configWeight {R : Type*} [CommRing R] (A : Rˣ) : ∀ (n : ℕ), SpinConfig n → R
  | 0, _ => 1
  | m + 1, v => configWeight A m (initConfig v) * bitWeight A (lastBit v)

/-- Adjacent bit swaps preserve `configWeight`. -/
theorem configWeight_flipAdj {R : Type*} [CommRing R] (A : Rˣ) :
    ∀ (m : ℕ) (i : Fin (m + 1)) (w : SpinConfig (m + 2)),
      configWeight A (m + 2) (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w) =
        configWeight A (m + 2) w
  | 0, i, w => by
      fin_cases i
      dsimp only [configWeight, initConfig, lastBit]
      have h0 : flipPair (⟨0, by decide⟩ : Fin 2) ⟨1, by decide⟩ w ⟨0, by decide⟩ =
          w ⟨1, by decide⟩ := rfl
      have h1 : flipPair (⟨0, by decide⟩ : Fin 2) ⟨1, by decide⟩ w ⟨1, by decide⟩ =
          w ⟨0, by decide⟩ := rfl
      rw [h0, h1]
      ring
  | k + 1, i, w => by
      by_cases hik : i.val < k + 1
      · conv_lhs => rw [configWeight]
        conv_rhs => rw [configWeight]
        have hlast : lastBit (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w) =
            lastBit w := by
          unfold lastBit flipPair
          rw [if_neg (by intro h; have := congrArg Fin.val h; dsimp at this; omega),
              if_neg (by intro h; have := congrArg Fin.val h; dsimp at this; omega)]
        have hinit : initConfig (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w) =
            flipPair ⟨(⟨i.val, hik⟩ : Fin (k + 1)).val, by omega⟩
              ⟨(⟨i.val, hik⟩ : Fin (k + 1)).val + 1, by omega⟩ (initConfig w) := by
          funext ⟨r, hr⟩
          unfold initConfig flipPair
          by_cases hr0 : r = i.val
          · rw [if_pos (Fin.ext hr0), if_pos (Fin.ext hr0)]
          · by_cases hr1 : r = i.val + 1
            · rw [if_neg (by intro h; exact hr0 (congrArg Fin.val h)),
                  if_pos (Fin.ext hr1),
                  if_neg (by intro h; exact hr0 (congrArg Fin.val h)),
                  if_pos (Fin.ext hr1)]
            · rw [if_neg (by intro h; exact hr0 (congrArg Fin.val h)),
                  if_neg (by intro h; exact hr1 (congrArg Fin.val h)),
                  if_neg (by intro h; exact hr0 (congrArg Fin.val h)),
                  if_neg (by intro h; exact hr1 (congrArg Fin.val h))]
        rw [hlast, hinit, configWeight_flipAdj A k ⟨i.val, hik⟩ (initConfig w)]
      · conv_lhs => rw [configWeight, configWeight]
        conv_rhs => rw [configWeight, configWeight]
        have hlast : lastBit (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w) =
            lastBit (initConfig w) := by
          unfold lastBit initConfig flipPair
          rw [if_neg (by intro h; have := congrArg Fin.val h; dsimp at this; omega),
              if_pos (Fin.ext (by dsimp; omega))]
          exact congrArg w (Fin.ext (by dsimp; omega))
        have hmid : lastBit (initConfig (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w)) =
            lastBit w := by
          unfold lastBit initConfig flipPair
          rw [if_pos (Fin.ext (by dsimp; omega))]
          exact congrArg w (Fin.ext (by dsimp; omega))
        have hinit2 : initConfig (initConfig (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w)) =
            initConfig (initConfig w) := by
          funext ⟨r, hr⟩
          unfold initConfig flipPair
          rw [if_neg (by intro h; have := congrArg Fin.val h; dsimp at this; omega),
              if_neg (by intro h; have := congrArg Fin.val h; dsimp at this; omega)]
        rw [hlast, hmid, hinit2]
        ring

/-- Diagonal quantum-weight operator `D` on `SpinSpace R n`. -/
def weightEnd (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ) : Module.End R (SpinSpace R n) where
  toFun ψ w := configWeight A n w * ψ w
  map_add' _ _ := by funext w; simp; ring
  map_smul' _ _ := by funext w; simp; ring

/-- `weightEnd` commutes with every `spinTLOp`. -/
theorem weightEnd_mul_spinTLOp (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ) (i : Fin (n - 1)) :
    weightEnd R A n * spinTLOp R A n i = spinTLOp R A n i * weightEnd R A n := by
  match n with
  | 0 => exact Fin.elim0 i
  | 1 => exact Fin.elim0 i
  | m + 2 =>
      ext ψ w
      change configWeight A (m + 2) w * spinTLOp R A (m + 2) i ψ w =
        spinTLOp R A (m + 2) i (weightEnd R A (m + 2) ψ) w
      rw [spinTLOp_apply, spinTLOp_apply]
      have hflip := configWeight_flipAdj A m i w
      cases w ⟨i.val, by omega⟩ <;> cases w ⟨i.val + 1, by omega⟩
      · simp
      · dsimp [weightEnd]; rw [hflip]; ring
      · dsimp [weightEnd]; rw [hflip]; ring
      · simp

/-- `weightEnd` commutes with every signed crossing `spinCross`. -/
theorem weightEnd_mul_spinCross (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (c : Fin (n - 1) × Bool) :
    weightEnd R A n * spinCross R A n c = spinCross R A n c * weightEnd R A n := by
  rcases c with ⟨i, b⟩
  have he := weightEnd_mul_spinTLOp R A n i
  cases b <;>
    simp only [spinCross, ↓reduceIte, Bool.false_eq_true, spinCrossPos, spinCrossNeg,
      mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, he]

/-- Unweighted matrix trace on `Module.End R (SpinSpace R n)`. -/
def rawTrace (R : Type*) [CommRing R] (n : ℕ) (f : Module.End R (SpinSpace R n)) : R :=
  sumConfigs n (fun v => f (basisVec R v) v)

/-- Unweighted trace cyclicity `rawTrace (f * g) = rawTrace (g * f)` for all endomorphisms. -/
theorem rawTrace_mul_comm (R : Type*) [CommRing R] (n : ℕ)
    (f g : Module.End R (SpinSpace R n)) :
    rawTrace R n (f * g) = rawTrace R n (g * f) := by
  unfold rawTrace
  have hlhs : ∀ v : SpinConfig n,
      (f * g) (basisVec R v) v = sumConfigs n (fun w => g (basisVec R v) w * f (basisVec R w) v) :=
    fun v => linearMap_apply_basisVec n f (g (basisVec R v)) v
  have hrhs : ∀ w : SpinConfig n,
      (g * f) (basisVec R w) w = sumConfigs n (fun v => f (basisVec R w) v * g (basisVec R v) w) :=
    fun w => linearMap_apply_basisVec n g (f (basisVec R w)) w
  rw [sumConfigs_congr hlhs, sumConfigs_comm, sumConfigs_congr hrhs]
  refine sumConfigs_congr fun w => sumConfigs_congr fun v => ?_
  ring

/-- Spin-`1/2` quantum trace `tr(D * f)` on `Module.End R (SpinSpace R n)`. -/
def spinQTrace (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (f : Module.End R (SpinSpace R n)) : R :=
  rawTrace R n (weightEnd R A n * f)

/-- Additivity of `spinQTrace`. -/
theorem spinQTrace_add (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (f g : Module.End R (SpinSpace R n)) :
    spinQTrace R A n (f + g) = spinQTrace R A n f + spinQTrace R A n g := by
  simp only [spinQTrace, rawTrace, mul_add, LinearMap.add_apply, Pi.add_apply, sumConfigs_add]

/-- Scalar linearity of `spinQTrace`. -/
theorem spinQTrace_smul (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (c : R) (f : Module.End R (SpinSpace R n)) :
    spinQTrace R A n (c • f) = c * spinQTrace R A n f := by
  simp only [spinQTrace, rawTrace, mul_smul_comm, LinearMap.smul_apply, Pi.smul_apply,
    smul_eq_mul, sumConfigs_mul_left]

/-- **Markov I (Quantum Trace Cyclicity):**
    Whenever `f` commutes with `weightEnd R A n`, `spinQTrace (f * g) = spinQTrace (g * f)`. -/
theorem spinQTrace_mul_comm (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (f g : Module.End R (SpinSpace R n))
    (hf : weightEnd R A n * f = f * weightEnd R A n) :
    spinQTrace R A n (f * g) = spinQTrace R A n (g * f) := by
  unfold spinQTrace
  rw [← mul_assoc, hf, mul_assoc, rawTrace_mul_comm, ← mul_assoc]

/-- Horizontal inclusion `f ↦ f ⊗ id_V` from `m` strands to `m + 1` strands. -/
def embEnd (R : Type*) [CommRing R] (m : ℕ)
    (f : Module.End R (SpinSpace R m)) : Module.End R (SpinSpace R (m + 1)) where
  toFun ψ w := f (fun u => ψ (snocBool u (lastBit w))) (initConfig w)
  map_add' ψ₁ ψ₂ := by
    funext w
    have h : (fun u => (ψ₁ + ψ₂) (snocBool u (lastBit w))) =
        (fun u => ψ₁ (snocBool u (lastBit w))) + (fun u => ψ₂ (snocBool u (lastBit w))) := rfl
    rw [h, map_add]
    rfl
  map_smul' c ψ := by
    funext w
    have h : (fun u => (c • ψ) (snocBool u (lastBit w))) =
        c • (fun u => ψ (snocBool u (lastBit w))) := rfl
    rw [h, map_smul]
    rfl

/-- `embEnd` preserves the identity endomorphism. -/
@[simp]
theorem embEnd_one (R : Type*) [CommRing R] (m : ℕ) :
    embEnd R m 1 = 1 := by
  ext ψ w
  simp [embEnd]

/-- `embEnd` preserves multiplication (`(f * g) ⊗ id = (f ⊗ id) * (g ⊗ id)`). -/
theorem embEnd_mul (R : Type*) [CommRing R] (m : ℕ)
    (f g : Module.End R (SpinSpace R m)) :
    embEnd R m (f * g) = embEnd R m f * embEnd R m g := by
  ext ψ w
  change f (g (fun u => ψ (snocBool u (lastBit w)))) (initConfig w) =
    f (fun u => g (fun u' => ψ (snocBool u' (lastBit (snocBool u (lastBit w)))))
      (initConfig (snocBool u (lastBit w)))) (initConfig w)
  simp only [lastBit_snocBool, initConfig_snocBool]

/-- Action of `embEnd R m f` on `basisVec R (snocBool u b)`. -/
theorem embEnd_basisVec_snoc (R : Type*) [CommRing R] (m : ℕ)
    (f : Module.End R (SpinSpace R m)) (u v : SpinConfig m) (b b' : Bool) :
    embEnd R m f (basisVec R (snocBool u b)) (snocBool v b') =
      if b == b' then f (basisVec R u) v else 0 := by
  change f (fun u' => basisVec R (snocBool u b) (snocBool u' (lastBit (snocBool v b'))))
    (initConfig (snocBool v b')) = _
  simp only [lastBit_snocBool, initConfig_snocBool]
  cases b <;> cases b'
  · have hfn : (fun u' => basisVec R (snocBool u false) (snocBool u' false)) = basisVec R u := by
      funext u'; simp [basisVec, eqConfig]
    simp [hfn]
  · have hfn : (fun u' => basisVec R (snocBool u false) (snocBool u' true)) = 0 := by
      funext u'; simp [basisVec, eqConfig]
    simp [hfn]
  · have hfn : (fun u' => basisVec R (snocBool u true) (snocBool u' false)) = 0 := by
      funext u'; simp [basisVec, eqConfig]
    simp [hfn]
  · have hfn : (fun u' => basisVec R (snocBool u true) (snocBool u' true)) = basisVec R u := by
      funext u'; simp [basisVec, eqConfig]
    simp [hfn]

/-- Quantum trace of an unlinked rightmost strand multiplies by the loop value `-A² - A⁻²`. -/
theorem spinQTrace_embEnd (R : Type*) [CommRing R] (A : Rˣ) (m : ℕ)
    (f : Module.End R (SpinSpace R m)) :
    spinQTrace R A (m + 1) (embEnd R m f) = tlLoop R A * spinQTrace R A m f := by
  simp only [spinQTrace, rawTrace, sumConfigs]
  have hterm : ∀ u : SpinConfig m,
      (weightEnd R A (m + 1) * embEnd R m f) (basisVec R (snocBool u false)) (snocBool u false) +
        (weightEnd R A (m + 1) * embEnd R m f) (basisVec R (snocBool u true)) (snocBool u true) =
      tlLoop R A * ((weightEnd R A m * f) (basisVec R u) u) := by
    intro u
    change configWeight A (m + 1) (snocBool u false) *
        embEnd R m f (basisVec R (snocBool u false)) (snocBool u false) +
      configWeight A (m + 1) (snocBool u true) *
        embEnd R m f (basisVec R (snocBool u true)) (snocBool u true) =
      tlLoop R A * (configWeight A m u * f (basisVec R u) u)
    rw [embEnd_basisVec_snoc, embEnd_basisVec_snoc]
    simp only [configWeight, initConfig_snocBool, lastBit_snocBool, bitWeight, tlLoop,
      show (false == false) = true from rfl, show (true == true) = true from rfl, ↓reduceIte]
    ring
  rw [sumConfigs_congr hterm, sumConfigs_mul_left]

/-- Rightmost Temperley–Lieb partial quantum trace identity:
    `spinQTrace R A (k + 2) (embEnd R (k + 1) f * e_k) = spinQTrace R A (k + 1) f`. -/
theorem spinQTrace_embEnd_mul_topTL (R : Type*) [CommRing R] (A : Rˣ) (k : ℕ)
    (f : Module.End R (SpinSpace R (k + 1))) :
    spinQTrace R A (k + 2)
        (embEnd R (k + 1) f * spinTLOp R A (k + 2) ⟨k, Nat.lt_succ_self k⟩) =
      spinQTrace R A (k + 1) f := by
  let topIdx : Fin (k + 1) := ⟨k, Nat.lt_succ_self k⟩
  let i0 : Fin (k + 2) := ⟨k, by omega⟩
  let i1 : Fin (k + 2) := ⟨k + 1, by omega⟩
  have hsnoc_i0 : ∀ (u₀ : SpinConfig k) (b₀ b₁ : Bool),
      snocBool (snocBool u₀ b₀) b₁ i0 = b₀ := fun u₀ b₀ b₁ => by
    rw [snocBool_lt _ _ (by dsimp [i0]; omega)]
    exact snocBool_last u₀ b₀
  have hsnoc_i1 : ∀ (u₀ : SpinConfig k) (b₀ b₁ : Bool),
      snocBool (snocBool u₀ b₀) b₁ i1 = b₁ := fun u₀ b₀ b₁ =>
    snocBool_last (snocBool u₀ b₀) b₁
  have hflip_snoc : ∀ (u₀ : SpinConfig k) (b₀ b₁ : Bool),
      flipPair i0 i1 (snocBool (snocBool u₀ b₀) b₁) = snocBool (snocBool u₀ b₁) b₀ := by
    intro u₀ b₀ b₁
    funext ⟨r, hr⟩
    by_cases hrk : r < k
    · have hrk1 : (⟨r, hr⟩ : Fin (k + 2)).val < k + 1 := by dsimp; omega
      have hrk0 : (⟨r, by omega⟩ : Fin (k + 1)).val < k := hrk
      have hl : flipPair i0 i1 (snocBool (snocBool u₀ b₀) b₁) ⟨r, hr⟩ = u₀ ⟨r, hrk⟩ := by
        unfold flipPair
        rw [if_neg (by intro h; have := congrArg Fin.val h; dsimp [i0] at this; omega),
            if_neg (by intro h; have := congrArg Fin.val h; dsimp [i1] at this; omega),
            snocBool_lt _ _ hrk1, snocBool_lt _ _ hrk0]
      have hr' : snocBool (snocBool u₀ b₁) b₀ ⟨r, hr⟩ = u₀ ⟨r, hrk⟩ := by
        rw [snocBool_lt _ _ hrk1, snocBool_lt _ _ hrk0]
      rw [hl, hr']
    · by_cases hreq0 : r = k
      · subst r
        have hrk1 : (⟨k, hr⟩ : Fin (k + 2)).val < k + 1 := by dsimp; omega
        unfold flipPair
        rw [if_pos (Fin.ext rfl), hsnoc_i1, snocBool_lt _ _ hrk1]
        exact (snocBool_last u₀ b₁).symm
      · have hreq1 : r = k + 1 := by omega
        subst r
        unfold flipPair
        rw [if_neg (by intro h; have := congrArg Fin.val h; dsimp [i0] at this; omega),
            if_pos (Fin.ext rfl), hsnoc_i0]
        exact (snocBool_last (snocBool u₀ b₁) b₀).symm
  have htl_basis : ∀ (u₀ : SpinConfig k) (b₀ b₁ : Bool),
      spinTLOp R A (k + 2) topIdx (basisVec R (snocBool (snocBool u₀ b₀) b₁)) =
        match b₀, b₁ with
        | false, true =>
            -(A.val ^ 2) • basisVec R (snocBool (snocBool u₀ false) true) +
              basisVec R (snocBool (snocBool u₀ true) false)
        | true, false =>
            -(A.inv ^ 2) • basisVec R (snocBool (snocBool u₀ true) false) +
              basisVec R (snocBool (snocBool u₀ false) true)
        | _, _ => 0 := by
    intro u₀ b₀ b₁
    funext w
    rw [spinTLOp_apply]
    change (match w i0, w i1 with
      | false, true =>
          -(A.val ^ 2) * basisVec R (snocBool (snocBool u₀ b₀) b₁) w +
            basisVec R (snocBool (snocBool u₀ b₀) b₁) (flipPair i0 i1 w)
      | true, false =>
          -(A.inv ^ 2) * basisVec R (snocBool (snocBool u₀ b₀) b₁) w +
            basisVec R (snocBool (snocBool u₀ b₀) b₁) (flipPair i0 i1 w)
      | _, _ => 0) = _
    rw [← snocBool_init_last w, ← snocBool_init_last (initConfig w)]
    set u' := initConfig (initConfig w)
    set c₀ := lastBit (initConfig w)
    set c₁ := lastBit w
    rw [hsnoc_i0 u' c₀ c₁, hsnoc_i1 u' c₀ c₁, hflip_snoc u' c₀ c₁]
    cases b₀ <;> cases b₁ <;> cases c₀ <;> cases c₁ <;>
      dsimp only [basisVec, eqConfig, initConfig_snocBool, lastBit_snocBool,
        LinearMap.add_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] <;>
      cases heq : eqConfig u₀ u' <;> simp
  simp only [spinQTrace, rawTrace, sumConfigs]
  refine sumConfigs_congr fun u₀ => ?_
  have h00 : (weightEnd R A (k + 2) * (embEnd R (k + 1) f * spinTLOp R A (k + 2) topIdx))
      (basisVec R (snocBool (snocBool u₀ false) false))
      (snocBool (snocBool u₀ false) false) = 0 := by
    change configWeight A (k + 2) _ *
      embEnd R (k + 1) f (spinTLOp R A (k + 2) topIdx (basisVec R _)) _ = 0
    rw [htl_basis u₀ false false]; simp
  have h11 : (weightEnd R A (k + 2) * (embEnd R (k + 1) f * spinTLOp R A (k + 2) topIdx))
      (basisVec R (snocBool (snocBool u₀ true) true))
      (snocBool (snocBool u₀ true) true) = 0 := by
    change configWeight A (k + 2) _ *
      embEnd R (k + 1) f (spinTLOp R A (k + 2) topIdx (basisVec R _)) _ = 0
    rw [htl_basis u₀ true true]; simp
  have h01 : (weightEnd R A (k + 2) * (embEnd R (k + 1) f * spinTLOp R A (k + 2) topIdx))
      (basisVec R (snocBool (snocBool u₀ false) true))
      (snocBool (snocBool u₀ false) true) =
      (weightEnd R A (k + 1) * f) (basisVec R (snocBool u₀ false)) (snocBool u₀ false) := by
    change configWeight A (k + 2) (snocBool (snocBool u₀ false) true) *
      embEnd R (k + 1) f (spinTLOp R A (k + 2) topIdx
        (basisVec R (snocBool (snocBool u₀ false) true)))
        (snocBool (snocBool u₀ false) true) =
      configWeight A (k + 1) (snocBool u₀ false) *
        f (basisVec R (snocBool u₀ false)) (snocBool u₀ false)
    rw [htl_basis u₀ false true]
    dsimp only
    rw [map_add, map_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      embEnd_basisVec_snoc, embEnd_basisVec_snoc]
    simp only [show (true == true) = true from rfl, show (false == true) = false from rfl,
      Bool.false_eq_true, ↓reduceIte, add_zero, configWeight, initConfig_snocBool,
      lastBit_snocBool, bitWeight]
    have hinv : A.inv * A.val = 1 := Units.inv_mul A
    linear_combination
      (configWeight A k u₀ * -(A.val ^ 2) * f (basisVec R (snocBool u₀ false)) (snocBool u₀ false) *
        (A.inv * A.val + 1)) * hinv
  have h10 : (weightEnd R A (k + 2) * (embEnd R (k + 1) f * spinTLOp R A (k + 2) topIdx))
      (basisVec R (snocBool (snocBool u₀ true) false))
      (snocBool (snocBool u₀ true) false) =
      (weightEnd R A (k + 1) * f) (basisVec R (snocBool u₀ true)) (snocBool u₀ true) := by
    change configWeight A (k + 2) (snocBool (snocBool u₀ true) false) *
      embEnd R (k + 1) f (spinTLOp R A (k + 2) topIdx
        (basisVec R (snocBool (snocBool u₀ true) false)))
        (snocBool (snocBool u₀ true) false) =
      configWeight A (k + 1) (snocBool u₀ true) *
        f (basisVec R (snocBool u₀ true)) (snocBool u₀ true)
    rw [htl_basis u₀ true false]
    dsimp only
    rw [map_add, map_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      embEnd_basisVec_snoc, embEnd_basisVec_snoc]
    simp only [show (false == false) = true from rfl, show (true == false) = false from rfl,
      Bool.false_eq_true, ↓reduceIte, add_zero, configWeight, initConfig_snocBool,
      lastBit_snocBool, bitWeight]
    have hinv : A.val * A.inv = 1 := Units.mul_inv A
    linear_combination
      (configWeight A k u₀ * -(A.inv ^ 2) * f (basisVec R (snocBool u₀ true)) (snocBool u₀ true) *
        (A.val * A.inv + 1)) * hinv
  change ((weightEnd R A (k + 2) * (embEnd R (k + 1) f * spinTLOp R A (k + 2) topIdx))
        (basisVec R (snocBool (snocBool u₀ false) false)) (snocBool (snocBool u₀ false) false) +
      (weightEnd R A (k + 2) * (embEnd R (k + 1) f * spinTLOp R A (k + 2) topIdx))
        (basisVec R (snocBool (snocBool u₀ false) true)) (snocBool (snocBool u₀ false) true)) +
    ((weightEnd R A (k + 2) * (embEnd R (k + 1) f * spinTLOp R A (k + 2) topIdx))
        (basisVec R (snocBool (snocBool u₀ true) false)) (snocBool (snocBool u₀ true) false) +
      (weightEnd R A (k + 2) * (embEnd R (k + 1) f * spinTLOp R A (k + 2) topIdx))
        (basisVec R (snocBool (snocBool u₀ true) true)) (snocBool (snocBool u₀ true) true)) = _
  rw [h00, h01, h10, h11, zero_add, add_zero]

/-- **Markov II Positive Stabilization:**
    `spinQTrace R A (k + 2) (embEnd R (k + 1) f * σ_k) = -(A³) * spinQTrace R A (k + 1) f`. -/
theorem spinQTrace_stab_pos (R : Type*) [CommRing R] (A : Rˣ) (k : ℕ)
    (f : Module.End R (SpinSpace R (k + 1))) :
    spinQTrace R A (k + 2)
        (embEnd R (k + 1) f * spinCrossPos R A (k + 2) ⟨k, Nat.lt_succ_self k⟩) =
      -(A.val ^ 3) * spinQTrace R A (k + 1) f := by
  simp only [spinCrossPos, mul_add, mul_smul_comm, mul_one, spinQTrace_add, spinQTrace_smul,
    spinQTrace_embEnd, spinQTrace_embEnd_mul_topTL, tlLoop]
  have hinv : A.val * A.inv = 1 := Units.mul_inv A
  linear_combination (-A.inv * spinQTrace R A (k + 1) f) * hinv

/-- **Markov II Negative Stabilization:**
    `spinQTrace R A (k + 2) (embEnd R (k + 1) f * σ_k⁻¹) = -(A⁻³) * spinQTrace R A (k + 1) f`. -/
theorem spinQTrace_stab_neg (R : Type*) [CommRing R] (A : Rˣ) (k : ℕ)
    (f : Module.End R (SpinSpace R (k + 1))) :
    spinQTrace R A (k + 2)
        (embEnd R (k + 1) f * spinCrossNeg R A (k + 2) ⟨k, Nat.lt_succ_self k⟩) =
      -(A.inv ^ 3) * spinQTrace R A (k + 1) f := by
  simp only [spinCrossNeg, mul_add, mul_smul_comm, mul_one, spinQTrace_add, spinQTrace_smul,
    spinQTrace_embEnd, spinQTrace_embEnd_mul_topTL, tlLoop]
  have hinv : A.inv * A.val = 1 := Units.inv_mul A
  linear_combination (-A.val * spinQTrace R A (k + 1) f) * hinv

/-! ## §5. Closed-Braid Reidemeister–Markov Equivalence & Jones Soundness -/

/-- A closed braid presentation: strand count `strands` and signed crossing word `word`. -/
structure ClosedBraid where
  /-- Number of strands `n` in the braid presentation. -/
  strands : ℕ
  /-- Sequence of signed generators `(i, pos)` with `i : Fin (strands - 1)`. -/
  word : List (Fin (strands - 1) × Bool)
  deriving DecidableEq

/-- Shifts a signed braid word on `k + 1` strands into the first `k + 1` strands of `k + 2`. -/
def shiftWordRight {k : ℕ} : List (Fin k × Bool) → List (Fin (k + 1) × Bool)
  | [] => []
  | c :: cs => (⟨c.1.val, Nat.lt_succ_of_lt c.1.isLt⟩, c.2) :: shiftWordRight cs

/-- Evaluates a signed braid word in `Module.End R (SpinSpace R n)`. -/
def evalWord (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ) :
    List (Fin (n - 1) × Bool) → Module.End R (SpinSpace R n)
  | [] => 1
  | c :: cs => spinCross R A n c * evalWord R A n cs

/-- `evalWord` distributes over list concatenation. -/
@[simp]
theorem evalWord_append (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (u v : List (Fin (n - 1) × Bool)) :
    evalWord R A n (u ++ v) = evalWord R A n u * evalWord R A n v := by
  induction u with
  | nil => simp [evalWord]
  | cons c cs ih => simp [evalWord, ih, mul_assoc]

/-- `weightEnd` commutes with `evalWord R A n w` for every word `w`. -/
theorem weightEnd_mul_evalWord (R : Type*) [CommRing R] (A : Rˣ) (n : ℕ)
    (w : List (Fin (n - 1) × Bool)) :
    weightEnd R A n * evalWord R A n w = evalWord R A n w * weightEnd R A n := by
  induction w with
  | nil => simp [evalWord]
  | cons c cs ih =>
      simp only [evalWord, ← mul_assoc, weightEnd_mul_spinCross]
      rw [mul_assoc, ih, ← mul_assoc]

/-- `embEnd R (k + 1)` intertwines `spinTLOp` on the first `k + 1` strands. -/
theorem embEnd_spinTLOp (R : Type*) [CommRing R] (A : Rˣ) (k : ℕ) (i : Fin k) :
    embEnd R (k + 1) (spinTLOp R A (k + 1) i) =
      spinTLOp R A (k + 2) ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ := by
  match k with
  | 0 => exact Fin.elim0 i
  | r + 1 =>
      ext ψ w
      change spinTLOp R A (r + 2) i (fun u => ψ (snocBool u (lastBit w))) (initConfig w) =
        spinTLOp R A (r + 3) ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ ψ w
      rw [spinTLOp_apply, spinTLOp_apply]
      have h0 : initConfig w ⟨i.val, by omega⟩ = w ⟨i.val, by omega⟩ := rfl
      have h1 : initConfig w ⟨i.val + 1, by omega⟩ = w ⟨i.val + 1, by omega⟩ := rfl
      have hsnoc_self : snocBool (initConfig w) (lastBit w) = w := snocBool_init_last w
      have hsnoc_flip :
          snocBool (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ (initConfig w)) (lastBit w) =
            flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ w := by
        funext ⟨m, hm⟩
        by_cases hmr : m < r + 2
        · rw [snocBool_lt _ _ hmr]
          unfold flipPair initConfig
          by_cases hm0 : m = i.val
          · rw [if_pos (Fin.ext hm0), if_pos (Fin.ext hm0)]
          · by_cases hm1 : m = i.val + 1
            · rw [if_neg (by intro h; exact hm0 (congrArg Fin.val h)),
                  if_pos (Fin.ext hm1),
                  if_neg (by intro h; exact hm0 (congrArg Fin.val h)),
                  if_pos (Fin.ext hm1)]
            · rw [if_neg (by intro h; exact hm0 (congrArg Fin.val h)),
                  if_neg (by intro h; exact hm1 (congrArg Fin.val h)),
                  if_neg (by intro h; exact hm0 (congrArg Fin.val h)),
                  if_neg (by intro h; exact hm1 (congrArg Fin.val h))]
        · have hmeq : m = r + 2 := by omega
          subst hmeq
          rw [snocBool_last]
          unfold flipPair lastBit
          rw [if_neg (by intro h; have := congrArg Fin.val h; dsimp at this; omega),
              if_neg (by intro h; have := congrArg Fin.val h; dsimp at this; omega)]
      change (match initConfig w ⟨i.val, by omega⟩, initConfig w ⟨i.val + 1, by omega⟩ with
        | false, true =>
            -(A.val ^ 2) * ψ (snocBool (initConfig w) (lastBit w)) +
              ψ (snocBool (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ (initConfig w))
                (lastBit w))
        | true, false =>
            -(A.inv ^ 2) * ψ (snocBool (initConfig w) (lastBit w)) +
              ψ (snocBool (flipPair ⟨i.val, by omega⟩ ⟨i.val + 1, by omega⟩ (initConfig w))
                (lastBit w))
        | _, _ => 0) = _
      rw [h0, h1, hsnoc_self, hsnoc_flip]

/-- `embEnd R (k + 1)` intertwines `evalWord` with `shiftWordRight`. -/
theorem embEnd_evalWord (R : Type*) [CommRing R] (A : Rˣ) (k : ℕ)
    (w : List (Fin k × Bool)) :
    embEnd R (k + 1) (evalWord R A (k + 1) w) =
      evalWord R A (k + 2) (shiftWordRight w) := by
  induction w with
  | nil => simp [evalWord, shiftWordRight]
  | cons c cs ih =>
      rcases c with ⟨i, b⟩
      simp only [evalWord, shiftWordRight, embEnd_mul, ih]
      congr 1
      cases b <;>
        simp only [spinCross, ↓reduceIte, Bool.false_eq_true, spinCrossPos, spinCrossNeg,
          ← embEnd_spinTLOp] <;>
        (ext ψ w
         have h := congrArg (fun f => f ψ w) (embEnd_spinTLOp R A k i)
         simp [embEnd] at h ⊢
         exact h)

/-- Signed writhe of a crossing word (`+1` for `true`, `-1` for `false`). -/
def wordWrithe {m : ℕ} : List (Fin m × Bool) → ℤ
  | [] => 0
  | (_, b) :: cs => (if b then 1 else -1) + wordWrithe cs

/-- Writhe is additive on concatenation. -/
@[simp]
theorem wordWrithe_append {m : ℕ} (u v : List (Fin m × Bool)) :
    wordWrithe (u ++ v) = wordWrithe u + wordWrithe v := by
  induction u with
  | nil => simp [wordWrithe]
  | cons c cs ih => simp [wordWrithe, ih, add_assoc]

/-- Shifting a braid word preserves its writhe. -/
@[simp]
theorem wordWrithe_shiftWordRight {k : ℕ} (w : List (Fin k × Bool)) :
    wordWrithe (shiftWordRight w) = wordWrithe w := by
  induction w with
  | nil => rfl
  | cons c cs ih => simp [shiftWordRight, wordWrithe, ih]

/-- Framing unit `-A³` in `Rˣ` with explicit inverse `-A⁻³`. -/
def framingUnit (R : Type*) [CommRing R] (A : Rˣ) : Rˣ where
  val := -(A.val ^ 3)
  inv := -(A.inv ^ 3)
  val_inv := by
    have h : A.val * A.inv = 1 := Units.mul_inv A
    linear_combination (A.val ^ 2 * A.inv ^ 2 + A.val * A.inv + 1) * h
  inv_val := by
    have h : A.inv * A.val = 1 := Units.inv_mul A
    linear_combination (A.inv ^ 2 * A.val ^ 2 + A.inv * A.val + 1) * h

/-- Writhe-normalized spin-`1/2` Kauffman–Jones closed-braid polynomial invariant:
    `(-A³)^{-w(β)} · spinQTrace(evalWord β)`. -/
def jonesClosedBraid (R : Type*) [CommRing R] (A : Rˣ) (b : ClosedBraid) : R :=
  ((framingUnit R A ^ (-wordWrithe b.word) : Rˣ) : R) *
    spinQTrace R A b.strands (evalWord R A b.strands b.word)

/-- Reidemeister–Markov equivalence on `ClosedBraid` presentations across all strand counts:
    generated by R2 cancellation, R3 braid relation, far commutation, Markov I cyclic word
    conjugation, and Markov II positive/negative stabilization. -/
inductive ClosedBraidEquiv : ClosedBraid → ClosedBraid → Prop where
  /-- Reflexivity. -/
  | refl (b : ClosedBraid) : ClosedBraidEquiv b b
  /-- Symmetry. -/
  | symm {b₁ b₂ : ClosedBraid} : ClosedBraidEquiv b₁ b₂ → ClosedBraidEquiv b₂ b₁
  /-- Transitivity. -/
  | trans {b₁ b₂ b₃ : ClosedBraid} :
      ClosedBraidEquiv b₁ b₂ → ClosedBraidEquiv b₂ b₃ → ClosedBraidEquiv b₁ b₃
  /-- Reidemeister II (`σ_i σ_i⁻¹ ~ ε`). -/
  | r2_pos_neg (n : ℕ) (u v : List (Fin (n - 1) × Bool)) (i : Fin (n - 1)) :
      ClosedBraidEquiv ⟨n, u ++ [(i, true), (i, false)] ++ v⟩ ⟨n, u ++ v⟩
  /-- Reidemeister II (`σ_i⁻¹ σ_i ~ ε`). -/
  | r2_neg_pos (n : ℕ) (u v : List (Fin (n - 1) × Bool)) (i : Fin (n - 1)) :
      ClosedBraidEquiv ⟨n, u ++ [(i, false), (i, true)] ++ v⟩ ⟨n, u ++ v⟩
  /-- Reidemeister III (`σ_i σ_{i+1} σ_i ~ σ_{i+1} σ_i σ_{i+1}`). -/
  | r3_pos (n : ℕ) (u v : List (Fin (n - 1) × Bool)) (i : Fin (n - 1)) (hi : i.val + 1 < n - 1) :
      ClosedBraidEquiv
        ⟨n, u ++ [(i, true), (⟨i.val + 1, hi⟩, true), (i, true)] ++ v⟩
        ⟨n, u ++ [(⟨i.val + 1, hi⟩, true), (i, true), (⟨i.val + 1, hi⟩, true)] ++ v⟩
  /-- Far commutation (`|i - j| ≥ 2`). -/
  | far_comm (n : ℕ) (u v : List (Fin (n - 1) × Bool))
      (i j : Fin (n - 1)) (hij : j.val + 2 ≤ i.val) (si sj : Bool) :
      ClosedBraidEquiv
        ⟨n, u ++ [(i, si), (j, sj)] ++ v⟩
        ⟨n, u ++ [(j, sj), (i, si)] ++ v⟩
  /-- Markov I (cyclic conjugation `u ++ v ~ v ++ u` in `B_n`). -/
  | markov_conj (n : ℕ) (u v : List (Fin (n - 1) × Bool)) :
      ClosedBraidEquiv ⟨n, u ++ v⟩ ⟨n, v ++ u⟩
  /-- Markov II positive stabilization (`w · σ_k ∈ B_{k+2} ~ w ∈ B_{k+1}`). -/
  | markov_stab_pos (k : ℕ) (w : List (Fin k × Bool)) :
      ClosedBraidEquiv
        ⟨k + 2, shiftWordRight w ++ [(⟨k, Nat.lt_succ_self k⟩, true)]⟩
        ⟨k + 1, w⟩
  /-- Markov II negative stabilization (`w · σ_k⁻¹ ∈ B_{k+2} ~ w ∈ B_{k+1}`). -/
  | markov_stab_neg (k : ℕ) (w : List (Fin k × Bool)) :
      ClosedBraidEquiv
        ⟨k + 2, shiftWordRight w ++ [(⟨k, Nat.lt_succ_self k⟩, false)]⟩
        ⟨k + 1, w⟩

/-- **Soundness of Reidemeister–Markov Equivalence over `[CommRing R]`:**
    `jonesClosedBraid R A` is invariant under `ClosedBraidEquiv` for every `[CommRing R]`
    and every unit `A : Rˣ`. -/
theorem jonesClosedBraid_eq_of_equiv (R : Type*) [CommRing R] (A : Rˣ)
    {b₁ b₂ : ClosedBraid} (h : ClosedBraidEquiv b₁ b₂) :
    jonesClosedBraid R A b₁ = jonesClosedBraid R A b₂ := by
  induction h with
  | refl _ => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  | r2_pos_neg n u v i =>
      unfold jonesClosedBraid
      have hw : wordWrithe (u ++ [(i, true), (i, false)] ++ v) = wordWrithe (u ++ v) := by
        simp [wordWrithe]
      have hev : evalWord R A n (u ++ [(i, true), (i, false)] ++ v) =
          evalWord R A n (u ++ v) := by
        simp only [evalWord_append, evalWord, spinCross, ↓reduceIte, Bool.false_eq_true, mul_one]
        rw [mul_assoc (evalWord R A n u), spinCrossPos_mul_neg, one_mul]
      rw [hw, hev]
  | r2_neg_pos n u v i =>
      unfold jonesClosedBraid
      have hw : wordWrithe (u ++ [(i, false), (i, true)] ++ v) = wordWrithe (u ++ v) := by
        simp [wordWrithe]
      have hev : evalWord R A n (u ++ [(i, false), (i, true)] ++ v) =
          evalWord R A n (u ++ v) := by
        simp only [evalWord_append, evalWord, spinCross, ↓reduceIte, Bool.false_eq_true, mul_one]
        rw [mul_assoc (evalWord R A n u), spinCrossNeg_mul_pos, one_mul]
      rw [hw, hev]
  | r3_pos n u v i hi =>
      unfold jonesClosedBraid
      have hw :
          wordWrithe (u ++ [(i, true), (⟨i.val + 1, hi⟩, true), (i, true)] ++ v) =
            wordWrithe
              (u ++ [(⟨i.val + 1, hi⟩, true), (i, true), (⟨i.val + 1, hi⟩, true)] ++ v) := by
        simp [wordWrithe]
      have hev :
          evalWord R A n (u ++ [(i, true), (⟨i.val + 1, hi⟩, true), (i, true)] ++ v) =
            evalWord R A n
              (u ++ [(⟨i.val + 1, hi⟩, true), (i, true), (⟨i.val + 1, hi⟩, true)] ++ v) := by
        simp only [evalWord_append, evalWord, spinCross, ↓reduceIte, mul_one]
        have hb := spinCrossPos_braid R A n i hi
        dsimp only at hb
        have hmid :
            evalWord R A n u *
              (spinCrossPos R A n i *
                (spinCrossPos R A n ⟨i.val + 1, hi⟩ * spinCrossPos R A n i)) =
            evalWord R A n u *
              ((spinCrossPos R A n i * spinCrossPos R A n ⟨i.val + 1, hi⟩ *
                spinCrossPos R A n i)) := by
          simp only [mul_assoc]
        rw [hmid, hb]
        simp only [mul_assoc]
      rw [hw, hev]
  | far_comm n u v i j hij si sj =>
      unfold jonesClosedBraid
      have hw : wordWrithe (u ++ [(i, si), (j, sj)] ++ v) =
          wordWrithe (u ++ [(j, sj), (i, si)] ++ v) := by
        simp only [wordWrithe_append, wordWrithe]; omega
      have hev : evalWord R A n (u ++ [(i, si), (j, sj)] ++ v) =
          evalWord R A n (u ++ [(j, sj), (i, si)] ++ v) := by
        simp only [evalWord_append, evalWord, mul_one]
        rw [mul_assoc (evalWord R A n u), spinCross_comm R A n i j hij si sj, ← mul_assoc]
      rw [hw, hev]
  | markov_conj n u v =>
      unfold jonesClosedBraid
      have hw : -wordWrithe (u ++ v) = -wordWrithe (v ++ u) := by
        simp only [wordWrithe_append]; omega
      rw [hw, evalWord_append, evalWord_append,
        spinQTrace_mul_comm R A n _ _ (weightEnd_mul_evalWord R A n u)]
  | markov_stab_pos k w =>
      unfold jonesClosedBraid
      have hw : -wordWrithe (shiftWordRight w ++ [(⟨k, Nat.lt_succ_self k⟩, true)]) =
          -wordWrithe w + (-1) := by
        simp only [wordWrithe_append, wordWrithe_shiftWordRight, wordWrithe, ↓reduceIte]
        omega
      have hev :
          evalWord R A (k + 2) (shiftWordRight w ++ [(⟨k, Nat.lt_succ_self k⟩, true)]) =
            embEnd R (k + 1) (evalWord R A (k + 1) w) *
              spinCrossPos R A (k + 2) ⟨k, Nat.lt_succ_self k⟩ := by
        erw [evalWord_append R A (k + 2)]; rw [← embEnd_evalWord]
        simp only [evalWord, spinCross, ↓reduceIte, mul_one]
        rfl
      change ((framingUnit R A ^ (-wordWrithe (shiftWordRight w ++
            [(⟨k, Nat.lt_succ_self k⟩, true)])) : Rˣ) : R) *
          spinQTrace R A (k + 2)
            (evalWord R A (k + 2) (shiftWordRight w ++ [(⟨k, Nat.lt_succ_self k⟩, true)])) =
        ((framingUnit R A ^ (-wordWrithe w) : Rˣ) : R) *
          spinQTrace R A (k + 1) (evalWord R A (k + 1) w)
      rw [hw, zpow_add, zpow_neg_one, Units.val_mul, hev, spinQTrace_stab_pos]
      have hunit : ((framingUnit R A⁻¹ : Rˣ) : R) * -(A.val ^ 3) = 1 :=
        Units.inv_mul (framingUnit R A)
      calc
        ((framingUnit R A ^ (-wordWrithe w) : Rˣ) : R) * ((framingUnit R A⁻¹ : Rˣ) : R) *
            (-(A.val ^ 3) * spinQTrace R A (k + 1) (evalWord R A (k + 1) w))
            = ((framingUnit R A ^ (-wordWrithe w) : Rˣ) : R) *
                (((framingUnit R A⁻¹ : Rˣ) : R) * -(A.val ^ 3)) *
                spinQTrace R A (k + 1) (evalWord R A (k + 1) w) := by ring
        _ = ((framingUnit R A ^ (-wordWrithe w) : Rˣ) : R) *
              spinQTrace R A (k + 1) (evalWord R A (k + 1) w) := by rw [hunit, mul_one]
  | markov_stab_neg k w =>
      unfold jonesClosedBraid
      have hw : -wordWrithe (shiftWordRight w ++ [(⟨k, Nat.lt_succ_self k⟩, false)]) =
          -wordWrithe w + 1 := by
        simp only [wordWrithe_append, wordWrithe_shiftWordRight, wordWrithe, Bool.false_eq_true,
          ↓reduceIte]
        omega
      have hev :
          evalWord R A (k + 2) (shiftWordRight w ++ [(⟨k, Nat.lt_succ_self k⟩, false)]) =
            embEnd R (k + 1) (evalWord R A (k + 1) w) *
              spinCrossNeg R A (k + 2) ⟨k, Nat.lt_succ_self k⟩ := by
        erw [evalWord_append R A (k + 2)]; rw [← embEnd_evalWord]
        simp only [evalWord, spinCross, Bool.false_eq_true, ↓reduceIte, mul_one]
        rfl
      change ((framingUnit R A ^ (-wordWrithe (shiftWordRight w ++
            [(⟨k, Nat.lt_succ_self k⟩, false)])) : Rˣ) : R) *
          spinQTrace R A (k + 2)
            (evalWord R A (k + 2) (shiftWordRight w ++ [(⟨k, Nat.lt_succ_self k⟩, false)])) =
        ((framingUnit R A ^ (-wordWrithe w) : Rˣ) : R) *
          spinQTrace R A (k + 1) (evalWord R A (k + 1) w)
      rw [hw, zpow_add, zpow_one, Units.val_mul, hev, spinQTrace_stab_neg]
      have hunit : (framingUnit R A : R) * -(A.inv ^ 3) = 1 :=
        Units.mul_inv (framingUnit R A)
      calc
        ((framingUnit R A ^ (-wordWrithe w) : Rˣ) : R) * (framingUnit R A : R) *
            (-(A.inv ^ 3) * spinQTrace R A (k + 1) (evalWord R A (k + 1) w))
            = ((framingUnit R A ^ (-wordWrithe w) : Rˣ) : R) *
                ((framingUnit R A : R) * -(A.inv ^ 3)) *
                spinQTrace R A (k + 1) (evalWord R A (k + 1) w) := by ring
        _ = ((framingUnit R A ^ (-wordWrithe w) : Rˣ) : R) *
              spinQTrace R A (k + 1) (evalWord R A (k + 1) w) := by rw [hunit, mul_one]

/-! ## §6. Artin Pure-Braid Strand Deletion & Unconditional Borromean Sub-Link Triviality -/

/-- Single-crossing step of Artin's strand-forgetting map on `(n + 1)`-strand braids:
    tracks the strand currently at column `pos : Fin (n + 1)`, drops crossings touching `pos`
    while updating `pos`, and re-indexes crossings strictly right of `pos` down by `1`. -/
def forgetStrandStep {n : ℕ} (pos : Fin (n + 1)) (c : Fin n × Bool) :
    Fin (n + 1) × Option (Fin (n - 1) × Bool) :=
  if _ : pos.val = c.1.val then
    (⟨c.1.val + 1, Nat.succ_lt_succ c.1.isLt⟩, none)
  else if _ : pos.val = c.1.val + 1 then
    (⟨c.1.val, Nat.lt_succ_of_lt c.1.isLt⟩, none)
  else if _ : c.1.val + 1 < pos.val then
    (pos, some (⟨c.1.val, by omega⟩, c.2))
  else
    (pos, some (⟨c.1.val - 1, by omega⟩, c.2))

/-- Iterated strand-tracking deletion returning `(finalColumn, remainingSubBraidWord)`. -/
def forgetStrandAux {n : ℕ} :
    Fin (n + 1) → List (Fin n × Bool) → Fin (n + 1) × List (Fin (n - 1) × Bool)
  | pos, [] => (pos, [])
  | pos, c :: cs =>
      let (pos', opt) := forgetStrandStep pos c
      let (posFinal, rest) := forgetStrandAux pos' cs
      match opt with
      | none => (posFinal, rest)
      | some c' => (posFinal, c' :: rest)

/-- Artin pure-braid component deletion: removes the closed strand starting at `c : Fin (n + 1)`. -/
def forgetStrand {n : ℕ} (c : Fin (n + 1)) (w : List (Fin n × Bool)) :
    List (Fin (n - 1) × Bool) :=
  (forgetStrandAux c w).2

/-- Final column position of the strand starting at `c : Fin (n + 1)` after traversing `w`. -/
def traceStrandEnd {n : ℕ} (c : Fin (n + 1)) (w : List (Fin n × Bool)) : Fin (n + 1) :=
  (forgetStrandAux c w).1

/-- The `n`-component trivial unlink presentation: `n` unbraided strands (`[]`). -/
def unlinkClosedBraid (n : ℕ) : ClosedBraid :=
  ⟨n, []⟩

/-- Trefoil closed braid `σ₀³` on `2` strands. -/
def trefoilClosedBraid : ClosedBraid :=
  ⟨2, [(⟨0, by decide⟩, true), (⟨0, by decide⟩, true), (⟨0, by decide⟩, true)]⟩

/-- Hopf closed braid `σ₀²` on `2` strands. -/
def hopfClosedBraid : ClosedBraid :=
  ⟨2, [(⟨0, by decide⟩, true), (⟨0, by decide⟩, true)]⟩

/-- Signed braid word `(σ₀ σ₁⁻¹)³` of the Borromean link `𝓑₃` on `3` strands. -/
def borromeanSignedWord : List (Fin 2 × Bool) :=
  [(⟨0, by decide⟩, true), (⟨1, by decide⟩, false),
   (⟨0, by decide⟩, true), (⟨1, by decide⟩, false),
   (⟨0, by decide⟩, true), (⟨1, by decide⟩, false)]

/-- Borromean closed braid `(σ₀ σ₁⁻¹)³` on `3` strands. -/
def borromeanClosedBraid : ClosedBraid :=
  ⟨3, borromeanSignedWord⟩

/-- `borromeanSignedWord` is a pure 3-braid: every strand `c ∈ Fin 3` closes on itself. -/
theorem borromean_isPureBraid (c : Fin 3) :
    traceStrandEnd c borromeanSignedWord = c := by
  fin_cases c <;> rfl

/-- Deleting strand `0` from `(σ₀ σ₁⁻¹)³` leaves `[σ₀, σ₀⁻¹]`. -/
theorem forgetStrand_borromean_zero :
    forgetStrand (0 : Fin 3) borromeanSignedWord =
      [(⟨0, by decide⟩, true), (⟨0, by decide⟩, false)] := rfl

/-- Deleting strand `1` from `(σ₀ σ₁⁻¹)³` leaves `[σ₀⁻¹, σ₀]`. -/
theorem forgetStrand_borromean_one :
    forgetStrand (1 : Fin 3) borromeanSignedWord =
      [(⟨0, by decide⟩, false), (⟨0, by decide⟩, true)] := rfl

/-- Deleting strand `2` from `(σ₀ σ₁⁻¹)³` leaves `[σ₀, σ₀⁻¹]`. -/
theorem forgetStrand_borromean_two :
    forgetStrand (2 : Fin 3) borromeanSignedWord =
      [(⟨0, by decide⟩, true), (⟨0, by decide⟩, false)] := rfl

/-- **Unconditional Sub-Link Unlinking (`prop:brunnian-property-of-borromean`):**
    Deleting any of the three components `c : Fin 3` of `borromeanClosedBraid` yields a
    2-strand closed braid equivalent in a single Reidemeister II move to `unlinkClosedBraid 2`. -/
theorem borromean_sublink_equiv_unlink2 (c : Fin 3) :
    ClosedBraidEquiv ⟨2, forgetStrand c borromeanSignedWord⟩ (unlinkClosedBraid 2) := by
  fin_cases c
  · exact ClosedBraidEquiv.r2_pos_neg 2 [] [] ⟨0, by decide⟩
  · exact ClosedBraidEquiv.r2_neg_pos 2 [] [] ⟨0, by decide⟩
  · exact ClosedBraidEquiv.r2_pos_neg 2 [] [] ⟨0, by decide⟩

/-! ## §7. Nontriviality Witnesses over `ZMod 37` (`0 [Field]`, `0 Real.*`, `0 ofReduceBool`) -/

/-- Unit `A = 2` in `(ZMod 37)ˣ` with inverse `19` (`2 * 19 = 38 ≡ 1 (mod 37)`). -/
def u2Mod37 : (ZMod 37)ˣ where
  val := 2
  inv := 19
  val_inv := rfl
  inv_val := rfl

/-- Value of `jonesClosedBraid` on `unlinkClosedBraid 1` at `A = 2 ∈ (ZMod 37)ˣ` is `5`. -/
theorem jones_unlink1_mod37 :
    jonesClosedBraid (ZMod 37) u2Mod37 (unlinkClosedBraid 1) = 5 := rfl

/-- Value of `jonesClosedBraid` on `trefoilClosedBraid` at `A = 2 ∈ (ZMod 37)ˣ` is `31`. -/
theorem jones_trefoil_mod37 :
    jonesClosedBraid (ZMod 37) u2Mod37 trefoilClosedBraid = 31 := rfl

/-- Value of `jonesClosedBraid` on `unlinkClosedBraid 2` at `A = 2 ∈ (ZMod 37)ˣ` is `25`. -/
theorem jones_unlink2_mod37 :
    jonesClosedBraid (ZMod 37) u2Mod37 (unlinkClosedBraid 2) = 25 := rfl

/-- Value of `jonesClosedBraid` on `hopfClosedBraid` at `A = 2 ∈ (ZMod 37)ˣ` is `30`. -/
theorem jones_hopf_mod37 :
    jonesClosedBraid (ZMod 37) u2Mod37 hopfClosedBraid = 30 := rfl

/-- Value of `jonesClosedBraid` on `unlinkClosedBraid 3` at `A = 2 ∈ (ZMod 37)ˣ` is `14`. -/
theorem jones_unlink3_mod37 :
    jonesClosedBraid (ZMod 37) u2Mod37 (unlinkClosedBraid 3) = 14 := rfl

/-- Value of `jonesClosedBraid` on `borromeanClosedBraid` at `A = 2 ∈ (ZMod 37)ˣ` is `4`. -/
theorem jones_borromean_mod37 :
    jonesClosedBraid (ZMod 37) u2Mod37 borromeanClosedBraid = 4 := rfl

/-- `trefoilClosedBraid` is not Reidemeister–Markov equivalent to `unlinkClosedBraid 1`. -/
theorem trefoilClosedBraid_not_equiv_unlink1 :
    ¬ ClosedBraidEquiv trefoilClosedBraid (unlinkClosedBraid 1) := by
  intro heq
  have hj := jonesClosedBraid_eq_of_equiv (ZMod 37) u2Mod37 heq
  rw [jones_trefoil_mod37, jones_unlink1_mod37] at hj
  have hval : (31 : ZMod 37).val = (5 : ZMod 37).val := congrArg Fin.val hj
  change 31 = 5 at hval
  omega

/-- `hopfClosedBraid` is not Reidemeister–Markov equivalent to `unlinkClosedBraid 2`. -/
theorem hopfClosedBraid_not_equiv_unlink2 :
    ¬ ClosedBraidEquiv hopfClosedBraid (unlinkClosedBraid 2) := by
  intro heq
  have hj := jonesClosedBraid_eq_of_equiv (ZMod 37) u2Mod37 heq
  rw [jones_hopf_mod37, jones_unlink2_mod37] at hj
  have hval : (30 : ZMod 37).val = (25 : ZMod 37).val := congrArg Fin.val hj
  change 30 = 25 at hval
  omega

/-- **Nontriviality of the Borromean Link (`4 ≠ 14` in `ZMod 37`):**
    `borromeanClosedBraid` is not Reidemeister–Markov equivalent to the 3-component unlink
    `unlinkClosedBraid 3`. -/
theorem borromeanClosedBraid_not_equiv_unlink3 :
    ¬ ClosedBraidEquiv borromeanClosedBraid (unlinkClosedBraid 3) := by
  intro heq
  have hj := jonesClosedBraid_eq_of_equiv (ZMod 37) u2Mod37 heq
  rw [jones_borromean_mod37, jones_unlink3_mod37] at hj
  have hval : (4 : ZMod 37).val = (14 : ZMod 37).val := congrArg Fin.val hj
  change 4 = 14 at hval
  omega

/-- **Complete Nontrivial Brunnian Theorem for the Borromean Link `𝓑₃`:**
    1. Every strand `c : Fin 3` closes to its own component (`borromean_isPureBraid`);
    2. Removing any component `c : Fin 3` leaves a 2-component sub-link equivalent to `U₂`
       (`borromean_sublink_equiv_unlink2`);
    3. Yet the 3-component closure `𝓑₃` itself is not equivalent to `U₃`
       (`borromeanClosedBraid_not_equiv_unlink3`). -/
theorem borromean_nontrivial_brunnian :
    (∀ c : Fin 3, traceStrandEnd c borromeanSignedWord = c) ∧
    (∀ c : Fin 3, ClosedBraidEquiv ⟨2, forgetStrand c borromeanSignedWord⟩ (unlinkClosedBraid 2)) ∧
    ¬ ClosedBraidEquiv borromeanClosedBraid (unlinkClosedBraid 3) :=
  ⟨borromean_isPureBraid, borromean_sublink_equiv_unlink2, borromeanClosedBraid_not_equiv_unlink3⟩

end HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

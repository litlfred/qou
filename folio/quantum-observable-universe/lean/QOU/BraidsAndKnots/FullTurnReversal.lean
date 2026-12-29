import HeckeTemperleyLieb.BraidMonoidTwist
import QOU.Observations.H2BondMirror
import Mathlib.Algebra.Group.Opposite

/-!
# Word reversal fixes the full twist, and the mirror inverts it

Let `s₀, …, s_{N−1}` be elements of a monoid that satisfy the braid relations, and let `Δ_n` be the
half twist on the first `n` strands and `Δ_n² = (s₀ ⋯ s_{n−2})^n` the full twist
(`HeckeTemperleyLieb.BraidMonoidTwist`).

* **Word reversal**, any map `r` with `r (x y) = r y · r x` and `r (sᵢ) = sᵢ`, fixes `Δ_n`, hence
  `Δ_n²` and all its powers (`reversal_halfTwist`, `reversal_fullTwist_pow`). The reason is that
  `Δ_{k+1}` has two factorisations, `Δ_k (s_{k−1} ⋯ s₀)` and `(s₀ ⋯ s_{k−1}) Δ_k`, and reversal
  exchanges them.
* **The mirror**, any homomorphism `m` to a group with `m (sᵢ) = sᵢ⁻¹`, sends `Δ_n` to its inverse,
  hence `(Δ_n²)^k` to `(Δ_n²)^{−k}` (`mirror_halfTwist`, `braid_mirror_fullTwist`): the mirror is
  inversion after reversal.

Both maps exist on the Artin braid group (`reversal`, `H2BondMirror.mirror`), and the statements there are
`braid_reversal_fullTwist` and `braid_mirror_fullTwist`. On two strands and more the full twist has
non-zero exponent sum, so the mirror does not fix it (`braid_mirror_fullTwist_ne`).

-- Ref: [kassel2008] Kassel & Turaev, Braid Groups, GTM 247, §1.3 (the half twist).
-- Ref: [garside1969] Garside, The braid group and other groups, Quart. J. Math. 20 (1969).
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.FullTurnReversal

open MulOpposite QOU.SchurWeyl.BraidMonoidTwist

section Monoid

variable {M : Type*} [Monoid M] {s : ℕ → M} {N : ℕ}

/-- A reversal exchanges the ascending and the descending word. -/
theorem reversal_desc (r : M →* Mᵐᵒᵖ) (hr : ∀ i, i < N → r (s i) = op (s i)) :
    ∀ k, k ≤ N → r (desc s k) = op (asc s k)
  | 0, _ => by simp [desc]
  | k + 1, hk => by
      rw [desc, map_mul, hr k (by omega), reversal_desc r hr k (by omega), ← op_mul, asc_succ]

/-- **Word reversal fixes the half twist.** -/
theorem reversal_halfTwist (hfar : ∀ i j, j + 2 ≤ i → i < N → s i * s j = s j * s i)
    (r : M →* Mᵐᵒᵖ) (hr : ∀ i, i < N → r (s i) = op (s i)) :
    ∀ n, n ≤ N + 1 → r (halfTwist s n) = op (halfTwist s n)
  | 0, _ => by simp [halfTwist]
  | k + 1, hk => by
      conv_rhs => rw [halfTwist_succ_asc hfar k (by omega)]
      rw [halfTwist, map_mul, reversal_halfTwist hfar r hr k (by omega),
        reversal_desc r hr k (by omega), op_mul]

/-- **Word reversal fixes every power of the full twist** `(s₀ ⋯ s_{n−1})^{n+1}` on `n + 1`
strands. -/
theorem reversal_fullTwist_pow
    (hbraid : ∀ i, i + 1 < N → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1))
    (hfar : ∀ i j, j + 2 ≤ i → i < N → s i * s j = s j * s i)
    (r : M →* Mᵐᵒᵖ) (hr : ∀ i, i < N → r (s i) = op (s i)) (n : ℕ) (hn : n ≤ N) (k : ℕ) :
    r ((asc s n ^ (n + 1)) ^ k) = op ((asc s n ^ (n + 1)) ^ k) := by
  rw [ascPow_eq_halfTwist_sq hbraid hfar n hn, map_pow, map_mul,
    reversal_halfTwist hfar r hr (n + 1) (by omega), ← op_mul, ← op_pow]

end Monoid

section Group

variable {M G : Type*} [Monoid M] [Group G] {s : ℕ → M} {N : ℕ}

/-- **The mirror inverts the half twist.** Here `ι` is the map into the group in which the
crossings are inverted. -/
theorem mirror_halfTwist (hfar : ∀ i j, j + 2 ≤ i → i < N → s i * s j = s j * s i)
    (ι m : M →* G) (hm : ∀ i, i < N → m (s i) = (ι (s i))⁻¹) :
    ∀ n, n ≤ N + 1 → m (halfTwist s n) = (ι (halfTwist s n))⁻¹ := by
  have hdesc : ∀ k, k ≤ N → m (desc s k) = (ι (asc s k))⁻¹ := by
    intro k
    induction k with
    | zero => intro _; simp [desc]
    | succ k ih =>
        intro hk
        rw [desc, map_mul, hm k (by omega), ih (by omega), asc_succ, map_mul, mul_inv_rev]
  intro n
  induction n with
  | zero => intro _; simp [halfTwist]
  | succ k ih =>
      intro hk
      conv_rhs => rw [halfTwist_succ_asc hfar k (by omega)]
      rw [halfTwist, map_mul, ih (by omega), hdesc k (by omega), map_mul, mul_inv_rev]

end Group

/-! ## The Artin braid group -/

open QOU.MathlibExt.Braid QOU.Molecular.H2BondMirror

variable {n : ℕ}

/-- The generators of the braid group on `n + 1` strands, continued by `1`. -/
def gen (n : ℕ) (i : ℕ) : BraidGroup n := if h : i < n then σ ⟨i, h⟩ else 1

theorem gen_of_lt {i : ℕ} (h : i < n) : gen n i = σ ⟨i, h⟩ := by simp [gen, h]

theorem gen_far (i j : ℕ) (hij : j + 2 ≤ i) (hi : i < n) :
    gen n i * gen n j = gen n j * gen n i := by
  rw [gen_of_lt hi, gen_of_lt (by omega : j < n)]
  exact (far_comm ⟨j, by omega⟩ ⟨i, hi⟩ hij).symm

theorem gen_braid (i : ℕ) (hi : i + 1 < n) :
    gen n i * gen n (i + 1) * gen n i = gen n (i + 1) * gen n i * gen n (i + 1) := by
  rw [gen_of_lt hi, gen_of_lt (by omega : i < n)]
  exact braid_rel ⟨i, by omega⟩ hi

/-- **Word reversal** on the braid group: the letters in the opposite order, signs kept. -/
def reversal (n : ℕ) : BraidGroup n →* (BraidGroup n)ᵐᵒᵖ :=
  PresentedGroup.toGroup (f := fun i => op (σ i)) (by
    rintro r (⟨i, j, h, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_assoc, ← mul_inv_rev, mul_inv_eq_one, ← op_mul, ← op_mul, far_comm i j h]
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      simp only [← op_mul]
      rw [← mul_assoc, ← mul_assoc, braid_rel i h])

@[simp] theorem reversal_σ (i : Fin n) : reversal n (σ i) = op (σ i) := PresentedGroup.toGroup.of _

/-- The full twist on all `n + 1` strands. -/
def fullTwist (n : ℕ) : BraidGroup n := asc (gen n) n ^ (n + 1)

/-- **Word reversal fixes a full turn**: every integer power of the full twist. -/
theorem braid_reversal_fullTwist (n : ℕ) (k : ℤ) :
    reversal n (fullTwist n ^ k) = op (fullTwist n ^ k) := by
  have h := reversal_fullTwist_pow (N := n) (fun i hi => gen_braid i hi) gen_far (reversal n)
    (fun i hi => by rw [gen_of_lt hi, reversal_σ]) n le_rfl 1
  rw [pow_one] at h
  rw [map_zpow, fullTwist, h, op_zpow]

/-- **The mirror runs the turns backwards**: it sends `k` full twists to `−k`. -/
theorem braid_mirror_fullTwist (n : ℕ) (k : ℤ) :
    mirror n (fullTwist n ^ k) = fullTwist n ^ (-k) := by
  have h := mirror_halfTwist (N := n) (s := gen n) gen_far (MonoidHom.id _) (mirror n)
    (fun i hi => by rw [gen_of_lt hi, mirror_σ]; rfl) (n + 1) le_rfl
  have h2 : mirror n (fullTwist n) = (fullTwist n)⁻¹ := by
    rw [fullTwist, ascPow_eq_halfTwist_sq (fun i hi => gen_braid i hi) gen_far n le_rfl, map_mul,
      h, MonoidHom.id_apply, mul_inv_rev]
  rw [map_zpow, h2, inv_zpow, zpow_neg]

theorem exponentSum_asc (n : ℕ) : ∀ k, k ≤ n →
    exponentSum n (asc (gen n) k) = Multiplicative.ofAdd (k : ℤ)
  | 0, _ => by simp
  | k + 1, hk => by
      rw [asc_succ, map_mul, exponentSum_asc n k (by omega), gen_of_lt (by omega : k < n),
        exponentSum_σ, ← ofAdd_add]
      push_cast
      rfl

/-- The full twist on `n + 1` strands has exponent sum `n (n + 1)`. -/
theorem exponentSum_fullTwist (n : ℕ) :
    exponentSum n (fullTwist n) = Multiplicative.ofAdd ((n + 1 : ℤ) * n) := by
  rw [fullTwist, map_pow, exponentSum_asc n n le_rfl, ← ofAdd_nsmul]
  simp

/-- On two strands or more, the mirror moves every non-zero number of turns. -/
theorem braid_mirror_fullTwist_ne {n : ℕ} (hn : 0 < n) {k : ℤ} (hk : k ≠ 0) :
    mirror n (fullTwist n ^ k) ≠ fullTwist n ^ k := by
  intro h
  rw [braid_mirror_fullTwist] at h
  have h1 := congrArg (exponentSum n) h
  rw [map_zpow, map_zpow, exponentSum_fullTwist, ← ofAdd_zsmul, ← ofAdd_zsmul] at h1
  have h2 := Multiplicative.ofAdd.injective h1
  simp only [smul_eq_mul, neg_mul] at h2
  have h3 : (0 : ℤ) < (n + 1) * n := Int.mul_pos (by omega) (by exact_mod_cast hn)
  have h4 : k * (((n : ℤ) + 1) * n) = 0 := by omega
  rcases mul_eq_zero.mp h4 with h5 | h5
  · exact hk h5
  · exact h3.ne' h5

/-- **Reversal and mirror on a full turn**, together: word reversal fixes every number of turns, the
mirror negates it, and on two strands or more the two differ on every non-zero number of turns. -/
theorem reversal_and_mirror_of_turns (n : ℕ) (k : ℤ) :
    reversal n (fullTwist n ^ k) = op (fullTwist n ^ k) ∧
      mirror n (fullTwist n ^ k) = fullTwist n ^ (-k) ∧
      (0 < n → k ≠ 0 → mirror n (fullTwist n ^ k) ≠ fullTwist n ^ k) :=
  ⟨braid_reversal_fullTwist n k, braid_mirror_fullTwist n k,
    fun hn hk => braid_mirror_fullTwist_ne hn hk⟩

end QOU.BraidsAndKnots.FullTurnReversal

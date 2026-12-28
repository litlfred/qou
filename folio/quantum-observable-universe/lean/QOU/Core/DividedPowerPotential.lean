import Mathlib.Data.Finsupp.Order
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.Abel
import Mathlib.Tactic.TFAE

/-!
# Potentials in divided powers, and the Donagi–Markman cubic condition

A formal divided-power series in `x_0, …, x_{n-1}` over a ring `R` is the family of its coefficients
`f m`, the coefficient of `∏ x_i^[m_i]`. The derivative `∂_k` lowers the `k`-th divided power by one,
so on coefficients it is the shift `(∂_k f) m = f (m + e_k)`. No integer has to be inverted.

* `exists_potential` — the Poincaré lemma for 1-forms: if `∂_j ω_i = ∂_i ω_j` for all `i, j`, then
  `ω_i = ∂_i F` for a series `F` with `F 0 = 0`. It holds over every additive group of coefficients.
* `donagi_markman_tfae` — the Donagi–Markman criterion for a symmetric matrix `τ` of such series, the
  period matrix of a family of abelian varieties in coordinates of the base. These are equivalent:
  1. there is a cubic, symmetric in its three indices, with `∂_k τ_ij = c_ijk`;
  2. `∂_k τ_ij = ∂_j τ_ik`;
  3. for every integer vector `a` the 1-form `∑_j (∑_i a_i τ_ij) dx_j` is closed, which says that the
     period lattice consists of Lagrangian sections of the cotangent bundle;
  4. there is a prepotential `F` with `τ_ij = ∂_i ∂_j F`, so that `c_ijk = ∂_i ∂_j ∂_k F`.

-- Ref: [donagi-markman1994] §1 (the cubic condition)
-- Ref: [donagi1997] (the prepotential)
-/

namespace QOU.DividedPowerPotential

variable {R : Type*} {n : ℕ}

/-- Formal divided-power series in `n` variables, given by their coefficients. -/
abbrev Series (n : ℕ) (R : Type*) := (Fin n →₀ ℕ) → R

/-- The partial derivative `∂_k`: the shift by `e_k` on divided-power coefficients. -/
noncomputable def pd (k : Fin n) (f : Series n R) : Series n R := fun m => f (m + Finsupp.single k 1)

theorem pd_comm (i j : Fin n) (f : Series n R) : pd i (pd j f) = pd j (pd i f) := by
  funext m
  simp only [pd, add_assoc, add_comm (Finsupp.single i 1)]

/-- The potential of a family `ω`: the coefficient at `m ≠ 0` is read off at the least variable that
occurs in `m`. -/
noncomputable def potential [Zero R] (ω : Fin n → Series n R) : Series n R := fun m =>
  if h : m.support.Nonempty then ω (m.support.min' h) (m - Finsupp.single (m.support.min' h) 1) else 0

/-- The potential of a closed family has the family as its derivatives. -/
theorem pd_potential [Zero R] (ω : Fin n → Series n R) (h : ∀ i j, pd j (ω i) = pd i (ω j))
    (i : Fin n) : pd i (potential ω) = ω i := by
  funext m
  have hi : i ∈ (m + Finsupp.single i 1).support := by simp
  have hne : (m + Finsupp.single i 1).support.Nonempty := ⟨i, hi⟩
  simp only [pd, potential, dif_pos hne]
  have hj := Finset.min'_mem _ hne
  generalize (m + Finsupp.single i 1).support.min' hne = j at hj
  by_cases hij : j = i
  · subst hij
    rw [add_tsub_cancel_right]
  · have hm : 1 ≤ m j := by
      rw [Finsupp.mem_support_iff, Finsupp.add_apply, Finsupp.single_eq_of_ne hij, add_zero] at hj
      exact Nat.one_le_iff_ne_zero.2 hj
    have hle : Finsupp.single j 1 ≤ m := Finsupp.single_le_iff.2 hm
    have e : m + Finsupp.single i 1 - Finsupp.single j 1 = m - Finsupp.single j 1 + Finsupp.single i 1 :=
      tsub_add_eq_add_tsub hle |>.symm
    have := congrFun (h j i) (m - Finsupp.single j 1)
    simp only [pd] at this
    rw [e, this, tsub_add_cancel_of_le hle]

/-- **The Poincaré lemma for closed 1-forms in divided powers.** -/
theorem exists_potential [Zero R] (ω : Fin n → Series n R) (h : ∀ i j, pd j (ω i) = pd i (ω j)) :
    ∃ F : Series n R, F 0 = 0 ∧ ∀ i, pd i F = ω i :=
  ⟨potential ω, by simp [potential], pd_potential ω h⟩

variable [AddCommGroup R]

theorem pd_sum_zsmul (k : Fin n) (a : Fin n → ℤ) (f : Fin n → Series n R) :
    pd k (∑ i, a i • f i) = ∑ i, a i • pd k (f i) := by
  funext m
  simp [pd, Finset.sum_apply]

/-- **The Donagi–Markman criterion.** For a symmetric period matrix `τ` the symmetric cubic, the
symmetry of the derivative, the closedness of every period 1-form and the prepotential are the same
condition. -/
-- Ref: [donagi-markman1994] §1
theorem donagi_markman_tfae (τ : Fin n → Fin n → Series n R) (hτ : ∀ i j, τ i j = τ j i) :
    List.TFAE [
      ∃ c : Fin n → Fin n → Fin n → Series n R, (∀ i j k, c i j k = c j i k) ∧
        (∀ i j k, c i j k = c i k j) ∧ ∀ i j k, pd k (τ i j) = c i j k,
      ∀ i j k, pd k (τ i j) = pd j (τ i k),
      ∀ (a : Fin n → ℤ) (j k : Fin n), pd k (∑ i, a i • τ i j) = pd j (∑ i, a i • τ i k),
      ∃ F : Series n R, ∀ i j, τ i j = pd i (pd j F)] := by
  tfae_have 1 → 2 := by
    rintro ⟨c, -, h, e⟩ i j k
    rw [e, e, h]
  tfae_have 2 → 3 := fun h a j k => by
    rw [pd_sum_zsmul, pd_sum_zsmul]
    exact Finset.sum_congr rfl fun i _ => by rw [h i j k]
  tfae_have 3 → 2 := fun h i j k => by
    have := h (Pi.single i 1) j k
    simpa [Pi.single_apply, ite_smul] using this
  tfae_have 2 → 4 := by
    intro h
    have hG : ∀ i j, pd j (potential (τ i)) = τ i j := fun i =>
      pd_potential (τ i) fun j k => h i j k
    obtain ⟨F, -, hF⟩ := exists_potential (fun i => potential (τ i)) fun i j => by rw [hG, hG, hτ]
    exact ⟨F, fun i j => by rw [hF, hG, hτ]⟩
  tfae_have 4 → 1 := by
    rintro ⟨F, hF⟩
    refine ⟨fun i j k => pd k (pd i (pd j F)), fun i j k => ?_, fun i j k => ?_, fun i j k => ?_⟩
    · exact congrArg (pd k) (pd_comm i j F)
    · exact (pd_comm k i _).trans ((congrArg (pd i) (pd_comm k j F)).trans (pd_comm i j _))
    · rw [hF]
  tfae_finish

end QOU.DividedPowerPotential

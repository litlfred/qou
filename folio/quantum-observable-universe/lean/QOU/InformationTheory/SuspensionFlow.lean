import Mathlib.Algebra.Group.Subgroup.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Cast
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Nat.Cast.Order.Ring
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Data.Int.Order.Basic
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Order.Interval.Set.Basic
import Mathlib.Tactic.Abel

/-!
# The suspension of a permutation

Third layer of `prop:reeb-turing-completeness-classical`. For a permutation `F` of a set `K` and an
ordered ring `R` of times, the suspension (mapping torus) is `K × R` with `(k, s + 1)` glued to
`(F k, s)`. Translation in the second coordinate is a flow. The slice `s = 0` is a cross-section
whose first-return map is `F`, with return time `1`.

* `Suspension.translate`: the flow, with `translate_zero` and `translate_add`.
* `Suspension.translate_one_section`, `Suspension.translate_section_mem_iff`: the return time to the
  section is `1`, and the return map is `F`.
* `Suspension.translate_ne_self`: the flow has no rest point.
* `Suspension.reaches_region_iff`: a forward orbit enters the region over `A` exactly when an
  iterate of `F` lands in `A`.

Only the ring and its order are used here. The topology of the suspension is in
`QOU.Transcendental.InformationTheory.SuspensionTopology`.
-/

open Function

namespace QOU.InformationTheory

variable {K : Type*}

variable (R : Type*)

/-- The space `K × R` that covers the suspension, tagged by `F`. -/
@[nolint unusedArguments]
def SuspensionCover (_F : Equiv.Perm K) : Type _ := K × R

variable {R}
namespace SuspensionCover
variable (F : Equiv.Perm K)

variable [Ring R]

instance : AddAction ℤ (SuspensionCover R F) where
  vadd n p := ((F ^ n) p.1, p.2 - n)
  zero_vadd p := by
    change ((F ^ (0 : ℤ)) p.1, p.2 - ((0 : ℤ) : R)) = p
    simp only [zpow_zero, Equiv.Perm.coe_one, id_eq, Int.cast_zero, sub_zero]
    rfl
  add_vadd m n p := by
    change ((F ^ (m + n)) p.1, p.2 - ((m + n : ℤ) : R)) =
      ((F ^ m) ((F ^ n) p.1), p.2 - n - m)
    rw [zpow_add]
    refine Prod.ext rfl ?_
    push_cast
    abel

/-- The action of `n` applies `F ^ n` and shifts time by `-n`. -/
theorem vadd_def (n : ℤ) (p : SuspensionCover R F) : n +ᵥ p = ((F ^ n) p.1, p.2 - (n : R)) := rfl

end SuspensionCover

variable [Ring R] (R)

/-- **The suspension** (mapping torus) of `F`. -/
def Suspension (F : Equiv.Perm K) : Type _ := AddAction.orbitRel.Quotient ℤ (SuspensionCover R F)

namespace Suspension
variable {R} (F : Equiv.Perm K)

/-- The point of the suspension over `(k, s)`. -/
def mk (k : K) (s : R) : Suspension R F :=
  Quotient.mk (AddAction.orbitRel ℤ (SuspensionCover R F)) ((k, s) : K × R)

variable {F}

/-- Two points are glued exactly when an integer shift relates them. -/
theorem mk_eq_mk {k k' : K} {s s' : R} :
    mk F k s = mk F k' s' ↔ ∃ n : ℤ, (F ^ n) k' = k ∧ s' - (n : R) = s := by
  refine Quotient.eq.trans (AddAction.orbitRel_apply.trans ?_)
  exact exists_congr fun n => Prod.ext_iff

/-- Every point is `mk F k s`. -/
theorem ind {P : Suspension R F → Prop} (h : ∀ k s, P (mk F k s)) (x : Suspension R F) : P x :=
  Quotient.ind (fun p => h p.1 p.2) x

/-- The gluing relation. -/
theorem mk_add_one (k : K) (s : R) : mk F k (s + 1) = mk F (F k) s :=
  (mk_eq_mk.2 ⟨1, by simp, by simp⟩).symm

/-- Translation by the time `t`. -/
def translate (t : R) : Suspension R F → Suspension R F :=
  Quotient.map (fun p : K × R => (p.1, p.2 + t)) (by
    rintro ⟨k, s⟩ ⟨k', s'⟩ h
    obtain ⟨n, h₁, h₂⟩ := mk_eq_mk.1 (Quotient.sound h : mk F k s = mk F k' s')
    refine Quotient.exact (mk_eq_mk.2 ⟨n, h₁, ?_⟩ : mk F k (s + t) = mk F k' (s' + t))
    rw [← h₂]; abel)

/-- Translation adds to the time coordinate. -/
@[simp] theorem translate_mk (t : R) (k : K) (s : R) :
    translate t (mk F k s) = mk F k (s + t) := rfl

/-- Time `0` is the identity. -/
theorem translate_zero (x : Suspension R F) : translate 0 x = x := by
  induction x using ind with | _ k s => simp

/-- Translations add. -/
theorem translate_add (s t : R) (x : Suspension R F) :
    translate (s + t) x = translate s (translate t x) := by
  induction x using ind with | _ k u => simp [add_assoc, add_comm s t]

/-- After time `1` the section returns to itself by `F`. -/
theorem translate_one_section (k : K) : translate (1 : R) (mk F k 0) = mk F (F k) 0 := by
  rw [translate_mk, mk_add_one]

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- The section embeds. -/
theorem section_injective : Injective fun k : K => mk F k (0 : R) := by
  intro k k' h
  obtain ⟨n, h₁, h₂⟩ := mk_eq_mk.1 h
  have : n = 0 := by simpa using h₂
  subst this
  exact h₁.symm

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- An orbit from the section meets the section exactly at integer times. -/
theorem translate_section_mem_iff (t : R) (k : K) :
    translate t (mk F k 0) ∈ Set.range (fun k => mk F k (0 : R)) ↔ ∃ n : ℤ, t = n := by
  rw [translate_mk, zero_add]
  constructor
  · rintro ⟨k', h⟩
    obtain ⟨n, -, h₂⟩ := mk_eq_mk.1 h
    exact ⟨n, sub_eq_zero.1 h₂⟩
  · rintro ⟨n, rfl⟩
    exact ⟨(F ^ n) k, mk_eq_mk.2 ⟨n, rfl, sub_self _⟩⟩

/-- The flow has no rest point: no positive time below `1` fixes any point. -/
theorem translate_ne_self {t : R} (h₀ : 0 < t) (h₁ : t < 1) (x : Suspension R F) : translate t x ≠ x := by
  induction x using ind with | _ k s
  intro h
  obtain ⟨n, -, h₂⟩ := mk_eq_mk.1 h
  have ht : t = ((-n : ℤ) : R) := by
    push_cast
    rw [sub_eq_add_neg] at h₂
    exact (add_left_cancel h₂).symm
  rw [ht] at h₀ h₁
  have a : (0 : ℤ) < -n := by exact_mod_cast h₀
  have b : -n < (1 : ℤ) := by exact_mod_cast h₁
  omega

/-- The part of the suspension strictly between two returns, over a subset `A` of the section. -/
def region (F : Equiv.Perm K) (A : Set K) : Set (Suspension R F) :=
  (fun p : K × R => mk F p.1 p.2) '' (A ×ˢ Set.Ioo 0 1)

/-- **Reachability for the flow is reachability for the return map.** -/
theorem reaches_region_iff [DenselyOrdered R] (A : Set K) (k : K) :
    (∃ t : R, 0 ≤ t ∧ translate t (mk F k 0) ∈ region F A) ↔ ∃ n : ℕ, F^[n] k ∈ A := by
  have hpow : ∀ (n : ℕ), (F ^ (n : ℤ)) k = F^[n] k := by
    intro n
    rw [zpow_natCast]
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ', iterate_succ_apply', ← ih]; rfl
  constructor
  · rintro ⟨t, ht, ⟨k', s⟩, ⟨hk, hs₀, hs₁⟩, h⟩
    rw [translate_mk, zero_add] at h
    obtain ⟨n, h₁, h₂⟩ := mk_eq_mk.1 h
    simp only at hk hs₀ hs₁ h₁ h₂
    have hn : (-1 : ℤ) < n := by
      have : ((-1 : ℤ) : R) < n := by
        push_cast
        rw [← h₂] at hs₁
        rw [neg_lt_iff_pos_add]
        exact lt_of_le_of_lt ht (sub_lt_iff_lt_add.1 hs₁ |>.trans_eq (add_comm _ _))
      exact_mod_cast this
    lift n to ℕ using (by omega)
    exact ⟨n, by rw [← hpow, h₁]; exact hk⟩
  · rintro ⟨n, hn⟩
    obtain ⟨u, hu₀, hu₁⟩ := exists_between (zero_lt_one' R)
    refine ⟨n + u, add_nonneg n.cast_nonneg hu₀.le, ⟨F^[n] k, u⟩, ⟨hn, hu₀, hu₁⟩, ?_⟩
    rw [translate_mk, zero_add]
    exact mk_eq_mk.2 ⟨n, hpow n, by simp⟩

end Suspension
end QOU.InformationTheory

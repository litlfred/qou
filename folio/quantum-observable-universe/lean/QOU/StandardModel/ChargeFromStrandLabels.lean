import QOU.BraidsAndKnots.PureBraidGenerators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.TypeTags.Hom

/-!
# The electric charge is read from the strand labels, not from the braid

A *charge reading* gives a value `F s x` in an abelian group `A` to a braid `x` whose strands
carry labels `s`. It is allowed to depend on the braid and on the labels together. One law is
asked of it (`Stacks`): when two braids that keep the labelling are stacked, the parts of the
charge due to the braids add up. The writhe, the linking numbers, and the crossing counts between
strands of given labels all satisfy this law.

* `hom_eq_writhe` : a homomorphism from the braid group to an abelian group is a multiple of the
  writhe.
* `nucleonWord_mem_commutator` : the nucleon word `(σ₀σ₁⁻¹)³` is a product of commutators of pure
  braids. So every homomorphism from the pure braid group to an abelian group kills it.
* `nucleon_reading` : hence `F s (σ₀σ₁⁻¹)³ = F s 1` for every reading and all labels. The braid
  contributes nothing to the charge of a nucleon.
* `uniform_reading` : on strands with equal labels, `F s x = F s 1 + w(x) • c`.
* `uniform_reading_eq_labels_of_crossing` : if a crossing of two equal strands does not change
  the reading, then `c = 0` and every word on equal labels has the charge of its labels. This is
  the case for the charge of `reeb-charge-circle`, the weight of the Reeb grading, when a crossing
  preserves that weight (an input, not proved here).
* `writhe_coefficient_eq_zero` : the paper's two candidates for the tau, `σ₀⁶σ₁⁻¹` (the ruled tau
  word) and `σ₀⁵σ₁σ₀` (a rotation of the other candidate `σ₀⁶σ₁`), have writhe `5` and `7`. If a
  reading gives both the same value and `A` has no `2`-torsion, then `c = 0`
  (`uniform_reading_eq_labels`). This is a second route, and its hypothesis is stronger.
* `nucleon_charges` : if uncrossed strands have the sum of the charges of their labels and `udd`
  is neutral, then with `e` the charge of `uud` one has `3 q(u) = 2e`, `3 q(d) = -e`, and a
  nucleon word with `a` up strands has charge `(a - 1) e`.

The unit `e` stays free. Neutrality of `udd` is a hypothesis. No measured value and no division
enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ChargeFromStrandLabels

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.PureBraid
open QOU.HeckeTemperleyLieb.BraidedStrandAction

variable {n : ℕ} {L A : Type*} [AddCommGroup A]

/-- The writhe of a braid. -/
def writhe (x : BraidGroup n) : ℤ := (exponentSum n x).toAdd

/-- A homomorphism from the braid group on at least two strands to an abelian group is a multiple
of the writhe. -/
theorem hom_eq_writhe (f : BraidGroup (n + 1) →* Multiplicative A) (x : BraidGroup (n + 1)) :
    (f x).toAdd = writhe x • (f (σ 0)).toAdd := by
  have step : ∀ (k : ℕ) (hk : k < n + 1), f (σ ⟨k, hk⟩) = f (σ 0) := by
    intro k
    induction k with
    | zero => intro _; rfl
    | succ k ih =>
      intro hk
      rw [← ih (by omega)]
      have h := (braidGens (n + 1)).braid k hk
      rw [gen_of_lt hk, gen_of_lt (show k < n + 1 by omega)] at h
      have h' := congrArg f h
      simp only [map_mul] at h'
      rw [mul_right_comm, mul_comm (f (σ ⟨k + 1, hk⟩)) (f (σ ⟨k, _⟩)), mul_assoc, mul_assoc] at h'
      have h2 := mul_left_cancel h'
      exact (mul_right_cancel h2).symm
  have key : f = (zpowersHom (Multiplicative A) (f (σ 0))).comp (exponentSum (n + 1)) := by
    apply PresentedGroup.ext
    intro i
    change f (σ i) = zpowersHom _ _ (exponentSum (n + 1) (σ i))
    rw [exponentSum_σ, step i i.2]
    simp
  conv_lhs => rw [key]
  simp [writhe, zpowersHom_apply]

/-! ## The nucleon word -/

/-- The nucleon word `V³ = (σ₀σ₁⁻¹)³`. -/
def nucleonWord : BraidGroup 2 := (σ 0 * (σ 1)⁻¹) ^ 3

theorem nucleonWord_pure : nucleonWord ∈ (braidPerm 2).ker := borromean_isPure

/-- Any two strands of the nucleon word have linking number zero. -/
theorem nucleonWord_linking (i d : ℕ) (h : i + d < 2) :
    linking 2 nucleonWord s(i, i + d + 1) = 0 := by
  have h0 : crossings 2 (σ 0) = cross 0 := crossings_gen (n := 2) (k := 0) (by omega)
  have h1 : crossings 2 (σ 1) = cross 1 := crossings_gen (n := 2) (k := 1) (by omega)
  have hc : (i = 0 ∧ d = 0) ∨ (i = 0 ∧ d = 1) ∨ (i = 1 ∧ d = 0) := by omega
  rw [linking, nucleonWord, map_pow, map_mul, map_inv, h0, h1]
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> decide

/-- The nucleon word is a product of commutators of pure braids. -/
theorem nucleonWord_mem_commutator :
    (⟨nucleonWord, nucleonWord_pure⟩ : (braidPerm 2).ker) ∈ commutator (braidPerm 2).ker :=
  (mem_commutator_iff _).mpr nucleonWord_linking

/-- Every homomorphism from the pure braid group to an abelian group kills the nucleon word. -/
theorem hom_nucleonWord (f : (braidPerm 2).ker →* Multiplicative A) :
    f ⟨nucleonWord, nucleonWord_pure⟩ = 1 :=
  MonoidHom.mem_ker.mp (Abelianization.commutator_subset_ker f nucleonWord_mem_commutator)

/-! ## Charge readings -/

/-- The braid `x` keeps the labelling `s`. -/
def Keeps (s : Fin (n + 1) → L) (x : BraidGroup n) : Prop := ∀ i, s (braidPerm n x i) = s i

/-- The braid parts of the charge add up when braids that keep the labelling are stacked. -/
def Stacks (F : (Fin (n + 1) → L) → BraidGroup n → A) : Prop :=
  ∀ s x y, Keeps s x → Keeps s y → F s (x * y) + F s 1 = F s x + F s y

theorem keeps_of_pure (s : Fin (n + 1) → L) {x : BraidGroup n} (hx : x ∈ (braidPerm n).ker) :
    Keeps s x := fun i => by rw [MonoidHom.mem_ker.mp hx]; rfl

/-- Readings with a braid part exist: the sum of the label charges plus a multiple of the
writhe. -/
theorem stacks_labels_add_writhe (q : L → A) (c : A) :
    Stacks (n := n) fun s x => (∑ i, q (s i)) + writhe x • c := by
  intro s x y _ _
  simp only [writhe, map_mul, map_one, toAdd_mul, toAdd_one, add_smul, zero_smul]
  abel

/-- **The braid contributes nothing to the charge of a nucleon.** -/
theorem nucleon_reading {F : (Fin 3 → L) → BraidGroup 2 → A} (hF : Stacks F) (s : Fin 3 → L) :
    F s nucleonWord = F s 1 := by
  let f : (braidPerm 2).ker →* Multiplicative A :=
    MonoidHom.mk' (fun x => Multiplicative.ofAdd (F s x - F s 1)) fun x y => by
      change Multiplicative.ofAdd (F s (x * y : BraidGroup 2) - F s 1)
        = Multiplicative.ofAdd (F s x - F s 1 + (F s y - F s 1))
      congr 1
      have := hF s x y (keeps_of_pure s x.2) (keeps_of_pure s y.2)
      rw [eq_sub_of_add_eq this]
      abel
  have h : F s nucleonWord - F s 1 = 0 := congrArg Multiplicative.toAdd (hom_nucleonWord f)
  exact sub_eq_zero.mp h

/-- On strands with equal labels the braid part is a multiple of the writhe. -/
theorem uniform_reading {F : (Fin (n + 2) → L) → BraidGroup (n + 1) → A} (hF : Stacks F) (l : L)
    (x : BraidGroup (n + 1)) :
    F (fun _ => l) x
      = F (fun _ => l) 1 + writhe x • (F (fun _ => l) (σ 0) - F (fun _ => l) 1) := by
  let f : BraidGroup (n + 1) →* Multiplicative A :=
    MonoidHom.mk' (fun x => Multiplicative.ofAdd (F (fun _ => l) x - F (fun _ => l) 1))
      fun x y => by
        change Multiplicative.ofAdd (F (fun _ => l) (x * y) - F (fun _ => l) 1)
          = Multiplicative.ofAdd (F (fun _ => l) x - F (fun _ => l) 1
            + (F (fun _ => l) y - F (fun _ => l) 1))
        congr 1
        rw [eq_sub_of_add_eq (hF (fun _ => l) x y (fun _ => rfl) fun _ => rfl)]
        abel
  have h : F (fun _ => l) x - F (fun _ => l) 1
      = writhe x • (F (fun _ => l) (σ 0) - F (fun _ => l) 1) := hom_eq_writhe f x
  rw [← h]; abel

/-- The paper's two candidates for the tau: `σ₀⁶σ₁⁻¹`, the ruled tau word, and `σ₀⁵σ₁σ₀`, a
rotation of the other candidate `σ₀⁶σ₁`. -/
def tauWord₁ : BraidGroup 2 := σ 0 ^ 6 * (σ 1)⁻¹

@[inherit_doc tauWord₁] def tauWord₂ : BraidGroup 2 := σ 0 ^ 5 * σ 1 * σ 0

theorem writhe_tauWord₁ : writhe tauWord₁ = 5 := by
  simp only [writhe, tauWord₁, map_mul, map_pow, map_inv, exponentSum_σ]; rfl

theorem writhe_tauWord₂ : writhe tauWord₂ = 7 := by
  simp only [writhe, tauWord₂, map_mul, map_pow, exponentSum_σ]; rfl

/-- **The writhe has coefficient zero** as soon as the two tau candidates have one charge. -/
theorem writhe_coefficient_eq_zero (h2 : ∀ a : A, (2 : ℤ) • a = 0 → a = 0)
    {F : (Fin 3 → L) → BraidGroup 2 → A} (hF : Stacks F) (l : L)
    (htau : F (fun _ => l) tauWord₁ = F (fun _ => l) tauWord₂) :
    F (fun _ => l) (σ 0) - F (fun _ => l) 1 = 0 := by
  rw [uniform_reading hF, uniform_reading hF l tauWord₂, writhe_tauWord₁, writhe_tauWord₂] at htau
  refine h2 _ ?_
  have h := add_left_cancel htau
  rw [show (7 : ℤ) = 5 + 2 by norm_num, add_smul] at h
  exact left_eq_add.mp h

/-- **A reading that a crossing does not change is the charge of the labels.** On equal labels,
if one crossing leaves the reading unchanged, so does every braid. -/
theorem uniform_reading_eq_labels_of_crossing
    {F : (Fin (n + 2) → L) → BraidGroup (n + 1) → A} (hF : Stacks F) (l : L)
    (h0 : F (fun _ => l) (σ 0) = F (fun _ => l) 1) (x : BraidGroup (n + 1)) :
    F (fun _ => l) x = F (fun _ => l) 1 := by
  rw [uniform_reading hF, h0, sub_self, smul_zero, add_zero]

/-- Then every word on equal labels has the charge of its labels. -/
theorem uniform_reading_eq_labels (h2 : ∀ a : A, (2 : ℤ) • a = 0 → a = 0)
    {F : (Fin 3 → L) → BraidGroup 2 → A} (hF : Stacks F) (l : L)
    (htau : F (fun _ => l) tauWord₁ = F (fun _ => l) tauWord₂) (x : BraidGroup 2) :
    F (fun _ => l) x = F (fun _ => l) 1 := by
  rw [uniform_reading hF, writhe_coefficient_eq_zero h2 hF l htau, smul_zero, add_zero]

/-- The labels of the proton, `true` for an up strand: two up strands and one down strand. -/
def uud : Fin 3 → Bool := fun i => decide (i ≠ 2)

/-- The labels of the neutron: one up strand and two down strands. -/
def udd : Fin 3 → Bool := fun i => decide (i = 0)

theorem sum_uud (q : Bool → A) : ∑ i, q (uud i) = q true + q true + q false := by
  rw [Fin.sum_univ_three]; rfl

theorem sum_udd (q : Bool → A) : ∑ i, q (udd i) = q true + q false + q false := by
  rw [Fin.sum_univ_three]; rfl

/-- **The nucleon charges.** Let uncrossed strands have the sum of the charges of their labels,
and let `udd` be neutral. With `e` the charge of `uud`, three up charges are `2e`, three down
charges are `-e`, and a nucleon word with `a` up strands has charge `(a - 1) e`. -/
theorem nucleon_charges {F : (Fin 3 → Bool) → BraidGroup 2 → A} (hF : Stacks F) (q : Bool → A)
    (hq : ∀ s, F s 1 = ∑ i, q (s i)) (hn : F udd nucleonWord = 0) :
    (3 : ℤ) • q true = (2 : ℤ) • F uud nucleonWord ∧
    (3 : ℤ) • q false = -F uud nucleonWord ∧
    ∀ s, F s nucleonWord
      = (((Finset.univ.filter fun i => s i = true).card : ℤ) - 1)
        • F uud nucleonWord := by
  have hu : q true = -((2 : ℤ) • q false) := by
    rw [nucleon_reading hF, hq, sum_udd] at hn
    rw [add_assoc, ← two_zsmul] at hn
    exact eq_neg_of_add_eq_zero_left hn
  have hp : F uud nucleonWord = -((3 : ℤ) • q false) := by
    rw [nucleon_reading hF, hq, sum_uud, hu]
    abel
  refine ⟨?_, ?_, fun s => ?_⟩
  · rw [hp, hu]; module
  · rw [hp, neg_neg]
  · have hs : ∀ b, q b = (if b = true then -((3 : ℤ) • q false) else 0) + q false := by
      rintro (_ | _)
      · simp
      · rw [if_pos rfl, hu]; module
    rw [hp, nucleon_reading hF, hq, Finset.sum_congr rfl fun i _ => hs (s i),
      Finset.sum_add_distrib, ← Finset.sum_filter, Finset.sum_const, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin]
    module

end QOU.StandardModel.ChargeFromStrandLabels

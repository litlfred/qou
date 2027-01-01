/-
The Coxeter-length filtration on a group algebra (bean qou-skf0).

Groundwork for `prf:curvature-rank-gb-stratification-sketch` and
`prf:unified-curvature-rank-mass-formula-sketch`. Those sketches need a
filtration on the Hecke algebra; the audit
(docs/audits/2026-12-19-conjecture-sketch-narrowing.md) records that the
ideal-power reading of `J^•` vanishes above degree 0, and names the Coxeter
length filtration on the `T_w` basis as a candidate. This file defines that
filtration on the group algebra `R[W]` of any Coxeter system, the `q = 1`
specialisation of the Hecke algebra on the same basis, and proves it is an
exhaustive multiplicative filtration.

Adopting it as the filtration of the sketches is an owner decision; nothing
here asserts that it is the right one.
-/
import Mathlib.GroupTheory.Coxeter.Length
import Mathlib.Algebra.MonoidAlgebra.Support
import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Tactic.Abel

namespace QOU.MassTheory.CoxeterLengthFiltration

open MonoidAlgebra

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable (R : Type*) [CommRing R]

/-- `F_k`: the elements of `R[W]` supported on group elements of length at most `k`, as a set; `zero_mem`,
`add_mem` and `smul_mem` below show it is closed under the `R`-linear operations. -/
def lengthFiltration (k : ℕ) : Set (MonoidAlgebra R W) :=
  {f | ∀ w ∈ f.coeff.support, cs.length w ≤ k}

variable {cs R}

theorem mem_lengthFiltration {k : ℕ} {f : MonoidAlgebra R W} :
    f ∈ lengthFiltration cs R k ↔ ∀ w ∈ f.coeff.support, cs.length w ≤ k := Iff.rfl

theorem zero_mem_lengthFiltration (k : ℕ) : (0 : MonoidAlgebra R W) ∈ lengthFiltration cs R k := by
  intro w hw; simp at hw

/-- Membership by vanishing: `f ∈ F_k` exactly when `f` vanishes on every element of length `> k`. -/
theorem mem_lengthFiltration_iff_vanish {k : ℕ} {f : MonoidAlgebra R W} :
    f ∈ lengthFiltration cs R k ↔ ∀ w, k < cs.length w → f.coeff w = 0 := by
  constructor
  · intro hf w hw
    exact Finsupp.notMem_support_iff.mp fun h => absurd (hf w h) (by omega)
  · intro hf w hw
    rcases Nat.lt_or_ge k (cs.length w) with h | h
    · exact absurd (hf w h) (Finsupp.mem_support_iff.mp hw)
    · exact h

theorem add_mem_lengthFiltration {k : ℕ} {f g : MonoidAlgebra R W}
    (hf : f ∈ lengthFiltration cs R k) (hg : g ∈ lengthFiltration cs R k) :
    f + g ∈ lengthFiltration cs R k := by
  rw [mem_lengthFiltration_iff_vanish] at hf hg ⊢
  intro w hw
  rw [MonoidAlgebra.coeff_add, Finsupp.add_apply, hf w hw, hg w hw, add_zero]

theorem smul_mem_lengthFiltration {k : ℕ} (r : R) {f : MonoidAlgebra R W}
    (hf : f ∈ lengthFiltration cs R k) : r • f ∈ lengthFiltration cs R k :=
  fun w hw => hf w (Finsupp.support_smul hw)

theorem lengthFiltration_mono {j k : ℕ} (h : j ≤ k) :
    lengthFiltration cs R j ⊆ lengthFiltration cs R k :=
  fun _ hf w hw => le_trans (hf w hw) h

theorem single_mem_lengthFiltration (w : W) (r : R) :
    single w r ∈ lengthFiltration cs R (cs.length w) := by
  rw [mem_lengthFiltration]
  intro v hv
  rw [Finset.mem_singleton.mp (Finsupp.support_single_subset hv)]

theorem one_mem_lengthFiltration_zero : (1 : MonoidAlgebra R W) ∈ lengthFiltration cs R 0 := by
  have := single_mem_lengthFiltration (cs := cs) (1 : W) (1 : R)
  simpa [MonoidAlgebra.one_def] using this

/-- Multiplicativity: `F_a · F_b ⊆ F_(a+b)`, from `ℓ(vw) ≤ ℓ(v) + ℓ(w)`. -/
theorem mul_mem_lengthFiltration {a b : ℕ} {f g : MonoidAlgebra R W}
    (hf : f ∈ lengthFiltration cs R a) (hg : g ∈ lengthFiltration cs R b) :
    f * g ∈ lengthFiltration cs R (a + b) := by
  rw [MonoidAlgebra.mul_def]
  refine Finset.sum_induction _ (· ∈ lengthFiltration cs R (a + b))
    (fun _ _ => add_mem_lengthFiltration) (zero_mem_lengthFiltration _) fun u hu => ?_
  refine Finset.sum_induction _ (· ∈ lengthFiltration cs R (a + b))
    (fun _ _ => add_mem_lengthFiltration) (zero_mem_lengthFiltration _) fun v hv => ?_
  exact lengthFiltration_mono
    (le_trans (cs.length_mul_le u v) (add_le_add (hf u hu) (hg v hv)))
    (single_mem_lengthFiltration (u * v) (f.coeff u * g.coeff v))

/-- Exhaustive: every element lies in some `F_k`. -/
theorem exists_mem_lengthFiltration (f : MonoidAlgebra R W) :
    ∃ k, f ∈ lengthFiltration cs R k := by
  refine ⟨f.coeff.support.sup cs.length, ?_⟩
  rw [mem_lengthFiltration]
  intro w hw
  exact Finset.le_sup (f := cs.length) hw

theorem iSup_lengthFiltration : ⋃ k, lengthFiltration cs R k = Set.univ :=
  Set.eq_univ_of_forall fun f => Set.mem_iUnion.mpr (exists_mem_lengthFiltration (cs := cs) f)

/-- `F_0` is the line spanned by the identity: only `w = 1` has length `0`. -/
theorem mem_lengthFiltration_zero {f : MonoidAlgebra R W} :
    f ∈ lengthFiltration cs R 0 ↔ ∀ w ∈ f.coeff.support, w = 1 := by
  rw [mem_lengthFiltration]
  simp [cs.length_eq_zero_iff]

variable (cs R) in
/-- The length-`k` stratum: elements supported on group elements of length exactly `k`, as a set closed under
the `R`-linear operations (`zero_mem_lengthStratum`, `add_mem_lengthStratum`, `smul_mem_lengthStratum`). -/
def lengthStratum (k : ℕ) : Set (MonoidAlgebra R W) :=
  {f | ∀ w ∈ f.coeff.support, cs.length w = k}

theorem mem_lengthStratum {k : ℕ} {f : MonoidAlgebra R W} :
    f ∈ lengthStratum cs R k ↔ ∀ w ∈ f.coeff.support, cs.length w = k := Iff.rfl

theorem zero_mem_lengthStratum (k : ℕ) : (0 : MonoidAlgebra R W) ∈ lengthStratum cs R k := by
  intro w hw; simp at hw

theorem add_mem_lengthStratum {k : ℕ} {f g : MonoidAlgebra R W}
    (hf : f ∈ lengthStratum cs R k) (hg : g ∈ lengthStratum cs R k) :
    f + g ∈ lengthStratum cs R k := by
  intro w hw
  by_cases h : cs.length w = k
  · exact h
  · have hf0 : f.coeff w = 0 := Finsupp.notMem_support_iff.mp fun hm => h (hf w hm)
    have hg0 : g.coeff w = 0 := Finsupp.notMem_support_iff.mp fun hm => h (hg w hm)
    exact absurd (by rw [MonoidAlgebra.coeff_add, Finsupp.add_apply, hf0, hg0, add_zero]) (Finsupp.mem_support_iff.mp hw)

theorem smul_mem_lengthStratum {k : ℕ} (r : R) {f : MonoidAlgebra R W}
    (hf : f ∈ lengthStratum cs R k) : r • f ∈ lengthStratum cs R k :=
  fun w hw => hf w (Finsupp.support_smul hw)

/-- **The graded pieces are the length strata.** `F_(k+1) = F_k ⊕ S_(k+1)`: the
filtration grows at step `k + 1` by exactly the span of the basis elements of
length `k + 1` (every element of `F_(k+1)` is a sum of one in `F_k` and one in
`S_(k+1)`, and every such sum lies in `F_(k+1)`), and the two summands meet only in
`0` (`disjoint_lengthFiltration_stratum`). This is the statement of
`curvature-rank-gb-stratification` with `J^•` read as the length filtration,
at `q = 1`. -/
theorem lengthFiltration_succ (k : ℕ) (f : MonoidAlgebra R W) :
    f ∈ lengthFiltration cs R (k + 1) ↔
      ∃ g ∈ lengthFiltration cs R k, ∃ h ∈ lengthStratum cs R (k + 1), f = g + h := by
  constructor
  · intro hf
    refine ⟨MonoidAlgebra.ofCoeff (f.coeff.filter (fun w => cs.length w ≤ k)), ?_,
      MonoidAlgebra.ofCoeff (f.coeff.filter (fun w => ¬ cs.length w ≤ k)), ?_, ?_⟩
    · intro w hw
      rw [MonoidAlgebra.coeff_ofCoeff, Finsupp.support_filter, Finset.mem_filter] at hw
      exact hw.2
    · intro w hw
      rw [MonoidAlgebra.coeff_ofCoeff, Finsupp.support_filter, Finset.mem_filter] at hw
      have := hf w hw.1
      omega
    · rw [← MonoidAlgebra.ofCoeff_add, Finsupp.filter_add_filter_not, MonoidAlgebra.ofCoeff_coeff]
  · rintro ⟨g, hg, h, hh, rfl⟩
    exact add_mem_lengthFiltration (lengthFiltration_mono (Nat.le_succ k) hg)
      fun w hw => le_of_eq (hh w hw)

/-- The filtration step and the next stratum meet only in `0`. -/
theorem disjoint_lengthFiltration_stratum (k : ℕ) {f : MonoidAlgebra R W}
    (h1 : f ∈ lengthFiltration cs R k) (h2 : f ∈ lengthStratum cs R (k + 1)) : f = 0 := by
  ext w
  by_contra hw
  have hmem : w ∈ f.coeff.support := Finsupp.mem_support_iff.mpr (by simpa using hw)
  have a := h1 w hmem
  have b := h2 w hmem
  omega

/-- Each length stratum is nonzero as soon as some element has that length; in
particular the filtration does not collapse above degree `0`, unlike the
ideal-power reading. -/
theorem single_mem_lengthStratum (w : W) (r : R) :
    single w r ∈ lengthStratum cs R (cs.length w) := by
  intro v hv
  rw [Finset.mem_singleton.mp (Finsupp.support_single_subset hv)]

section RankOne

/-! Ring-first, with no fraction: the idempotents `(1 ± s)/2` are named by their defining equation
`2 • e = 1 ± s` (`IsReflIdem`), and `2` is asked only to be a non-zero-divisor of `R`. Over a field with `2 ≠ 0`
the element `2⁻¹ • (1 ± s)` satisfies the equation, so these statements contain the field ones. -/

/-- `e` is the idempotent `(1 + ε s)/2`, stated without dividing: `2 • e = 1 + ε s`. -/
def IsReflIdem (s : W) (ε : R) (e : MonoidAlgebra R W) : Prop :=
  (2 : R) • e = 1 + single s ε

/-- The unnormalised element `1 + ε s` squares to twice itself when `s² = 1` and `ε² = 1`. -/
theorem one_add_single_mul_self (s : W) (hs : s * s = 1) (ε : R) (hε : ε * ε = 1) :
    ((1 : MonoidAlgebra R W) + single s ε) * (1 + single s ε) = (2 : R) • (1 + single s ε) := by
  have hx : (single s ε : MonoidAlgebra R W) * single s ε = 1 := by
    rw [MonoidAlgebra.single_mul_single, hs, hε, MonoidAlgebra.one_def]
  rw [add_mul, mul_add, mul_add, hx, two_smul]
  simp only [one_mul, mul_one]
  abel

omit [Group W] in
/-- Multiplication by `2` is injective on `R[W]` when it is injective on `R`. -/
theorem two_smul_injective [Monoid W] (h2 : IsSMulRegular R (2 : R)) {f g : MonoidAlgebra R W}
    (h : (2 : R) • f = (2 : R) • g) : f = g := by
  ext w
  exact h2 (by simpa using congrArg (fun F : MonoidAlgebra R W => F.coeff w) h)

/-- `(1 ± s)/2` is idempotent when `s² = 1`, `ε² = 1` and `2` is a non-zero-divisor. -/
theorem reflIdem_mul_self (s : W) (hs : s * s = 1) (ε : R) (hε : ε * ε = 1)
    (h2 : IsSMulRegular R (2 : R)) {e : MonoidAlgebra R W} (he : IsReflIdem s ε e) : e * e = e := by
  apply two_smul_injective h2
  apply two_smul_injective h2
  have : ((2 : R) • e) * ((2 : R) • e) = (2 : R) • (2 : R) • (e * e) := by
    rw [smul_mul_smul_comm, smul_smul]
  rw [← this, he, one_add_single_mul_self s hs ε hε, ← he]

/-- **Depth does not separate the two blocks in rank one.** For a simple
reflection, both central idempotents `(1 + s)/2` and `(1 − s)/2` of `R[⟨s⟩]`
have length-filtration depth exactly `1`: they lie in `F_1` and not in `F_0`.
So "the depth of `e_λ`", read through the length filtration, is not an
injective label of the blocks. -/
theorem reflIdem_depth (i : B) (ε : R) (hε : ε ≠ 0) (h2 : IsSMulRegular R (2 : R))
    {e : MonoidAlgebra R W} (he : IsReflIdem (cs.simple i) ε e) :
    e ∈ lengthFiltration cs R 1 ∧ e ∉ lengthFiltration cs R 0 := by
  have hs1 : cs.length (cs.simple i) = 1 := cs.length_simple i
  have hne : cs.simple i ≠ (1 : W) := fun h => by
    have := cs.length_simple i
    rw [h, cs.length_one] at this
    exact absurd this (by decide)
  have hx : (1 : MonoidAlgebra R W) + single (cs.simple i) ε ∈ lengthFiltration cs R 1 := by
    apply add_mem_lengthFiltration
    · exact lengthFiltration_mono (Nat.zero_le 1) one_mem_lengthFiltration_zero
    · have := single_mem_lengthFiltration (cs := cs) (cs.simple i) ε
      rwa [hs1] at this
  have hsupp : ∀ w, e.coeff w ≠ 0 → ((2 : R) • e).coeff w ≠ 0 := by
    intro w hw h
    apply hw
    apply h2
    simpa using h
  constructor
  · rw [mem_lengthFiltration] at hx ⊢
    intro w hw
    apply hx w
    rw [← he, Finsupp.mem_support_iff]
    exact hsupp w (Finsupp.mem_support_iff.mp hw)
  · intro h
    rw [mem_lengthFiltration] at h
    have hcoef : ((2 : R) • e).coeff (cs.simple i) = ε := by
      rw [he, MonoidAlgebra.one_def, MonoidAlgebra.coeff_add, MonoidAlgebra.coeff_single,
        MonoidAlgebra.coeff_single, Finsupp.add_apply, Finsupp.single_eq_of_ne hne,
        Finsupp.single_eq_same, zero_add]
    have hmem : cs.simple i ∈ e.coeff.support := by
      rw [Finsupp.mem_support_iff]
      intro h0
      apply hε
      rw [← hcoef, MonoidAlgebra.coeff_smul_apply, h0, smul_zero]
    have := h _ hmem
    omega

end RankOne

end QOU.MassTheory.CoxeterLengthFiltration

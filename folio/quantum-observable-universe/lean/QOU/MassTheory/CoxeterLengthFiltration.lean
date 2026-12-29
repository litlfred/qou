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

/-- `F_k`: the elements of `R[W]` supported on group elements of length at most `k`. -/
noncomputable def lengthFiltration (k : ℕ) : Submodule R (MonoidAlgebra R W) :=
  (Finsupp.supported R R {w | cs.length w ≤ k}).comap (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

variable {cs R}

theorem mem_lengthFiltration {k : ℕ} {f : MonoidAlgebra R W} :
    f ∈ lengthFiltration cs R k ↔ ∀ w ∈ f.coeff.support, cs.length w ≤ k := by
  rw [lengthFiltration, Submodule.mem_comap]
  change f.coeff ∈ _ ↔ _
  rw [Finsupp.mem_supported]
  exact ⟨fun h w hw => h (Finset.mem_coe.mpr hw), fun h w hw => h w (Finset.mem_coe.mp hw)⟩

theorem lengthFiltration_mono {j k : ℕ} (h : j ≤ k) :
    lengthFiltration cs R j ≤ lengthFiltration cs R k :=
  Submodule.comap_mono (Finsupp.supported_mono fun _ hw => le_trans hw h)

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
  rw [mem_lengthFiltration] at hf hg
  rw [MonoidAlgebra.mul_def]
  refine Submodule.sum_mem _ fun u hu => Submodule.sum_mem _ fun v hv => ?_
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

theorem iSup_lengthFiltration : ⨆ k, lengthFiltration cs R k = ⊤ := by
  refine eq_top_iff.mpr fun f _ => ?_
  obtain ⟨k, hk⟩ := exists_mem_lengthFiltration (cs := cs) f
  exact Submodule.mem_iSup_of_mem k hk

/-- `F_0` is the line spanned by the identity: only `w = 1` has length `0`. -/
theorem mem_lengthFiltration_zero {f : MonoidAlgebra R W} :
    f ∈ lengthFiltration cs R 0 ↔ ∀ w ∈ f.coeff.support, w = 1 := by
  rw [mem_lengthFiltration]
  simp [cs.length_eq_zero_iff]

variable (cs R) in
/-- The length-`k` stratum: elements supported on group elements of length exactly `k`. -/
noncomputable def lengthStratum (k : ℕ) : Submodule R (MonoidAlgebra R W) :=
  (Finsupp.supported R R {w | cs.length w = k}).comap (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

/-- **The graded pieces are the length strata.** `F_(k+1) = F_k ⊕ S_(k+1)`: the
filtration grows at step `k + 1` by exactly the span of the basis elements of
length `k + 1`, and the two summands meet only in `0`. This is the statement of
`curvature-rank-gb-stratification` with `J^•` read as the length filtration,
at `q = 1`. -/
theorem lengthFiltration_succ (k : ℕ) :
    lengthFiltration cs R (k + 1) = lengthFiltration cs R k ⊔ lengthStratum cs R (k + 1) := by
  simp only [lengthFiltration, lengthStratum, LinearEquiv.coe_toLinearMap,
    Submodule.comap_equiv_eq_map_symm, ← Submodule.map_sup, ← Finsupp.supported_union]
  congr 2
  ext w
  simp only [Set.mem_setOf_eq, Set.mem_union]
  omega

theorem disjoint_lengthFiltration_stratum (k : ℕ) :
    Disjoint (lengthFiltration cs R k) (lengthStratum cs R (k + 1)) := by
  simp only [lengthFiltration, lengthStratum, LinearEquiv.coe_toLinearMap,
    Submodule.comap_equiv_eq_map_symm]
  refine Submodule.disjoint_map (LinearEquiv.injective _) ?_
  apply Finsupp.disjoint_supported_supported
  rw [Set.disjoint_left]
  intro w h1 h2
  simp only [Set.mem_setOf_eq] at h1 h2
  omega

/-- Each length stratum is nonzero as soon as some element has that length; in
particular the filtration does not collapse above degree `0`, unlike the
ideal-power reading. -/
theorem single_mem_lengthStratum (w : W) (r : R) :
    single w r ∈ lengthStratum cs R (cs.length w) := by
  rw [lengthStratum, Submodule.mem_comap]
  change Finsupp.single w r ∈ _
  rw [Finsupp.mem_supported]
  intro v hv
  rw [Finset.mem_coe] at hv
  rw [Finset.mem_singleton.mp (Finsupp.support_single_subset hv)]
  rfl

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
    apply Submodule.add_mem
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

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
  classical
  rw [mem_lengthFiltration] at hf hg ⊢
  intro w hw
  obtain ⟨u, hu, v, hv, rfl⟩ := Finset.mem_mul.mp (MonoidAlgebra.support_coeff_mul_subset f g hw)
  exact le_trans (cs.length_mul_le u v) (add_le_add (hf u hu) (hg v hv))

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

variable {K : Type*} [Field K]

/-- The two idempotents `(1 ± s)/2` of a simple reflection `s`. -/
noncomputable def reflIdem (s : W) (ε : K) : MonoidAlgebra K W :=
  (2 : K)⁻¹ • (1 + single s ε)

/-- `(1 ± s)/2` is idempotent when `s² = 1`, `ε² = 1` and `2 ≠ 0`. -/
theorem reflIdem_mul_self (s : W) (hs : s * s = 1) (ε : K) (hε : ε * ε = 1)
    (h2 : (2 : K) ≠ 0) : reflIdem s ε * reflIdem s ε = reflIdem s ε := by
  have hx : (single s ε : MonoidAlgebra K W) * single s ε = 1 := by
    rw [MonoidAlgebra.single_mul_single, hs, hε, MonoidAlgebra.one_def]
  have hsq : ((1 : MonoidAlgebra K W) + single s ε) * (1 + single s ε) =
      (2 : K) • (1 + single s ε) := by
    rw [add_mul, mul_add, mul_add, hx, two_smul]
    simp only [one_mul, mul_one]
    abel
  rw [reflIdem, smul_mul_smul_comm, hsq, smul_smul, mul_assoc,
    inv_mul_cancel₀ h2, mul_one]

/-- **Depth does not separate the two blocks in rank one.** For a simple
reflection, both central idempotents `(1 + s)/2` and `(1 − s)/2` of `K[⟨s⟩]`
have length-filtration depth exactly `1`: they lie in `F_1` and not in `F_0`.
So "the depth of `e_λ`", read through the length filtration, is not an
injective label of the blocks. -/
theorem reflIdem_depth (i : B) (ε : K) (hε : ε ≠ 0) (h2 : (2 : K) ≠ 0) :
    reflIdem (cs.simple i) ε ∈ lengthFiltration cs K 1 ∧
      reflIdem (cs.simple i) ε ∉ lengthFiltration cs K 0 := by
  have hs1 : cs.length (cs.simple i) = 1 := cs.length_simple i
  have hne : cs.simple i ≠ (1 : W) := fun h => by
    have := cs.length_simple i
    rw [h, cs.length_one] at this
    exact absurd this (by decide)
  constructor
  · apply Submodule.smul_mem
    apply Submodule.add_mem
    · exact lengthFiltration_mono (Nat.zero_le 1) one_mem_lengthFiltration_zero
    · have := single_mem_lengthFiltration (cs := cs) (cs.simple i) ε
      rwa [hs1] at this
  · intro h
    rw [mem_lengthFiltration] at h
    have hcoef : (reflIdem (cs.simple i) ε : MonoidAlgebra K W).coeff (cs.simple i) =
        (2 : K)⁻¹ * ε := by
      unfold reflIdem
      rw [MonoidAlgebra.one_def]
      change ((2 : K)⁻¹ • (Finsupp.single (1 : W) (1 : K) + Finsupp.single (cs.simple i) ε) :
        W →₀ K) (cs.simple i) = (2 : K)⁻¹ * ε
      rw [Finsupp.smul_apply, Finsupp.add_apply, Finsupp.single_eq_of_ne hne,
        Finsupp.single_eq_same, zero_add, smul_eq_mul]
    have hmem : cs.simple i ∈ (reflIdem (cs.simple i) ε).coeff.support := by
      rw [Finsupp.mem_support_iff, hcoef]
      exact mul_ne_zero (inv_ne_zero h2) hε
    have := h _ hmem
    omega

end RankOne

end QOU.MassTheory.CoxeterLengthFiltration

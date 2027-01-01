import QOU.Core.BorromeanComplement.Gluing
import QOU.Core.BorromeanGluing

/-!
# The two octahedra of the Borromean complement in hyperbolic space

`octGluing` glues eight tetrahedra to the complement of the Borromean rings. Here they are placed in hyperbolic space over the Gaussian
integers. The first octahedron has the ideal vertices `∞, 0, i, 1, -i, -1`, and the second is its translate by `1 + i`. The
pairings of the faces are words in the three meridians `A`, `B`, `C` of `QOU.Core.BorromeanGluing`, so the pairing group is the image of
the Borromean group.

The tetrahedron `i` is the image under `octPlace i` of the tetrahedron `∞, 0, d, i d` with `d = octSide i`, so all shapes are `i`.
The file checks the hypotheses of Poincaré's polyhedron theorem that are not archimedean:

* `octFace`: a pairing carries the vertices of a face to those of the partner, with units that satisfy the condition at the cusps;
* `octCycle`, `octHol`: the edge cycles close, with weight `8` and trivial holonomy;
* `octPairGroup`: the pairings generate the image of the Borromean group.

The gluing `bGluing` of the same group has other octahedra; the two gluings are not isomorphic.

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.4.
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyKnotGroups QOU.Core.BorromeanGluing

/-- The pairings of the faces, as words in three elements `a, b, c` of a group. -/
def octWord {H : Type*} [Group H] (a b c : H) : Fin 8 → Fin 4 → H :=
  ![![1, a, 1, 1], ![c⁻¹ * a, c⁻¹, 1, 1], ![a * b, b, 1, 1], ![b * c⁻¹, a * b * a⁻¹ * c⁻¹ * a, 1, 1],
    ![a⁻¹, b⁻¹ * a⁻¹, 1, 1], ![b⁻¹, 1, 1, 1], ![a⁻¹ * c * a * b⁻¹ * a⁻¹, a⁻¹ * c, 1, 1], ![c, c * b⁻¹, 1, 1]]

/-- The pairings of the faces in `SL(2, ℤ[i])`. -/
def octPair : Fin 8 → Fin 4 → SLGauss := octWord bA bB bC

/-- The half turn `x ↦ -1 / x`. -/
def halfTurn : SLGauss := (rX * rY 1 * rX)⁻¹

/-- The placement of a tetrahedron. -/
def octPlace : Fin 8 → SLGauss :=
  ![halfTurn, 1, 1, halfTurn, bT ⟨1, 1⟩ * halfTurn, bT ⟨1, 1⟩, bT ⟨1, 1⟩, bT ⟨1, 1⟩ * halfTurn]

/-- The third vertex of a tetrahedron before the placement; the fourth is `i` times this. -/
def octSide : Fin 8 → GaussianInt := ![⟨0, 1⟩, ⟨0, 1⟩, ⟨0, -1⟩, ⟨0, -1⟩, ⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩]

/-- The vertices `∞, 0, d, i d`. -/
def cornerVec {R : Type*} [Ring R] (j d : R) : Fin 4 → Fin 2 → R := ![![1, 0], ![0, 1], ![d, 1], ![j * d, 1]]

/-- The ideal vertices of the tetrahedra. -/
def octVertex (i : Fin 8) (m : Fin 4) : Fin 2 → GaussianInt := (octPlace i).1.mulVec (cornerVec ⟨0, 1⟩ (octSide i) m)

/-- A sign for each ideal vertex, for the condition at the cusps. -/
def octSign : Fin 8 → Fin 4 → GaussianInt := 
  ![![1, -1, 1, 1], ![-1, 1, -1, 1], ![-1, 1, 1, 1], ![1, -1, -1, 1], ![1, -1, -1, 1], ![-1, 1, -1, 1], ![-1, 1, -1, -1], ![1, -1, -1, -1]]

/-- The dihedral angles in units of `π / 4`. -/
def octWeight (x : Fin 8 × Fin 3) : ℤ := ![2, 1, 1] x.2

/-- One flag from each edge cycle. -/
def octReps : Fin 16 → Flag 8 := 
  ![(0, 0, 1), (0, 0, 2), (0, 0, 3), (0, 1, 0), (0, 1, 2), (0, 1, 3), (0, 2, 0), (0, 2, 1), (0, 2, 3),
    (0, 3, 2), (1, 0, 1), (1, 1, 0), (2, 0, 3), (2, 1, 3), (4, 2, 3), (4, 3, 2)]

/-- The length of each edge cycle. -/
def octPeriod : Fin 16 → ℕ := ![4, 8, 8, 4, 8, 8, 8, 8, 4, 4, 4, 4, 8, 8, 4, 4]

theorem octSide_ne : ∀ i, octSide i ≠ 0 := by decide

/-- **Every pairing carries the vertices of its face to those of the partner face**, up to units that satisfy the condition at the cusps. -/
theorem octFace : ∀ i k m, m ≠ k → ∃ c ∈ [(1 : GaussianInt), -1, ⟨0, 1⟩, ⟨0, -1⟩],
    (octPair i k).1.mulVec (octVertex i m) = c • octVertex (octGluing.partner i k).1 (octGluing.perm i k m) ∧
      c ^ 2 * octSign (octGluing.partner i k).1 (octGluing.perm i k m) = octSign i m := by
  decide +kernel

theorem octSign_sq : ∀ i m, octSign i m ^ 2 = 1 := by decide

/-- **Paired faces carry inverse pairings.** -/
theorem octPair_partner : ∀ i k, octPair (octGluing.partner i k).1 (octGluing.partner i k).2 = (octPair i k)⁻¹ := by
  decide +kernel

theorem octGluing_cover : ∀ φ : Flag 8, φ.2.1 ≠ φ.2.2 → ∃ r : Fin 16, ∃ m : Fin 8, octGluing.next^[m] (octReps r) = φ := by
  decide +kernel

/-- **The edge cycles close, with weight `8`.** -/
theorem octCycle : ∀ r, 0 < octPeriod r ∧ octGluing.next^[octPeriod r] (octReps r) = octReps r ∧
    (∀ m : Fin 8, 0 < (m : ℕ) → (m : ℕ) < octPeriod r → octGluing.next^[m] (octReps r) ≠ octReps r) ∧
    cycleSum octGluing octWeight (octReps r) (octPeriod r) = 8 := by decide +kernel

theorem octPeriod_le : ∀ r, octPeriod r ≤ 8 := by decide

/-- **Every edge cycle has trivial holonomy.** -/
theorem octHol : ∀ r, cycleHol octGluing (fun x => octPair x.1 x.2) (octReps r) (octPeriod r) = 1 := by
  decide +kernel

theorem octWord_mem {H : Type*} [Group H] {S : Subgroup H} {a b c : H} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (i : Fin 8) (k : Fin 4) :
    octWord a b c i k ∈ S := by
  have ha' := inv_mem ha
  have hb' := inv_mem hb
  have hc' := inv_mem hc
  fin_cases i <;> fin_cases k <;> simp only [octWord] <;>
    first
      | exact one_mem _
      | assumption
      | exact mul_mem (by assumption) (by assumption)
      | exact mul_mem (mul_mem (mul_mem (mul_mem (by assumption) (by assumption)) (by assumption)) (by assumption)) (by assumption)

/-- **The pairings generate the image of the Borromean group.** -/
theorem octPairGroup : Subgroup.closure (Set.range fun x : Fin 8 × Fin 4 => octPair x.1 x.2) = borromeanHolonomy.range := by
  rw [borromeanHolonomy_range]
  apply le_antisymm
  · rw [Subgroup.closure_le]
    rintro _ ⟨⟨i, k⟩, rfl⟩
    have h := fun j => Subgroup.subset_closure (Set.mem_range_self (f := ![bA, bB, bC]) j)
    exact octWord_mem (h 0) (h 1) (h 2) i k
  · rw [Subgroup.closure_le]
    rintro _ ⟨j, rfl⟩
    fin_cases j
    · exact Subgroup.subset_closure ⟨(0, 1), rfl⟩
    · exact Subgroup.subset_closure ⟨(2, 1), rfl⟩
    · exact Subgroup.subset_closure ⟨(7, 0), rfl⟩

/-- From every tetrahedron one reaches every other one through faces with trivial pairing. -/
theorem octReach {H : Type*} [Group H] {a b c : H} {i₀ i : Fin 8} {h : H} (hr : Reach octGluing (octWord a b c) i₀ i h) (j : Fin 8) :
    Reach octGluing (octWord a b c) i₀ j h := by
  have s : ∀ {i} (k : Fin 4), octWord a b c i k = 1 → Reach octGluing (octWord a b c) i₀ i h →
      Reach octGluing (octWord a b c) i₀ (octGluing.partner i k).1 h := fun k hk q => Reach.step_one (k := k) hk q
  have t0 : Reach octGluing (octWord a b c) i₀ 0 h := by
    fin_cases i
    · exact hr
    · exact s (i := 1) 3 rfl hr
    · exact s (i := 2) 2 rfl hr
    · exact s (i := 1) 3 rfl (s (i := 3) 2 rfl hr)
    · exact s (i := 5) 1 rfl (s (i := 4) 3 rfl hr)
    · exact s (i := 5) 1 rfl hr
    · exact s (i := 5) 1 rfl (s (i := 4) 3 rfl (s (i := 6) 2 rfl hr))
    · exact s (i := 5) 1 rfl (s (i := 7) 2 rfl hr)
  fin_cases j
  · exact t0
  · exact s (i := 0) 3 rfl t0
  · exact s (i := 0) 2 rfl t0
  · exact s (i := 1) 2 rfl (s (i := 0) 3 rfl t0)
  · exact s (i := 5) 3 rfl (s (i := 0) 0 rfl t0)
  · exact s (i := 0) 0 rfl t0
  · exact s (i := 4) 2 rfl (s (i := 5) 3 rfl (s (i := 0) 0 rfl t0))
  · exact s (i := 5) 2 rfl (s (i := 0) 0 rfl t0)

/-- **Every pairing is the holonomy of a closed walk.** -/
theorem octWord_mem_reach {H : Type*} [Group H] (a b c : H) (i : Fin 8) (k : Fin 4) :
    octWord a b c i k ∈ Subgroup.closure {h | Reach octGluing (octWord a b c) 0 0 h} := by
  have h0 : Reach octGluing (octWord a b c) 0 0 1 := .base
  have hr := octReach (Reach.step k (octReach h0 i)) 0
  have := Subgroup.inv_mem _ (Subgroup.subset_closure hr); simp only [inv_inv, one_mul] at this; exact this

theorem octWord_map {H K : Type*} [Group H] [Group K] (f : H →* K) (a b c : H) (i : Fin 8) (k : Fin 4) :
    octWord (f a) (f b) (f c) i k = f (octWord a b c i k) := by
  fin_cases i <;> fin_cases k <;> simp [octWord]

end QOU.Core.BorromeanComplement

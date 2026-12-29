import MathlibExt.AlgebraicKOneEuclidean
import Mathlib.RingTheory.AdicCompletion.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.LocalRing.ResidueField.Basic

/-!
# `K₁` along a surjective local homomorphism

Let `f : R → S` be a ring homomorphism that reflects units (`IsLocalHom f`). If `f` is surjective
this says that its kernel lies in the Jacobson radical, as for `R → R/I` with `I` nilpotent, for
`R⟦X⟧ → R`, and for a local ring and its residue field. No division algorithm is used here: a
matrix that becomes the identity under `f` has units on its diagonal, and clearing with those
units is enough.

* `KTheory.mapEnd f`, `KTheory.mapUnits f`: extension of scalars on the endomorphisms of the free
  module on `ℕ` and on its units, for every ring homomorphism `f`.
* `KTheory.exists_unit_of_mapEnd_eq_zero`: if `f` reflects units, then `1 + x` is invertible for
  every finite `x` that vanishes under `f`. It is a product of elementary maps and of diagonal
  maps whose entries are sent to `1`.
* `KTheory.map_stableGL_of_surjective`: `GL(R) → GL(S)` is onto if `f` is moreover surjective.
* `KTheory.kOneMap f : K₁(R) → K₁(S)`, `KTheory.kOneMap_surjective` and `KTheory.ker_kOneMap`: under
  the same hypotheses this map is onto and its kernel is given by the units of `R` over `1`.
* `KTheory.unitsToKOne_surjective_iff`: for commutative rings, `Rˣ → K₁(R)` is onto exactly when
  `Sˣ → K₁(S)` is.
* `KTheory.kOneEquivUnitsLocal`, `KTheory.unitsToKOne_powerSeries_surjective_iff`: a local ring
  has `K₁(R) = Rˣ`, and `R⟦X⟧` has this property exactly when `R` does.

Reference: H. Bass, *Algebraic K-theory*, Ch. V and IX.
-/

namespace KTheory

section Map

variable {R S : Type*} [Ring R] [Ring S] (f : R →+* S)

/-- Applying `f` to the coordinates of a vector. -/
noncomputable def mapVec : (ℕ →₀ R) →+ (ℕ →₀ S) := Finsupp.mapRange.addMonoidHom f.toAddMonoidHom

theorem mapVec_apply (v : ℕ →₀ R) (k : ℕ) : mapVec f v k = f (v k) := rfl

theorem mapVec_single (j : ℕ) (r : R) : mapVec f (Finsupp.single j r) = Finsupp.single j (f r) :=
  Finsupp.mapRange_single (hf := map_zero f)

theorem mapVec_smul (r : R) (v : ℕ →₀ R) : mapVec f (r • v) = f r • mapVec f v :=
  Finsupp.ext fun k => by simp [mapVec_apply]

/-- Applying `f` to the coefficients of an endomorphism, as an additive map. -/
noncomputable def mapEndFun (φ : StableEnd R) : StableEnd S :=
  Finsupp.linearCombination S fun j => mapVec f (φ (Finsupp.single j 1))

theorem mapEndFun_mapVec (φ : StableEnd R) (v : ℕ →₀ R) :
    mapEndFun f φ (mapVec f v) = mapVec f (φ v) := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add v w hv hw => simp only [map_add, hv, hw]
  | single j r =>
    have : (Finsupp.single j r : ℕ →₀ R) = r • Finsupp.single j 1 := by simp
    rw [mapVec_single, mapEndFun, Finsupp.linearCombination_single, this, map_smul, mapVec_smul]

/-- Endomorphisms over `S` agree if they agree on the basis, which comes from `R`. -/
theorem mapEnd_ext {φ ψ : StableEnd S}
    (h : ∀ j, φ (mapVec f (Finsupp.single j 1)) = ψ (mapVec f (Finsupp.single j 1))) : φ = ψ :=
  Finsupp.lhom_ext' fun j => LinearMap.ext_ring (by simpa [mapVec_single] using h j)

/-- Applying `f` to the coefficients of an endomorphism of the free module on `ℕ`. -/
noncomputable def mapEnd : StableEnd R →+* StableEnd S where
  toFun := mapEndFun f
  map_one' := mapEnd_ext f fun j => by rw [mapEndFun_mapVec]; rfl
  map_mul' φ ψ := mapEnd_ext f fun j => by
    rw [Module.End.mul_apply, mapEndFun_mapVec, mapEndFun_mapVec, mapEndFun_mapVec]; rfl
  map_zero' := mapEnd_ext f fun j => by
    rw [mapEndFun_mapVec, LinearMap.zero_apply, LinearMap.zero_apply, map_zero]
  map_add' φ ψ := mapEnd_ext f fun j => by
    rw [LinearMap.add_apply, mapEndFun_mapVec, mapEndFun_mapVec, mapEndFun_mapVec,
      LinearMap.add_apply, map_add]

theorem mapEnd_mapVec (φ : StableEnd R) (v : ℕ →₀ R) :
    mapEnd f φ (mapVec f v) = mapVec f (φ v) := mapEndFun_mapVec f φ v

theorem mapEnd_single (φ : StableEnd R) (j k : ℕ) :
    mapEnd f φ (Finsupp.single j 1) k = f (φ (Finsupp.single j 1) k) := by
  rw [← mapVec_apply, ← mapEnd_mapVec, mapVec_single, map_one]

theorem mapEnd_matUnit (i j : ℕ) (c : R) : mapEnd f (matUnit i j c) = matUnit i j (f c) :=
  mapEnd_ext f fun k => by
    rw [mapEnd_mapVec, matUnit_apply, matUnit_apply, mapVec_single, mapVec_apply, map_mul]

theorem mapEnd_proj (A : Finset ℕ) : mapEnd f (proj A) = proj A := by
  simp only [proj, map_sum, mapEnd_matUnit, map_one]

/-- The homomorphism induced by `f` on the units, in particular on `GL(R)`. -/
noncomputable def mapUnits : (StableEnd R)ˣ →* (StableEnd S)ˣ := Units.map (mapEnd f).toMonoidHom

theorem mapUnits_val (g : (StableEnd R)ˣ) :
    ((mapUnits f g : (StableEnd S)ˣ) : StableEnd S) = mapEnd f (g : StableEnd R) := rfl

theorem mapUnits_elem {i j : ℕ} (h : i ≠ j) (c : R) :
    mapUnits f (elem i j h c) = elem i j h (f c) := Units.ext <| by
  change mapEnd f (1 + matUnit i j c) = 1 + matUnit i j (f c)
  rw [map_add, map_one, mapEnd_matUnit]

theorem mapUnits_mem_levelGL {N : ℕ} {g : (StableEnd R)ˣ} (hg : g ∈ levelGL R N) :
    mapUnits f g ∈ levelGL S N := by
  constructor
  · simpa only [map_mul, map_sub, map_one, mapEnd_proj, mapUnits_val] using congrArg (mapEnd f) hg.1
  · simpa only [map_mul, map_sub, map_one, mapEnd_proj, mapUnits_val] using congrArg (mapEnd f) hg.2

theorem mapUnits_mem_stableGL {g : (StableEnd R)ˣ} (hg : g ∈ stableGL R) :
    mapUnits f g ∈ stableGL S := by
  obtain ⟨N, hN⟩ := mem_stableGL.mp hg
  exact mem_stableGL.mpr ⟨N, mapUnits_mem_levelGL f hN⟩

theorem map_elementary_le : (elementary R).map (mapUnits f) ≤ elementary S := by
  rw [elementary, MonoidHom.map_closure, Subgroup.closure_le]
  rintro _ ⟨_, ⟨i, j, h, c, rfl⟩, rfl⟩
  rw [mapUnits_elem]
  exact elem_mem_elementary h _

theorem map_elementary_of_surjective (hf : Function.Surjective f) :
    (elementary R).map (mapUnits f) = elementary S := by
  refine le_antisymm (map_elementary_le f) ?_
  rw [elementary, Subgroup.closure_le]
  rintro _ ⟨i, j, h, c, rfl⟩
  obtain ⟨c, rfl⟩ := hf c
  exact ⟨_, elem_mem_elementary h c, mapUnits_elem f h c⟩

end Map

/-! ## Diagonal units over any ring -/

section Diagonal

variable {R : Type*} [Ring R]

/-- The diagonal map with the unit `u` at coordinate `i` and `1` elsewhere. -/
noncomputable def diagUnit (i : ℕ) (u : Rˣ) : (StableEnd R)ˣ where
  val := 1 + matUnit i i ((u : R) - 1)
  inv := 1 + matUnit i i (((u⁻¹ : Rˣ) : R) - 1)
  val_inv := by
    rw [add_mul, one_mul, mul_add, mul_one, matUnit_mul_same, add_assoc, ← matUnit_add,
      ← matUnit_add]
    convert add_zero (1 : StableEnd R) using 2
    rw [← matUnit_zero i i]; congr 1
    rw [sub_mul, mul_sub, Units.inv_mul]; simp
  inv_val := by
    rw [add_mul, one_mul, mul_add, mul_one, matUnit_mul_same, add_assoc, ← matUnit_add,
      ← matUnit_add]
    convert add_zero (1 : StableEnd R) using 2
    rw [← matUnit_zero i i]; congr 1
    rw [sub_mul, mul_sub, Units.mul_inv]; simp

theorem diagUnit_val (i : ℕ) (u : Rˣ) :
    ((diagUnit i u : (StableEnd R)ˣ) : StableEnd R) = 1 + matUnit i i ((u : R) - 1) := rfl

theorem diagUnit_inv (i : ℕ) (u : Rˣ) : (diagUnit i u)⁻¹ = diagUnit i u⁻¹ := Units.ext rfl

theorem diagUnit_mem_corner (i : ℕ) {A : Finset ℕ} (hi : i ∈ A) (u : Rˣ) :
    diagUnit i u ∈ cornerUnits (proj A : StableEnd R) := by
  have e : ((diagUnit i u : (StableEnd R)ˣ) : StableEnd R) - 1 = matUnit i i ((u : R) - 1) :=
    add_sub_cancel_left _ _
  exact ⟨by rw [e, proj_mul_matUnit hi], by rw [e, matUnit_mul_proj hi]⟩

theorem diagUnit_mem_stableGL (i : ℕ) (u : Rˣ) : diagUnit i u ∈ stableGL R :=
  mem_stableGL.mpr ⟨i + 1, diagUnit_mem_corner i (Finset.mem_range.mpr (by omega)) u⟩

/-- Moving a unit along the diagonal changes it by an elementary map, over any ring. -/
theorem diagUnit_mul_inv_mem {i j : ℕ} (hij : i ≠ j) (u : Rˣ) :
    diagUnit i u * (diagUnit j u)⁻¹ ∈ elementary R := by
  have p1 (k : ℕ) : proj {k} = (matUnit k k 1 : StableEnd R) := by simp [proj]
  have h : IsShift (proj {i} : StableEnd R) (matUnit j i 1) (matUnit i j 1) :=
    ⟨by simp [p1, matUnit_mul], by simp [p1, matUnit_mul], by simp [p1, matUnit_mul],
      by rw [p1]; exact matUnit_mul_of_ne hij _ _ _ _,
      by rw [p1]; exact matUnit_mul_of_ne hij.symm _ _ _ _⟩
  obtain ⟨e, he, e'⟩ := exists_elementary_mul_shift (B := {j})
    (Finset.disjoint_singleton.mpr hij) h (by simp [p1, matUnit_mul]) (by simp [p1, matUnit_mul])
    ⟨diagUnit i u, diagUnit_mem_corner i (Finset.mem_singleton_self i) u⟩
  convert he using 1
  refine Units.ext ?_
  rw [e', Units.val_mul]
  congr 1
  change _ = (1 + matUnit j i 1 * ((((diagUnit i u)⁻¹ : (StableEnd R)ˣ) : StableEnd R) - 1) *
    matUnit i j 1 : StableEnd R)
  rw [diagUnit_inv, diagUnit_inv, diagUnit_val, diagUnit_val, add_sub_cancel_left,
    matUnit_mul_same, matUnit_mul_same]
  simp

theorem mapUnits_diagUnit {S : Type*} [Ring S] (f : R →+* S) (i : ℕ) (u : Rˣ) :
    mapUnits f (diagUnit i u) = diagUnit i (Units.map f.toMonoidHom u) := Units.ext <| by
  change mapEnd f (1 + matUnit i i ((u : R) - 1)) = 1 + matUnit i i (f u - 1)
  rw [map_add, map_one, mapEnd_matUnit, map_sub, map_one]

theorem diagUnit_eq_diag {R : Type*} [CommRing R] (i : ℕ) (u : Rˣ) :
    diagUnit i u = diag i u := Units.ext rfl

end Diagonal

/-! ## Clearing with units on the diagonal -/

section Local

variable {R S : Type*} [Ring R] [Ring S] (f : R →+* S)

/-- The subgroup generated by the elementary maps and by the units of `R` over `1`, placed at the
first diagonal entry. -/
noncomputable def congruenceE : Subgroup (StableEnd R)ˣ :=
  elementary R ⊔ Subgroup.closure {g | ∃ u : Rˣ, f u = 1 ∧ g = diagUnit 0 u}

variable {f}

theorem diagUnit_mem_congruenceE (i : ℕ) {u : Rˣ} (hu : f u = 1) :
    diagUnit i u ∈ congruenceE f := by
  have h0 : diagUnit 0 u ∈ congruenceE f :=
    (le_sup_right : _ ≤ congruenceE f) (Subgroup.subset_closure ⟨u, hu, rfl⟩)
  rcases eq_or_ne i 0 with rfl | h
  · exact h0
  · have h1 := mul_mem ((le_sup_left : _ ≤ congruenceE f) (diagUnit_mul_inv_mem h u)) h0
    simp only [inv_mul_cancel_right] at h1
    exact h1

/-- The factorisation of a `2 × 2` block matrix `1 + x` whose lower right block `1 + q x q` has the
inverse `d`, in any ring. -/
theorem block_identity {A : Type*} [Ring A] {p q x d : A} (pq : p * q = 0) (qp : q * p = 0)
    (qq : q * q = q) (h1 : (p + q) * x = x) (h2 : x * (p + q) = x)
    (hd : (1 + q * x * q) * d = 1) (hd' : d * (1 + q * x * q) = 1) :
    (1 + p * x * q * d) * (1 + (p * x * p - p * x * q * d * (q * x * p))) *
      (1 + q * x * q) * (1 + d * (q * x * p)) = 1 + x := by
  have dq : d * q = q * d := by
    have e : (1 + q * x * q) * q = q * (1 + q * x * q) := by
      rw [add_mul, mul_add, one_mul, mul_one, mul_assoc, qq, ← mul_assoc q, ← mul_assoc q, qq]
    calc d * q = d * (q * (1 + q * x * q)) * d := by
          rw [mul_assoc, mul_assoc q, hd, mul_one]
      _ = q * d := by rw [← e, ← mul_assoc, hd', one_mul]
  have x4 : x = p * x * p + p * x * q + q * x * p + q * x * q := by
    nth_rw 1 [← h2, ← h1]; noncomm_ring
  set y := p * x * q * d with hy
  have yq : y * q = y := by rw [hy, mul_assoc, dq, ← mul_assoc, mul_assoc (p * x), qq]
  have yp : y * p = 0 := by rw [← yq, mul_assoc, qp, mul_zero]
  have yD : y * (1 + q * x * q) = p * x * q := by rw [hy, mul_assoc, hd', mul_one]
  have a1 : y * (p * x * p - y * (q * x * p)) = 0 := by
    have : y * y = 0 := by nth_rw 2 [hy]; rw [← mul_assoc, ← mul_assoc, ← mul_assoc, yp]; simp
    rw [mul_sub, ← mul_assoc, ← mul_assoc, yp, ← mul_assoc, this]; simp
  have a2 : (p * x * p - y * (q * x * p)) * (q * x * q) = 0 := by
    have : p * (q * x * q) = 0 := by rw [← mul_assoc, ← mul_assoc, pq]; simp
    have t (z : A) : z * p * (q * x * q) = 0 := by rw [mul_assoc, this, mul_zero]
    rw [sub_mul, t, ← mul_assoc y, t, sub_zero]
  have a3 : (p * x * p - y * (q * x * p)) * d * (q * x * p) = 0 := by
    have : p * d * (q * x * p) = 0 := by
      rw [← mul_assoc, ← mul_assoc, mul_assoc p, dq, ← mul_assoc, pq]; simp
    have t (z : A) : z * p * d * (q * x * p) = 0 := by
      rw [mul_assoc z, mul_assoc z, this, mul_zero]
    rw [sub_mul, sub_mul, ← mul_assoc y, t, t, sub_zero]
  set w := p * x * p - y * (q * x * p) with hw
  set D := 1 + q * x * q with hD
  have b1 : (1 + y) * (1 + w) * D = D + w + p * x * q := by
    have : w * D = w := by rw [hD, mul_add, a2, mul_one, add_zero]
    calc (1 + y) * (1 + w) * D = D + w * D + y * D + y * w * D := by noncomm_ring
      _ = _ := by rw [this, yD, a1, zero_mul, add_zero]
  rw [b1]
  calc (D + w + p * x * q) * (1 + d * (q * x * p))
      = D + w + p * x * q + D * d * (q * x * p) + w * d * (q * x * p)
        + p * x * q * d * (q * x * p) := by noncomm_ring
    _ = 1 + x := by
      rw [hd, a3, ← hy, hw, hD, one_mul]
      nth_rw 7 [x4]
      abel

/-- **Clearing without division.** If `f` reflects units and `x` involves finitely many coordinates
and vanishes under `f`, then `1 + x` is invertible, and it is a product of elementary maps and of
diagonal units over `1`. -/
theorem exists_unit_of_mapEnd_eq_zero [IsLocalHom f] (N : ℕ) : ∀ x : StableEnd R,
    proj (Finset.range N) * x = x → x * proj (Finset.range N) = x → mapEnd f x = 0 →
    ∃ g ∈ congruenceE f, ((g : (StableEnd R)ˣ) : StableEnd R) = 1 + x := by
  induction N with
  | zero =>
    intro x h1 _ _
    refine ⟨1, one_mem _, ?_⟩
    rw [← h1]; simp [proj]
  | succ N ih =>
    intro x h1 h2 hx
    set p : StableEnd R := proj (Finset.range N) with hp
    set q : StableEnd R := matUnit N N 1 with hq
    have pr : proj (Finset.range (N + 1)) = p + q := by rw [proj, Finset.sum_range_succ, hp, proj]
    rw [pr] at h1 h2
    have pp : p * p = p := proj_mul_proj subset_rfl
    have qq : q * q = q := by simp [hq, matUnit_mul]
    have pq : p * q = 0 := by
      rw [hp, proj, Finset.sum_mul]
      exact Finset.sum_eq_zero fun i hi => matUnit_mul_of_ne (Finset.mem_range.mp hi).ne _ _ _ _
    have qp : q * p = 0 := by
      rw [hp, proj, Finset.mul_sum]
      exact Finset.sum_eq_zero fun i hi =>
        matUnit_mul_of_ne (Finset.mem_range.mp hi).ne' _ _ _ _
    set a : R := x (Finsupp.single N 1) N with ha
    have fa : f (1 + a) = 1 := by
      rw [map_add, map_one, ha, ← mapEnd_single, hx, LinearMap.zero_apply, Finsupp.zero_apply,
        add_zero]
    obtain ⟨u, hu⟩ : IsUnit (1 + a) := isUnit_of_map_unit f _ (fa ▸ isUnit_one)
    have hD : ((diagUnit N u : (StableEnd R)ˣ) : StableEnd R) = 1 + q * x * q := by
      rw [diagUnit_val, hu, add_sub_cancel_left, hq, matUnit_mul_mul]
    set d : StableEnd R := (((diagUnit N u)⁻¹ : (StableEnd R)ˣ) : StableEnd R) with hd
    have d1 : (1 + q * x * q) * d = 1 := by rw [← hD, hd]; exact Units.mul_inv _
    have d2 : d * (1 + q * x * q) = 1 := by rw [← hD, hd]; exact Units.inv_mul _
    have key := block_identity pq qp qq h1 h2 d1 d2
    have dq : d * q = q * d := by
      rw [hd, diagUnit_inv, diagUnit_val, hq, add_mul, mul_add, matUnit_mul_same,
        matUnit_mul_same]; simp
    have q1 : proj {N} = q := by simp [proj, hq]
    obtain ⟨e1, m1, v1⟩ := exists_elementary (R := R) (A := Finset.range N) (B := {N})
      (y := p * x * q * d) (by simp) (by rw [← hp]; simp only [← mul_assoc, pp])
      (by rw [q1, mul_assoc, dq, ← mul_assoc, mul_assoc (p * x), qq])
    obtain ⟨e2, m2, v2⟩ := exists_elementary (R := R) (A := {N}) (B := Finset.range N)
      (y := d * (q * x * p)) (by simp)
      (by rw [q1, ← mul_assoc, ← dq, mul_assoc d]; simp only [← mul_assoc]; rw [mul_assoc d, qq])
      (by rw [← hp]; simp only [mul_assoc, pp])
    obtain ⟨g, hg, vg⟩ := ih (p * x * p - p * x * q * d * (q * x * p))
      (by rw [mul_sub]; simp only [← mul_assoc, pp])
      (by rw [sub_mul]; simp only [mul_assoc, pp]) (by simp [hx])
    refine ⟨e1 * g * diagUnit N u * e2, ?_, ?_⟩
    · exact mul_mem (mul_mem (mul_mem ((le_sup_left : _ ≤ congruenceE f) m1) hg)
        (diagUnit_mem_congruenceE N (hu ▸ fa))) ((le_sup_left : _ ≤ congruenceE f) m2)
    · simp only [Units.val_mul]
      rw [v1, vg, hD, v2, key]

/-- An element of `GL(R)` that becomes `1` over `S` is a product of elementary maps and diagonal
units over `1`. -/
theorem mem_congruenceE_of_mapUnits_eq_one [IsLocalHom f] {g : (StableEnd R)ˣ}
    (hg : g ∈ stableGL R) (h : mapUnits f g = 1) : g ∈ congruenceE f := by
  obtain ⟨N, h1, h2⟩ := mem_stableGL.mp hg
  have h' : mapEnd f (g : StableEnd R) = 1 := congrArg Units.val h
  obtain ⟨g', hg', e⟩ := exists_unit_of_mapEnd_eq_zero (f := f) N ((g : StableEnd R) - 1) h1 h2
    (by rw [map_sub, map_one, h', sub_self])
  rw [add_sub_cancel] at e
  exact Units.ext e ▸ hg'

/-- An endomorphism in finitely many coordinates lifts along a surjection. -/
theorem exists_lift (hf : Function.Surjective f) {N : ℕ} {x : StableEnd S}
    (h1 : proj (Finset.range N) * x = x) (h2 : x * proj (Finset.range N) = x) :
    ∃ y : StableEnd R, proj (Finset.range N) * y = y ∧ y * proj (Finset.range N) = y ∧
      mapEnd f y = x := by
  choose s hs using hf
  refine ⟨∑ i ∈ Finset.range N, ∑ j ∈ Finset.range N, matUnit i j (s (x (Finsupp.single j 1) i)),
    ?_, ?_, ?_⟩
  · simp only [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j _ => proj_mul_matUnit hi _ _
  · simp only [Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j hj => matUnit_mul_proj hj _ _
  · simp only [map_sum, mapEnd_matUnit, hs]
    nth_rw 2 [← h2, ← h1]
    simp only [proj, Finset.sum_mul, Finset.mul_sum, matUnit_mul_mul]
    rw [Finset.sum_comm]

/-- `GL_N(R) → GL_N(S)` is onto when `f` is surjective and reflects units. -/
theorem exists_mapUnits_eq [IsLocalHom f] (hf : Function.Surjective f) {N : ℕ}
    {g : (StableEnd S)ˣ} (hg : g ∈ levelGL S N) : ∃ g' ∈ levelGL R N, mapUnits f g' = g := by
  have hi := inv_mem hg
  obtain ⟨x, x1, x2, x3⟩ := exists_lift hf hg.1 hg.2
  obtain ⟨y, y1, y2, y3⟩ := exists_lift hf hi.1 hi.2
  have hx : mapEnd f (1 + x) = (g : StableEnd S) := by rw [map_add, map_one, x3, add_sub_cancel]
  have hy : mapEnd f (1 + y) = ((g⁻¹ : (StableEnd S)ˣ) : StableEnd S) := by
    rw [map_add, map_one, y3, add_sub_cancel]
  have unit {a b : StableEnd R} (a1 : proj (Finset.range N) * a = a)
      (a2 : a * proj (Finset.range N) = a) (b1 : proj (Finset.range N) * b = b)
      (b2 : b * proj (Finset.range N) = b) (h : mapEnd f ((1 + a) * (1 + b)) = 1) :
      IsUnit ((1 + a) * (1 + b)) := by
    have e : (1 + a) * (1 + b) = 1 + (a + b + a * b) := by noncomm_ring
    obtain ⟨w, -, hw⟩ := exists_unit_of_mapEnd_eq_zero (f := f) N (a + b + a * b)
      (by rw [mul_add, mul_add, ← mul_assoc, a1, b1]) (by rw [add_mul, add_mul, mul_assoc, a2, b2])
      (by rwa [e, map_add, map_one, add_eq_left] at h)
    exact ⟨w, hw.trans e.symm⟩
  obtain ⟨v, hv⟩ := unit x1 x2 y1 y2 (by rw [map_mul, hx, hy, Units.mul_inv])
  obtain ⟨w, hw⟩ := unit y1 y2 x1 x2 (by rw [map_mul, hx, hy, Units.inv_mul])
  have r : (1 + x) * ((1 + y) * ((v⁻¹ : (StableEnd R)ˣ) : StableEnd R)) = 1 := by
    rw [← mul_assoc, ← hv, Units.mul_inv]
  have l : ((w⁻¹ : (StableEnd R)ˣ) : StableEnd R) * (1 + y) * (1 + x) = 1 := by
    rw [mul_assoc, ← hw, Units.inv_mul]
  let g' : (StableEnd R)ˣ := ⟨1 + x, _, r, by rwa [← left_inv_eq_right_inv l r]⟩
  have e : (g' : StableEnd R) - 1 = x := add_sub_cancel_left _ _
  exact ⟨g', ⟨by rw [e, x1], by rw [e, x2]⟩, Units.ext hx⟩

/-- `GL(R) → GL(S)` is onto when `f` is surjective and reflects units. -/
theorem map_stableGL_of_surjective [IsLocalHom f] (hf : Function.Surjective f) :
    (stableGL R).map (mapUnits f) = stableGL S := by
  refine le_antisymm ?_ fun g hg => ?_
  · rintro _ ⟨g, hg, rfl⟩
    exact mapUnits_mem_stableGL f hg
  · obtain ⟨N, hN⟩ := mem_stableGL.mp hg
    obtain ⟨g', h, e⟩ := exists_mapUnits_eq hf hN
    exact ⟨g', mem_stableGL.mpr ⟨N, h⟩, e⟩

end Local

/-! ## The map on `K₁` -/

section KOneMap

variable {R S : Type*} [Ring R] [Ring S] (f : R →+* S)

/-- The homomorphism `GL(R) → GL(S)`. -/
noncomputable def mapStableGL : stableGL R →* stableGL S :=
  ((mapUnits f).comp (stableGL R).subtype).codRestrict (stableGL S) fun g =>
    mapUnits_mem_stableGL f g.2

/-- The homomorphism `K₁(R) → K₁(S)` induced by a ring homomorphism. -/
noncomputable def kOneMap : KOne R →* KOne S :=
  QuotientGroup.map _ _ (mapStableGL f) fun g hg =>
    Subgroup.mem_subgroupOf.mpr (map_elementary_le f ⟨g, Subgroup.mem_subgroupOf.mp hg, rfl⟩)

/-- The class in `K₁(R)` of an element of `GL(R)`. -/
noncomputable def kOneMk : stableGL R →* KOne R := QuotientGroup.mk' _

theorem kOneMk_surjective : Function.Surjective (kOneMk (R := R)) := QuotientGroup.mk_surjective

theorem kOneMk_eq_one {g : stableGL R} : kOneMk g = 1 ↔ (g : (StableEnd R)ˣ) ∈ elementary R :=
  (QuotientGroup.eq_one_iff g).trans Subgroup.mem_subgroupOf

theorem kOneMap_mk (g : stableGL R) : kOneMap f (kOneMk g) = kOneMk (mapStableGL f g) := rfl

/-- The class in `K₁(R)` of a unit of `R`, over any ring. -/
noncomputable def unitClass (u : Rˣ) : KOne R := kOneMk ⟨diagUnit 0 u, diagUnit_mem_stableGL 0 u⟩

variable {f}

/-- `K₁(R) → K₁(S)` is onto when `f` is surjective and reflects units. -/
theorem kOneMap_surjective [IsLocalHom f] (hf : Function.Surjective f) :
    Function.Surjective (kOneMap f) := by
  intro y
  obtain ⟨⟨g, hg⟩, rfl⟩ := kOneMk_surjective y
  rw [← map_stableGL_of_surjective hf] at hg
  obtain ⟨g', h, rfl⟩ := hg
  exact ⟨kOneMk ⟨g', h⟩, rfl⟩

/-- **The kernel of `K₁(R) → K₁(S)`** is generated by the classes of the units of `R` over `1`,
when `f` is surjective and reflects units. -/
theorem ker_kOneMap [IsLocalHom f] (hf : Function.Surjective f) :
    (kOneMap f).ker = Subgroup.closure {x | ∃ u : Rˣ, f u = 1 ∧ x = unitClass u} := by
  refine le_antisymm (fun x hx => ?_) ?_
  · obtain ⟨g, rfl⟩ := kOneMk_surjective x
    rw [MonoidHom.mem_ker, kOneMap_mk, kOneMk_eq_one] at hx
    change mapUnits f g ∈ elementary S at hx
    rw [← map_elementary_of_surjective f hf] at hx
    obtain ⟨e, he, h⟩ := hx
    have m : e⁻¹ * g ∈ congruenceE f := mem_congruenceE_of_mapUnits_eq_one
      (mul_mem (inv_mem (elementary_le_stableGL he)) g.2) (by rw [map_mul, map_inv, h]; simp)
    have key : congruenceE f ≤ ((Subgroup.closure {x | ∃ u : Rˣ, f u = 1 ∧ x = unitClass u}).comap
        kOneMk).map (stableGL R).subtype := by
      refine sup_le (fun e he => ⟨⟨e, elementary_le_stableGL he⟩, ?_, rfl⟩) ?_
      · have h1 : kOneMk ⟨e, elementary_le_stableGL he⟩ = 1 := kOneMk_eq_one.mpr he
        exact Subgroup.mem_comap.mpr (h1 ▸ one_mem _)
      · rw [Subgroup.closure_le]
        rintro _ ⟨u, hu, rfl⟩
        exact ⟨⟨_, diagUnit_mem_stableGL 0 u⟩, Subgroup.subset_closure ⟨u, hu, rfl⟩, rfl⟩
    obtain ⟨g', h1, h2⟩ := key m
    have : kOneMk g = kOneMk g' := by
      have e1 : g = ⟨e, elementary_le_stableGL he⟩ * g' :=
        Subtype.ext (by change _ = e * (g' : (StableEnd R)ˣ); rw [show (g' : (StableEnd R)ˣ) =
          e⁻¹ * g from h2, mul_inv_cancel_left])
      rw [e1, map_mul, kOneMk_eq_one.mpr he, one_mul]
    rw [this]
    exact h1
  · rw [Subgroup.closure_le]
    rintro _ ⟨u, hu, rfl⟩
    change kOneMk (mapStableGL f _) = 1
    rw [kOneMk_eq_one]
    change mapUnits f (diagUnit 0 u) ∈ elementary S
    have : Units.map f.toMonoidHom u = 1 := Units.ext hu
    rw [mapUnits_diagUnit, this]
    convert one_mem (elementary S)
    exact Units.ext (by rw [diagUnit_val]; simp [matUnit_zero])

end KOneMap

/-! ## Commutative rings -/

section Commutative

variable {R S : Type*} [CommRing R] [CommRing S] {f : R →+* S}

theorem unitsToKOne_eq (u : Rˣ) : unitsToKOne R u = unitClass u := rfl

theorem kOneMap_unitsToKOne (f : R →+* S) (u : Rˣ) :
    kOneMap f (unitsToKOne R u) = unitsToKOne S (Units.map f.toMonoidHom u) :=
  congrArg kOneMk (Subtype.ext (mapUnits_diagUnit f 0 u))

/-- **`K₁(R)` is the group of units of `R` exactly when `K₁(S)` is that of `S`**, for a surjective
homomorphism `R → S` that reflects units. -/
theorem unitsToKOne_surjective_iff [IsLocalHom f] (hf : Function.Surjective f) :
    Function.Surjective (unitsToKOne R) ↔ Function.Surjective (unitsToKOne S) := by
  constructor
  · intro h y
    obtain ⟨x, rfl⟩ := kOneMap_surjective hf y
    obtain ⟨u, rfl⟩ := h x
    exact ⟨_, (kOneMap_unitsToKOne f u).symm⟩
  · intro h x
    obtain ⟨v, hv⟩ := h (kOneMap f x)
    obtain ⟨r, hr⟩ := hf v
    obtain ⟨u, rfl⟩ : IsUnit r := isUnit_of_map_unit f _ (hr ▸ v.isUnit)
    obtain rfl : Units.map f.toMonoidHom u = v := Units.ext hr
    have m : x * (unitsToKOne R u)⁻¹ ∈ (kOneMap f).ker := by
      rw [MonoidHom.mem_ker, map_mul, map_inv, kOneMap_unitsToKOne, hv, mul_inv_cancel]
    rw [ker_kOneMap hf] at m
    have le : Subgroup.closure {x | ∃ u : Rˣ, f u = 1 ∧ x = unitClass u} ≤
        (unitsToKOne R).range := by
      rw [Subgroup.closure_le]
      rintro _ ⟨w, -, rfl⟩
      exact ⟨w, rfl⟩
    obtain ⟨w, hw⟩ := le m
    exact ⟨w * u, by rw [map_mul, hw, inv_mul_cancel_right]⟩

/-- `Rˣ → K₁(R)` is onto exactly when `(R/I)ˣ → K₁(R/I)` is, for an ideal `I` in the Jacobson
radical. This applies when `R` is `I`-adically complete (`IsAdicComplete.le_jacobson_bot`) and when
`I` is nilpotent. -/
theorem unitsToKOne_quotient_surjective_iff (I : Ideal R) (hI : I ≤ Ideal.jacobson ⊥) :
    Function.Surjective (unitsToKOne R) ↔ Function.Surjective (unitsToKOne (R ⧸ I)) := by
  have : IsLocalHom (Ideal.Quotient.mk I) := ⟨fun a ha => by
    obtain ⟨b, hb⟩ := Ideal.Quotient.mk_surjective (((ha.unit⁻¹ : (R ⧸ I)ˣ) : R ⧸ I))
    have h1 : Ideal.Quotient.mk I (a * b - 1) = 0 := by
      rw [map_sub, map_mul, hb, map_one, IsUnit.mul_val_inv, sub_self]
    have h2 := Ideal.mem_jacobson_bot.mp (hI (Ideal.Quotient.eq_zero_iff_mem.mp h1)) 1
    rw [mul_one, sub_add_cancel] at h2
    exact isUnit_of_mul_isUnit_left h2⟩
  exact unitsToKOne_surjective_iff Ideal.Quotient.mk_surjective

/-- For `R` complete for the `I`-adic topology, `Rˣ → K₁(R)` is onto exactly when
`(R/I)ˣ → K₁(R/I)` is. -/
theorem unitsToKOne_adicComplete_surjective_iff (I : Ideal R) [IsAdicComplete I R] :
    Function.Surjective (unitsToKOne R) ↔ Function.Surjective (unitsToKOne (R ⧸ I)) :=
  unitsToKOne_quotient_surjective_iff I (IsAdicComplete.le_jacobson_bot I)

/-- `R⟦X⟧ˣ → K₁(R⟦X⟧)` is onto exactly when `Rˣ → K₁(R)` is, for every commutative ring `R`. -/
theorem unitsToKOne_powerSeries_surjective_iff :
    Function.Surjective (unitsToKOne (PowerSeries R)) ↔ Function.Surjective (unitsToKOne R) := by
  have : IsLocalHom (PowerSeries.constantCoeff (R := R)) :=
    ⟨fun _ h => PowerSeries.isUnit_iff_constantCoeff.mpr h⟩
  exact unitsToKOne_surjective_iff (f := PowerSeries.constantCoeff (R := R))
    fun r => ⟨PowerSeries.C r, PowerSeries.constantCoeff_C r⟩

variable (R)

theorem unitsToKOne_surjective_of_isLocalRing [IsLocalRing R] :
    Function.Surjective (unitsToKOne R) :=
  (unitsToKOne_surjective_iff (f := IsLocalRing.residue R) IsLocalRing.residue_surjective).mpr
    (unitsToKOne_surjective (IsLocalRing.ResidueField R))

/-- **`K₁` of a commutative local ring is its group of units.** -/
noncomputable def kOneEquivUnitsLocal [IsLocalRing R] : Rˣ ≃* KOne R :=
  MulEquiv.ofBijective (unitsToKOne R)
    ⟨unitsToKOne_injective R, unitsToKOne_surjective_of_isLocalRing R⟩

/-- `K₁(R⟦X⟧) = R⟦X⟧ˣ` whenever `Rˣ → K₁(R)` is onto. -/
noncomputable def kOneEquivUnitsPowerSeries (h : Function.Surjective (unitsToKOne R)) :
    (PowerSeries R)ˣ ≃* KOne (PowerSeries R) :=
  MulEquiv.ofBijective (unitsToKOne (PowerSeries R))
    ⟨unitsToKOne_injective _, unitsToKOne_powerSeries_surjective_iff.mpr h⟩

end Commutative

end KTheory

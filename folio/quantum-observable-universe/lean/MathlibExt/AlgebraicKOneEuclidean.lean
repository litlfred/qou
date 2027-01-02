import MathlibExt.AlgebraicKOne
import Mathlib.Algebra.EuclideanDomain.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Pi

open scoped commutatorElement

/-!
# `K₁` of a Euclidean domain is its group of units

For a commutative ring `R` the map `Rˣ → K₁(R)` sends a unit `u` to the class of the diagonal
map with entries `u, 1, 1, …`.

* `KTheory.unitsToKOne_injective`: it is injective, for every commutative ring. The
  determinant takes the value `1` on the elementary group.
* `KTheory.kOneEquivUnits`: it is an isomorphism when `R` is a Euclidean domain, in particular
  for a field and for `ℤ`. Division with remainder clears one column of an invertible map, and
  an induction on the number of coordinates does the rest.

Reference: J. Milnor, *Introduction to algebraic K-theory*, §3.
-/

namespace KTheory

variable {R : Type*} [CommRing R]

/-! ## Determinants on the levels -/

/-- The inclusion of the first `N` coordinates. -/
noncomputable def incl (N : ℕ) : (Fin N → R) →ₗ[R] (ℕ →₀ R) :=
  ∑ i : Fin N, Finsupp.lsingle (i : ℕ) ∘ₗ LinearMap.proj i

/-- The restriction to the first `N` coordinates. -/
noncomputable def restr (N : ℕ) : (ℕ →₀ R) →ₗ[R] (Fin N → R) := LinearMap.pi fun i => Finsupp.lapply (i : ℕ)

theorem restr_apply (N : ℕ) (v : ℕ →₀ R) (i : Fin N) : restr N v i = v i := rfl

theorem incl_apply (N : ℕ) (w : Fin N → R) (k : ℕ) :
    incl N w k = if h : k < N then w ⟨k, h⟩ else 0 := by
  simp only [incl, LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.proj_apply,
    Finsupp.lsingle_apply, Finsupp.finset_sum_apply, Finsupp.single_apply]
  split_ifs with h
  · rw [Finset.sum_eq_single ⟨k, h⟩] <;> simp +contextual [Fin.ext_iff]
  · exact Finset.sum_eq_zero fun i _ => if_neg fun e : (i : ℕ) = k => h (e ▸ i.2)

theorem proj_apply (A : Finset ℕ) (v : ℕ →₀ R) (k : ℕ) :
    proj A v k = if k ∈ A then v k else 0 := by
  simp [proj, LinearMap.sum_apply, Finsupp.finset_sum_apply, Finsupp.single_apply]

theorem restr_incl (N : ℕ) (w : Fin N → R) : restr N (incl N w) = w :=
  funext fun i => by simp [restr_apply, incl_apply]

theorem incl_restr (N : ℕ) (v : ℕ →₀ R) : incl N (restr N v) = proj (Finset.range N) v :=
  Finsupp.ext fun k => by simp [incl_apply, restr_apply, proj_apply]

/-- Elements of `GL_N(R)` fix every coordinate from `N` on. -/
theorem levelGL_apply_of_le {N : ℕ} {g : (StableEnd R)ˣ} (hg : g ∈ levelGL R N) {k : ℕ}
    (hk : N ≤ k) (v : ℕ →₀ R) : (g : StableEnd R) v k = v k := by
  have := congrArg (fun f : StableEnd R => f v k) hg.1
  simp only [Module.End.mul_apply, proj_apply, Finset.mem_range, not_lt.mpr hk, if_false] at this
  exact (sub_eq_zero.mp this.symm)

/-- Elements of `GL_N(R)` only see the first `N` coordinates, up to the identity. -/
theorem levelGL_apply_sub {N : ℕ} {g : (StableEnd R)ˣ} (hg : g ∈ levelGL R N) (v : ℕ →₀ R) :
    (g : StableEnd R) v - v = (g : StableEnd R) (proj (Finset.range N) v)
      - proj (Finset.range N) v :=
  (congrArg (fun f : StableEnd R => f v) hg.2).symm

/-- `GL_N(R)` acting on `Fin N → R`. -/
noncomputable def levelHom (N : ℕ) : levelGL R N →* Module.End R (Fin N → R) where
  toFun g := restr N ∘ₗ ((g : (StableEnd R)ˣ) : StableEnd R) ∘ₗ incl N
  map_one' := LinearMap.ext fun w => restr_incl N w
  map_mul' g h := by
    refine LinearMap.ext fun w => ?_
    have e : proj (Finset.range N) (((h : (StableEnd R)ˣ) : StableEnd R) (incl N w)) =
        ((h : (StableEnd R)ˣ) : StableEnd R) (incl N w) := by
      refine Finsupp.ext fun k => ?_
      rw [proj_apply]
      split_ifs with hk
      · rfl
      · have hk' : N ≤ k := not_lt.mp fun h' => hk (Finset.mem_range.mpr h')
        rw [levelGL_apply_of_le h.2 hk', incl_apply, dif_neg (not_lt.mpr hk')]
    change restr N (((g : (StableEnd R)ˣ) : StableEnd R)
      (((h : (StableEnd R)ˣ) : StableEnd R) (incl N w))) = restr N (((g : (StableEnd R)ˣ) :
      StableEnd R) (incl N (restr N (((h : (StableEnd R)ˣ) : StableEnd R) (incl N w)))))
    rw [incl_restr, e]

/-- The determinant on `GL_N(R)`. -/
noncomputable def levelDet (N : ℕ) : levelGL R N →* R := LinearMap.det.comp (levelHom N)

/-- Adding coordinates does not change the determinant. -/
theorem levelDet_add {N : ℕ} (K : ℕ) {g : (StableEnd R)ˣ} (hg : g ∈ levelGL R N)
    (hg' : g ∈ levelGL R (N + K)) : levelDet (N + K) ⟨g, hg'⟩ = levelDet N ⟨g, hg⟩ := by
  let e : (Fin (N + K) → R) ≃ₗ[R] (Fin N → R) × (Fin K → R) :=
    (LinearEquiv.funCongrLeft R R finSumFinEquiv).trans
      (LinearEquiv.sumArrowLequivProdArrow (Fin N) (Fin K) R R)
  have he1 (w : Fin (N + K) → R) (i : Fin N) : (e w).1 i = w (Fin.castAdd K i) := rfl
  have he2 (w : Fin (N + K) → R) (i : Fin K) : (e w).2 i = w (Fin.natAdd N i) := rfl
  have key : (e : (Fin (N + K) → R) →ₗ[R] _) ∘ₗ levelHom (N + K) ⟨g, hg'⟩ ∘ₗ
      (e.symm : _ →ₗ[R] (Fin (N + K) → R)) =
      (levelHom N ⟨g, hg⟩).prodMap (LinearMap.id : (Fin K → R) →ₗ[R] (Fin K → R)) := by
    refine LinearMap.ext fun x => ?_
    obtain ⟨w, rfl⟩ := e.surjective x
    have e0 : proj (Finset.range N) (incl (N + K) w) = incl N (e w).1 := by
      refine Finsupp.ext fun k => ?_
      rw [proj_apply, incl_apply, incl_apply]
      by_cases hk : k < N
      · rw [if_pos (Finset.mem_range.mpr hk), dif_pos (by omega), dif_pos hk, he1]; rfl
      · rw [if_neg (by simpa using hk), dif_neg hk]
    change e (levelHom (N + K) ⟨g, hg'⟩ (e.symm (e w))) =
      (levelHom N ⟨g, hg⟩ (e w).1, (e w).2)
    rw [LinearEquiv.symm_apply_apply]
    refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
    · rw [he1]
      change (g : StableEnd R) (incl (N + K) w) i = (g : StableEnd R) (incl N (e w).1) i
      have := congrArg (fun v : ℕ →₀ R => v i) (levelGL_apply_sub hg (incl (N + K) w))
      rw [e0] at this
      simp only [Finsupp.sub_apply] at this
      have h1 : incl (N + K) w i = incl N (e w).1 i := by
        rw [← e0, proj_apply, if_pos (Finset.mem_range.mpr i.2)]
      rw [h1] at this
      exact sub_left_injective this
    · rw [he2]
      change (g : StableEnd R) (incl (N + K) w) (N + i) = (e w).2 i
      rw [levelGL_apply_of_le hg (Nat.le_add_right _ _), incl_apply, dif_pos (by omega), he2]
      rfl
  have := LinearMap.det_conj (levelHom (N + K) ⟨g, hg'⟩) e
  rw [key, LinearMap.det_prodMap, LinearMap.det_id, mul_one] at this
  exact this.symm

theorem levelDet_eq {M N : ℕ} {g : (StableEnd R)ˣ} (hM : g ∈ levelGL R M)
    (hN : g ∈ levelGL R N) : levelDet M ⟨g, hM⟩ = levelDet N ⟨g, hN⟩ := by
  rw [← levelDet_add N hM (levelGL_mono R (Nat.le_add_right _ _) hM)]
  have h := levelGL_mono R (Nat.le_add_right N M) hN
  have aux : ∀ L (hL : L = N + M) (h' : g ∈ levelGL R L),
      levelDet L ⟨g, h'⟩ = levelDet (N + M) ⟨g, hL ▸ h'⟩ := by rintro _ rfl _; rfl
  rw [← levelDet_add M hN h, aux (M + N) (Nat.add_comm _ _)]

theorem elem_mem_levelGL {N i j : ℕ} (h : i ≠ j) (hi : i < N) (hj : j < N) (c : R) :
    elem i j h c ∈ levelGL R N := by
  have e : ((elem i j h c : (StableEnd R)ˣ) : StableEnd R) - 1 = matUnit i j c :=
    add_sub_cancel_left _ _
  exact ⟨by rw [e, proj_mul_matUnit (Finset.mem_range.mpr hi)],
    by rw [e, matUnit_mul_proj (Finset.mem_range.mpr hj)]⟩

/-- The determinant of an elementary map is `1`. -/
theorem levelDet_elementary {g : (StableEnd R)ˣ} (hg : g ∈ elementary R) {N : ℕ}
    (hN : g ∈ levelGL R N) : levelDet N ⟨g, hN⟩ = 1 := by
  suffices ∃ (M : ℕ) (hM : g ∈ levelGL R M), levelDet M ⟨g, hM⟩ = 1 by
    obtain ⟨M, hM, e⟩ := this
    rw [levelDet_eq hN hM, e]
  clear hN
  induction hg using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, j, h, c, rfl⟩ := hx
    set M := i + j + 2
    have m := elem_mem_levelGL (N := M) h (by omega) (by omega) c
    refine ⟨M, m, ?_⟩
    have m1 := elem_mem_levelGL (R := R) (N := M) (i := i) (j := i + j + 1)
      (by omega) (by omega) (by omega) c
    have m2 := elem_mem_levelGL (R := R) (N := M) (i := i + j + 1) (j := j)
      (by omega) (by omega) (by omega) 1
    have : (⟨elem i j h c, m⟩ : levelGL R M) =
        ⁅(⟨_, m1⟩ : levelGL R M), (⟨_, m2⟩ : levelGL R M)⁆ :=
      Subtype.ext (elem_eq_commutator h (by omega) (by omega) c)
    have hu : (levelDet M).toHomUnits ⁅(⟨_, m1⟩ : levelGL R M), (⟨_, m2⟩ : levelGL R M)⁆ = 1 := by
      rw [map_commutatorElement, commutatorElement_eq_one_iff_mul_comm, mul_comm]
    rw [this]
    exact congrArg Units.val hu
  | one => exact ⟨0, one_mem _, map_one (levelDet 0)⟩
  | mul x y _ _ hx hy =>
    obtain ⟨M, hM, e⟩ := hx
    obtain ⟨N, hN, f⟩ := hy
    have hM' := levelGL_mono R (le_max_left M N) hM
    have hN' := levelGL_mono R (le_max_right M N) hN
    refine ⟨max M N, mul_mem hM' hN', ?_⟩
    have := map_mul (levelDet (max M N)) ⟨x, hM'⟩ ⟨y, hN'⟩
    rw [levelDet_eq hM' hM, levelDet_eq hN' hN, e, f, one_mul] at this
    exact this
  | inv x _ hx =>
    obtain ⟨M, hM, e⟩ := hx
    refine ⟨M, inv_mem hM, ?_⟩
    have := map_mul (levelDet M) ⟨x, hM⟩ ⟨x, hM⟩⁻¹
    rw [mul_inv_cancel, map_one, e, one_mul] at this
    exact this.symm

/-! ## Units as diagonal maps -/

/-- The diagonal map with entry `u` at coordinate `i` and `1` elsewhere. -/
noncomputable def diag (i : ℕ) : Rˣ →* (StableEnd R)ˣ :=
  MonoidHom.toHomUnits
    { toFun := fun u => 1 + matUnit i i ((u : R) - 1)
      map_one' := by simp [matUnit_zero]
      map_mul' := fun u v => by
        simp only [mul_add, add_mul, one_mul, mul_one, matUnit_mul_same]
        rw [add_assoc, ← matUnit_add, ← matUnit_add]
        congr 2; push_cast; ring }

theorem diag_val (i : ℕ) (u : Rˣ) :
    ((diag i u : (StableEnd R)ˣ) : StableEnd R) = 1 + matUnit i i ((u : R) - 1) := rfl

theorem diag_mem_corner (i : ℕ) {A : Finset ℕ} (hi : i ∈ A) (u : Rˣ) :
    diag i u ∈ cornerUnits (proj A : StableEnd R) := by
  have e : ((diag i u : (StableEnd R)ˣ) : StableEnd R) - 1 = matUnit i i ((u : R) - 1) :=
    add_sub_cancel_left _ _
  exact ⟨by rw [e, proj_mul_matUnit hi], by rw [e, matUnit_mul_proj hi]⟩

theorem diag_mem_stableGL (i : ℕ) (u : Rˣ) : diag i u ∈ stableGL R :=
  mem_stableGL.mpr ⟨i + 1, diag_mem_corner i (Finset.mem_range.mpr (by omega)) u⟩

theorem levelDet_diag (u : Rˣ) (h : diag 0 u ∈ levelGL R 1) :
    levelDet 1 ⟨diag 0 u, h⟩ = u := by
  have : levelHom 1 ⟨diag 0 u, h⟩ = (u : R) • (LinearMap.id : (Fin 1 → R) →ₗ[R] _) := by
    refine LinearMap.ext fun w => funext fun i => ?_
    obtain rfl : i = 0 := Subsingleton.elim _ _
    change (1 + matUnit 0 0 ((u : R) - 1) : StableEnd R) (incl 1 w) 0 = (u : R) * w 0
    rw [LinearMap.add_apply, Module.End.one_apply, matUnit_apply, Finsupp.add_apply,
      Finsupp.single_eq_same, incl_apply, dif_pos Nat.one_pos]
    change w 0 + w 0 * ((u : R) - 1) = _
    ring
  change LinearMap.det (levelHom 1 ⟨diag 0 u, h⟩) = u
  nontriviality R
  rw [this, LinearMap.det_smul, LinearMap.det_id]; simp

/-- Moving a unit along the diagonal changes it by an elementary map. -/
theorem diag_mul_diag_inv_mem {i j : ℕ} (hij : i ≠ j) (u : Rˣ) :
    diag i u * (diag j u)⁻¹ ∈ elementary R := by
  have p1 (k : ℕ) : proj {k} = (matUnit k k 1 : StableEnd R) := by simp [proj]
  have h : IsShift (proj {i} : StableEnd R) (matUnit j i 1) (matUnit i j 1) :=
    ⟨by simp [p1, matUnit_mul], by simp [p1, matUnit_mul], by simp [p1, matUnit_mul],
      by rw [p1]; exact matUnit_mul_of_ne hij _ _ _ _,
      by rw [p1]; exact matUnit_mul_of_ne hij.symm _ _ _ _⟩
  obtain ⟨e, he, e'⟩ := exists_elementary_mul_shift (B := {j})
    (Finset.disjoint_singleton.mpr hij) h (by simp [p1, matUnit_mul]) (by simp [p1, matUnit_mul])
    ⟨diag i u, diag_mem_corner i (Finset.mem_singleton_self i) u⟩
  convert he using 1
  refine Units.ext ?_
  rw [e', Units.val_mul, ← map_inv]
  congr 1
  change _ = (1 + matUnit j i 1 * ((((diag i u)⁻¹ : (StableEnd R)ˣ) : StableEnd R) - 1) *
    matUnit i j 1 : StableEnd R)
  rw [← map_inv, diag_val, diag_val, add_sub_cancel_left, matUnit_mul_same, matUnit_mul_same]
  simp

variable (R)

/-- The map `Rˣ → K₁(R)`. -/
noncomputable def unitsToKOne : Rˣ →* KOne R :=
  (QuotientGroup.mk' ((elementary R).subgroupOf (stableGL R))).comp
    ((diag 0).codRestrict (stableGL R) (diag_mem_stableGL 0))

/-- A unit whose diagonal map is elementary is `1`, over every commutative ring. -/
theorem unitsToKOne_injective : Function.Injective (unitsToKOne R) := by
  rw [injective_iff_map_eq_one]
  intro u hu
  have : diag 0 u ∈ elementary R :=
    Subgroup.mem_subgroupOf.mp ((QuotientGroup.eq_one_iff _).mp hu)
  have m := diag_mem_corner (R := R) 0 (A := Finset.range 1) (by simp) u
  have := levelDet_elementary this m
  rw [levelDet_diag] at this
  exact Units.ext this

/-! ## Euclidean domains -/

section Euclidean

variable (E : Type*) [EuclideanDomain E]

/-- The elementary maps on the first `N` coordinates. -/
noncomputable abbrev levelE (N : ℕ) : Subgroup (StableEnd E)ˣ := elementary E ⊓ levelGL E N

variable {E}

theorem elem_mem_levelE {N i j : ℕ} (h : i ≠ j) (hi : i < N) (hj : j < N) (c : E) :
    elem i j h c ∈ levelE E N := ⟨elem_mem_elementary h c, elem_mem_levelGL h hi hj c⟩

theorem elem_apply {i j : ℕ} (h : i ≠ j) (c : E) (v : ℕ →₀ E) (k : ℕ) :
    ((elem i j h c : (StableEnd E)ˣ) : StableEnd E) v k = v k + if i = k then c * v j else 0 := by
  change (v + matUnit i j c v) k = _
  rw [matUnit_apply, Finsupp.add_apply, Finsupp.single_apply, mul_comm]

/-- The Euclidean algorithm on two coordinates. -/
theorem exists_clear_one {N : ℕ} (a b : E) : ∀ i j : ℕ, i ≠ j → i < N → j < N →
    ∀ v : ℕ →₀ E, v i = a → v j = b → ∃ u ∈ levelE E N,
      ((u : StableEnd E) v i = 0 ∨ (u : StableEnd E) v j = 0) ∧
        ∀ k, k ≠ i → k ≠ j → (u : StableEnd E) v k = v k := by
  induction a, b using EuclideanDomain.GCD.induction with
  | H0 b => exact fun i j _ _ _ v hi _ => ⟨1, one_mem _, Or.inl hi, fun _ _ _ => rfl⟩
  | H1 a b _ ih =>
    intro i j h hi hj v ha hb
    set w := ((elem j i h.symm (-(b / a)) : (StableEnd E)ˣ) : StableEnd E) v with hw
    have w1 : w i = a := by rw [hw, elem_apply, if_neg h.symm, add_zero, ha]
    have w2 : w j = b % a := by
      rw [hw, elem_apply, if_pos rfl, ha, hb, EuclideanDomain.mod_eq_sub_mul_div]; ring
    obtain ⟨u, hu, h1, h2⟩ := ih j i h.symm hj hi w w2 w1
    refine ⟨u * elem j i h.symm (-(b / a)), mul_mem hu (elem_mem_levelE _ hj hi _), h1.symm, ?_⟩
    intro k hk hk'
    refine (h2 k hk' hk).trans ?_
    rw [hw, elem_apply, if_neg (Ne.symm hk'), add_zero]

theorem exists_clear {N : ℕ} {i j : ℕ} (h : i ≠ j) (hi : i < N) (hj : j < N) (v : ℕ →₀ E) :
    ∃ u ∈ levelE E N, (u : StableEnd E) v j = 0 ∧
        ∀ k, k ≠ i → k ≠ j → (u : StableEnd E) v k = v k := by
  obtain ⟨u, hu, h1 | h1, h2⟩ := exists_clear_one _ _ i j h hi hj v rfl rfl
  · refine ⟨elem j i h.symm (-1) * (elem i j h 1 * u), mul_mem (elem_mem_levelE _ hj hi _)
      (mul_mem (elem_mem_levelE _ hi hj _) hu), ?_, fun k hk hk' => ?_⟩
    · change ((elem j i h.symm (-1) : (StableEnd E)ˣ) : StableEnd E)
        (((elem i j h 1 : (StableEnd E)ˣ) : StableEnd E) ((u : StableEnd E) v)) j = 0
      simp [elem_apply, h, h1]
    · change ((elem j i h.symm (-1) : (StableEnd E)ˣ) : StableEnd E)
        (((elem i j h 1 : (StableEnd E)ˣ) : StableEnd E) ((u : StableEnd E) v)) k = v k
      simp [elem_apply, Ne.symm hk, Ne.symm hk', h2 k hk hk']
  · exact ⟨u, hu, h1, h2⟩

/-- Elementary maps on `N + 1` coordinates clear the first `N` entries of any vector. -/
theorem exists_clear_range (N : ℕ) (v : ℕ →₀ E) :
    ∃ u ∈ levelE E (N + 1), ∀ k < N, (u : StableEnd E) v k = 0 := by
  suffices ∀ m ≤ N, ∃ u ∈ levelE E (N + 1), ∀ k < m, (u : StableEnd E) v k = 0 from this N le_rfl
  intro m
  induction m with
  | zero => exact fun _ => ⟨1, one_mem _, by simp⟩
  | succ m ih =>
    intro hm
    obtain ⟨u, hu, h1⟩ := ih (by omega)
    obtain ⟨w, hw, h2, h3⟩ := exists_clear (E := E) (N := N + 1) (i := N) (j := m)
      (by omega) (by omega) (by omega) ((u : StableEnd E) v)
    refine ⟨w * u, mul_mem hw hu, fun k hk => ?_⟩
    change (w : StableEnd E) ((u : StableEnd E) v) k = 0
    rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
    · rw [h3 k (by omega) (by omega), h1 k hk]
    · exact h2

theorem proj_range_succ (N : ℕ) :
    (proj (Finset.range (N + 1)) : StableEnd R) = proj (Finset.range N) + matUnit N N 1 := by
  rw [proj, Finset.sum_range_succ, proj]

/-- An element of `GL_{N+1}` that fixes the last basis vector and the last coordinate lies in
`GL_N`. -/
theorem mem_levelGL_of_last {N : ℕ} {g : (StableEnd R)ˣ} (hg : g ∈ levelGL R (N + 1))
    (h1 : ((g : StableEnd R) - 1) * matUnit N N 1 = 0)
    (h2 : matUnit N N 1 * ((g : StableEnd R) - 1) = 0) : g ∈ levelGL R N := by
  obtain ⟨a, b⟩ := hg
  rw [proj_range_succ] at a b
  rw [add_mul, h2, add_zero] at a
  rw [mul_add, h1, add_zero] at b
  exact ⟨a, b⟩

variable (E)

/-- Every element of `GL(E)` is a product of elementary maps and diagonal units. -/
theorem stableGL_le : stableGL E ≤ elementary E ⊔ (diag (R := E) 0).range := by
  set H := elementary E ⊔ (diag (R := E) 0).range with hH
  have hE : elementary E ≤ H := le_sup_left
  have hD (i : ℕ) (u : Eˣ) : diag i u ∈ H := by
    have h0 : diag 0 u ∈ H := (le_sup_right : _ ≤ H) ⟨u, rfl⟩
    rcases eq_or_ne i 0 with rfl | h
    · exact h0
    · simpa using mul_mem (hE (diag_mul_diag_inv_mem h u)) h0
  refine iSup_le fun N => ?_
  induction N with
  | zero =>
    rintro g ⟨a, _⟩
    have : (g : StableEnd E) = 1 := by
      rw [← sub_eq_zero, ← a]; simp [proj]
    rw [Units.ext (this.trans Units.val_one.symm)]
    exact one_mem _
  | succ N ih =>
    intro g hg
    obtain ⟨u, hu, hu0⟩ := exists_clear_range N ((g : StableEnd E) (Finsupp.single N 1))
    set B := u * g with hB
    have hBl : B ∈ levelGL E (N + 1) := mul_mem hu.2 hg
    set a := (B : StableEnd E) (Finsupp.single N 1) N with ha
    have hBN : (B : StableEnd E) (Finsupp.single N 1) = Finsupp.single N a := by
      refine Finsupp.ext fun k => ?_
      rcases lt_trichotomy k N with hk | rfl | hk
      · rw [Finsupp.single_eq_of_ne (by omega)]; exact hu0 k hk
      · rw [Finsupp.single_eq_same]
      · rw [levelGL_apply_of_le hBl hk, Finsupp.single_eq_of_ne (by omega),
          Finsupp.single_eq_of_ne (by omega)]
    have hainv : a * ((B⁻¹ : (StableEnd E)ˣ) : StableEnd E) (Finsupp.single N 1) N = 1 := by
      have : ((B⁻¹ : (StableEnd E)ˣ) : StableEnd E) ((B : StableEnd E) (Finsupp.single N 1)) =
          Finsupp.single N 1 := congrArg (fun f : StableEnd E => f _) (Units.inv_mul B)
      have s : (Finsupp.single N a : ℕ →₀ E) = a • Finsupp.single N 1 := by simp
      rw [hBN, s, map_smul] at this
      simpa using congrArg (fun v : ℕ →₀ E => v N) this
    let α : Eˣ := Units.mkOfMulEqOne _ _ hainv
    set C := (diag N α)⁻¹ * B with hC
    have hCl : C ∈ levelGL E (N + 1) :=
      mul_mem (inv_mem (diag_mem_corner N (Finset.self_mem_range_succ N) α)) hBl
    set q : StableEnd E := matUnit N N 1 with hq
    set P : StableEnd E := proj (Finset.range N) with hP
    have qq : q * q = q := by simp [hq, matUnit_mul]
    have Pq : P * q = 0 := by
      rw [hP, proj, Finset.sum_mul]
      exact Finset.sum_eq_zero fun i hi =>
        matUnit_mul_of_ne (Finset.mem_range.mp hi).ne _ _ _ _
    have Bq : (B : StableEnd E) * q = (diag N α : StableEnd E) * q := by
      refine LinearMap.ext fun v => ?_
      have s : (Finsupp.single N (v N) : ℕ →₀ E) = v N • Finsupp.single N 1 := by simp
      rw [diag_val, hq, add_mul, one_mul, matUnit_mul_same, Module.End.mul_apply,
        LinearMap.add_apply, matUnit_apply, matUnit_apply, mul_one, s, map_smul, hBN, ← s,
        Finsupp.smul_single, ← Finsupp.single_add]
      congr 1
      change v N * a = v N + v N * (1 * (a - 1))
      ring
    have Cq : ((C : StableEnd E) - 1) * q = 0 := by
      rw [sub_mul, one_mul, hC, Units.val_mul, mul_assoc, Bq, ← mul_assoc, Units.inv_mul,
        one_mul, sub_self]
    have CP : ((C : StableEnd E) - 1) * P = C - 1 := by
      have := hCl.2
      rwa [proj_range_succ, mul_add, Cq, add_zero] at this
    set y : StableEnd E := q * ((C : StableEnd E) - 1) with hy
    have yP : y * P = y := by rw [hy, mul_assoc, CP]
    have qy : q * y = y := by rw [hy, ← mul_assoc, qq]
    have pN : proj {N} = q := by simp [proj, hq]
    obtain ⟨r, hr, hr'⟩ := exists_elementary (R := E) (A := {N}) (B := Finset.range N)
      (y := y) (by simp) (by rw [pN, qy]) yP
    have yq : y * q = 0 := by rw [hy, mul_assoc, Cq, mul_zero]
    have yy : y * y = 0 := by nth_rw 2 [← qy]; rw [← mul_assoc, yq, zero_mul]
    have hrl : r ∈ levelGL E (N + 1) := by
      have e : (r : StableEnd E) - 1 = y := by rw [hr', add_sub_cancel_left]
      refine ⟨?_, ?_⟩
      · rw [e, proj_range_succ, add_mul]
        change P * y + q * y = y
        rw [qy]; nth_rw 1 [← qy]; rw [← mul_assoc, Pq, zero_mul, zero_add]
      · rw [e, proj_range_succ, mul_add]
        change y * P + y * q = y
        rw [yP, yq, add_zero]
    have rinv : ((r⁻¹ : (StableEnd E)ˣ) : StableEnd E) = 1 - y := by
      refine Units.inv_eq_of_mul_eq_one_right ?_
      rw [hr', add_mul, one_mul, mul_sub, mul_one, yy, sub_zero, sub_add_cancel]
    have hA1 : ((C * r⁻¹ : (StableEnd E)ˣ) : StableEnd E) - 1 = (C - 1) - y := by
      have e : ((C : StableEnd E) - 1) * y = 0 := by rw [hy, ← mul_assoc, Cq, zero_mul]
      rw [sub_mul, one_mul, sub_eq_zero] at e
      rw [Units.val_mul, rinv, mul_sub, mul_one, e]; abel
    have hA : C * r⁻¹ ∈ levelGL E N := by
      refine mem_levelGL_of_last E (mul_mem hCl (inv_mem hrl)) ?_ ?_
      · rw [hA1, sub_mul, Cq, yq, sub_zero]
      · rw [hA1, mul_sub, qy, ← hy, sub_self]
    have : g = u⁻¹ * (diag N α * ((C * r⁻¹) * r)) := by
      rw [hC, hB]; group
    rw [this]
    exact mul_mem (inv_mem (hE hu.1)) (mul_mem (hD N α) (mul_mem (ih hA) (hE hr)))

theorem unitsToKOne_surjective : Function.Surjective (unitsToKOne E) := by
  intro x
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
  have key : elementary E ⊔ (diag (R := E) 0).range ≤
      ((unitsToKOne E).range.comap (QuotientGroup.mk' ((elementary E).subgroupOf
        (stableGL E)))).map (stableGL E).subtype := by
    refine sup_le (fun e he => ?_) ?_
    · refine ⟨⟨e, elementary_le_stableGL he⟩, ⟨1, ?_⟩, rfl⟩
      rw [map_one]
      exact ((QuotientGroup.eq_one_iff _).mpr (Subgroup.mem_subgroupOf.mpr he)).symm
    · rintro _ ⟨u, rfl⟩
      exact ⟨⟨diag 0 u, diag_mem_stableGL 0 u⟩, ⟨u, rfl⟩, rfl⟩
  obtain ⟨g', ⟨u, hu⟩, e⟩ := key (stableGL_le E g.2)
  obtain rfl : g' = g := Subtype.ext e
  exact ⟨u, hu⟩

/-- **`K₁` of a Euclidean domain is its group of units**, by the class of the diagonal map with
entries `u, 1, 1, …`. This covers fields and `ℤ`. -/
noncomputable def kOneEquivUnits : Eˣ ≃* KOne E :=
  MulEquiv.ofBijective (unitsToKOne E) ⟨unitsToKOne_injective E, unitsToKOne_surjective E⟩

end Euclidean

end KTheory

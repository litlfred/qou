import MathlibExt.PlaceApprox
import MathlibExt.LatticeCosetFinite
import MathlibExt.PiExtendScalars
import MathlibExt.MixedStar
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Reduction theory for a lattice ring

Let `E` be a commutative star ring with places `P` on which the squared length is definite
(`PlaceDefinite`), `σ : R → E` a lattice ring with `R` a domain (`PlaceLattice`), and `L` a
fraction ring of `R` whose embedding `σL : L → E` extends `σ` (`PlaceFrac`). Assume rounding and
simultaneous approximation for `R` in `E` (`Approx`, proved from a `ℤ`-basis in
`MathlibExt/PlaceApprox.lean`) and unit balance (`UnitBalance`; for a number field it is Dirichlet's
unit theorem). Then there are constants `t, c` and finitely many `R`-linear automorphisms
`X'` of `L^N` such that every `g ∈ GL_N(E)` becomes Siegel after composing with some `X'` and
some `γ` preserving `R^N`: `exists_siegel_cover`.

The proof builds a greedy frame: at each step it takes an integral vector of least height off
the span of the earlier ones, balances it by a unit and size-reduces it by rounding. Simultaneous
approximation bounds the ratio of consecutive norms and the denominators of lattice vectors
along the frame, so the frame spans a lattice between `m R^N` and `R^N` for a fixed `m ≠ 0`,
and there are finitely many such lattices up to `GL_N(R)`. Linear algebra over `L` uses its
field structure as the fraction field of the domain `R`.

Reference: A. Borel, *Introduction aux groupes arithmétiques*, §1 and §15.
-/

open StarDot Finset

/-- The squared length on `E` is definite, and every non-unit of `E` is a zero divisor. -/
class PlaceDefinite (E : Type*) [CommRing E] [StarRing E] : Prop where
  dot_self_eq_zero : ∀ {n : Type} [Fintype n] (y : n → E), dot y y = 0 → y = 0
  exists_mul_eq_zero : ∀ e : E, ¬IsUnit e → ∃ f, f ≠ 0 ∧ f * e = 0

instance (α β : Type*) : PlaceDefinite ((α → ℝ) × (β → ℂ)) :=
  ⟨fun _ h => StarDot.dot_self_eq_zero h, fun _ h => StarDot.exists_mul_eq_zero h⟩

namespace PlaceNorm

variable {E : Type*} [CommRing E] [StarRing E] {ι : Type*} [Fintype ι] {P : PlaceNorm E ι}
  {R : Type*} [CommRing R] {A : PlaceLattice P R}

/-- An extension of a lattice ring `σ : R → E` to an `R`-algebra `L`. -/
class PlaceFrac (A : PlaceLattice P R) (L : Type*) [CommRing L] [Algebra R L] where
  /-- The embedding of `L`. -/
  σL : L →+* E
  comp : ∀ a : R, σL (algebraMap R L a) = A.σ a

variable (A) in
/-- Rounding and simultaneous approximation for the lattice ring `R` in `E`. -/
def Approx : Prop := ∃ c : ℝ, 0 < c ∧
  (∀ μ : E, ∃ α : R, ∀ w, P.nap w (μ - A.σ α) ≤ c) ∧ ∀ M : ℕ, 0 < M → ∀ μ : E,
    ∃ γ α : R, γ ≠ 0 ∧ ∀ w, P.nap w (A.σ γ) ≤ M * c ∧ P.nap w (A.σ γ * μ - A.σ α) ≤ c / M

variable (A) in
/-- Units balance squared lengths up to `ρ`: every element of nonzero norm becomes balanced after
multiplying by `ū u` for a unit `u` of `R`. For a number field this is the multiplicative form
of Dirichlet's unit theorem. -/
def UnitBalance (ρ : ℝ) : Prop :=
  ∀ e : E, P.norm e ≠ 0 → ∃ u : Rˣ, P.Balanced ρ (star (A.σ u) * A.σ u * e)

/-- Units of a lattice ring have norm one. -/
theorem _root_.PlaceLattice.norm_unit [Nontrivial R] (u : Rˣ) : P.norm (A.σ u) = 1 := by
  have h1 := A.one_le_norm _ u.ne_zero
  have h2 := A.one_le_norm _ (u⁻¹).ne_zero
  have h3 : P.norm (A.σ u) * P.norm (A.σ ↑u⁻¹) = 1 := by
    rw [← map_mul, ← map_mul, Units.mul_inv, map_one, map_one]
  nlinarith

/-- Finitely many vectors of `R^N` are bounded at every place. -/
theorem _root_.PlaceLattice.finite_vec_le (A : PlaceLattice P R) (N : ℕ) (r : ℝ) :
    {x : Fin N → R | ∀ i w, P.nap w (A.σ (x i)) ≤ r}.Finite := by
  refine (Set.Finite.pi (t := fun _ : Fin N => _) fun _ => A.finite_le r).subset fun x hx => ?_
  simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_setOf_eq]
  exact fun i w => hx i w

variable [IsDomain R] {L : Type*} [CommRing L] [Algebra R L] [IsFractionRing R L] [PlaceFrac A L]
  [PlaceDefinite E]

local notation "σL" => PlaceFrac.σL (A := A) (L := L)

omit [PlaceFrac A L] [PlaceDefinite E] in
theorem alg_ne_zero {a : R} (h : a ≠ 0) : algebraMap R L a ≠ 0 :=
  IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors (mem_nonZeroDivisors_of_ne_zero h)

section Frame

variable {N : ℕ} (g : (Fin N → E) ≃ₗ[E] (Fin N → E))

variable (L) in
/-- An integral vector as a vector of `L^N`. -/
def kvec (x : Fin N → R) : Fin N → L := fun i => (algebraMap R L (x i))

variable (A) in
/-- An integral vector as a vector of `E^N`. -/
noncomputable def ivec (x : Fin N → R) : Fin N → E := fun i => A.σ (x i)

variable (A) in
/-- The frame vectors `g x_j` of a sequence of integral vectors. -/
noncomputable def frame (xs : ℕ → Fin N → R) : ℕ → Fin N → E := fun j => g (ivec A (xs j))

/-- For `L`-independent integral vectors, the Gram–Schmidt lengths of the frame are units of
`E`: the vectors stay independent over `E` (base change), and over `E` a vector with a
non-unit length would give an `E`-relation. -/
theorem isUnit_dot_gs_frame {xs : ℕ → Fin N → R} {k : ℕ}
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) {j : ℕ} (hj : j < k) :
    IsUnit (dot (gs (frame A g xs) j) (gs (frame A g xs) j)) := by
  letI : Field L := IsFractionRing.toField R
  letI : Algebra L E := (σL).toAlgebra
  have hE : LinearIndependent (E) fun i : Fin k => ivec A (xs i) := by
    have h := LinearMap.linearIndependent_algebraMap (A := E) hli
    convert h using 2 with i
    funext l
    simp only [ivec, kvec, RingHom.algebraMap_toAlgebra, PlaceFrac.comp]
  have hg : LinearIndependent (E) fun i : Fin k => frame A g xs i :=
    hE.map' g.toLinearMap g.ker
  refine isUnit_dot_gs _ (fun y => PlaceDefinite.dot_self_eq_zero y) (fun e => PlaceDefinite.exists_mul_eq_zero e)
    fun a ha => hg.eq_zero_of_smul_mem_span ⟨j, hj⟩ a (Submodule.span_mono ?_ ha)
  rintro _ ⟨i, hi, rfl⟩
  refine ⟨⟨i, (Set.mem_Iio.mp hi).trans hj⟩, ⟨Set.mem_univ _, fun h => ?_⟩, rfl⟩
  have := congrArg Fin.val (Set.mem_singleton_iff.mp h)
  exact absurd this (ne_of_lt (Set.mem_Iio.mp hi))

theorem ivec_comb (a : R) (y : Fin N → R) (s : Finset ℕ) (cs : ℕ → R)
    (xs : ℕ → Fin N → R) :
    ivec A (a • y - ∑ i ∈ s, cs i • xs i) =
      A.σ (a) • ivec A y - ∑ i ∈ s, A.σ (cs i) • ivec A (xs i) := by
  funext l
  simp [ivec, Finset.sum_apply, map_sum]

theorem kvec_comb (a : R) (y : Fin N → R) (s : Finset ℕ) (cs : ℕ → R)
    (xs : ℕ → Fin N → R) :
    kvec L (a • y - ∑ i ∈ s, cs i • xs i) = (algebraMap R L a) • kvec L y - ∑ i ∈ s, (algebraMap R L (cs i)) • kvec L (xs i) := by
  letI : Field L := IsFractionRing.toField R
  funext l
  simp [kvec, Finset.sum_apply, Algebra.smul_def]

variable (L) in
/-- The span `W_k` of the first `k` vectors, in `L^N`. -/
def wspan (xs : ℕ → Fin N → R) (k : ℕ) : Submodule L (Fin N → L) :=
  Submodule.span L (Set.range fun i : Fin k => kvec L (xs i))

theorem kvec_mem_wspan (xs : ℕ → Fin N → R) {k i : ℕ} (hi : i < k) : kvec L (xs i) ∈ wspan L xs k :=
  Submodule.subset_span ⟨⟨i, hi⟩, rfl⟩

/-- Changing `y` to `a y` minus integral multiples of the first `k` vectors, with `a ≠ 0`, does
not change whether `y` lies in `W_k`. -/
theorem comb_mem_wspan_iff (xs : ℕ → Fin N → R) (k : ℕ) {a : R} (ha : a ≠ 0)
    (y : Fin N → R) (cs : ℕ → R) :
    kvec L (a • y - ∑ i ∈ Finset.range k, cs i • xs i) ∈ wspan L xs k ↔ kvec L y ∈ wspan L xs k := by
  letI : Field L := IsFractionRing.toField R
  have hs : ∑ i ∈ Finset.range k, (algebraMap R L (cs i)) • kvec L (xs i) ∈ wspan L xs k :=
    Submodule.sum_mem _ fun i hi => Submodule.smul_mem _ _
      (kvec_mem_wspan xs (Finset.mem_range.mp hi))
  have ha' : (algebraMap R L a) ≠ 0 := alg_ne_zero ha
  rw [kvec_comb, Submodule.sub_mem_iff_left _ hs, Submodule.smul_mem_iff _ ha']

/-- The projection below `k` of the frame vector of `a y` minus integral multiples of the first
`k` vectors is `a` times that of `y`. -/
theorem proj_frame_comb (xs : ℕ → Fin N → R) {k : ℕ}
    (hu : ∀ i < k, IsUnit (dot (gs (frame A g xs) i) (gs (frame A g xs) i))) (a : R)
    (y : Fin N → R) (cs : ℕ → R) :
    proj (frame A g xs) k (g (ivec A (a • y - ∑ i ∈ Finset.range k, cs i • xs i))) =
      A.σ (a) • proj (frame A g xs) k (g (ivec A y)) := by
  rw [ivec_comb, map_sub, map_smul, map_sum, proj_sub, proj_smul]
  have : ∑ i ∈ Finset.range k, g (A.σ (cs i) • ivec A (xs i)) =
      ∑ i ∈ Finset.range k, A.σ (cs i) • frame A g xs i :=
    Finset.sum_congr rfl fun i _ => map_smul g _ _
  rw [this, proj_sum_smul_v _ hu, sub_zero]

variable (A) in
/-- The squared length, in `E`, of the projection below `k` of the frame vector of `y`. -/
noncomputable def hdot (xs : ℕ → Fin N → R) (k : ℕ) (y : Fin N → R) : E :=
  dot (proj (frame A g xs) k (g (ivec A y))) (proj (frame A g xs) k (g (ivec A y)))

variable (A) in
/-- The height of `y` at level `k`: the norm of `hdot`. -/
noncomputable def hgt (xs : ℕ → Fin N → R) (k : ℕ) (y : Fin N → R) : ℝ :=
  P.norm (hdot A g xs k y)

/-- The sequence `xs` with its `k`-th vector replaced by `y`. -/
def ins (xs : ℕ → Fin N → R) (k : ℕ) (y : Fin N → R) : ℕ → Fin N → R :=
  fun j => if j = k then y else xs j

theorem frame_ins_of_lt (xs : ℕ → Fin N → R) {k : ℕ} (y : Fin N → R) {i : ℕ} (hi : i < k) :
    frame A g (ins xs k y) i = frame A g xs i := by
  simp [frame, ins, hi.ne]

theorem linearIndependent_ins (xs : ℕ → Fin N → R) {k : ℕ}
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) {y : Fin N → R}
    (hy : kvec L y ∉ wspan L xs k) :
    LinearIndependent L fun i : Fin (k + 1) => kvec L (ins xs k y i) := by
  letI : Field L := IsFractionRing.toField R
  have : (fun i : Fin (k + 1) => kvec L (ins xs k y i)) =
      Fin.snoc (fun i : Fin k => kvec L (xs i)) (kvec L y) := by
    funext i
    refine Fin.lastCases ?_ (fun i => ?_) i
    · simp [ins]
    · simp [ins, Fin.snoc_castSucc, (Fin.is_lt i).ne]
  rw [this, linearIndependent_fin_snoc]
  exact ⟨hli, hy⟩

/-- The `k`-th Gram–Schmidt vector after inserting `y` is the projection of `g y`. -/
theorem gs_ins (xs : ℕ → Fin N → R) (k : ℕ) (y : Fin N → R) :
    gs (frame A g (ins xs k y)) k = proj (frame A g xs) k (g (ivec A y)) := by
  rw [gs_eq_proj, proj_congr (fun i hi => frame_ins_of_lt (A := A) g xs y hi)]
  simp only [frame, ins, if_true]
  rfl

/-- Off `W_k` the squared length is a unit. -/
theorem isUnit_hdot (xs : ℕ → Fin N → R) {k : ℕ}
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) {y : Fin N → R}
    (hy : kvec L y ∉ wspan L xs k) : IsUnit (hdot A g xs k y) := by
  letI : Field L := IsFractionRing.toField R
  have := isUnit_dot_gs_frame (A := A) g (linearIndependent_ins xs hli hy) (Nat.lt_succ_self k)
  rwa [gs_ins] at this

theorem isUnit_dot_gs_lt (xs : ℕ → Fin N → R) {k : ℕ}
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) :
    ∀ i < k, IsUnit (dot (gs (frame A g xs) i) (gs (frame A g xs) i)) :=
  fun _ hi => isUnit_dot_gs_frame (A := A) g hli hi

/-- `hdot` of an integral combination. -/
theorem hdot_comb (xs : ℕ → Fin N → R) {k : ℕ}
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) (a : R) (y : Fin N → R)
    (cs : ℕ → R) :
    hdot A g xs k (a • y - ∑ i ∈ Finset.range k, cs i • xs i) =
      star (A.σ (a)) * A.σ (a) * hdot A g xs k y := by
  letI : Field L := IsFractionRing.toField R
  rw [hdot, proj_frame_comb (A := A) g xs (isUnit_dot_gs_lt (A := A) g xs hli), dot_smul_left, dot_smul_right,
    ← mul_assoc, hdot]

/-- The height of `ε y` minus integral multiples of the first `k` vectors, for a unit `ε`, is the
height of `y`. -/
theorem hgt_comb_unit (xs : ℕ → Fin N → R) {k : ℕ}
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) (ε : Rˣ) (y : Fin N → R)
    (cs : ℕ → R) :
    hgt A g xs k ((ε : R) • y - ∑ i ∈ Finset.range k, cs i • xs i) = hgt A g xs k y := by
  letI : Field L := IsFractionRing.toField R
  rw [hgt, hdot_comb (A := A) g xs hli, map_mul, P.norm_star_mul, A.norm_unit, one_pow, one_mul, hgt]

/-- **Bounded representatives.** Off `W_k`, every `y` of height at most `B` has, up to a unit
and integral multiples of the first `k` vectors, a representative of the same height, balanced,
with every coordinate bounded at every place by a constant depending only on `B`. -/
theorem exists_bounded (xs : ℕ → Fin N → R) {k : ℕ}
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) (hA : Approx A) {ρ : ℝ} (hρ : 0 ≤ ρ)
    (hb : UnitBalance A ρ) (B : ℝ) : ∃ r : ℝ, ∀ y : Fin N → R, kvec L y ∉ wspan L xs k → hgt A g xs k y ≤ B →
      ∃ y' : Fin N → R, kvec L y' ∉ wspan L xs k ∧ hgt A g xs k y' = hgt A g xs k y ∧
        P.Balanced ρ (hdot A g xs k y') ∧
        ∀ l w, P.nap w (A.σ (y' l)) ≤ r := by
  letI : Field L := IsFractionRing.toField R
  obtain ⟨c, hc, hround, -⟩ := hA
  set v := frame A g xs
  set G : Fin N → Fin N → E := fun l m => g.symm (Pi.single m 1) l
  set Gs := ∑ l, ∑ m, ∑ w, P.nap w (G l m)
  set Vs := ∑ l ∈ Finset.range k, ∑ m, ∑ w, P.nap w (v l m)
  refine ⟨Gs * (max 1 (ρ * B) + c * Vs), fun y hy hB => ?_⟩
  have hn : P.norm (hdot A g xs k y) ≠ 0 :=
    ((isUnit_hdot (A := A) g xs hli hy).map P.norm).ne_zero
  obtain ⟨ε, hε⟩ := hb _ hn
  set Y1 := g (ivec A ((ε : R) • y))
  obtain ⟨b, hbY⟩ := exists_sub_proj v k Y1
  choose cs hcs using fun l => hround (b l)
  set y' := (ε : R) • y - ∑ i ∈ Finset.range k, cs i • xs i
  have hε0 : (ε : R) ≠ 0 := ε.ne_zero
  have hy' : kvec L y' ∉ wspan L xs k := by rwa [comb_mem_wspan_iff xs k hε0]
  have hgt' : hgt A g xs k y' = hgt A g xs k y := hgt_comb_unit (A := A) g xs hli ε y cs
  have hdot' : hdot A g xs k y' =
      star (A.σ (ε)) * A.σ (ε) *
        hdot A g xs k y := hdot_comb (A := A) g xs hli _ y cs
  have hbal' : P.Balanced ρ (hdot A g xs k y') := by rw [hdot']; exact hε
  refine ⟨y', hy', hgt', hbal', fun l w => ?_⟩
  set M := max 1 (ρ * B)
  have hM1 : 1 ≤ M := le_max_left _ _
  -- the frame vector of `y'` is its projection plus a combination with small coefficients
  set Pv := proj v k (g (ivec A y'))
  have hsmul : ivec A ((ε : R) • y) = A.σ (ε) • ivec A y := by
    funext m
    simp [ivec]
  have hPv : Pv = proj v k Y1 := by
    simp only [Pv, Y1, y', v]
    rw [proj_frame_comb (A := A) g xs (isUnit_dot_gs_lt (A := A) g xs hli), hsmul, map_smul, proj_smul]
  have hZ : g (ivec A y') = Pv + ∑ l ∈ Finset.range k, (b l - A.σ (cs l)) • v l := by
    have h1 : Y1 = proj v k Y1 + ∑ l ∈ Finset.range k, b l • v l := by
      rw [← hbY, add_sub_cancel]
    have hY : A.σ (ε) • g (ivec A y) = Y1 := by
      simp only [Y1]
      rw [hsmul, map_smul]
    have h2 : ∑ x ∈ Finset.range k, g (A.σ (cs x) • ivec A (xs x)) =
        ∑ x ∈ Finset.range k, A.σ (cs x) • v x :=
      Finset.sum_congr rfl fun x _ => map_smul g _ _
    simp only [y']
    rw [ivec_comb, map_sub, map_sum, map_smul, hY, h2, h1, ← hPv]
    simp only [sub_smul, Finset.sum_sub_distrib]
    abel
  -- the bound at a place for a projected coordinate
  have hPm (m : Fin N) : P.nap w (Pv m) ≤ M := by
    have ht : P.nap w (hdot A g xs k y') ≤ M := by
      have h1 := (hbal' w).1
      rw [← hgt, hgt'] at h1
      have h2 : P.nap w (hdot A g xs k y') ^ P.deg ≤ ρ * B :=
        h1.trans (mul_le_mul_of_nonneg_left hB hρ)
      by_cases h3 : P.nap w (hdot A g xs k y') ≤ 1
      · exact h3.trans hM1
      · push_neg at h3
        exact (le_self_pow₀ h3.le P.deg_pos.ne').trans (h2.trans (le_max_right _ _))
    have hs : P.nap w (Pv m) ^ 2 ≤ P.nap w (hdot A g xs k y') := by
      rw [hdot, P.nap_dot_self]
      exact Finset.single_le_sum (f := fun m' => P.nap w (Pv m') ^ 2)
        (fun _ _ => sq_nonneg _) (Finset.mem_univ m)
    by_cases h4 : P.nap w (Pv m) ≤ 1
    · exact h4.trans hM1
    · push_neg at h4
      nlinarith
  have hcV (m : Fin N) : ∑ l ∈ Finset.range k, P.nap w (v l m) ≤ Vs :=
    Finset.sum_le_sum fun l _ => (Finset.single_le_sum (f := fun m' => ∑ w', P.nap w' (v l m'))
      (fun _ _ => Finset.sum_nonneg fun _ _ => P.nap_nonneg _ _) (Finset.mem_univ m)).trans'
      (Finset.single_le_sum (f := fun w' => P.nap w' (v l m))
        (fun _ _ => P.nap_nonneg _ _) (Finset.mem_univ w))
  have hZm (m : Fin N) : P.nap w (g (ivec A y') m) ≤ M + c * Vs := by
    rw [hZ, Pi.add_apply, Finset.sum_apply]
    refine (P.nap_add_le w _ _).trans (add_le_add (hPm m) ?_)
    refine (P.nap_sum_le w _ _).trans ?_
    calc ∑ l ∈ Finset.range k, P.nap w (((b l - A.σ (cs l)) • v l) m)
        ≤ ∑ l ∈ Finset.range k, c * P.nap w (v l m) := Finset.sum_le_sum fun l _ => by
          rw [Pi.smul_apply, smul_eq_mul, map_mul]
          exact mul_le_mul_of_nonneg_right (hcs l w) (P.nap_nonneg _ _)
      _ = c * ∑ l ∈ Finset.range k, P.nap w (v l m) := by rw [Finset.mul_sum]
      _ ≤ c * Vs := mul_le_mul_of_nonneg_left (hcV m) hc.le
  -- inverting `g`
  have hexp (z : Fin N → E) : g.symm z l = ∑ m, z m * G l m := by
    conv_lhs => rw [← Finset.univ_sum_single z]
    rw [map_sum, Finset.sum_apply]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [show Pi.single m (z m) = z m • (Pi.single m 1 : Fin N → E) by
      funext j; by_cases h : j = m <;> simp [Pi.single_apply, h], map_smul, Pi.smul_apply,
      smul_eq_mul]
  have hGl : ∑ m, P.nap w (G l m) ≤ Gs :=
    (Finset.sum_le_sum fun m _ => Finset.single_le_sum (f := fun w' => P.nap w' (G l m))
      (fun _ _ => P.nap_nonneg _ _) (Finset.mem_univ w)).trans
      (Finset.single_le_sum (f := fun l' => ∑ m, ∑ w', P.nap w' (G l' m))
        (fun _ _ => Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ =>
          P.nap_nonneg _ _) (Finset.mem_univ l))
  have hM' : 0 ≤ M + c * Vs := by
    have : 0 ≤ Vs := Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ =>
      Finset.sum_nonneg fun _ _ => P.nap_nonneg _ _
    nlinarith
  change P.nap w (ivec A y' l) ≤ _
  rw [← g.symm_apply_apply (ivec A y'), hexp]
  calc P.nap w (∑ m, g (ivec A y') m * G l m)
      ≤ ∑ m, P.nap w (g (ivec A y') m) * P.nap w (G l m) :=
        (P.nap_sum_le w _ _).trans (le_of_eq (Finset.sum_congr rfl fun m _ => map_mul _ _ _))
    _ ≤ ∑ m, (M + c * Vs) * P.nap w (G l m) :=
        Finset.sum_le_sum fun m _ => mul_le_mul_of_nonneg_right (hZm m) (P.nap_nonneg _ _)
    _ = (M + c * Vs) * ∑ m, P.nap w (G l m) := (Finset.mul_sum _ _ _).symm
    _ ≤ (M + c * Vs) * Gs := mul_le_mul_of_nonneg_left hGl hM'
    _ = Gs * (M + c * Vs) := mul_comm _ _

/-- Below dimension `N`, some integral vector lies off `W_k`. -/
theorem exists_not_mem_wspan (xs : ℕ → Fin N → R) {k : ℕ} (hk : k < N) :
    ∃ y : Fin N → R, kvec L y ∉ wspan L xs k := by
  letI : Field L := IsFractionRing.toField R
  by_contra h
  push_neg at h
  have htop : (⊤ : Submodule L (Fin N → L)) ≤ wspan L xs k := by
    rw [← (Pi.basisFun L (Fin N)).span_eq, Submodule.span_le]
    rintro _ ⟨m, rfl⟩
    have := h (Pi.single m 1)
    rw [SetLike.mem_coe]
    convert this using 2
    funext j
    by_cases hj : j = m <;> simp [kvec, Pi.single_apply, hj]
  have h1 := Submodule.finrank_mono htop
  rw [finrank_top, Module.finrank_fin_fun] at h1
  have h2 := finrank_range_le_card (R := L) fun i : Fin k => kvec L (xs i)
  rw [Fintype.card_fin] at h2
  exact absurd (h1.trans h2) (not_le.mpr hk)

/-- **A vector of least height.** Off `W_k` the height attains its minimum, at a balanced
vector. -/
theorem exists_min (xs : ℕ → Fin N → R) {k : ℕ} (hk : k < N)
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) (hA : Approx A) {ρ : ℝ}
    (hρ : 0 ≤ ρ) (hb : UnitBalance A ρ) :
    ∃ y : Fin N → R, kvec L y ∉ wspan L xs k ∧ P.Balanced ρ (hdot A g xs k y) ∧
      ∀ y' : Fin N → R, kvec L y' ∉ wspan L xs k → hgt A g xs k y ≤ hgt A g xs k y' := by
  letI : Field L := IsFractionRing.toField R
  obtain ⟨y₁, hy₁⟩ := exists_not_mem_wspan (L := L) xs hk
  obtain ⟨r, hr⟩ := exists_bounded (A := A) g xs hli hA hρ hb (hgt A g xs k y₁)
  set T := {y : Fin N → R | ∀ l w, P.nap w (A.σ (y l)) ≤ r} ∩
    {y | kvec L y ∉ wspan L xs k}
  have hT : T.Finite := (A.finite_vec_le N r).subset Set.inter_subset_left
  obtain ⟨z₁, hz₁W, hz₁h, -, hz₁r⟩ := hr y₁ hy₁ le_rfl
  obtain ⟨y₀, hy₀T, hy₀⟩ := Set.exists_min_image T (hgt A g xs k) hT ⟨z₁, hz₁r, hz₁W⟩
  have hmin : ∀ y' : Fin N → R, kvec L y' ∉ wspan L xs k → hgt A g xs k y₀ ≤ hgt A g xs k y' := by
    intro y' hy'
    by_cases hB : hgt A g xs k y' ≤ hgt A g xs k y₁
    · obtain ⟨z, hzW, hzh, -, hzr⟩ := hr y' hy' hB
      exact (hy₀ z ⟨hzr, hzW⟩).trans hzh.le
    · exact (hy₀ z₁ ⟨hz₁r, hz₁W⟩).trans (hz₁h.le.trans (not_le.mp hB).le)
  have hB₀ : hgt A g xs k y₀ ≤ hgt A g xs k y₁ := (hy₀ z₁ ⟨hz₁r, hz₁W⟩).trans hz₁h.le
  obtain ⟨z₀, hz₀W, hz₀h, hz₀b, -⟩ := hr y₀ hy₀T.2 hB₀
  exact ⟨z₀, hz₀W, hz₀b, fun y' hy' => hz₀h.le.trans (hmin y' hy')⟩

/-- **Size reduction.** Subtracting integral multiples of the first `k` vectors makes every
Gram–Schmidt coefficient of `g y` along them at most `c` at every place, where `c` is a rounding
constant of `R` in `E`. -/
theorem exists_size_reduced (xs : ℕ → Fin N → R) {k : ℕ}
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) {c : ℝ}
    (hround : ∀ μ : E, ∃ α : R, ∀ w, P.nap w (μ - A.σ (α)) ≤ c)
    (y : Fin N → R) :
    ∃ cs : ℕ → R, ∀ i < k, ∀ w, P.nap w (coef (gs (frame A g xs) i)
      (g (ivec A ((1 : R) • y - ∑ l ∈ Finset.range k, cs l • xs l)))) ≤ c := by
  letI : Field L := IsFractionRing.toField R
  set v := frame A g xs
  have hu := isUnit_dot_gs_lt (A := A) g xs hli
  set Z : (ℕ → R) → Fin N → E :=
    fun cs => g (ivec A ((1 : R) • y - ∑ l ∈ Finset.range k, cs l • xs l))
  have hcoef_sub (o a b : Fin N → E) : coef o (a - b) = coef o a - coef o b := by
    rw [coef, coef, coef, dot_sub_right, mul_sub]
  have key : ∀ t ≤ k, ∃ cs : ℕ → R, (∀ l, l < k - t → cs l = 0) ∧
      ∀ i, k - t ≤ i → i < k → ∀ w, P.nap w (coef (gs v i) (Z cs)) ≤ c := by
    intro t
    induction t with
    | zero => exact fun _ => ⟨0, fun _ _ => rfl, fun i hi hik => absurd hik (by omega)⟩
    | succ t ih =>
      intro ht
      obtain ⟨cs, hcs0, hcs⟩ := ih (Nat.le_of_succ_le ht)
      set m := k - (t + 1)
      have hm : m < k := by omega
      obtain ⟨α, hα⟩ := hround (coef (gs v m) (Z cs))
      set cs' : ℕ → R := fun l => if l = m then α else cs l
      have hsum : ∑ l ∈ Finset.range k, cs' l • xs l =
          ∑ l ∈ Finset.range k, cs l • xs l + α • xs m := by
        have : ∀ l ∈ Finset.range k, cs' l • xs l =
            cs l • xs l + (if l = m then α • xs m else 0) := by
          intro l _
          by_cases hl : l = m
          · rw [hl]
            simp [cs', hcs0 m (by omega)]
          · simp [cs', hl]
        rw [Finset.sum_congr rfl this, Finset.sum_add_distrib, Finset.sum_ite_eq',
          if_pos (Finset.mem_range.mpr hm)]
      have hZ : Z cs' = Z cs - A.σ (α) • v m := by
        simp only [Z, v, frame]
        rw [hsum, sub_add_eq_sub_sub, ← map_smul, ← map_sub]
        congr 1
        funext j
        simp [ivec]
      refine ⟨cs', fun l hl => ?_, fun i hi hik w => ?_⟩
      · have hlm : l ≠ m := by omega
        simp only [cs', if_neg hlm]
        exact hcs0 l (by omega)
      · rw [hZ, hcoef_sub, coef_smul]
        rcases Nat.lt_or_ge i (m + 1) with h | h
        · have him : i = m := by omega
          rw [him, coef_gs_v_self v (fun l hl => hu l (by omega)), mul_one]
          exact hα w
        · rw [coef_gs_v_of_lt v (fun l hl => hu l (by omega)) (by omega : m < i), mul_zero,
            sub_zero]
          exact hcs i (by omega) hik w
  obtain ⟨cs, -, hcs⟩ := key k le_rfl
  exact ⟨cs, fun i hi w => hcs i (by omega) hi w⟩

theorem ins_of_lt (xs : ℕ → Fin N → R) {k : ℕ} (y : Fin N → R) {i : ℕ} (hi : i < k) :
    ins xs k y i = xs i := by
  simp [ins, hi.ne]

theorem wspan_ins (xs : ℕ → Fin N → R) {k j : ℕ} (hj : j ≤ k) (y : Fin N → R) :
    wspan L (ins xs k y) j = wspan L xs j := by
  letI : Field L := IsFractionRing.toField R
  simp only [wspan]
  congr 2
  funext i
  rw [ins_of_lt xs y (lt_of_lt_of_le i.2 hj)]

theorem proj_ins (xs : ℕ → Fin N → R) {k j : ℕ} (hj : j ≤ k) (y : Fin N → R) :
    proj (frame A g (ins xs k y)) j = proj (frame A g xs) j :=
  proj_congr fun i hi => frame_ins_of_lt (A := A) g xs y (lt_of_lt_of_le hi hj)

theorem hdot_ins (xs : ℕ → Fin N → R) {k j : ℕ} (hj : j ≤ k) (y : Fin N → R) :
    hdot A g (ins xs k y) j = hdot A g xs j := by
  funext z
  simp only [hdot, proj_ins (A := A) g xs hj y]

theorem hgt_ins (xs : ℕ → Fin N → R) {k j : ℕ} (hj : j ≤ k) (y : Fin N → R) :
    hgt A g (ins xs k y) j = hgt A g xs j := by
  funext z
  simp only [hgt, hdot_ins (A := A) g xs hj y]

theorem gs_ins_of_lt (xs : ℕ → Fin N → R) {k : ℕ} (y : Fin N → R) {i : ℕ} (hi : i < k) :
    gs (frame A g (ins xs k y)) i = gs (frame A g xs) i :=
  gs_congr (fun l hl => frame_ins_of_lt (A := A) g xs y hl) i hi

variable (A L) (ρ c : ℝ) in
/-- The invariants of the greedy choice of the first `k` vectors: independence, least height at
each level, balanced lengths, and size-reduced coefficients. -/
def Greedy (xs : ℕ → Fin N → R) (k : ℕ) : Prop :=
  (LinearIndependent L fun i : Fin k => kvec L (xs i)) ∧
  (∀ j < k, ∀ y : Fin N → R, kvec L y ∉ wspan L xs j → hgt A g xs j (xs j) ≤ hgt A g xs j y) ∧
  (∀ j < k, P.Balanced ρ (hdot A g xs j (xs j))) ∧
  (∀ j < k, ∀ i < j, ∀ w, P.nap w (coef (gs (frame A g xs) i) (frame A g xs j)) ≤ c)

/-- **One greedy step.** -/
theorem greedy_succ (hA : Approx A) {ρ c : ℝ} (hρ : 0 ≤ ρ) (hb : UnitBalance A ρ)
    (hround : ∀ μ : E, ∃ α : R, ∀ w, P.nap w (μ - A.σ (α)) ≤ c)
    {xs : ℕ → Fin N → R} {k : ℕ} (hk : k < N) (hG : Greedy A L g ρ c xs k) :
    ∃ x : Fin N → R, Greedy A L g ρ c (ins xs k x) (k + 1) := by
  letI : Field L := IsFractionRing.toField R
  obtain ⟨hli, hmin, hbal, hsize⟩ := hG
  obtain ⟨x₀, hx₀W, hx₀b, hx₀m⟩ := exists_min (A := A) g xs hk hli hA hρ hb
  obtain ⟨cs, hcs⟩ := exists_size_reduced (A := A) g xs hli hround x₀
  set x := (1 : R) • x₀ - ∑ l ∈ Finset.range k, cs l • xs l
  have hxW : kvec L x ∉ wspan L xs k := by rwa [comb_mem_wspan_iff xs k one_ne_zero]
  have hxh : hgt A g xs k x = hgt A g xs k x₀ := by
    have := hgt_comb_unit (A := A) g xs hli 1 x₀ cs
    rwa [Units.val_one] at this
  have hxd : hdot A g xs k x = hdot A g xs k x₀ := by
    rw [hdot_comb (A := A) g xs hli]
    simp
  refine ⟨x, linearIndependent_ins xs hli hxW, fun j hj y hy => ?_, fun j hj => ?_,
    fun j hj i hi w => ?_⟩
  · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hgt_ins (A := A) g xs hj.le, ins_of_lt xs x hj]
      rw [wspan_ins xs hj.le] at hy
      exact hmin j hj y hy
    · rw [hgt_ins (A := A) g xs le_rfl]
      rw [wspan_ins xs le_rfl] at hy
      simp only [ins, if_true]
      rw [hxh]
      exact hx₀m y hy
  · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hdot_ins (A := A) g xs hj.le, ins_of_lt xs x hj]
      exact hbal j hj
    · rw [hdot_ins (A := A) g xs le_rfl]
      simp only [ins, if_true]
      rw [hxd]
      exact hx₀b
  · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [gs_ins_of_lt (A := A) g xs x (hi.trans hj), frame_ins_of_lt (A := A) g xs x hj]
      exact hsize j hj i hi w
    · rw [gs_ins_of_lt (A := A) g xs x hi]
      simp only [frame, ins, if_true]
      exact hcs i hi w

/-- **The greedy frame.** There are `N` integral vectors satisfying all the greedy invariants. -/
theorem exists_greedy (hA : Approx A) {ρ c : ℝ} (hρ : 0 ≤ ρ) (hb : UnitBalance A ρ)
    (hround : ∀ μ : E, ∃ α : R, ∀ w, P.nap w (μ - A.σ (α)) ≤ c) :
    ∀ k ≤ N, ∃ xs : ℕ → Fin N → R, Greedy A L g ρ c xs k := by
  letI : Field L := IsFractionRing.toField R
  intro k
  induction k with
  | zero =>
    intro _
    refine ⟨fun _ => 0, linearIndependent_empty_type, fun j hj => absurd hj (Nat.not_lt_zero _),
      fun j hj => absurd hj (Nat.not_lt_zero _), fun j hj => absurd hj (Nat.not_lt_zero _)⟩
  | succ k ih =>
    intro hk
    obtain ⟨xs, hxs⟩ := ih (Nat.le_of_succ_le hk)
    obtain ⟨x, hx⟩ := greedy_succ (A := A) g hA hρ hb hround hk hxs
    exact ⟨_, hx⟩

theorem wspan_mono (xs : ℕ → Fin N → R) {j k : ℕ} (h : j ≤ k) : wspan L xs j ≤ wspan L xs k :=
  Submodule.span_mono <| by
    rintro _ ⟨i, rfl⟩
    exact ⟨⟨i, lt_of_lt_of_le i.2 h⟩, rfl⟩

/-- The `j`-th vector of an independent family lies off `W_j`. -/
theorem kvec_not_mem_wspan (xs : ℕ → Fin N → R) {k j : ℕ}
    (hli : LinearIndependent L fun i : Fin k => kvec L (xs i)) (hj : j < k) :
    kvec L (xs j) ∉ wspan L xs j := by
  letI : Field L := IsFractionRing.toField R
  have h := hli.notMem_span_image (s := {i : Fin k | i.val < j}) (x := ⟨j, hj⟩)
    (by simp)
  intro hmem
  refine h (Submodule.span_mono ?_ hmem)
  rintro _ ⟨i, rfl⟩
  exact ⟨⟨i, i.2.trans hj⟩, i.2, rfl⟩

/-- The `j`-th squared length of the frame. -/
theorem hdot_self (xs : ℕ → Fin N → R) (j : ℕ) :
    hdot A g xs j (xs j) = dot (gs (frame A g xs) j) (gs (frame A g xs) j) := by
  rw [gs_eq_proj]
  rfl

/-- **The ratio bound.** For the greedy frame, the norms of consecutive squared lengths satisfy
`N(d_j) ≤ t N(d_{j+1})`, with `t` depending only on `A` and `ρ`. -/
theorem exists_ratio (hA : Approx A) {ρ : ℝ} (hρ : 0 < ρ) : ∃ t : ℝ,
    ∀ (g : (Fin N → E) ≃ₗ[E] (Fin N → E))
    (xs : ℕ → Fin N → R) (k : ℕ),
    (LinearIndependent L fun i : Fin k => kvec L (xs i)) → ∀ j, j + 1 < k →
    (∀ y : Fin N → R, kvec L y ∉ wspan L xs j → hgt A g xs j (xs j) ≤ hgt A g xs j y) →
    P.Balanced ρ (hdot A g xs j (xs j)) → P.Balanced ρ (hdot A g xs (j + 1) (xs (j + 1))) →
    P.norm (hdot A g xs j (xs j)) ≤
      t * P.norm (hdot A g xs (j + 1) (xs (j + 1))) := by
  letI : Field L := IsFractionRing.toField R
  obtain ⟨c, hc, -, happrox⟩ := hA
  obtain ⟨M, hM⟩ := exists_nat_gt (2 * c)
  have hM0 : (0 : ℝ) < M := by linarith
  have hM0' : 0 < M := by exact_mod_cast hM0
  set d := P.deg
  have hd : d ≠ 0 := P.deg_pos.ne'
  set q := (M * c) ^ 2
  have hq : 0 ≤ q := sq_nonneg _
  refine ⟨ρ ^ 2 * (2 * q) ^ d, fun g xs k hli j hj hmin hbj hbj1 => ?_⟩
  set v := frame A g xs
  have hu : ∀ i < j + 2, IsUnit (dot (gs v i) (gs v i)) :=
    fun i hi => isUnit_dot_gs_lt (A := A) g xs hli i (by omega)
  set μ := coef (gs v j) (v (j + 1))
  obtain ⟨γ, α, hγ, hγα⟩ := happrox M hM0' μ
  set cs : ℕ → R := fun l => if l = j then α else 0
  set y := γ • xs (j + 1) - ∑ l ∈ Finset.range (j + 1), cs l • xs l
  have hsum : ∑ l ∈ Finset.range (j + 1), cs l • xs l = α • xs j := by
    simp [cs, ite_smul, Finset.sum_ite_eq']
  have hyW : kvec L y ∉ wspan L xs j := by
    intro h
    have h1 := wspan_mono xs (Nat.le_succ j) h
    rw [comb_mem_wspan_iff xs (j + 1) hγ] at h1
    exact kvec_not_mem_wspan xs hli hj h1
  set u := gs v (j + 1)
  set z := gs v j
  have hproj1 : proj v j (v (j + 1)) = u + μ • z := by
    calc proj v j (v (j + 1)) = (proj v j (v (j + 1)) - μ • z) + μ • z := by abel
      _ = u + μ • z := by rw [← proj_succ, ← gs_eq_proj]
  have hy : y = γ • xs (j + 1) - α • xs j := by simp only [y, hsum]
  have hgy : g (ivec A y) = A.σ (γ) • v (j + 1) -
      A.σ (α) • v j := by
    have : ivec A (γ • xs (j + 1) - α • xs j) =
        A.σ (γ) • ivec A (xs (j + 1)) - A.σ (α) • ivec A (xs j) := by
      funext i
      simp [ivec]
    rw [hy, this, map_sub, map_smul, map_smul]
    rfl
  set a := A.σ (γ)
  set e := a * μ - A.σ (α)
  have hp : proj v j (g (ivec A y)) = a • u + e • z := by
    rw [hgy, proj_sub, proj_smul, proj_smul, hproj1, ← gs_eq_proj]
    simp only [e, smul_add, sub_smul, mul_smul]
    abel
  have huz : dot u z = 0 := dot_gs_gs v hu (by omega) (by omega) (by omega)
  have hzu : dot z u = 0 := dot_gs_gs v hu (by omega) (by omega) (by omega)
  have hdy : hdot A g xs j y = star a * a * dot u u + star e * e * dot z z := by
    rw [hdot, hp, dot_add_left, dot_add_right, dot_add_right, dot_smul_left, dot_smul_left,
      dot_smul_left, dot_smul_left, dot_smul_right, dot_smul_right, dot_smul_right,
      dot_smul_right, huz, hzu]
    ring
  set B := dot z z
  set Au := dot u u
  have hB : hdot A g xs j (xs j) = B := hdot_self (A := A) g xs j
  have hAu : hdot A g xs (j + 1) (xs (j + 1)) = Au := hdot_self (A := A) g xs (j + 1)
  rw [hB] at hbj
  rw [hAu] at hbj1
  rw [hB, hAu]
  have hBpos : 0 < P.norm B := P.norm_pos_of_isUnit (hu j (by omega))
  by_contra hlt
  push_neg at hlt
  have hcM : c / M ≤ 1 / 2 := by
    rw [div_le_iff₀ hM0]
    linarith
  have hcM2 : (c / M) ^ 2 ≤ 1 / 4 := by
    have h0 : 0 ≤ c / M := div_nonneg hc.le hM0.le
    calc (c / M) ^ 2 ≤ (1 / 2) ^ 2 := pow_le_pow_left₀ h0 hcM 2
      _ = 1 / 4 := by norm_num
  have hplace : ∀ w, P.nap w (hdot A g xs j y) ≤ (3 / 4) * P.nap w B := by
    intro w
    have hAw := P.nap_nonneg w Au
    have hBw := P.nap_nonneg w B
    have h2 : 2 * q * P.nap w Au ≤ P.nap w B := by
      rw [← pow_le_pow_iff_left₀ (by positivity) hBw hd]
      have h1 := (hbj1 w).1
      have h3 := (hbj w).2
      have h4 : ρ * (ρ * (2 * q) ^ d * P.norm Au) ≤ ρ * P.nap w B ^ d :=
        calc ρ * (ρ * (2 * q) ^ d * P.norm Au)
            = ρ ^ 2 * (2 * q) ^ d * P.norm Au := by ring
          _ ≤ P.norm B := hlt.le
          _ ≤ _ := h3
      have h5 := le_of_mul_le_mul_left h4 hρ
      calc (2 * q * P.nap w Au) ^ d = (2 * q) ^ d * P.nap w Au ^ d := mul_pow _ _ _
        _ ≤ (2 * q) ^ d * (ρ * P.norm Au) :=
            mul_le_mul_of_nonneg_left h1 (by positivity)
        _ = ρ * (2 * q) ^ d * P.norm Au := by ring
        _ ≤ _ := h5
    have ha := (hγα w).1
    have he := (hγα w).2
    have ha2 : P.nap w a ^ 2 ≤ q :=
      pow_le_pow_left₀ (P.nap_nonneg w a) ha 2
    have he2 : P.nap w e ^ 2 ≤ (c / M) ^ 2 :=
      pow_le_pow_left₀ (P.nap_nonneg w e) he 2
    rw [hdy]
    calc P.nap w (star a * a * Au + star e * e * B)
        ≤ P.nap w (star a * a * Au) + P.nap w (star e * e * B) :=
          P.nap_add_le w _ _
      _ = P.nap w a ^ 2 * P.nap w Au + P.nap w e ^ 2 * P.nap w B := by
          simp only [map_mul, P.nap_star]
          ring
      _ ≤ q * P.nap w Au + (1 / 4) * P.nap w B :=
          add_le_add (mul_le_mul_of_nonneg_right ha2 hAw)
            (mul_le_mul_of_nonneg_right (he2.trans hcM2) hBw)
      _ ≤ (3 / 4) * P.nap w B := by linarith
  have hle := P.norm_le_of_forall_le (by norm_num) hplace
  have hm := hmin y hyW
  simp only [hgt] at hm
  rw [hB] at hm
  have hlt1 : ((3 : ℝ) / 4) ^ d < 1 := pow_lt_one₀ (by norm_num) (by norm_num) hd
  have : P.norm B ≤ (3 / 4) ^ d * P.norm B := hm.trans hle
  have := mul_lt_of_lt_one_left hBpos hlt1
  linarith

theorem kvec_injective : Function.Injective (kvec (R := R) L (N := N)) :=
  fun _ _ h => funext fun i => IsFractionRing.injective R L (congrFun h i)

theorem mem_wspan_iff (xs : ℕ → Fin N → R) (i : ℕ) (u : Fin N → L) :
    u ∈ wspan L xs i ↔ ∃ b : ℕ → L, u = ∑ l ∈ Finset.range i, b l • kvec L (xs l) := by
  letI : Field L := IsFractionRing.toField R
  constructor
  · intro h
    obtain ⟨b', hb'⟩ := (Submodule.mem_span_range_iff_exists_fun L).mp h
    refine ⟨fun l => if hl : l < i then b' ⟨l, hl⟩ else 0, ?_⟩
    rw [← hb', ← Fin.sum_univ_eq_sum_range (fun l => (if hl : l < i then b' ⟨l, hl⟩ else 0) •
      kvec L (xs l)) i]
    exact Finset.sum_congr rfl fun l _ => by simp [l.2]
  · rintro ⟨b, rfl⟩
    exact Submodule.sum_mem _ fun l hl => Submodule.smul_mem _ _
      (kvec_mem_wspan xs (Finset.mem_range.mp hl))

theorem ivec_of_kvec (xs : ℕ → Fin N → R) {y : Fin N → R} {s : Finset ℕ} {b : ℕ → L}
    (hy : kvec L y = ∑ l ∈ s, b l • kvec L (xs l)) :
    ivec A y = ∑ l ∈ s, σL (b l) • ivec A (xs l) := by
  letI : Field L := IsFractionRing.toField R
  funext j
  have := congrFun hy j
  simp only [kvec, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
  simp only [ivec, ← PlaceFrac.comp (L := L), this, map_sum, map_mul, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul]

/-- For `y` in `W_{i+1}`, the `i`-th squared length of `y` is `|b_i|²` times that of `x_i`. -/
theorem hdot_of_kvec (xs : ℕ → Fin N → R) {i : ℕ}
    (hu : ∀ l < i, IsUnit (dot (gs (frame A g xs) l) (gs (frame A g xs) l)))
    {y : Fin N → R} {b : ℕ → L} (hy : kvec L y = ∑ l ∈ Finset.range (i + 1), b l • kvec L (xs l)) :
    hdot A g xs i y = star (σL (b i)) * σL (b i) *
      dot (gs (frame A g xs) i) (gs (frame A g xs) i) := by
  letI : Field L := IsFractionRing.toField R
  have hg : g (ivec A y) = ∑ l ∈ Finset.range (i + 1), σL (b l) • frame A g xs l := by
    rw [ivec_of_kvec xs hy, map_sum]
    exact Finset.sum_congr rfl fun l _ => map_smul g _ _
  rw [hdot, hg, Finset.sum_range_succ, proj_add, proj_sum_smul_v _ hu, zero_add, proj_smul,
    ← gs_eq_proj, dot_smul_left, dot_smul_right, mul_assoc]

/-- **Bounded denominators.** There is a nonzero `D` in `R` such that, for the greedy frame,
`D ^ i y` is an integral combination of `x_0, …, x_{i-1}` for every integral `y` in `W_i`. -/
theorem exists_denom (hA : Approx A) : ∃ D : R, D ≠ 0 ∧
    ∀ (g : (Fin N → E) ≃ₗ[E] (Fin N → E))
    (xs : ℕ → Fin N → R) (k : ℕ),
    (LinearIndependent L fun i : Fin k => kvec L (xs i)) →
    (∀ j < k, ∀ y : Fin N → R, kvec L y ∉ wspan L xs j → hgt A g xs j (xs j) ≤ hgt A g xs j y) →
    ∀ i ≤ k, ∀ y : Fin N → R, kvec L y ∈ wspan L xs i →
      ∃ cs : ℕ → R, D ^ i • y = ∑ l ∈ Finset.range i, cs l • xs l := by
  letI : Field L := IsFractionRing.toField R
  obtain ⟨c, hc, -, happrox⟩ := hA
  obtain ⟨M, hM⟩ := exists_nat_gt c
  have hM0 : (0 : ℝ) < M := hc.trans hM
  have hM0' : 0 < M := by exact_mod_cast hM0
  have hS : {a : R | a ≠ 0 ∧ ∀ w : ι,
      P.nap w (A.σ (a)) ≤ M * c}.Finite :=
    (A.finite_le (M * c)).subset fun a ha => ha.2
  set D := ∏ a ∈ hS.toFinset, a
  have hD : D ≠ 0 := Finset.prod_ne_zero_iff.mpr fun a ha => ((hS.mem_toFinset).mp ha).1
  set d := P.deg
  have hd : d ≠ 0 := P.deg_pos.ne'
  refine ⟨D, hD, fun g xs k hli hmin => ?_⟩
  have hu := isUnit_dot_gs_lt (A := A) g xs hli
  -- the top coefficient has denominator dividing `D`
  have htop : ∀ i < k, ∀ (y : Fin N → R) (b : ℕ → L),
      kvec L y = ∑ l ∈ Finset.range (i + 1), b l • kvec L (xs l) → ∃ β : R, (algebraMap R L D) * b i = algebraMap R L β := by
    intro i hi y b hy
    obtain ⟨γ, α, hγ, hγα⟩ := happrox M hM0' (σL (b i))
    by_cases hb' : (algebraMap R L γ) * b i - algebraMap R L α = 0
    · have hmem : γ ∈ hS.toFinset := (hS.mem_toFinset).mpr ⟨hγ, fun w => (hγα w).1⟩
      obtain ⟨D', hD'⟩ := Finset.dvd_prod_of_mem (fun a => a) hmem
      refine ⟨D' * α, ?_⟩
      have h1 : (algebraMap R L D) = (algebraMap R L γ) * algebraMap R L D' := by
        rw [show D = γ * D' from hD', map_mul]
      rw [h1, map_mul]
      linear_combination (algebraMap R L D') * hb'
    · exfalso
      set b'' : ℕ → L := fun l => (algebraMap R L γ) * b l - if l = i then (algebraMap R L α) else 0
      set y' := γ • y - α • xs i
      have hy' : kvec L y' = ∑ l ∈ Finset.range (i + 1), b'' l • kvec L (xs l) := by
        have : kvec L y' = (algebraMap R L γ) • kvec L y - (algebraMap R L α) • kvec L (xs i) := by
          funext j
          simp [y', kvec, Algebra.smul_def]
        rw [this, hy, Finset.smul_sum]
        simp only [b'', sub_smul, Finset.sum_sub_distrib, ite_smul, zero_smul,
          Finset.sum_ite_eq', Finset.mem_range, Nat.lt_succ_self, if_true, smul_smul]
      have hb''i : b'' i = (algebraMap R L γ) * b i - algebraMap R L α := by simp [b'']
      have hy'W : kvec L y' ∉ wspan L xs i := by
        intro h
        apply kvec_not_mem_wspan xs hli hi
        rw [hy', Finset.sum_range_succ] at h
        have hs : ∑ l ∈ Finset.range i, b'' l • kvec L (xs l) ∈ wspan L xs i :=
          (mem_wspan_iff xs i _).mpr ⟨b'', rfl⟩
        rw [Submodule.add_mem_iff_right _ hs, hb''i,
          Submodule.smul_mem_iff _ hb'] at h
        exact h
      have hm := hmin i hi y' hy'W
      simp only [hgt] at hm
      rw [hdot_of_kvec (A := A) g xs (fun l hl => hu l (by omega)) hy', hdot_self, map_mul,
        P.norm_star_mul, hb''i] at hm
      set e := σL (algebraMap R L γ * b i - algebraMap R L α)
      have hBpos : 0 < P.norm (dot (gs (frame A g xs) i) (gs (frame A g xs) i)) :=
        P.norm_pos_of_isUnit (hu i hi)
      have he : ∀ w, P.nap w e ≤ (c / M) * P.nap w 1 := by
        intro w
        rw [map_one, mul_one]
        have := (hγα w).2
        simpa [e, map_sub, map_mul, PlaceFrac.comp] using this
      have hcM : c / M < 1 := (div_lt_one hM0).mpr hM
      have hcM0 : 0 ≤ c / M := div_nonneg hc.le hM0.le
      have hn := P.norm_le_of_forall_le hcM0 he
      rw [map_one, mul_one] at hn
      have hn1 : P.norm e < 1 := hn.trans_lt (pow_lt_one₀ hcM0 hcM hd)
      have hn0 := P.norm_nonneg e
      have h2 : P.norm e ^ 2 < 1 := by nlinarith
      have := mul_lt_of_lt_one_left hBpos h2
      linarith
  -- downward induction on `i`
  intro i
  induction i with
  | zero =>
    intro _ y hy
    obtain ⟨b, hb⟩ := (mem_wspan_iff xs 0 _).mp hy
    rw [Finset.sum_range_zero] at hb
    have : y = 0 := kvec_injective (L := L) (by rw [hb]; funext i; simp [kvec])
    exact ⟨0, by simp [this]⟩
  | succ i ih =>
    intro hik y hy
    obtain ⟨b, hb⟩ := (mem_wspan_iff xs (i + 1) _).mp hy
    obtain ⟨β, hβ⟩ := htop i (by omega) y b hb
    set y₁ := D • y - β • xs i
    have hy₁ : kvec L y₁ ∈ wspan L xs i := by
      refine (mem_wspan_iff xs i _).mpr ⟨fun l => (algebraMap R L D) * b l, ?_⟩
      have : kvec L y₁ = (algebraMap R L D) • kvec L y - (algebraMap R L β) • kvec L (xs i) := by
        funext j
        simp [y₁, kvec, Algebra.smul_def]
      rw [this, hb, Finset.sum_range_succ, smul_add, ← hβ, Finset.smul_sum, smul_smul]
      simp only [smul_smul, add_sub_cancel_right]
    obtain ⟨cs, hcs⟩ := ih (by omega) y₁ hy₁
    refine ⟨fun l => if l = i then D ^ i * β else cs l, ?_⟩
    have hsum : ∑ l ∈ Finset.range i, (if l = i then D ^ i * β else cs l) • xs l =
        ∑ l ∈ Finset.range i, cs l • xs l :=
      Finset.sum_congr rfl fun l hl => by rw [if_neg (Finset.mem_range.mp hl).ne]
    rw [Finset.sum_range_succ]
    simp only [if_true]
    rw [hsum, ← hcs]
    rw [smul_sub, smul_smul, smul_smul, pow_succ]
    abel

end Frame

variable (L) in
/-- `kvec` as an `R`-linear map. -/
noncomputable def kvecₗ (N : ℕ) : (Fin N → R) →ₗ[R] (Fin N → L) :=
  (Algebra.linearMap R L).compLeft (Fin N)

theorem kvec_sum_smul {N : ℕ} (y : Fin N → R) (xs : ℕ → Fin N → R) :
    kvec L (∑ j : Fin N, y j • xs j) = ∑ j : Fin N, (algebraMap R L (y j)) • kvec L (xs j) := by
  letI : Field L := IsFractionRing.toField R
  funext i
  simp [kvec, Finset.sum_apply, Algebra.smul_def]

/-- `R^N / m R^N` is finite for `m ≠ 0`: every class has a representative bounded at every
place, by rounding. -/
theorem finite_quot (hA : Approx A) (N : ℕ) {m : R} (hm : m ≠ 0) :
    Finite (intLattice R L N ⧸ LinearMap.range (LinearMap.lsmul R (intLattice R L N) m)) := by
  letI : Field L := IsFractionRing.toField R
  obtain ⟨c, hc, hround, -⟩ := hA
  set r := c * ∑ w, P.nap w (A.σ (m))
  have hS := A.finite_vec_le  N r
  haveI := hS.to_subtype
  have hm' : (algebraMap R L m) ≠ 0 := alg_ne_zero hm
  refine Finite.of_surjective (fun y : {y : Fin N → R | ∀ i w,
      P.nap w (A.σ (y i)) ≤ r} =>
    Submodule.Quotient.mk (⟨kvec L y.1, y.1, rfl⟩ : intLattice R L N)) ?_
  intro q
  obtain ⟨⟨u, y, rfl⟩, rfl⟩ := Submodule.Quotient.mk_surjective _ q
  choose α hα using fun i => hround (σL (algebraMap R L (y i) / algebraMap R L m))
  set y' := y - m • α
  have hy' : ∀ i, A.σ (y' i) =
      A.σ m * (σL (algebraMap R L (y i) / algebraMap R L m) - A.σ (α i)) := by
    intro i
    have e : algebraMap R L (y' i) = algebraMap R L m *
        (algebraMap R L (y i) / algebraMap R L m - algebraMap R L (α i)) := by
      simp only [y', Pi.sub_apply, Pi.smul_apply, smul_eq_mul, map_sub, map_mul]
      rw [mul_sub, mul_div_cancel₀ _ hm']
    rw [← PlaceFrac.comp (L := L), e, map_mul, map_sub, PlaceFrac.comp, PlaceFrac.comp]
  refine ⟨⟨y', fun i w => ?_⟩, ?_⟩
  · rw [hy', map_mul]
    calc P.nap w (A.σ (m)) *
          P.nap w (σL (algebraMap R L (y i) / algebraMap R L m) - A.σ (α i))
        ≤ P.nap w (A.σ (m)) * c :=
          mul_le_mul_of_nonneg_left (hα i w) (P.nap_nonneg _ _)
      _ ≤ (∑ w, P.nap w (A.σ (m))) * c :=
          mul_le_mul_of_nonneg_right (Finset.single_le_sum
            (fun w _ => P.nap_nonneg w _) (Finset.mem_univ w)) hc.le
      _ = r := mul_comm _ _
  · rw [Submodule.Quotient.eq]
    refine ⟨-⟨kvec L α, α, rfl⟩, ?_⟩
    ext i
    simp [y', kvec, kvecₗ, Algebra.smul_def]

/-- **Reduction theory for `GL_N` over a lattice ring.** There are constants `t, c` and a
finite set `F` of `R`-linear automorphisms of `L^N` such that every `g ∈ GL_N(E)` becomes Siegel
after composing with some `X' ∈ F` and some `γ` preserving `R^N`: `g ∈ S · F⁻¹ · GL_N(R)`. Unit balancing enters as the hypothesis `UnitBalance A ρ`. -/
theorem exists_siegel_cover (hA : Approx A) {N : ℕ} {ρ : ℝ} (hρ : 0 < ρ) (hb : UnitBalance A ρ) :
    ∃ t c : ℝ, ∃ F : Set ((Fin N → L) ≃ₗ[R] (Fin N → L)), F.Finite ∧
      ∀ g : (Fin N → E) ≃ₗ[E] (Fin N → E),
      ∃ X' ∈ F, ∃ γ : (Fin N → L) ≃ₗ[R] (Fin N → L),
        (intLattice R L N).map (γ : (Fin N → L) →ₗ[R] (Fin N → L)) = intLattice R L N ∧
        P.SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => σL (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) := by
  letI : Field L := IsFractionRing.toField R
  obtain ⟨c, hc, hround, -⟩ := id hA
  obtain ⟨t, ht⟩ := exists_ratio (L := L) (N := N) hA hρ
  obtain ⟨D, hD, hden⟩ := exists_denom (L := L) (N := N) hA
  set m := D ^ N
  have hm0 : m ≠ 0 := pow_ne_zero _ hD
  have hm0' : (algebraMap R L m) ≠ 0 := alg_ne_zero hm0
  have hminj : Function.Injective fun v : Fin N → L => m • v := by
    intro a b hab
    funext i
    have := congrFun hab i
    simp only [Pi.smul_apply, Algebra.smul_def] at this
    exact mul_left_cancel₀ hm0' this
  obtain ⟨F, hF, hFX⟩ := Submodule.exists_finite_cosets (intLattice R L N) m hminj
    (finite_quot (L := L) hA N hm0)
  refine ⟨t, c, F, hF, fun g => ?_⟩
  obtain ⟨xs, hli, hmin, hbal, hsize⟩ := exists_greedy (A := A) (L := L) g hA hρ.le hb hround N le_rfl
  have hspan : wspan L xs N = ⊤ :=
    LinearIndependent.span_eq_top_of_card_eq_finrank' hli (by simp)
  set b := Module.Basis.mk hli (by rw [← wspan, hspan])
  set XK : (Fin N → L) ≃ₗ[L] (Fin N → L) := (Pi.basisFun L (Fin N)).equiv b (Equiv.refl _)
  have hXK : ∀ j : Fin N, XK (Pi.single j 1) = kvec L (xs j) := by
    intro j
    rw [← Pi.basisFun_apply L, Module.Basis.equiv_apply, Equiv.refl_apply, Module.Basis.mk_apply]
  set X : (Fin N → L) ≃ₗ[R] (Fin N → L) := XK.restrictScalars R
  have hXv : ∀ y : Fin N → R, X (kvec L y) = kvec L (∑ j : Fin N, y j • xs j) := by
    intro y
    have : kvec L y = ∑ j : Fin N, (algebraMap R L (y j)) • (Pi.single j (1 : L) : Fin N → L) := by
      funext i
      simp [kvec, Finset.sum_apply, Pi.single_apply, Algebra.smul_def]
    rw [kvec_sum_smul, this]
    show XK _ = _
    simp only [map_sum, map_smul, hXK]
  have h1 : (intLattice R L N).map (X : (Fin N → L) →ₗ[R] (Fin N → L)) ≤ intLattice R L N := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    exact ⟨∑ j : Fin N, y j • xs j, (hXv y).symm⟩
  have h2 : (intLattice R L N).map (LinearMap.lsmul R (Fin N → L) m) ≤
      (intLattice R L N).map (X : (Fin N → L) →ₗ[R] (Fin N → L)) := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    obtain ⟨cs, hcs⟩ := hden g xs N hli hmin N le_rfl y (hspan ▸ Submodule.mem_top)
    refine ⟨kvec L (fun j : Fin N => cs j), ⟨_, rfl⟩, ?_⟩
    show X (kvec L _) = _
    rw [hXv]
    rw [← Fin.sum_univ_eq_sum_range (fun l => cs l • xs l)] at hcs
    rw [← hcs]
    funext i
    simp [kvec, kvecₗ, m, Algebra.smul_def]
  obtain ⟨X', hX'F, γ, hγL, hXeq⟩ := hFX X h1 h2
  refine ⟨X', hX'F, γ, hγL, ?_⟩
  have hSF : P.SiegelFrame N ρ t c (frame A g xs) := by
    refine ⟨fun j hj => ⟨isUnit_dot_gs_lt (A := A) g xs hli j hj, ?_⟩, fun j hj => ?_,
      fun j hj i hi w => hsize j hj i hi w⟩
    · rw [← hdot_self]
      exact hbal j hj
    · rw [← hdot_self, ← hdot_self]
      exact ht g xs N hli j hj (hmin j (by omega)) (hbal j (by omega)) (hbal (j + 1) hj)
  refine P.siegelFrame_congr (fun j hj => ?_) hSF
  rw [dif_pos hj]
  have h3 : X (Pi.single ⟨j, hj⟩ 1) = kvec L (xs j) := hXK ⟨j, hj⟩
  rw [hXeq, LinearEquiv.trans_apply] at h3
  rw [h3]
  simp only [frame, kvec, PlaceFrac.comp]
  rfl



end PlaceNorm

/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.GenericConeDecomposition
import MathlibExt.HalfOpenSimplexCount
import Mathlib.Data.Int.Interval
import Mathlib.Data.Pi.Interval
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Lattice points of the cone over an integral polytope

The cone over the integral points `s i ∈ ℤᵈ` is spanned by the vectors `(s i, 1)`. Its integral
points of height `t` are the lattice points of the `t`-fold dilate of the convex hull. The generic
half-open decomposition reduces their number to counts in half-open simplices, which gives a
polynomial of degree `d`; reflecting `t ↦ -t` counts the points that stay in the cone when moved
against an interior direction, which are the interior points.
-/

set_option autoImplicit false

namespace MathlibExt.LatticeConeCount

open Finset Polynomial LexMinimalCone GenericConeDecomposition HalfOpenSimplexCount

section Basis

variable {n : ℕ} {W : Type*} [AddCommGroup W] [Module ℚ W]

/-- Extension by zero from `F`. -/
def ext (F : Finset (Fin n)) (a : F → ℚ) : Fin n → ℚ := fun i => if h : i ∈ F then a ⟨i, h⟩ else 0

theorem suppIn_ext (F : Finset (Fin n)) (a : F → ℚ) : SuppIn F (ext F a) := fun i hi => by
  simp [ext, hi]

@[simp] theorem ext_apply (F : Finset (Fin n)) (a : F → ℚ) (i : F) : ext F a i = a i := by
  simp [ext]

theorem sum_of_suppIn {F : Finset (Fin n)} {a : Fin n → ℚ} (ha : SuppIn F a) {M : Type*}
    [AddCommGroup M] [Module ℚ M] (g : Fin n → M) : ∑ i, a i • g i = ∑ i : F, a i • g i := by
  rw [sum_coe_sort F fun i => a i • g i]
  exact (sum_subset (subset_univ F) fun i _ hi => by rw [ha i hi, zero_smul]).symm

/-- A good basis has as many elements as the dimension. -/
theorem card_eq_finrank {v : Fin n → W} {F : Finset (Fin n)} (hF : GoodBasis v F) :
    Fintype.card F = Module.finrank ℚ W := by
  have hli : LinearIndependent ℚ fun i : F => v i := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    have h0 : ext F g = 0 := hF.1.eq_zero (by
      rw [comb, sum_of_suppIn (suppIn_ext F g)]; simpa using hg) (suppIn_ext F g)
    rw [← ext_apply F g i, h0]; rfl
  have hsp : ⊤ ≤ Submodule.span ℚ (Set.range fun i : F => v i) := fun x _ => by
    obtain ⟨a, ha, rfl⟩ := hF.2 x
    rw [comb, sum_of_suppIn ha]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  exact (Module.finrank_eq_card_basis (Module.Basis.mk hli hsp)).symm

end Basis

variable {n d : ℕ} (s : Fin n → Fin d → ℤ)

/-- The generators `(s i, 1)` of the cone. -/
def vec (i : Fin n) : (Fin d → ℚ) × ℚ := (fun j => (s i j : ℚ), 1)

/-- The integral point `z` at height `t`. -/
def pt (z : Fin d → ℤ) (t : ℕ) : (Fin d → ℚ) × ℚ := (fun j => (z j : ℚ), t)

theorem comb_vec (a : Fin n → ℚ) :
    comb (vec s) a = (fun j => ∑ i, a i * s i j, ∑ i, a i) := by
  ext j
  · simp [comb, vec, Prod.fst_sum, Finset.sum_apply]
  · simp [comb, vec, Prod.snd_sum]

/-- If the generators do not span, the integral points `s i` lie on a common hyperplane. -/
theorem exists_hyperplane (hns : ¬ Spans (vec s) univ) :
    ∃ (c : Fin d → ℚ) (e : ℚ), ¬ (c = 0 ∧ e = 0) ∧ ∀ i, ∑ j, (s i j : ℚ) * c j = -e := by
  have hlt : spanOn (vec s) univ < ⊤ := lt_top_iff_ne_top.2 fun h => hns fun x => by
    have : x ∈ spanOn (vec s) univ := h ▸ Submodule.mem_top
    exact this
  obtain ⟨φ, hφ, hker⟩ := Submodule.exists_le_ker_of_lt_top _ hlt
  have hv : ∀ i, φ (vec s i) = 0 := fun i => hker ⟨Pi.single i 1, fun j hj =>
    absurd (mem_univ j) hj, by simp [comb, Pi.single_apply]⟩
  have hφc : ∀ y : (Fin d → ℚ) × ℚ,
      φ y = ∑ j, y.1 j * φ (Pi.single j 1, 0) + y.2 * φ (0, 1) := fun y => by
    have h1 : y = ∑ j, y.1 j • ((Pi.single j 1 : Fin d → ℚ), (0 : ℚ)) + y.2 • (0, 1) := by
      ext j
      · simp [Prod.fst_sum, Finset.sum_apply, Pi.single_apply]
      · simp [Prod.snd_sum]
    conv_lhs => rw [h1]
    rw [map_add, map_sum, map_smul]
    exact congrArg₂ _ (sum_congr rfl fun j _ => map_smul φ _ _) rfl
  refine ⟨fun j => φ (Pi.single j 1, 0), φ (0, 1), fun h => hφ ?_, fun i => ?_⟩
  · refine LinearMap.ext fun y => ?_
    rw [hφc, h.2]
    simp [fun j => congrFun h.1 j]
  · have := hv i
    rw [hφc] at this
    simpa [vec, add_eq_zero_iff_eq_neg] using this

/-- The coordinate vectors of the integral points of the cone, in a basis `F`. -/
def coordLattice (F : Finset (Fin n)) : AddSubgroup (F → ℚ) where
  carrier := {a | (∀ j, ∃ z : ℤ, ∑ i, a i * s i j = z) ∧ ∃ q : ℤ, ∑ i, a i = q}
  zero_mem' := ⟨fun _ => ⟨0, by simp⟩, 0, by simp⟩
  add_mem' := by
    rintro a b ⟨ha, q, hq⟩ ⟨hb, q', hq'⟩
    refine ⟨fun j => ?_, q + q', by simp [-univ_eq_attach, sum_add_distrib, hq, hq']⟩
    obtain ⟨z, hz⟩ := ha j
    obtain ⟨z', hz'⟩ := hb j
    exact ⟨z + z', by simp [-univ_eq_attach, add_mul, sum_add_distrib, hz, hz']⟩
  neg_mem' := by
    rintro a ⟨ha, q, hq⟩
    refine ⟨fun j => ?_, -q, by simp [-univ_eq_attach, hq]⟩
    obtain ⟨z, hz⟩ := ha j
    exact ⟨-z, by simp [-univ_eq_attach, hz]⟩

/-- The integral point with given coordinates. -/
def toPt (F : Finset (Fin n)) (a : F → ℚ) : Fin d → ℤ := fun j => ⌊∑ i, a i * s i j⌋

variable {s}

theorem toPt_cast {F : Finset (Fin n)} {a : F → ℚ} (ha : a ∈ coordLattice s F) (j : Fin d) :
    (toPt s F a j : ℚ) = ∑ i, a i * s i j := by
  obtain ⟨z, hz⟩ := ha.1 j
  rw [toPt, hz, Int.floor_intCast]

theorem comb_ext {F : Finset (Fin n)} {a : F → ℚ} (ha : a ∈ coordLattice s F) {t : ℕ}
    (ht : ∑ i, a i = t) : comb (vec s) (ext F a) = pt (toPt s F a) t := by
  rw [comb, sum_of_suppIn (suppIn_ext F a)]
  ext j
  · simp [pt, toPt_cast ha, vec, Prod.fst_sum, Finset.sum_apply]
  · simp [-univ_eq_attach, pt, vec, Prod.snd_sum, ht]

theorem coordLattice_bounded_finite {F : Finset (Fin n)} (hF : Good (vec s) F) :
    {b | b ∈ coordLattice s F ∧ ∀ i, 0 ≤ b i ∧ b i ≤ 1}.Finite := by
  let B : Fin d → ℤ := fun j => ∑ i : F, |s i j|
  refine Set.Finite.of_injOn (f := fun b => (toPt s F b, ⌊∑ i, b i⌋))
    (t := Set.Icc (-B) B ×ˢ Set.Icc 0 (Fintype.card F : ℤ)) ?_ ?_
    ((Set.finite_Icc _ _).prod (Set.finite_Icc _ _))
  · rintro b ⟨hb, h01⟩
    have habs : ∀ j, |(toPt s F b j : ℚ)| ≤ B j := fun j => by
      rw [toPt_cast hb]
      refine (abs_sum_le_sum_abs _ _).trans ?_
      push_cast [B]
      refine sum_le_sum fun i _ => ?_
      rw [abs_mul, abs_of_nonneg (h01 i).1]
      exact mul_le_of_le_one_left (abs_nonneg _) (h01 i).2
    have habs : ∀ j, |toPt s F b j| ≤ B j := fun j => by exact_mod_cast habs j
    refine ⟨⟨fun j => (abs_le.1 (habs j)).1, fun j => (abs_le.1 (habs j)).2⟩,
      Int.floor_nonneg.2 (sum_nonneg fun i _ => (h01 i).1), ?_⟩
    have : ∑ i, b i ≤ (Fintype.card F : ℤ) := by
      simpa using sum_le_sum fun i (_ : i ∈ univ) => (h01 i).2
    exact Int.floor_le_iff.2 (by linarith)
  · rintro b ⟨hb, -⟩ b' ⟨hb', -⟩ h
    obtain ⟨h1, h2⟩ := Prod.mk.inj h
    obtain ⟨q, hq⟩ := hb.2
    obtain ⟨q', hq'⟩ := hb'.2
    rw [hq, hq', Int.floor_intCast, Int.floor_intCast] at h2
    have he : ext F b = ext F b' := by
      refine coords_unique hF (suppIn_ext F b) (suppIn_ext F b') ?_
      rw [comb, comb, sum_of_suppIn (suppIn_ext F b), sum_of_suppIn (suppIn_ext F b')]
      ext j
      · have := toPt_cast hb j
        rw [h1, toPt_cast hb' j] at this
        simpa [vec, Prod.fst_sum, Finset.sum_apply] using this.symm
      · simp [-univ_eq_attach, vec, Prod.snd_sum, hq, hq', h2]
    funext i
    rw [← ext_apply F b i, he, ext_apply]

/-- The walls that a direction with coordinates `c` keeps. -/
def walls (F : Finset (Fin n)) (c : Fin n → ℚ) : Finset F := univ.filter fun i => 0 < c i

/-- The integral points of a half-open cone correspond to the points of a slice. -/
theorem halfOpenAt_eq_image {F : Finset (Fin n)} (hF : Good (vec s) F) {u : (Fin d → ℚ) × ℚ}
    {c : Fin n → ℚ} (hc : SuppIn F c) (hcu : comb (vec s) c = u) (t : ℕ) :
    {z | HalfOpenAt (vec s) F u (pt z t)} =
      toPt s F '' slice (coordLattice s F) (walls F c) t := by
  ext z
  constructor
  · rintro ⟨a, c', ha, hc', hax, hcu', hpos⟩
    obtain rfl := coords_unique hF hc' hc (hcu'.trans hcu.symm)
    have hx := hax
    rw [comb, sum_of_suppIn ha] at hx
    have h1 : ∀ j, ∑ i : F, a i * s i j = z j := fun j => by
      have := congrFun (congrArg Prod.fst hx) j
      simpa [vec, pt, Prod.fst_sum, Finset.sum_apply] using this
    have h2 : ∑ i : F, a i = t := by
      have := congrArg Prod.snd hx
      simpa [vec, pt, Prod.snd_sum] using this
    refine ⟨fun i => a i, ⟨⟨fun j => ⟨z j, h1 j⟩, t, by simpa using h2⟩, fun i => ?_, h2⟩, ?_⟩
    · obtain ⟨h3, h4⟩ := hpos i i.2
      refine ⟨h3, fun hi => lt_of_le_of_ne h3 fun h0 => hi ?_⟩
      simpa [walls] using h4 h0.symm
    · funext j
      rw [toPt, h1, Int.floor_intCast]
  · rintro ⟨a, ⟨haL, ha, hs⟩, rfl⟩
    refine ⟨ext F a, c, suppIn_ext F a, hc, comb_ext haL hs, hcu, fun i hi => ?_⟩
    have := ha ⟨i, hi⟩
    rw [ext_apply F a ⟨i, hi⟩]
    refine ⟨this.1, fun h0 => ?_⟩
    by_contra hci
    exact (this.2 (by simpa [walls] using hci)).ne' h0

theorem toPt_injOn {F : Finset (Fin n)} (hF : Good (vec s) F) (A : Finset F) (t : ℕ) :
    Set.InjOn (toPt s F) (slice (coordLattice s F) A t) := by
  rintro a ⟨haL, -, hs⟩ b ⟨hbL, -, hs'⟩ h
  have he : ext F a = ext F b := coords_unique hF (suppIn_ext F a) (suppIn_ext F b)
    (by rw [comb_ext haL hs, comb_ext hbL hs', h])
  funext i
  rw [← ext_apply F a i, he, ext_apply]

/-- The polynomials counting one half-open cone and its complementary one. -/
theorem exists_poly_basis {F : Finset (Fin n)} (hF : GoodBasis (vec s) F) {u : (Fin d → ℚ) × ℚ}
    (hu : Generic (vec s) u) :
    ∃ p p' : ℚ[X], 0 < p.coeff d ∧ p.natDegree ≤ d ∧
      (∀ t : ℕ, 1 ≤ t → {z | HalfOpenAt (vec s) F u (pt z t)}.Finite ∧
        ({z | HalfOpenAt (vec s) F u (pt z t)}.ncard : ℚ) = p.eval (t : ℚ)) ∧
      (∀ t : ℕ, 1 ≤ t → {z | HalfOpenAt (vec s) F (-u) (pt z t)}.Finite ∧
        ({z | HalfOpenAt (vec s) F (-u) (pt z t)}.ncard : ℚ) = p'.eval (t : ℚ)) ∧
      ∀ x : ℚ, p.eval (-x) = (-1) ^ d * p'.eval x := by
  obtain ⟨c, hc, hcu⟩ := hF.2 u
  have hI : Fintype.card F = d + 1 := by rw [card_eq_finrank hF]; simp
  have hnat : ∀ k : F → ℕ, (fun i => (k i : ℚ)) ∈ coordLattice s F := fun k =>
    ⟨fun j => ⟨∑ i, k i * s i j, by push_cast; rfl⟩, ∑ i, k i, by push_cast; rfl⟩
  have hint : ∀ a ∈ coordLattice s F, ∃ z : ℤ, ∑ i, a i = z := fun a ha => ha.2
  have hfin := coordLattice_bounded_finite hF.1
  have hneg : comb (vec s) (-c) = -u := by
    rw [← neg_one_smul ℚ c, comb_smul, hcu, neg_one_smul]
  have hw : walls F (-c) = (walls F c)ᶜ := by
    ext i
    have := hu.coord_ne_zero hF.1 hc hcu i.2
    simp only [walls, mem_filter, mem_univ, true_and, mem_compl, Pi.neg_apply, neg_pos, not_lt]
    exact ⟨le_of_lt, fun h => lt_of_le_of_ne h this⟩
  have key : ∀ {e : Fin n → ℚ} {y : (Fin d → ℚ) × ℚ}, SuppIn F e → comb (vec s) e = y →
      ∀ t : ℕ, 1 ≤ t → {z | HalfOpenAt (vec s) F y (pt z t)}.Finite ∧
        ({z | HalfOpenAt (vec s) F y (pt z t)}.ncard : ℚ) =
          (countPoly d (walls F e) (boxPts_finite hfin _)).eval (t : ℚ) := fun he hey t ht => by
    obtain ⟨h1, h2⟩ := ncard_slice hI hnat hint (walls F _) (boxPts_finite hfin _) ht
    rw [halfOpenAt_eq_image hF.1 he hey t, Set.ncard_image_of_injOn (toPt_injOn hF.1 _ t)]
    exact ⟨h1.image _, h2⟩
  refine ⟨countPoly d (walls F c) (boxPts_finite hfin _),
    countPoly d (walls F (-c)) (boxPts_finite hfin _), countPoly_coeff_pos hnat _ _,
    natDegree_countPoly_le _ _, key hc hcu, key (fun i hi => by simp [hc i hi]) hneg, fun x => ?_⟩
  simp only [hw]
  exact countPoly_eval_neg hI hnat hint _ _ _ x

/-- Adding up the counts of the half-open cones. -/
theorem ncard_stays {u : (Fin d → ℚ) × ℚ} (hu : Generic (vec s) u) {t : ℕ}
    (p : Finset (Fin n) → ℚ)
    (hp : ∀ F, GoodBasis (vec s) F → {z | HalfOpenAt (vec s) F u (pt z t)}.Finite ∧
      ({z | HalfOpenAt (vec s) F u (pt z t)}.ncard : ℚ) = p F) :
    ({z | Stays (vec s) u (pt z t)}.ncard : ℚ) =
      ∑ F ∈ (Set.toFinite {F | GoodBasis (vec s) F}).toFinset, p F := by
  let G := (Set.toFinite {F | GoodBasis (vec s) F}).toFinset
  have hG : ∀ {F}, F ∈ G ↔ GoodBasis (vec s) F := by simp [G]
  let T : Finset (Fin n) → Set (Fin d → ℤ) := fun F => {z | HalfOpenAt (vec s) F u (pt z t)}
  have hT : ∀ F, ∃ S : Finset (Fin d → ℤ), GoodBasis (vec s) F → (↑S = T F ∧ (S.card : ℚ) = p F) :=
    fun F => by
      by_cases hF : GoodBasis (vec s) F
      · refine ⟨(hp F hF).1.toFinset, fun _ => ⟨by simp [T], ?_⟩⟩
        rw [← Set.ncard_eq_toFinset_card _ (hp F hF).1, (hp F hF).2]
      · exact ⟨∅, fun h => absurd h hF⟩
  choose S hS using hT
  have hU : {z | Stays (vec s) u (pt z t)} = ↑(G.biUnion S) := by
    ext z
    simp only [Set.mem_setOf_eq, stays_iff hu, coe_biUnion, Set.mem_iUnion, exists_prop,
      Finset.mem_coe, hG]
    refine exists_congr fun F => and_congr_right fun hF => ?_
    rw [← Finset.mem_coe, (hS F hF).1]; rfl
  rw [hU, Set.ncard_coe_finset, card_biUnion, Nat.cast_sum]
  · exact sum_congr rfl fun F hF => (hS F (hG.1 hF)).2
  · intro F hF F' hF' hne
    refine disjoint_left.2 fun z hz hz' => hne ?_
    rw [← Finset.mem_coe, (hS F (hG.1 hF)).1] at hz
    rw [← Finset.mem_coe, (hS F' (hG.1 hF')).1] at hz'
    exact halfOpenAt_unique (hG.1 hF).1 (hG.1 hF').1 hz hz'

/-- **Counting the integral points of the cone and of its interior.** There is a polynomial `p` of
degree `d` that counts the points of the cone at every height `t ≥ 1`, and `(-1) ^ d * p (-t)`
counts those that stay in the cone against a positive combination of the generators. -/
theorem exists_poly (hs : Spans (vec s) univ) :
    ∃ (p : ℚ[X]) (c : Fin n → ℚ), p.natDegree = d ∧ (∀ i, 0 < c i) ∧
      (∀ t : ℕ, 1 ≤ t → ({z | InCone (vec s) (pt z t)}.ncard : ℚ) = p.eval (t : ℚ)) ∧
      ∀ t : ℕ, 1 ≤ t → p.eval (-(t : ℚ)) =
        (-1) ^ d * ({z | Stays (vec s) (-comb (vec s) c) (pt z t)}.ncard : ℚ) := by
  obtain ⟨c, hc, hu⟩ := exists_generic hs
  let u := comb (vec s) c
  let G := (Set.toFinite {F | GoodBasis (vec s) F}).toFinset
  have hG : ∀ {F}, F ∈ G ↔ GoodBasis (vec s) F := by simp [G]
  have hex : ∀ F, ∃ p p' : ℚ[X], GoodBasis (vec s) F → 0 < p.coeff d ∧ p.natDegree ≤ d ∧
      (∀ t : ℕ, 1 ≤ t → {z | HalfOpenAt (vec s) F u (pt z t)}.Finite ∧
        ({z | HalfOpenAt (vec s) F u (pt z t)}.ncard : ℚ) = p.eval (t : ℚ)) ∧
      (∀ t : ℕ, 1 ≤ t → {z | HalfOpenAt (vec s) F (-u) (pt z t)}.Finite ∧
        ({z | HalfOpenAt (vec s) F (-u) (pt z t)}.ncard : ℚ) = p'.eval (t : ℚ)) ∧
      ∀ x : ℚ, p.eval (-x) = (-1) ^ d * p'.eval x := fun F => by
    by_cases hF : GoodBasis (vec s) F
    · obtain ⟨p, p', h⟩ := exists_poly_basis hF hu
      exact ⟨p, p', fun _ => h⟩
    · exact ⟨0, 0, fun h => absurd h hF⟩
  choose p p' hp using hex
  have huc : InCone (vec s) u := ⟨c, fun i => (hc i).le, rfl⟩
  have hne : G.Nonempty := by
    obtain ⟨F, hF, -⟩ := (stays_iff hu).1 (stays_of_inCone huc huc)
    exact ⟨F, hG.2 hF⟩
  refine ⟨∑ F ∈ G, p F, c, le_antisymm ?_ ?_, hc, fun t ht => ?_, fun t ht => ?_⟩
  · exact natDegree_sum_le_of_forall_le _ _ fun F hF => (hp F (hG.1 hF)).2.1
  · refine le_natDegree_of_ne_zero ?_
    rw [finset_sum_coeff]
    exact (sum_pos (fun F hF => (hp F (hG.1 hF)).1) hne).ne'
  · have hset : {z | InCone (vec s) (pt z t)} = {z | Stays (vec s) u (pt z t)} :=
      Set.ext fun z => ⟨stays_of_inCone huc, inCone_of_stays hu⟩
    rw [hset, ncard_stays hu (fun F => (p F).eval (t : ℚ)) fun F hF => (hp F hF).2.2.1 t ht,
      eval_finset_sum]
  · rw [ncard_stays hu.neg (fun F => (p' F).eval (t : ℚ)) fun F hF => (hp F hF).2.2.2.1 t ht,
      eval_finset_sum, mul_sum]
    exact sum_congr rfl fun F hF => (hp F (hG.1 hF)).2.2.2.2 t

end MathlibExt.LatticeConeCount

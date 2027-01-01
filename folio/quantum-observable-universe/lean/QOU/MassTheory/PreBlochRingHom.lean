import QOU.Core.ExtendedBlochRing
import QOU.MassTheory.NeumannZagierBloch
import QOU.MassTheory.TriangulationBlochClass

/-!
# Base change for the Bloch group

`PreBlochRingEquivMap` moves the pre-Bloch group along a ring isomorphism. Here the map is any
homomorphism `φ : R → S` of commutative rings. It sends units to units, so it sends each admissible
pair to an admissible pair, and each five-term relation to a five-term relation.

* `preMap φ : P(R) → P(S)`, with `[z] ↦ [φ z]` when `z` and `1 − z` are units (`preMap_cls`).
* `preMap_mem_blochGroup`: it takes the Bloch group to the Bloch group.
* `NZSolution.map`, `preMap_nzClass`: it takes the class of a solution of gluing equations to the class
  of the image solution.
* `forget : P̂(R, E) → P(R)`, `[z; e, f] ↦ [z]`: from the extended group to the plain one. It takes the
  extended Bloch group to the Bloch group (`forget_mem_blochGroup`), it is natural in `(R, E)`
  (`forget_map`), and every class `[z]` is an image when every unit has a logarithm
  (`exists_forget_eq`).

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [zickert2015] Zickert, The extended Bloch group and algebraic K-theory, J. Reine Angew. Math. 704 (2015) 21-54, §3.
-/

set_option autoImplicit false

namespace QOU.Archimedean.PreBlochRingHom

open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.PreArchimedeanBloch
  QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.NeumannZagierBloch QOU.Core.ExtendedBlochRing

noncomputable section

variable {R S : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]
  [CommRing S] [Nontrivial S] [DecidableEq S] (φ : R →+* S)

open Classical in
/-- `[z] ↦ [φ z]` on the free group, for `z` and `1 − z` units. -/
def preGenMap : PreBlochGroup R →+ PreBlochGroup S :=
  FreeAbelianGroup.lift fun e => if IsUnit e.val ∧ IsUnit (1 - e.val) then gen (φ e.val) else 0

theorem preGenMap_gen {z : R} (h0 : IsUnit z) (h1 : IsUnit (1 - z)) :
    preGenMap φ (gen z) = gen (φ z) := by
  simp [preGenMap, gen, h0, h1, FreeAbelianGroup.lift_apply_of]

omit [Nontrivial R] [DecidableEq R] [Nontrivial S] [DecidableEq S] in
theorem admissible_map {x y : R} (h : Admissible x y) : Admissible (φ x) (φ y) := by
  obtain ⟨a, b, c, d, e⟩ := h
  refine ⟨a.map φ, ?_, c.map φ, ?_, ?_⟩
  · simpa using b.map φ
  · simpa using d.map φ
  · simpa using e.map φ

theorem preGenMap_fiveRel {x y : R} (h : Admissible x y) :
    preGenMap φ (fiveRel x y) = fiveRel (φ x) (φ y) := by
  obtain ⟨⟨a, a'⟩, ⟨b, b'⟩, c, c'⟩ := fiveArgs_admissible h
  obtain ⟨h0, h1, h2, h3, -⟩ := h
  have hy : IsUnit (1 - Ring.inverse y) := by
    rw [show 1 - Ring.inverse y = -(1 - y) * Ring.inverse y by
      linear_combination -Ring.mul_inverse_cancel y h2]
    exact h3.neg.mul h2.ringInverse
  simp only [fiveRel, map_add, map_sub, preGenMap_gen φ h0 h1, preGenMap_gen φ h2 h3,
    preGenMap_gen φ a a', preGenMap_gen φ b b', preGenMap_gen φ c c', map_mul, map_one,
    map_ringInverse φ h0, map_ringInverse φ h2, map_ringInverse φ h3, map_ringInverse φ hy]

theorem pentagonSubgroup_le_comap :
    pentagonSubgroup R ≤ (pentagonSubgroup S).comap (preGenMap φ) := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro r ⟨x, y, h, rfl⟩
  exact AddSubgroup.subset_closure ⟨φ x, φ y, admissible_map φ h, preGenMap_fiveRel φ h⟩

/-- **Base change of the pre-Bloch group** along a homomorphism of commutative rings. -/
def preMap : PreBloch R →+ PreBloch S :=
  QuotientAddGroup.map _ _ (preGenMap φ) (pentagonSubgroup_le_comap φ)

theorem preMap_cls {z : R} (h0 : IsUnit z) (h1 : IsUnit (1 - z)) :
    preMap φ (cls z) = cls (φ z) := by
  simp only [cls, preMap, QuotientAddGroup.map_mk, preGenMap_gen φ h0 h1]

theorem preMap_shapeClass {ι : Type*} [Fintype ι] {z : ι → R} (h0 : ∀ i, IsUnit (z i))
    (h1 : ∀ i, IsUnit (1 - z i)) : preMap φ (shapeClass z) = shapeClass fun i => φ (z i) := by
  simp only [shapeClass, map_sum, preMap_cls φ (h0 _) (h1 _)]

/-- **Base change takes the Bloch group to the Bloch group.** -/
theorem preMap_mem_blochGroup {p : PreBloch R} (hp : p ∈ BlochGroup R) :
    preMap φ p ∈ BlochGroup S := by
  let m : Additive Rˣ →ₗ[ℤ] Additive Sˣ := (Units.map (φ : R →* S)).toAdditive.toIntLinearMap
  have hu : ∀ {z : R}, IsUnit z → u (φ z) = m (u z) := by
    rintro _ ⟨z, rfl⟩
    rw [u_units]
    exact u_units (Units.map (φ : R →* S) z)
  have key : ∀ g : PreBlochGroup R, delta (wedge S) (preGenMap φ g) =
      (ExteriorAlgebra.map m) (delta (wedge R) g) := by
    intro g
    have : (delta (wedge S)).comp (preGenMap φ) =
        ((ExteriorAlgebra.map m).toLinearMap.toAddMonoidHom).comp (delta (wedge R)) := by
      ext e
      change delta (wedge S) (FreeAbelianGroup.lift _ (FreeAbelianGroup.of e)) =
        ExteriorAlgebra.map m (FreeAbelianGroup.lift _ (FreeAbelianGroup.of e))
      rw [FreeAbelianGroup.lift_apply_of, FreeAbelianGroup.lift_apply_of]
      by_cases h : IsUnit e.val ∧ IsUnit (1 - e.val)
      · have h1 : IsUnit (1 - φ e.val) := by simpa using h.2.map φ
        have h1' : u (1 - φ e.val) = m (u (1 - e.val)) := by rw [← hu h.2, map_sub, map_one]
        rw [ite_eq_left h, delta_gen _ (h.1.map φ) h1, wedge_apply, wedge_apply, map_mul,
          ExteriorAlgebra.map_apply_ι, ExteriorAlgebra.map_apply_ι, hu h.1, h1']
      · rw [ite_eq_right h, map_zero, wedge_apply]
        rcases not_and_or.1 h with h | h
        · simp [u, h]
        · rw [show u (1 - e.val) = 0 by simp [u, h], map_zero, mul_zero, map_zero]
    exact DFunLike.congr_fun this g
  induction p using QuotientAddGroup.induction_on with
  | H g =>
    simp only [BlochGroup, AddMonoidHom.mem_ker, deltaP_mk, preMap, QuotientAddGroup.map_mk] at hp ⊢
    rw [key, hp, map_zero]

/-! ### Solutions of gluing equations -/

section Solution

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {A B : Matrix ι ι ℤ}

/-- The image of a solution of gluing equations. -/
@[simps] def _root_.QOU.Archimedean.NeumannZagierBloch.NZSolution.map {R S : Type*} [CommRing R]
    [CommRing S] (s : NZSolution R ι A B) (φ : R →+* S) : NZSolution S ι A B where
  w i := Units.map (φ : R →* S) (s.w i)
  w' i := Units.map (φ : R →* S) (s.w' i)
  hw' i := by simp [s.hw' i]
  rows k := by
    have h := congrArg (Units.map (φ : R →* S)) (s.rows k)
    simpa only [map_prod, map_mul, map_zpow, map_one] using h

theorem nzClass_eq_sum (s : NZSolution R ι A B) : nzClass s = ∑ i, cls (s.w i : R) := by
  simp only [nzClass, nzSum, cls]
  exact map_sum (QuotientAddGroup.mk' (pentagonSubgroup R)) _ _

/-- **The class of a solution is natural.** -/
theorem preMap_nzClass (s : NZSolution R ι A B) : preMap φ (nzClass s) = nzClass (s.map φ) := by
  have h : ∀ i, IsUnit (1 - (s.w i : R)) := fun i => s.hw' i ▸ (s.w' i).isUnit
  rw [nzClass_eq_sum, nzClass_eq_sum, map_sum]
  exact Finset.sum_congr rfl fun i _ => preMap_cls φ (s.w i).isUnit (h i)

end Solution

/-! ### From the extended group to the plain group -/

section Forget

variable {E E' : Type*} [AddCommGroup E] [AddCommGroup E'] {D : LogData R E} {D' : LogData S E'}

/-- **The map from the extended group to the plain group**, `[z; e, f] ↦ [z]`. -/
def forget : ExtPre D →+ PreBloch R :=
  ExtPre.lift (fun t => cls t.z) fun {x y} L => by
    have h := fiveRel_mk_eq_zero (F := R) (x := x) (y := y)
      ⟨L.ha.isUnit, L.hb.isUnit, L.hc.isUnit, L.hd.isUnit, L.hg.isUnit⟩
    exact h

@[simp] theorem forget_of (t : Flat D) : forget (ExtPre.of t) = cls t.z :=
  FreeAbelianGroup.lift_apply_of _ _

theorem forget_map (φ : Hom D D') (p : ExtPre D) : forget (map φ p) = preMap φ.ring (forget p) := by
  have : (forget (D := D')).comp (map φ) = (preMap φ.ring).comp forget :=
    ExtPre.hom_ext fun t => by
      simp only [AddMonoidHom.comp_apply, map_of, forget_of, preMap_cls _ t.he.isUnit t.hf.isUnit]
      rfl
  exact DFunLike.congr_fun this p

/-- Every class `[z]` comes from the extended group when every unit has a logarithm. -/
theorem exists_forget_eq (h : ∀ v : Rˣ, ∃ e, D.IsLog e (v : R)) {z : R} (h0 : IsUnit z)
    (h1 : IsUnit (1 - z)) : ∃ p : ExtPre D, forget p = cls z := by
  obtain ⟨v, rfl⟩ := h0
  obtain ⟨w, hw⟩ := h1
  obtain ⟨e, he⟩ := h v
  obtain ⟨f, hf⟩ := h w
  exact ⟨ExtPre.of ⟨v, e, f, he, hf.congr hw⟩, forget_of _⟩

/-- **The extended Bloch group maps to the Bloch group**, when a logarithm determines the unit. -/
theorem forget_mem_blochGroup (hD : D.sgn = ⊥) {p : ExtPre D} (hp : p ∈ ExtBloch D) :
    forget p ∈ BlochGroup R := by
  have hu : ∀ {e : E} {z : R}, D.IsLog e z → u z = D.ex e := by
    rintro e _ ⟨s, hs, rfl⟩
    rw [hD, Subgroup.mem_bot] at hs
    rw [hs, one_mul, u_units]; rfl
  let q : ⋀[ℤ]^2 E →+ ExteriorAlgebra ℤ (Additive Rˣ) :=
    ((ExteriorAlgebra.map D.ex.toIntLinearMap).toLinearMap ∘ₗ (⋀[ℤ]^2 E).subtype).toAddMonoidHom
  have h : (deltaP (wedge R) (wedge_antisymm (F := R))).comp (forget (D := D)) =
      q.comp (dehn (D := D) exteriorPower.wedge
        (antisymm_of_alternating exteriorPower.wedge_self)) :=
    ExtPre.hom_ext fun t => by
      simp only [AddMonoidHom.comp_apply, forget_of, dehn_of, cls, deltaP_mk]
      rw [delta_gen _ t.he.isUnit t.hf.isUnit, hu t.he, hu t.hf, wedge_apply]
      change _ = ExteriorAlgebra.map D.ex.toIntLinearMap (ExteriorAlgebra.ιMulti ℤ 2 ![t.e, t.f])
      simp [ExteriorAlgebra.ιMulti_apply, ExteriorAlgebra.map_apply_ι]
  have h' := DFunLike.congr_fun h p
  rw [ExtBloch, AddMonoidHom.mem_ker] at hp
  rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, hp, map_zero] at h'
  exact h'

end Forget

end

end QOU.Archimedean.PreBlochRingHom

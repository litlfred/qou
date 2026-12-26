import MathlibExt.Electrical.ElectricalLieCartan
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.FiniteType
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# Electrical Lie algebras of types `B₂` and `G₂` (Lam–Pylyavskyy, Lemmas 5.4 and 5.5)

* Type `B₂`: the electrical Lie algebra is free of rank `4` over every commutative ring
  (`ElectricalB2.basis`), and it is isomorphic to `gl₂` exactly when `2` is invertible
  (`ElectricalB2.lemma_5_4`, `ElectricalB2.nonempty_equiv_gl2_iff`).
* Type `G₂`: the electrical Lie algebra is free of rank `6` over every commutative ring in which `2`
  is invertible (`ElectricalG2.basis`).

In both cases the Lie algebra is identified with an explicit one, given by structure constants on
the basis of iterated brackets that the paper uses.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Lemmas 5.4 and 5.5. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

noncomputable section

variable {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- An integer that is a unit in the base ring can be cancelled. -/
theorem zsmul_cancel {n : ℤ} (hn : IsUnit (n : R)) {x y : L} (h : n • x = n • y) : x = y := by
  obtain ⟨c, hc⟩ := hn.exists_left_inv
  have h1 : ∀ z : L, c • (n • z) = z := fun z => by
    rw [← Int.cast_smul_eq_zsmul R, smul_smul, hc, one_smul]
  rw [← h1 x, h, h1]

/-! ## Type `B₂` -/

/-- The Cartan matrix of type `B₂`. -/
def cartanB2 : Fin 2 → Fin 2 → ℤ := ![![2, -2], ![-1, 2]]

theorem isElectricalCartan_cartanB2 (x : Fin 2 → L) :
    IsElectricalCartan cartanB2 x ↔
      ⁅x 0, ⁅x 0, ⁅x 0, x 1⁆⁆⁆ = 0 ∧ ⁅x 1, ⁅x 1, x 0⁆⁆ = (-2 : ℤ) • x 1 := by
  constructor
  · exact fun h => ⟨(h 0 1 (by decide)).1 (by decide), (h 1 0 (by decide)).2 (by decide)⟩
  · rintro ⟨h1, h2⟩ i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact ⟨fun _ => h1, fun h => absurd h (by decide)⟩
    · exact ⟨fun h => absurd rfl h, fun _ => h2⟩
    · exact absurd rfl hij

/-- The free module of rank `4`, with basis `e, f, [e,f], [e,[e,f]]`. -/
def ModelB2 (R : Type*) : Type _ := Fin 4 → R

namespace ModelB2

instance : AddCommGroup (ModelB2 R) := inferInstanceAs (AddCommGroup (Fin 4 → R))

instance : Module R (ModelB2 R) := inferInstanceAs (Module R (Fin 4 → R))

omit [CommRing R] in
theorem ext {u v : ModelB2 R} (h : ∀ i, u i = v i) : u = v := funext h

theorem add_apply (u v : ModelB2 R) (i : Fin 4) : (u + v) i = u i + v i := rfl

theorem zero_apply (i : Fin 4) : (0 : ModelB2 R) i = 0 := rfl

theorem smul_apply (c : R) (u : ModelB2 R) (i : Fin 4) : (c • u) i = c * u i := rfl

theorem zsmul_apply (c : ℤ) (u : ModelB2 R) (i : Fin 4) : (c • u) i = c * u i :=
  zsmul_eq_mul _ _

/-- The coordinates of the bracket. -/
def br (u v : ModelB2 R) : ModelB2 R :=
  ![
    0,
    2 * (u 1 * v 2 - u 2 * v 1),
    (u 0 * v 1 - u 1 * v 0) + 2 * (u 1 * v 3 - u 3 * v 1),
    (u 0 * v 2 - u 2 * v 0) + 2 * (u 2 * v 3 - u 3 * v 2)]

instance : LieRing (ModelB2 R) where
  bracket := br
  add_lie u v w := ext fun i => by fin_cases i <;> simp [br, add_apply] <;> ring
  lie_add u v w := ext fun i => by fin_cases i <;> simp [br, add_apply] <;> ring
  lie_self u := ext fun i => by fin_cases i <;> simp [br, zero_apply] <;> ring
  leibniz_lie u v w := ext fun i => by fin_cases i <;> simp [br, add_apply] <;> ring

theorem lie_def (u v : ModelB2 R) : ⁅u, v⁆ = br u v := rfl

instance : LieAlgebra R (ModelB2 R) where
  lie_smul c u v := ext fun i => by
    fin_cases i <;> simp [lie_def, br, smul_apply] <;> ring

variable (R) in
/-- The standard basis. -/
def basis : Module.Basis (Fin 4) R (ModelB2 R) := Pi.basisFun R (Fin 4)

theorem basis_apply (i j : Fin 4) : basis R i j = if j = i then 1 else 0 :=
  (congrFun (Pi.basisFun_apply R (Fin 4) i) j).trans (Pi.single_apply _ _ _)

variable (R) in
/-- The images of the generators. -/
def gen : Fin 2 → ModelB2 R := ![basis R 0, basis R 1]

variable (R) in
theorem isElectricalCartan_gen : IsElectricalCartan cartanB2 (gen R) := by
  rw [isElectricalCartan_cartanB2]
  constructor <;> refine ext fun i => ?_ <;> fin_cases i <;>
    simp [gen, lie_def, br, basis_apply, zero_apply, zsmul_apply]

end ModelB2

variable (R) in
/-- The electrical Lie algebra of type `B₂`. -/
abbrev ElectricalB2 : Type _ := ElectricalLieCartan R cartanB2

namespace ElectricalB2

/-- The words `e, f, [e,f], [e,[e,f]]`. -/
def words (x : Fin 2 → L) : Fin 4 → L := ![x 0, x 1, ⁅x 0, x 1⁆, ⁅x 0, ⁅x 0, x 1⁆⁆]

variable (R) in
theorem lie_words_mem {x : Fin 2 → L} (h : IsElectricalCartan cartanB2 x) (i : Fin 2) (j : Fin 4) :
    ⁅x i, words x j⁆ ∈ Submodule.span R (Set.range (words x)) := by
  obtain ⟨h1, h2⟩ := (isElectricalCartan_cartanB2 x).mp h
  have w : ∀ j, words x j ∈ Submodule.span R (Set.range (words x)) := fun j =>
    Submodule.subset_span ⟨j, rfl⟩
  have fe : ⁅x 1, x 0⁆ = -words x 2 := (lie_skew _ _).symm
  have fh : ⁅x 1, words x 2⁆ = (2 : ℤ) • words x 1 := by
    change ⁅x 1, ⁅x 0, x 1⁆⁆ = (2 : ℤ) • x 1
    rw [← lie_skew (x 0), lie_neg, h2]; module
  have fg : ⁅x 1, words x 3⁆ = (2 : ℤ) • words x 2 := by
    change ⁅x 1, ⁅x 0, words x 2⁆⁆ = _
    rw [leibniz_lie, fe, fh, neg_lie, lie_self, lie_zsmul]
    change -0 + (2 : ℤ) • ⁅x 0, x 1⁆ = (2 : ℤ) • ⁅x 0, x 1⁆
    module
  fin_cases i <;> fin_cases j
  · change ⁅x 0, x 0⁆ ∈ _; rw [lie_self]; exact zero_mem _
  · exact w 2
  · exact w 3
  · change ⁅x 0, ⁅x 0, ⁅x 0, x 1⁆⁆⁆ ∈ _; rw [h1]; exact zero_mem _
  · change ⁅x 1, x 0⁆ ∈ _; rw [fe]; exact neg_mem (w 2)
  · change ⁅x 1, x 1⁆ ∈ _; rw [lie_self]; exact zero_mem _
  · change ⁅x 1, words x 2⁆ ∈ _; rw [fh]; exact zsmul_mem (w 1) _
  · change ⁅x 1, words x 3⁆ ∈ _; rw [fg]; exact zsmul_mem (w 2) _

variable (R) in
/-- The electrical Lie algebra of type `B₂` is the explicit one, over any commutative ring. -/
def equivModel : ElectricalB2 R ≃ₗ⁅R⁆ ModelB2 R :=
  LieEquiv.ofBijective (ElectricalLieCartan.lift (ModelB2.isElectricalCartan_gen R))
    (bijective_of_words (ElectricalLieCartan.lieSpan_gen R cartanB2)
      (words (ElectricalLieCartan.gen R cartanB2))
      (fun i => by
        fin_cases i
        · exact Submodule.subset_span ⟨0, rfl⟩
        · exact Submodule.subset_span ⟨1, rfl⟩)
      (lie_words_mem R (ElectricalLieCartan.isElectricalCartan R cartanB2)) _ (ModelB2.basis R)
      (fun j => by
        fin_cases j <;> simp only [words, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val,
          LieHom.map_lie, ElectricalLieCartan.lift_gen] <;>
          refine ModelB2.ext fun i => ?_ <;> fin_cases i <;>
          simp [ModelB2.gen, ModelB2.lie_def, ModelB2.br, ModelB2.basis_apply]))

variable (R) in
/-- The electrical Lie algebra of type `B₂` is free of rank `4`. -/
def basis : Module.Basis (Fin 4) R (ElectricalB2 R) :=
  (ModelB2.basis R).map (equivModel R).toLinearEquiv.symm

variable (R) in
theorem finrank_eq [Nontrivial R] : Module.finrank R (ElectricalB2 R) = 4 := by
  rw [Module.finrank_eq_card_basis (basis R), Fintype.card_fin]

/-- The operators of the explicit Lie algebra on `R²`. The generators act by `(p, q) ↦ (p + q, q)`
and `(p, q) ↦ (0, p)`, as in the paper. -/
def modelToEnd : ModelB2 R →ₗ⁅R⁆ Module.End R (R × R) where
  toFun u :=
    { toFun := fun p => ((u 0 + u 2) * p.1 + (u 0 - 2 * u 3) * p.2, u 1 * p.1 + (u 0 - u 2) * p.2)
      map_add' := fun p q => Prod.ext (by simp only [Prod.fst_add, Prod.snd_add]; ring)
        (by simp only [Prod.fst_add, Prod.snd_add]; ring)
      map_smul' := fun c p => Prod.ext
        (by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]; ring)
        (by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]; ring) }
  map_add' u v := LinearMap.ext fun p => Prod.ext
    (by simp only [ModelB2.add_apply, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.add_apply,
          Prod.fst_add]; ring)
    (by simp only [ModelB2.add_apply, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.add_apply,
          Prod.snd_add]; ring)
  map_smul' c u := LinearMap.ext fun p => Prod.ext
    (by simp only [ModelB2.smul_apply, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply,
          Prod.smul_fst, smul_eq_mul, RingHom.id_apply]; ring)
    (by simp only [ModelB2.smul_apply, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply,
          Prod.smul_snd, smul_eq_mul, RingHom.id_apply]; ring)
  map_lie' := fun {u v} => LinearMap.ext fun p => Prod.ext
    (by simp [ModelB2.lie_def, ModelB2.br, Ring.lie_def]; ring)
    (by simp [ModelB2.lie_def, ModelB2.br, Ring.lie_def]; ring)

theorem modelToEnd_apply (u : ModelB2 R) (p : R × R) : modelToEnd u p =
    ((u 0 + u 2) * p.1 + (u 0 - 2 * u 3) * p.2, u 1 * p.1 + (u 0 - u 2) * p.2) := rfl

theorem modelToEnd_bijective (hu : IsUnit (2 : R)) :
    Function.Bijective (modelToEnd : ModelB2 R →ₗ⁅R⁆ Module.End R (R × R)) := by
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  constructor
  · refine (injective_iff_map_eq_zero 
      ((modelToEnd : ModelB2 R →ₗ⁅R⁆ Module.End R (R × R)) :
        ModelB2 R →ₗ[R] Module.End R (R × R))).mpr fun u h => ?_
    have h1 := LinearMap.congr_fun h (1, 0)
    have h2 := LinearMap.congr_fun h (0, 1)
    change ((u 0 + u 2) * 1 + (u 0 - 2 * u 3) * 0, u 1 * 1 + (u 0 - u 2) * 0) = (0, 0) at h1
    change ((u 0 + u 2) * 0 + (u 0 - 2 * u 3) * 1, u 1 * 0 + (u 0 - u 2) * 1) = (0, 0) at h2
    obtain ⟨a1, a2⟩ := Prod.mk.inj h1
    obtain ⟨a3, a4⟩ := Prod.mk.inj h2
    have h0 : u 0 = 0 := by linear_combination -u 0 * hc + c * a1 + c * a4
    refine ModelB2.ext fun i => ?_
    fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ModelB2.zero_apply]
    · exact h0
    · linear_combination a2
    · linear_combination a1 - h0
    · linear_combination -u 3 * hc - c * a3 + c * h0
  · intro f
    refine ⟨![c * ((f (1, 0)).1 + (f (0, 1)).2), (f (1, 0)).2, c * ((f (1, 0)).1 - (f (0, 1)).2),
      c * (c * ((f (1, 0)).1 + (f (0, 1)).2) - (f (0, 1)).1)], LinearMap.ext fun p => ?_⟩
    have hp : p = p.1 • ((1, 0) : R × R) + p.2 • ((0, 1) : R × R) := by
      ext <;> simp
    have hf : f p = p.1 • f (1, 0) + p.2 • f (0, 1) := by
      conv_lhs => rw [hp]
      rw [map_add, map_smul, map_smul]
    rw [modelToEnd_apply, hf]
    refine Prod.ext ?_ ?_ <;>
      simp only [Matrix.cons_val, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        smul_eq_mul]
    · linear_combination ((f (1, 0)).1 * p.1 + (f (0, 1)).1 * p.2
        - c * ((f (1, 0)).1 + (f (0, 1)).2) * p.2) * hc
    · linear_combination (f (0, 1)).2 * p.2 * hc

/-- **Lam–Pylyavskyy, Lemma 5.4.** The electrical Lie algebra of type `B₂` is isomorphic to `gl₂`,
over any commutative ring in which `2` is invertible (`lemma_5_4` states it as a theorem). -/
def equivGl2 (hu : IsUnit (2 : R)) : ElectricalB2 R ≃ₗ⁅R⁆ Module.End R (R × R) :=
  (equivModel R).trans (LieEquiv.ofBijective modelToEnd (modelToEnd_bijective hu))

/-- The images of the generators are the operators of the paper. -/
theorem equivGl2_gen (hu : IsUnit (2 : R)) (p : R × R) :
    equivGl2 hu (ElectricalLieCartan.gen R cartanB2 0) p = (p.1 + p.2, p.2) ∧
      equivGl2 hu (ElectricalLieCartan.gen R cartanB2 1) p = (0, p.1) := by
  have h : ∀ i, equivGl2 hu (ElectricalLieCartan.gen R cartanB2 i) = modelToEnd (ModelB2.gen R i) :=
    fun i => congrArg modelToEnd (ElectricalLieCartan.lift_gen (ModelB2.isElectricalCartan_gen R) i)
  rw [h, h, modelToEnd_apply, modelToEnd_apply]
  constructor <;> simp [ModelB2.gen, ModelB2.basis_apply]

/-- **Lam–Pylyavskyy, Lemma 5.4.** The electrical Lie algebra of type `B₂` is isomorphic to `gl₂`,
over any commutative ring in which `2` is invertible (the paper has the real numbers), by an
isomorphism that takes the two generators to the operators `(p, q) ↦ (p + q, q)` and
`(p, q) ↦ (0, p)` of the paper.
Ref: [lam-pylyavskyy2015] Lemma 5.4. Cited result: arxiv-1103.3475v3#lemma:5.4 -/
theorem lemma_5_4 (hu : IsUnit (2 : R)) :
    ∃ e : ElectricalB2 R ≃ₗ⁅R⁆ Module.End R (R × R), ∀ p : R × R,
      e (ElectricalLieCartan.gen R cartanB2 0) p = (p.1 + p.2, p.2) ∧
        e (ElectricalLieCartan.gen R cartanB2 1) p = (0, p.1) :=
  ⟨equivGl2 hu, equivGl2_gen hu⟩

/-- A homomorphism from `gl₂` to a commutative algebra, with the zero bracket, is a multiple of the
trace: it is `φ(E₁₁)` times the trace. -/
theorem gl2_hom_apply {S : Type*} [CommRing S] [Algebra R S] (φ : Module.End R (R × R) →ₗ⁅R⁆ S)
    (T : Module.End R (R × R)) :
    φ T = ((T (1, 0)).1 + (T (0, 1)).2) •
      φ ((LinearMap.inl R R R).comp (LinearMap.fst R R R)) := by
  have hz : ∀ A B, φ ⁅A, B⁆ = 0 := fun A B => by
    rw [LieHom.map_lie, Ring.lie_def, mul_comm, sub_self]
  have h12 := hz ((LinearMap.inl R R R).comp (LinearMap.fst R R R))
    ((LinearMap.inl R R R).comp (LinearMap.snd R R R))
  have h21 := hz ((LinearMap.inr R R R).comp (LinearMap.fst R R R))
    ((LinearMap.inl R R R).comp (LinearMap.fst R R R))
  have h22 := hz ((LinearMap.inr R R R).comp (LinearMap.fst R R R))
    ((LinearMap.inl R R R).comp (LinearMap.snd R R R))
  have hT : T = ((T (1, 0)).1 + (T (0, 1)).2) • (LinearMap.inl R R R).comp (LinearMap.fst R R R)
      + (T (0, 1)).1 • ⁅(LinearMap.inl R R R).comp (LinearMap.fst R R R),
          (LinearMap.inl R R R).comp (LinearMap.snd R R R)⁆
      + (T (1, 0)).2 • ⁅(LinearMap.inr R R R).comp (LinearMap.fst R R R),
          (LinearMap.inl R R R).comp (LinearMap.fst R R R)⁆
      + (T (0, 1)).2 • ⁅(LinearMap.inr R R R).comp (LinearMap.fst R R R),
          (LinearMap.inl R R R).comp (LinearMap.snd R R R)⁆ := by
    ext <;> simp [Ring.lie_def]
  conv_lhs => rw [hT]
  rw [map_add, map_add, map_add, map_smul, map_smul,
    map_smul, map_smul, h12, h21, h22]
  simp

/-- Lemma 5.4 needs `2` to be invertible: the electrical Lie algebra of type `B₂` over a commutative
ring `R` is isomorphic to `gl₂(R)` exactly when `2` is invertible in `R`. If `2` is not invertible,
the relations have no linear part over `S = R/2R`, so the generators can go to any two elements of
`S` with the zero bracket, while a homomorphism from `gl₂` to `S` is a multiple of the trace. -/
theorem nonempty_equiv_gl2_iff :
    Nonempty (ElectricalB2 R ≃ₗ⁅R⁆ Module.End R (R × R)) ↔ IsUnit (2 : R) := by
  refine ⟨fun ⟨e⟩ => ?_, fun hu => ⟨equivGl2 hu⟩⟩
  by_contra hu
  let S := R ⧸ Ideal.span {(2 : R)}
  have hS : Nontrivial S := Ideal.Quotient.nontrivial_iff.mpr
    fun h => hu (Ideal.span_singleton_eq_top.mp h)
  have h2 : (2 : S) = 0 :=
    (Ideal.Quotient.eq_zero_iff_mem (a := (2 : R))).mpr (Ideal.mem_span_singleton_self 2)
  have hx : ∀ x : Fin 2 → S, IsElectricalCartan cartanB2 x := fun x => by
    rw [isElectricalCartan_cartanB2]
    simp [Ring.lie_def, mul_comm, h2]
  let φ : (Fin 2 → S) → Module.End R (R × R) →ₗ⁅R⁆ S := fun x =>
    (ElectricalLieCartan.lift (R := R) (hx x)).comp e.symm.toLieHom
  have hφ : ∀ x i, φ x (e (ElectricalLieCartan.gen R cartanB2 i)) = x i := fun x i => by
    simp [φ]
  let t : Fin 2 → R := fun i => ((e (ElectricalLieCartan.gen R cartanB2 i) (1, 0)).1
    + (e (ElectricalLieCartan.gen R cartanB2 i) (0, 1)).2)
  have key : ∀ x i, x i = t i • φ x ((LinearMap.inl R R R).comp (LinearMap.fst R R R)) :=
    fun x i => (hφ x i).symm.trans (gl2_hom_apply _ _)
  obtain ⟨c, hc⟩ : ∃ c : (Fin 2 → S) → S, ∀ x i, x i = algebraMap R S (t i) * c x :=
    ⟨_, fun x i => (key x i).trans (Algebra.smul_def _ _)⟩
  have a0 : (1 : S) = _ := hc ![1, 0] 0
  have a1 : (0 : S) = _ := hc ![1, 0] 1
  have b1 : (1 : S) = _ := hc ![0, 1] 1
  refine one_ne_zero (α := S) ?_
  linear_combination a0 + algebraMap R S (t 0) * c ![1, 0] * b1
    - algebraMap R S (t 0) * c ![0, 1] * a1

end ElectricalB2

/-! ## Type `G₂` -/

/-- The Cartan matrix of type `G₂`. -/
def cartanG2 : Fin 2 → Fin 2 → ℤ := ![![2, -3], ![-1, 2]]

theorem isElectricalCartan_cartanG2 (x : Fin 2 → L) :
    IsElectricalCartan cartanG2 x ↔
      ⁅x 0, ⁅x 0, ⁅x 0, ⁅x 0, x 1⁆⁆⁆⁆ = 0 ∧ ⁅x 1, ⁅x 1, x 0⁆⁆ = (-2 : ℤ) • x 1 := by
  constructor
  · exact fun h => ⟨(h 0 1 (by decide)).1 (by decide), (h 1 0 (by decide)).2 (by decide)⟩
  · rintro ⟨h1, h2⟩ i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact ⟨fun _ => h1, fun h => absurd h (by decide)⟩
    · exact ⟨fun h => absurd rfl h, fun _ => h2⟩
    · exact absurd rfl hij

/-- The free module of rank `6`, with basis `e, f, [e,f], [e,[e,f]], [e,[e,[e,f]]],
[f,[e,[e,[e,f]]]]`. -/
def ModelG2 (R : Type*) : Type _ := Fin 6 → R

namespace ModelG2

instance : AddCommGroup (ModelG2 R) := inferInstanceAs (AddCommGroup (Fin 6 → R))

instance : Module R (ModelG2 R) := inferInstanceAs (Module R (Fin 6 → R))

omit [CommRing R] in
theorem ext {u v : ModelG2 R} (h : ∀ i, u i = v i) : u = v := funext h

theorem add_apply (u v : ModelG2 R) (i : Fin 6) : (u + v) i = u i + v i := rfl

theorem zero_apply (i : Fin 6) : (0 : ModelG2 R) i = 0 := rfl

theorem smul_apply (c : R) (u : ModelG2 R) (i : Fin 6) : (c • u) i = c * u i := rfl

theorem zsmul_apply (c : ℤ) (u : ModelG2 R) (i : Fin 6) : (c • u) i = c * u i :=
  zsmul_eq_mul _ _

/-- The coordinates of the bracket. -/
def br (u v : ModelG2 R) : ModelG2 R :=
  ![
    0,
    2 * (u 1 * v 2 - u 2 * v 1),
    (u 0 * v 1 - u 1 * v 0) + 2 * (u 1 * v 3 - u 3 * v 1),
    (u 0 * v 2 - u 2 * v 0) + 2 * (u 2 * v 3 - u 3 * v 2),
    (u 0 * v 3 - u 3 * v 0) + (u 0 * v 5 - u 5 * v 0) + (u 2 * v 4 - u 4 * v 2) - 2 * (u 3 *
      v 5 - u 5 * v 3),
    (u 1 * v 4 - u 4 * v 1) - (u 2 * v 3 - u 3 * v 2) - (u 2 * v 5 - u 5 * v 2)]

instance : LieRing (ModelG2 R) where
  bracket := br
  add_lie u v w := ext fun i => by fin_cases i <;> simp [br, add_apply] <;> ring
  lie_add u v w := ext fun i => by fin_cases i <;> simp [br, add_apply] <;> ring
  lie_self u := ext fun i => by fin_cases i <;> simp [br, zero_apply] <;> ring
  leibniz_lie u v w := ext fun i => by fin_cases i <;> simp [br, add_apply] <;> ring

theorem lie_def (u v : ModelG2 R) : ⁅u, v⁆ = br u v := rfl

instance : LieAlgebra R (ModelG2 R) where
  lie_smul c u v := ext fun i => by
    fin_cases i <;> simp [lie_def, br, smul_apply] <;> ring

variable (R) in
/-- The standard basis. -/
def basis : Module.Basis (Fin 6) R (ModelG2 R) := Pi.basisFun R (Fin 6)

theorem basis_apply (i j : Fin 6) : basis R i j = if j = i then 1 else 0 :=
  (congrFun (Pi.basisFun_apply R (Fin 6) i) j).trans (Pi.single_apply _ _ _)

variable (R) in
/-- The images of the generators. -/
def gen : Fin 2 → ModelG2 R := ![basis R 0, basis R 1]

variable (R) in
theorem isElectricalCartan_gen : IsElectricalCartan cartanG2 (gen R) := by
  rw [isElectricalCartan_cartanG2]
  constructor <;> refine ext fun i => ?_ <;> fin_cases i <;>
    simp [gen, lie_def, br, basis_apply, zero_apply, zsmul_apply]

end ModelG2

variable (R) in
/-- The electrical Lie algebra of type `G₂`. -/
abbrev ElectricalG2 : Type _ := ElectricalLieCartan R cartanG2

namespace ElectricalG2

/-- The words `e, f, [e,f], [e,[e,f]], [e,[e,[e,f]]], [f,[e,[e,[e,f]]]]`. -/
def words (x : Fin 2 → L) : Fin 6 → L :=
  ![x 0, x 1, ⁅x 0, x 1⁆, ⁅x 0, ⁅x 0, x 1⁆⁆, ⁅x 0, ⁅x 0, ⁅x 0, x 1⁆⁆⁆,
    ⁅x 1, ⁅x 0, ⁅x 0, ⁅x 0, x 1⁆⁆⁆⁆]

theorem lie_words_mem (hu : IsUnit (2 : R)) {x : Fin 2 → L} (h : IsElectricalCartan cartanG2 x)
    (i : Fin 2) (j : Fin 6) : ⁅x i, words x j⁆ ∈ Submodule.span R (Set.range (words x)) := by
  obtain ⟨h1, h2⟩ := (isElectricalCartan_cartanG2 x).mp h
  have w : ∀ j, words x j ∈ Submodule.span R (Set.range (words x)) := fun j =>
    Submodule.subset_span ⟨j, rfl⟩
  have e4 : ⁅x 0, words x 4⁆ = 0 := h1
  have fe : ⁅x 1, x 0⁆ = -words x 2 := (lie_skew _ _).symm
  have f2 : ⁅x 1, words x 2⁆ = (2 : ℤ) • words x 1 := by
    change ⁅x 1, ⁅x 0, x 1⁆⁆ = (2 : ℤ) • x 1
    rw [← lie_skew (x 0), lie_neg, h2]; module
  have f3 : ⁅x 1, words x 3⁆ = (2 : ℤ) • words x 2 := by
    change ⁅x 1, ⁅x 0, words x 2⁆⁆ = _
    rw [leibniz_lie, fe, f2, neg_lie, lie_self, lie_zsmul]
    change -0 + (2 : ℤ) • ⁅x 0, x 1⁆ = (2 : ℤ) • ⁅x 0, x 1⁆
    module
  have h23 : ⁅words x 2, words x 3⁆ = (2 : ℤ) • words x 3 - words x 5 := by
    have h3 : words x 5 = ⁅x 1, ⁅x 0, words x 3⁆⁆ := rfl
    rw [h3, leibniz_lie, fe, f3, neg_lie, lie_zsmul]
    change _ = (2 : ℤ) • words x 3 - (-⁅words x 2, words x 3⁆ + (2 : ℤ) • words x 3)
    module
  have e5 : ⁅x 0, words x 5⁆ = words x 4 := by
    have h3 : ⁅x 0, ⁅words x 2, words x 3⁆⁆ = ⁅words x 2, words x 4⁆ := by
      rw [leibniz_lie]
      change ⁅words x 3, words x 3⁆ + ⁅words x 2, words x 4⁆ = _
      rw [lie_self, zero_add]
    have h4 : ⁅x 0, words x 5⁆ = ⁅words x 2, words x 4⁆ := by
      change ⁅x 0, ⁅x 1, words x 4⁆⁆ = _
      rw [leibniz_lie, e4, lie_zero, add_zero]; rfl
    rw [h23, lie_sub, lie_zsmul, ← h4] at h3
    change (2 : ℤ) • words x 4 - _ = _ at h3
    refine zsmul_cancel (R := R) (n := 2) (by exact_mod_cast hu) ?_
    rw [two_zsmul]
    nth_rewrite 1 [← h3]
    abel
  have f5 : ⁅x 1, words x 5⁆ = 0 := by
    have h3 : words x 5 = (2 : ℤ) • words x 3 - ⁅words x 2, words x 3⁆ := by rw [h23]; abel
    rw [h3, lie_sub, lie_zsmul, leibniz_lie (x 1) (words x 2), f2, f3, zsmul_lie, lie_zsmul,
      lie_self]
    change (2 : ℤ) • (2 : ℤ) • words x 2 - ((2 : ℤ) • ⁅x 1, words x 3⁆ + (2 : ℤ) • 0) = 0
    rw [f3]; module
  fin_cases i <;> fin_cases j
  · change ⁅x 0, x 0⁆ ∈ _; rw [lie_self]; exact zero_mem _
  · exact w 2
  · exact w 3
  · exact w 4
  · change ⁅x 0, words x 4⁆ ∈ _; rw [e4]; exact zero_mem _
  · change ⁅x 0, words x 5⁆ ∈ _; rw [e5]; exact w 4
  · change ⁅x 1, x 0⁆ ∈ _; rw [fe]; exact neg_mem (w 2)
  · change ⁅x 1, x 1⁆ ∈ _; rw [lie_self]; exact zero_mem _
  · change ⁅x 1, words x 2⁆ ∈ _; rw [f2]; exact zsmul_mem (w 1) _
  · change ⁅x 1, words x 3⁆ ∈ _; rw [f3]; exact zsmul_mem (w 2) _
  · exact w 5
  · change ⁅x 1, words x 5⁆ ∈ _; rw [f5]; exact zero_mem _

/-- The electrical Lie algebra of type `G₂` is the explicit one, when `2` is invertible. -/
def equivModel (hu : IsUnit (2 : R)) : ElectricalG2 R ≃ₗ⁅R⁆ ModelG2 R :=
  LieEquiv.ofBijective (ElectricalLieCartan.lift (ModelG2.isElectricalCartan_gen R))
    (bijective_of_words (ElectricalLieCartan.lieSpan_gen R cartanG2)
      (words (ElectricalLieCartan.gen R cartanG2))
      (fun i => by
        fin_cases i
        · exact Submodule.subset_span ⟨0, rfl⟩
        · exact Submodule.subset_span ⟨1, rfl⟩)
      (lie_words_mem hu (ElectricalLieCartan.isElectricalCartan R cartanG2)) _ (ModelG2.basis R)
      (fun j => by
        fin_cases j <;> simp only [words, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val,
          LieHom.map_lie, ElectricalLieCartan.lift_gen] <;>
          refine ModelG2.ext fun i => ?_ <;> fin_cases i <;>
          simp [ModelG2.gen, ModelG2.lie_def, ModelG2.br, ModelG2.basis_apply]))

/-- The electrical Lie algebra of type `G₂` is free of rank `6`. -/
def basis (hu : IsUnit (2 : R)) : Module.Basis (Fin 6) R (ElectricalG2 R) :=
  (ModelG2.basis R).map (equivModel hu).toLinearEquiv.symm

/-- **Lam–Pylyavskyy, Lemma 5.5.** The electrical Lie algebra of type `G₂` has rank six.
Ref: [lam-pylyavskyy2015] Lemma 5.5. Cited result: arxiv-1103.3475v3#lemma:5.5 -/
theorem finrank_eq [Nontrivial R] (hu : IsUnit (2 : R)) :
    Module.finrank R (ElectricalG2 R) = 6 := by
  rw [Module.finrank_eq_card_basis (basis hu), Fintype.card_fin]

end ElectricalG2

end

end MathlibExt.Electrical

import CompactQuantumMetrics.RibbonHopfProduct
import CompactQuantumMetrics.OqSLElementary
import MathlibExt.DualQuasiBialgebra.LettersEigenvalues
import MathlibExt.DualQuasiBialgebra.LineStrand
import MathlibExt.StrandDuality

/-!
# The quantum universe of a datum

A datum over a commutative ring `R` consists of

* finitely many strands (`StrandDatum`): a degree `k ≥ 2` and units `q`, `r` with `r ^ k * q = 1`, each with its own values;
* the lines: a commutative group `G` of charges, with a crossing `χ` and a time `t`.

Its Hopf algebra is the product of the group algebra of `G` and of the algebras `O_q(SL_k)`. Its quantum universe is the
category of comodules (`UniverseDatum.model`).

Results, where `Y j` is the strand number `j` and `line g` the line of charge `g`:

* over every commutative ring: time moves across every pairing and every finitely generated projective object has duals
  (`model_w0`);
* `strand_hasTrivialDet`: if `1 + q²` is a unit, `Y j` has degree `k` and trivial determinant;
* `strand_twoEigenvalues`: the crossing of `Y j` with itself is a root of `(x - r q)(x + r q⁻¹)`;
* `strand_elementary`: if `q² - 1` is no zero divisor and `q` is not a root of unity, `Y j` is elementary;
* `line_isLine`, `line_elementary`: `line g` is a line, and it is elementary if no positive power of `χ(g, g)²` is `1`;
* `separated`: if `R` is a principal ideal domain and the algebras of the strands are flat, different strands, and the
  strands and the lines, are separated by the unit object;
* `observability`: W0 and W1 follow from an invariant integral on each `O_q(SL_k)` that detects every element, if these
  algebras are free modules.

No degree is fixed, and neither is the number of strands.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra HopfTransmutation MathlibExt.StrandsSplit
open MathlibExt.ForceOfAStrand MathlibExt.TimeSymmetric QOU.Core.FunctorialModels QOU.AlgebraicSubstrate.OqMat

universe u

namespace QOU.QuantumUniverse

/-- **The datum of a strand**: a degree and two units. -/
structure StrandDatum (R : Type u) [CommRing R] where
  /-- The degree. -/
  k : ℕ
  two_le : 2 ≤ k
  /-- The parameter. -/
  q : Rˣ
  /-- The scale of the crossing. -/
  r : Rˣ
  det : (r : R) ^ k * q = 1

/-- **Conditions on a strand**: `q² - 1` is no zero divisor, `q` is not a root of unity, and the quantum integers from two to
`k` are units. All three follow if `q ^ m - 1` is a unit for every `m > 0` (`generic_of_isUnit`). -/
structure StrandDatum.Generic {R : Type u} [CommRing R] (s : StrandDatum R) : Prop where
  not_zero_divisor : ∀ x : R, x * ((s.q : R) ^ 2 - 1) = 0 → x = 0
  not_root : ∀ m : ℕ, 0 < m → (s.q : R) ^ m ≠ 1
  quantum_integers : ∀ i : ℕ, 2 ≤ i → i ≤ s.k → IsUnit (qnum (s.q : R) ((s.q⁻¹ : Rˣ) : R) i)

section Generic

variable {R : Type u} [CommRing R]

/-- `1 + q²` is `q` times the quantum integer two. -/
theorem StrandDatum.Generic.two {s : StrandDatum R} (h : s.Generic) : IsUnit (1 + (s.q : R) ^ 2) := by
  have h1 := s.q.isUnit.mul (h.quantum_integers 2 le_rfl s.two_le)
  have h2 : (s.q : R) * qnum (s.q : R) ((s.q⁻¹ : Rˣ) : R) 2 = 1 + (s.q : R) ^ 2 := by
    simp only [qnum]
    linear_combination Units.mul_inv s.q
  rwa [h2] at h1

/-- A strand satisfies the conditions if every `q ^ m - 1` with `m > 0` is a unit. Over a field this says that `q` is not a
root of unity. -/
theorem StrandDatum.generic_of_isUnit [Nontrivial R] {s : StrandDatum R}
    (h : ∀ m : ℕ, 0 < m → IsUnit ((s.q : R) ^ m - 1)) : s.Generic where
  not_zero_divisor _ hx := ((h 2 two_pos).mul_left_eq_zero).1 hx
  not_root m hm e := not_isUnit_zero (M₀ := R) (sub_eq_zero.2 e ▸ h m hm)
  quantum_integers i hi _ := by
    have hqq : (s.q : R) * ((s.q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s.q
    have h1 := qnum_geom (s.q : R) ((s.q⁻¹ : Rˣ) : R) i
    have h2 : (s.q : R) ^ i * ((s.q⁻¹ : Rˣ) : R) ^ i = 1 := by rw [← mul_pow, hqq, one_pow]
    have h3 : (s.q : R) ^ i * ((s.q : R) - ((s.q⁻¹ : Rˣ) : R)) * qnum (s.q : R) ((s.q⁻¹ : Rˣ) : R) i =
        (s.q : R) ^ (2 * i) - 1 := by
      rw [two_mul, pow_add]
      linear_combination (s.q : R) ^ i * h1 - h2
    exact isUnit_of_mul_isUnit_right (h3 ▸ h (2 * i) (by omega))

/-- The antisymmetry scalar `-(r q⁻¹)` of a strand. -/
def StrandDatum.antiScalar (s : StrandDatum R) : R := -((s.r : R) * ((s.q⁻¹ : Rˣ) : R))

end Generic

/-- **The datum of a quantum universe**: finitely many strands, and lines with charges in a commutative group. -/
structure UniverseDatum (R : Type u) [CommRing R] where
  /-- The number of strands. -/
  n : ℕ
  /-- The strands. -/
  strand : Fin n → StrandDatum R
  /-- The group of charges. -/
  G : Type u
  [group : CommGroup G]
  /-- The crossing of two lines. -/
  χ : G → G → Rˣ
  χ_mul_left : ∀ x y z, χ (x * y) z = χ x z * χ y z
  χ_mul_right : ∀ x y z, χ x (y * z) = χ x y * χ x z
  /-- The time of a line. -/
  t : G → Rˣ
  t_one : t 1 = 1
  t_mul : ∀ g h, t (g * h) = t g * t h * (χ h g * χ g h)
  t_inv : ∀ g, t g⁻¹ = t g

namespace UniverseDatum

attribute [instance] group

variable {R : Type u} [CommRing R] (D : UniverseDatum R)

/-- The lines. -/
noncomputable def lines : RibbonHopf R := .line D.χ D.χ_mul_left D.χ_mul_right D.t D.t_one D.t_mul D.t_inv

/-- The factors: the lines, then the strands. -/
noncomputable def factor : Fin (D.n + 1) → RibbonHopf R :=
  Fin.cases D.lines fun j => slRibbon (D.strand j).q (D.strand j).r (D.strand j).det

/-- **The Hopf algebra of the datum**, with its crossing and its time. -/
noncomputable def ribbon : RibbonHopf R := RibbonHopf.total D.factor

/-- **The category of the quantum universe.** -/
abbrev Cat := D.ribbon.Cat

noncomputable instance : BraidedCategory D.Cat := Comod.braided (quasitriangular D.ribbon.crossing)

/-- **The quantum universe of the datum.** -/
noncomputable def model : QOU.Core.FunctorialModels.UniverseModel.{u + 1, u, u + 1, u, u} R := D.ribbon.model

/-- **Time moves across every pairing, and every finitely generated projective object has duals** (W0). -/
theorem model_w0 : TimeMoves D.ribbon.strands.C ∧ ∀ W : D.Cat, Module.Finite R W.carrier →
    Module.Projective R W.carrier → Nonempty (HasLeftDual W) ∧ Nonempty (HasRightDual W) :=
  ⟨D.ribbon.time_moves, D.ribbon.rigid⟩

/-! ### The strands -/

section Strand

variable (j : Fin D.n)

/-- The inclusion of the algebra of a strand. -/
noncomputable def strandIncl : OqSL R (D.strand j).q (D.strand j).k →ₐc[R] D.ribbon.H := RibbonHopf.incl D.factor j.succ

/-- **The strand** number `j`. -/
noncomputable def Y : D.Cat := Comod.along (D.strandIncl j) (QOU.AlgebraicSubstrate.OqMat.strand R (D.strand j).q (D.strand j).k)

/-- Its letters. -/
noncomputable def letters : Module.Basis (Fin (D.strand j).k) R (D.Y j).carrier := strandBasis R (D.strand j).q (D.strand j).k

theorem letters_sum (v : (QOU.AlgebraicSubstrate.OqMat.strand R (D.strand j).q (D.strand j).k).carrier) :
    ∑ a, (strandBasis R (D.strand j).q (D.strand j).k).coord a v • strandBasis R (D.strand j).q (D.strand j).k a = v :=
  (strandBasis R (D.strand j).q (D.strand j).k).sum_repr v

/-- **The antiparticle of the strand.** -/
noncomputable def Y' : D.Cat := Comod.along (D.strandIncl j) (Comod.dual
  (slCrossing (D.strand j).q (D.strand j).r (D.strand j).det).isAntipode _ _ _ (D.letters_sum j))

noncomputable instance pairing : ExactPairing (D.Y j) (D.Y' j) :=
  letI := Comod.exactPairing (slCrossing (D.strand j).q (D.strand j).r (D.strand j).det).isAntipode _ _ _ (D.letters_sum j)
  Comod.alongExactPairing (D.strandIncl j) _ _

theorem strandIncl_crossing (a b : OqSL R (D.strand j).q (D.strand j).k) :
    (quasitriangular D.ribbon.crossing).r.1 (D.strandIncl j a ⊗ₜ[R] D.strandIncl j b) =
      (quasitriangular (slCrossing (D.strand j).q (D.strand j).r (D.strand j).det)).r.1 (a ⊗ₜ[R] b) :=
  RibbonHopf.incl_crossing D.factor j.succ a b

/-- The crossing of the strand with itself is the quantum crossing on its letters. -/
theorem strand_letters : Comod.QuantumLetters (D.Y j) (D.letters j) (D.strand j).q (D.strand j).r :=
  Comod.along_quantumLetters (D.strandIncl_crossing j)
    (QOU.AlgebraicSubstrate.OqMat.strand_letters (D.strand j).det)

/-- **The strand has degree `k` and trivial determinant.** -/
theorem strand_hasTrivialDet (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) :
    HasTrivialDet (D.strand j).antiScalar (D.Y j) (D.strand j).k :=
  Comod.along_hasTrivialDet (D.strandIncl_crossing j)
    (QOU.AlgebraicSubstrate.OqMat.strand_letters (D.strand j).det) hq (volume_covariant (D.strand j).q)

/-- **The crossing of the strand with itself has two eigenvalues.** -/
theorem strand_twoEigenvalues : TwoEigenvalues (((D.strand j).r : R) * (D.strand j).q)
    (((D.strand j).r : R) * ((D.strand j).q⁻¹ : Rˣ)) (D.Y j) :=
  (D.strand_letters j).twoEigenvalues

/-- **The strand is elementary.** -/
theorem strand_elementary (hq : ∀ x : R, x * (((D.strand j).q : R) ^ 2 - 1) = 0 → x = 0)
    (hq' : ∀ m : ℕ, 0 < m → ((D.strand j).q : R) ^ m ≠ 1) : Elementary R (D.Y j) :=
  (D.strand_letters j).elementary (D.strand j).two_le hq hq'

/-- The exterior powers of the strand, for every degree `i`. -/
noncomputable def strandExterior (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) (i : ℕ) :
    ExteriorPower (D.strand j).antiScalar (D.Y j) i :=
  Comod.exteriorPower (D.strand_letters j) hq i

/-- An exterior power of a strand has a dual. -/
theorem exterior_dual (j : Fin D.n) (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) (a : ℕ) :
    ∃ X : D.Cat, Nonempty (ExactPairing (D.strandExterior j hq a).obj X) := by
  obtain ⟨⟨b⟩, _⟩ := Comod.wedge_basis (D.strand_letters j) hq a
  obtain ⟨_, ⟨h⟩⟩ := D.ribbon.rigid (D.strandExterior j hq a).obj (Module.Finite.of_basis b)
    (Module.Projective.of_basis b)
  exact ⟨h.rightDual, ⟨h.exact⟩⟩

end Strand

/-! ### The lines -/

section Line

/-- The inclusion of the algebra of the lines. -/
noncomputable def lineIncl : MonoidAlgebra R D.G →ₐc[R] D.ribbon.H := RibbonHopf.incl D.factor 0

theorem line_groupLike (g : D.G) : IsGroupLikeElem R (D.lineIncl (δ R g)) :=
  (MonoidAlgebra.isGroupLikeElem_single_one (R := R) g).map D.lineIncl

/-- **The line** of charge `g`. -/
noncomputable def line (g : D.G) : D.Cat := Comod.lineOf (D.line_groupLike g)

theorem lineIncl_mul (g h : D.G) : D.lineIncl (δ R g) * D.lineIncl (δ R h) = D.lineIncl (δ R (g * h)) := by
  rw [← map_mul]
  exact congrArg _ (by simp [δ, MonoidAlgebra.single_mul_single])

theorem lineIncl_one : D.lineIncl (δ R 1) = 1 := map_one _

noncomputable instance linePairing (g : D.G) : ExactPairing (D.line g) (D.line g⁻¹) :=
  Comod.linePairing _ _ (by rw [lineIncl_mul, mul_inv_cancel, lineIncl_one]) (by rw [lineIncl_mul, inv_mul_cancel, lineIncl_one])

theorem line_isLine (g : D.G) : IsLine (D.line g) :=
  Comod.lineOf_isLine _ (D.line_groupLike g⁻¹) (by rw [lineIncl_mul, mul_inv_cancel, lineIncl_one])
    (by rw [lineIncl_mul, inv_mul_cancel, lineIncl_one])

theorem line_crossing (g h : D.G) :
    (quasitriangular D.ribbon.crossing).r.1 (D.lineIncl (δ R g) ⊗ₜ[R] D.lineIncl (δ R h)) = D.χ g h :=
  (RibbonHopf.incl_crossing D.factor 0 (δ R g) (δ R h)).trans (units₂_δ D.χ g h)

/-- **A line is elementary**, if no positive power of the square of its crossing with itself is `1`. -/
theorem line_elementary (g : D.G) (h : ∀ m : ℕ, 0 < m → ((D.χ g g : R) ^ 2) ^ m ≠ 1) : Elementary R (D.line g) :=
  Comod.lineOf_elementary _ _ (by rw [line_crossing]; exact h)

end Line

/-! ### Independence -/

section Independence

/-- The algebra of every strand is flat. Over a field this always holds. -/
def Flat : Prop := ∀ j, Module.Flat R (OqSL R (D.strand j).q (D.strand j).k)

/-- The sector of a set of factors. The factor `0` is that of the lines, and `j + 1` is that of the strand `j`. -/
abbrev Sector (I : Set (Fin (D.n + 1))) : D.Cat → Prop := Comod.Sector (RibbonHopf.quot D.factor) I

theorem sector_strand (j : Fin D.n) {I : Set (Fin (D.n + 1))} (h : j.succ ∈ I) :
    D.Sector I (D.Y j) ∧ D.Sector I (D.Y' j) := by
  have hp : ∀ l, l ∉ I → ∀ a, (RibbonHopf.quot D.factor l).map (D.strandIncl j a) =
      algebraMap R (RibbonHopf.quot D.factor l).carrier (Coalgebra.counit a) := fun l hl =>
    RibbonHopf.proj_incl_ne D.factor l j.succ fun e => hl (e ▸ h)
  have h1 : Module.Free R (Fin (D.strand j).k → R) := inferInstance
  have h2 : Module.Finite R (Fin (D.strand j).k → R) := inferInstance
  exact ⟨Comod.along_sector (D.strandIncl j) hp _ (hf := h2) (hY := h1),
    Comod.along_sector (D.strandIncl j) hp _ (hf := inferInstanceAs (Module.Finite R ((Fin (D.strand j).k → R) →ₗ[R] R)))
      (hY := inferInstanceAs (Module.Free R ((Fin (D.strand j).k → R) →ₗ[R] R)))⟩

theorem sector_line (g : D.G) {I : Set (Fin (D.n + 1))} (h : 0 ∈ I) : D.Sector I (D.line g) :=
  Comod.lineOf_sector _ fun l hl => by
    refine (RibbonHopf.proj_incl_ne D.factor l 0 (fun e => hl (e ▸ h)) (δ R g)).trans ?_
    exact (congrArg (algebraMap R _) (groupLike_δ g).2).trans (map_one _)

/-- **Different factors are independent**: every map between words in strands of the sector of `I` and words in strands of
the sector of `J` passes through the unit object, in one way. -/
theorem separated [IsDomain R] [IsPrincipalIdealRing R]
    (hf : D.Flat) {I J : Set (Fin (D.n + 1))} (hIJ : Disjoint I J)
    {S T : D.Cat → Prop} (hS : ∀ X, S X → D.Sector I X) (hT : ∀ X, T X → D.Sector J X) : Separated R S T := by
  have : Module.Flat R (RibbonHopf.total D.factor).H := RibbonHopf.flat_total D.factor fun j => by
    induction j using Fin.cases with
    | zero => exact inferInstanceAs (Module.Flat R (MonoidAlgebra R D.G))
    | succ j => exact hf j
  exact Comod.separated_of_independent (RibbonHopf.independent_quot D.factor) hIJ hS hT

end Independence

/-! ### The axioms W0 and W1 -/

/-- **W0 and W1**, from an invariant integral on the algebra of each strand that detects every element. For the lines the
integral is the coefficient of the unit charge. -/
theorem observability (hf : ∀ j, Module.Free R (OqSL R (D.strand j).q (D.strand j).k))
    (h : ∀ j, OqSL R (D.strand j).q (D.strand j).k →ₗ[R] R) (hh : ∀ j, Integral (h j)) (hd : ∀ j, Detects (h j)) :
    QOU.Core.FunctorialModels.Observability D.model :=
  RibbonHopf.observability_total D.factor (Fin.cases (lineIntegral R D.G) h)
    (fun j => by
      induction j using Fin.cases with
      | zero => exact inferInstanceAs (Module.Free R (MonoidAlgebra R D.G))
      | succ j => exact hf j)
    (fun j => by
      induction j using Fin.cases with
      | zero => exact integral_line
      | succ j => exact hh j)
    (fun j => by
      induction j using Fin.cases with
      | zero => exact detects_line
      | succ j => exact hd j)

end UniverseDatum

section Unit

variable {R : Type u} [CommRing R]

/-! ### One unit is enough -/

/-- The strand of degree `k` with `q = s ^ k` and `r = s⁻¹`, for a unit `s`. -/
def unitStrand (s : Rˣ) (k : ℕ) (hk : 2 ≤ k) : StrandDatum R where
  k := k
  two_le := hk
  q := s ^ k
  r := s⁻¹
  det := by rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, inv_pow, inv_mul_cancel, Units.val_one]

theorem unitStrand_generic [Nontrivial R] (s : Rˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : R) ^ m - 1)) {k : ℕ} (hk : 2 ≤ k) :
    (unitStrand s k hk).Generic := StrandDatum.generic_of_isUnit fun m hm => by
  change IsUnit (((s ^ k : Rˣ) : R) ^ m - 1)
  rw [Units.val_pow_eq_pow_val, ← pow_mul]
  exact hs _ (Nat.mul_pos (by omega) hm)

/-- **A datum with one unit**: strands of the degrees `k j` with `q = s ^ k`, and whole charges that cross by `s ^ (m n)`. -/
def unitDatum (s : Rˣ) {n : ℕ} (k : Fin n → ℕ) (hk : ∀ j, 2 ≤ k j) : UniverseDatum R where
  n := n
  strand j := unitStrand s (k j) (hk j)
  G := ULift (Multiplicative ℤ)
  χ a b := s ^ (a.down.toAdd * b.down.toAdd)
  χ_mul_left a b c := by rw [ULift.mul_down, toAdd_mul, add_mul, zpow_add]
  χ_mul_right a b c := by rw [ULift.mul_down, toAdd_mul, mul_add, zpow_add]
  t a := s ^ (a.down.toAdd * a.down.toAdd)
  t_one := by simp
  t_mul a b := by
    rw [ULift.mul_down, toAdd_mul, ← zpow_add, ← zpow_add, ← zpow_add]
    congr 1
    ring
  t_inv a := by rw [ULift.inv_down, toAdd_inv, neg_mul_neg]

end Unit

end QOU.QuantumUniverse

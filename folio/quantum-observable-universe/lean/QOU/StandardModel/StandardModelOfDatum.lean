import CompactQuantumMetrics.DatumUniverse
import QOU.StandardModel.StandardModelComplete

/-!
# The Standard Model as the quantum universe of a datum

`UniverseDatum` gives a quantum universe from any finite number of strands of any degrees and a group of charges. Here
two of the strands have degrees two and three, and a charge `g` is chosen. Then the axioms of `def:standard-model`
(`Axioms`) hold, and they are proved, not assumed:

* **S0**: the line of `g` and the two strands are elementary and split, with trivial determinants and two-eigenvalue
  crossings;
* **S1**: the matter objects `Λⁱ W ⊗ Λʲ V ⊗ L^{⊗ (i x + j y)}` exist, for charges `(x, y) = k (-2, 3)` with `k ≠ 0`;
* **S2**: three copies of them.

`axioms_of_datum` states this, and `axioms_hold` gives an example over every field with an element that is not zero and not
a root of unity.

What is put in: the degrees two and three, the units `q` and `r` of the two strands, the crossing of the line, the whole
number `k`, and the number three of generations.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand MathlibExt.StrandsSplit
open QOU.QuantumUniverse QOU.AlgebraicSubstrate.OqMat

universe u

namespace QOU.StandardModel

open StrandGrid

variable {R : Type u} [CommRing R] (D : UniverseDatum R)

/-- **Conditions on a strand**: `q² - 1` is no zero divisor, `q` is not a root of unity, and `[2]_q, …, [k]_q` are units.
Over a field the second condition implies the other two (`generic_iff`). -/
structure Generic (s : StrandDatum R) : Prop where
  not_zero_divisor : ∀ x : R, x * ((s.q : R) ^ 2 - 1) = 0 → x = 0
  not_root : ∀ m : ℕ, 0 < m → (s.q : R) ^ m ≠ 1
  quantum_integers : ∀ i : ℕ, 2 ≤ i → i ≤ s.k → IsUnit (qnum (s.q : R) ((s.q⁻¹ : Rˣ) : R) i)

/-- `1 + q²` is `q` times the quantum integer two. -/
theorem Generic.two {s : StrandDatum R} (h : Generic s) : IsUnit (1 + (s.q : R) ^ 2) := by
  have h1 := s.q.isUnit.mul (h.quantum_integers 2 le_rfl s.two_le)
  have h2 : (s.q : R) * qnum (s.q : R) ((s.q⁻¹ : Rˣ) : R) 2 = 1 + (s.q : R) ^ 2 := by
    simp only [qnum]
    linear_combination Units.mul_inv s.q
  rwa [h2] at h1

/-- **Over a field, a strand is generic exactly if `q` is not a root of unity.** -/
theorem generic_iff {K : Type u} [Field K] {s : StrandDatum K} : Generic s ↔ ∀ m : ℕ, 0 < m → (s.q : K) ^ m ≠ 1 := by
  refine ⟨Generic.not_root, fun h => ⟨fun x hx => (mul_eq_zero.1 hx).resolve_right (sub_ne_zero.2 (h 2 two_pos)), h,
    fun i hi _ => isUnit_iff_ne_zero.2 fun h0 => h (2 * i) (by omega) ?_⟩⟩
  have hqq : (s.q : K) * ((s.q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv s.q
  have h1 := qnum_geom (s.q : K) ((s.q⁻¹ : Kˣ) : K) i
  rw [h0, MulZeroClass.mul_zero] at h1
  have h2 : (s.q : K) ^ i * ((s.q⁻¹ : Kˣ) : K) ^ i = 1 := by rw [← mul_pow, hqq, one_pow]
  rw [two_mul, pow_add]
  linear_combination h2 - (s.q : K) ^ i * h1

/-- The antisymmetry scalar `-(r q⁻¹)` of a strand. -/
def antiScalar (s : StrandDatum R) : R := -((s.r : R) * ((s.q⁻¹ : Rˣ) : R))

theorem twoEigenvalues_of_datum (j : Fin D.n) (h : Generic (D.strand j)) :
    HasTwoEigenvalues (antiScalar (D.strand j)) (D.Y j) (D.strand j).k :=
  HasTwoEigenvalues.iff_twoEigenvalues.2
    ⟨(D.strand j).r, (D.strand j).q, D.strand_twoEigenvalues j, h.quantum_integers, rfl⟩

/-- **Three independent strands**: a line and two different strands of degrees two and three. -/
theorem splitStrands_of_datum [IsDomain R] [IsPrincipalIdealRing R]
    (hf : ∀ j, Module.Flat R (OqSL R (D.strand j).q (D.strand j).k)) {i j : Fin D.n} (hij : i ≠ j)
    (hi : (D.strand i).k = 2) (hj : (D.strand j).k = 3) (gi : Generic (D.strand i)) (gj : Generic (D.strand j)) (g : D.G)
    (hg : ∀ m : ℕ, 0 < m → ((D.χ g g : R) ^ 2) ^ m ≠ 1) :
    SplitStrands (antiScalar (D.strand i)) (antiScalar (D.strand j)) (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j) where
  line := D.line_isLine g
  two := hi ▸ D.strand_hasTrivialDet i gi.two
  three := hj ▸ D.strand_hasTrivialDet j gj.two
  elementary := ⟨D.line_elementary g hg, D.strand_elementary i gi.not_zero_divisor gi.not_root,
    D.strand_elementary j gj.not_zero_divisor gj.not_root⟩
  split_line_two := D.separated hf (I := {0}) (J := {i.succ})
    (Set.disjoint_singleton.2 (Fin.succ_ne_zero i).symm)
    (fun _ hX => hX.elim (fun h => h ▸ D.sector_line g rfl) fun h => h ▸ D.sector_line g⁻¹ rfl)
    (fun _ hX => hX.elim (fun h => h ▸ (D.sector_strand i (Set.mem_singleton _)).1) fun h => h ▸ (D.sector_strand i (Set.mem_singleton _)).2)
  split_three := D.separated hf (I := {0, i.succ}) (J := {j.succ})
    (Set.disjoint_singleton_right.2 fun h => h.elim (Fin.succ_ne_zero j) fun h => hij (Fin.succ_injective _ h).symm)
    (fun _ hX => hX.elim
      (fun h => h.elim (fun h => h ▸ D.sector_line g (.inl rfl)) fun h => h ▸ D.sector_line g⁻¹ (.inl rfl))
      fun h => h.elim (fun h => h ▸ (D.sector_strand i (.inr rfl)).1) fun h => h ▸ (D.sector_strand i (.inr rfl)).2)
    (fun _ hX => hX.elim (fun h => h ▸ (D.sector_strand j (Set.mem_singleton _)).1) fun h => h ▸ (D.sector_strand j (Set.mem_singleton _)).2)

/-- **The matter of one generation**: `Λᵃ W ⊗ Λᵇ V ⊗ L^{⊗ (a x + b y)}` at the position `(a, b)`. -/
noncomputable def generation {i j : Fin D.n} (gi : Generic (D.strand i)) (gj : Generic (D.strand j)) (g : D.G) (x y : ℤ)
    (p : Position) : D.Cat :=
  ((D.strandExterior j gj.two p.1.val).obj ⊗ (D.strandExterior i gi.two p.2.val).obj) ⊗
    linePower (D.line g) (D.line g⁻¹) (charge x y p)

/-- An exterior power of a strand has a dual. -/
theorem exterior_dual (j : Fin D.n) (gj : Generic (D.strand j)) (a : ℕ) :
    ∃ X : D.Cat, Nonempty (ExactPairing (D.strandExterior j gj.two a).obj X) := by
  obtain ⟨⟨b⟩, _⟩ := DualQuasiBialgebra.Comod.wedge_basis (D.strand_letters j) gj.two a
  obtain ⟨_, ⟨h⟩⟩ := D.ribbon.rigid (D.strandExterior j gj.two a).obj (Module.Finite.of_basis b)
    (Module.Projective.of_basis b)
  exact ⟨h.rightDual, ⟨h.exact⟩⟩

/-- **The quantum universe of a datum with strands of degrees two and three and a charge satisfies the axioms of the
Standard Model.** -/
theorem axioms_of_datum [IsDomain R] [IsPrincipalIdealRing R]
    (hf : ∀ j, Module.Flat R (OqSL R (D.strand j).q (D.strand j).k)) {i j : Fin D.n} (hij : i ≠ j)
    (hi : (D.strand i).k = 2) (hj : (D.strand j).k = 3) (gi : Generic (D.strand i)) (gj : Generic (D.strand j)) (g : D.G)
    (hg : ∀ m : ℕ, 0 < m → ((D.χ g g : R) ^ 2) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    Axioms (antiScalar (D.strand i)) (antiScalar (D.strand j)) (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
      (-2 * k) (3 * k) 3 fun _ => generation D gi gj g (-2 * k) (3 * k) where
  strands := splitStrands_of_datum D hf hij hi hj gi gj g hg
  twoEigenvalues_two := hi ▸ twoEigenvalues_of_datum D i gi
  twoEigenvalues_three := hj ▸ twoEigenvalues_of_datum D j gj
  charged := .inr (mul_ne_zero three_ne_zero hk)
  antimatter := (antiparticles_iff _ _).2 (by ring)
  matter_generations _ p := by
    obtain ⟨A, hA⟩ := exterior_dual D j gj p.1.val
    obtain ⟨B, hB⟩ := exterior_dual D i gi p.2.val
    exact ⟨D.strandExterior j gj.two p.1.val, A, D.strandExterior i gi.two p.2.val, B, hA, hB, ⟨Iso.refl _⟩⟩
  three_generations := rfl

/-! ### One unit is enough -/

/-- The strand of degree `k` with `q = s ^ k` and `r = s⁻¹`, for a unit `s`. -/
def unitStrand (s : Rˣ) (k : ℕ) (hk : 2 ≤ k) : StrandDatum R where
  k := k
  two_le := hk
  q := s ^ k
  r := s⁻¹
  det := by rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, inv_pow, inv_mul_cancel, Units.val_one]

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

/-- **The axioms are not empty**: over every field with an element `s` that is not zero and not a root of unity, the quantum
universe of two strands of degrees two and three with `q = s ^ 2` and `q = s ^ 3`, and of whole charges, satisfies the
axioms of the Standard Model. -/
theorem axioms_hold {K : Type u} [Field K] (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    ∃ (D : UniverseDatum K) (i j : Fin D.n) (g : D.G) (M : Fin 3 → Position → D.Cat),
      Axioms (antiScalar (D.strand i)) (antiScalar (D.strand j)) (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
        (-2 * k) (3 * k) 3 M := by
  have hg : ∀ (d : ℕ) (hd : 2 ≤ d), Generic (unitStrand s d hd) := fun d hd => generic_iff.2 fun m hm => by
    change ((s ^ d : Kˣ) : K) ^ m ≠ 1
    rw [Units.val_pow_eq_pow_val, ← pow_mul]
    exact hs _ (Nat.mul_pos (by omega) hm)
  let D := unitDatum s ![2, 3] (by decide)
  let i : Fin D.n := (0 : Fin 2)
  let j : Fin D.n := (1 : Fin 2)
  have gi : Generic (D.strand i) := hg 2 le_rfl
  have gj : Generic (D.strand j) := hg 3 (by omega)
  refine ⟨D, i, j, ⟨.ofAdd 1⟩, _, axioms_of_datum D (fun j => inferInstance) (show (0 : Fin 2) ≠ 1 by decide) rfl rfl
    gi gj ⟨.ofAdd 1⟩ (fun m hm => ?_) hk⟩
  change (((s ^ ((1 : ℤ) * 1) : Kˣ) : K) ^ 2) ^ m ≠ 1
  rw [_root_.mul_one, zpow_one, ← pow_mul]
  exact hs _ (Nat.mul_pos two_pos hm)

end QOU.StandardModel

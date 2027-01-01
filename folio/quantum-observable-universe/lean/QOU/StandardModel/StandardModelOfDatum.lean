import CompactQuantumMetrics.DatumUniverse
import QOU.StandardModel.StandardModelComplete

/-!
# The Standard Model as the quantum universe of a datum

`UniverseDatum` gives a quantum universe from any finite number of strands of any degrees and a group of charges. Here
two of the strands have degrees two and three, and a charge `g` is chosen. Then the axioms of `def:standard-model`
(`Axioms`) hold, and they are proved, not assumed:

* **S0**: the line of `g` and the two strands are elementary and split, with trivial determinants and two-eigenvalue
  crossings that have the same `q`;
* **S1**: the matter objects `Λⁱ W ⊗ Λʲ V ⊗ L^{⊗ (i x + j y)}` exist, for charges `(x, y) = k (-2, 3)` with `k ≠ 0`;
* **S2**: three copies of them.

`axioms_of_datum` states this, and `axioms_hold` gives an example from one unit.

What is put in: the degrees two and three, one unit `q` for both strands, their units `r`, the crossing of the line, the whole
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

theorem twoEigenvalues_of_datum (j : Fin D.n) (h : (D.strand j).Generic) :
    HasTwoEigenvalues (D.strand j).antiScalar (D.Y j) (D.strand j).k :=
  HasTwoEigenvalues.iff_twoEigenvalues.2
    ⟨(D.strand j).r, (D.strand j).q, D.strand_twoEigenvalues j, h.quantum_integers, rfl⟩

theorem twoEigenvaluesAt_of_datum (j : Fin D.n) (h : (D.strand j).Generic) :
    HasTwoEigenvaluesAt (D.strand j).q (D.strand j).antiScalar (D.Y j) (D.strand j).k :=
  ⟨(D.strand j).r, D.strand_twoEigenvalues j, h.quantum_integers, rfl⟩

/-- **Three independent strands**: a line and two different strands of degrees two and three. -/
theorem splitStrands_of_datum [IsDomain R] [IsPrincipalIdealRing R]
    (hf : D.Flat) {i j : Fin D.n} (hij : i ≠ j)
    (hi : (D.strand i).k = 2) (hj : (D.strand j).k = 3) (gi : (D.strand i).Generic) (gj : (D.strand j).Generic) (g : D.G)
    (hg : ∀ m : ℕ, 0 < m → ((D.χ g g : R) ^ 2) ^ m ≠ 1) :
    SplitStrands (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j) where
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
noncomputable def generation {i j : Fin D.n} (gi : (D.strand i).Generic) (gj : (D.strand j).Generic) (g : D.G) (x y : ℤ)
    (p : Position) : D.Cat :=
  ((D.strandExterior j gj.two p.1.val).obj ⊗ (D.strandExterior i gi.two p.2.val).obj) ⊗
    linePower (D.line g) (D.line g⁻¹) (charge x y p)

/-- **The quantum universe of a datum with strands of degrees two and three, with the same `q`, and a charge satisfies the
axioms of the Standard Model.** -/
theorem axioms_of_datum [IsDomain R] [IsPrincipalIdealRing R]
    (hf : D.Flat) {i j : Fin D.n} (hij : i ≠ j)
    (hi : (D.strand i).k = 2) (hj : (D.strand j).k = 3) (gi : (D.strand i).Generic) (gj : (D.strand j).Generic)
    (hq : (D.strand i).q = (D.strand j).q) (g : D.G)
    (hg : ∀ m : ℕ, 0 < m → ((D.χ g g : R) ^ 2) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
      (-2 * k) (3 * k) 3 fun _ => generation D gi gj g (-2 * k) (3 * k) where
  strands := splitStrands_of_datum D hf hij hi hj gi gj g hg
  one_q := ⟨(D.strand i).q, hi ▸ twoEigenvaluesAt_of_datum D i gi,
    hq ▸ hj ▸ twoEigenvaluesAt_of_datum D j gj⟩
  charged := .inr (mul_ne_zero three_ne_zero hk)
  antimatter := (antiparticles_iff _ _).2 (by ring)
  matter_generations _ p := by
    obtain ⟨A, hA⟩ := D.exterior_dual j gj.two p.1.val
    obtain ⟨B, hB⟩ := D.exterior_dual i gi.two p.2.val
    exact ⟨D.strandExterior j gj.two p.1.val, A, D.strandExterior i gi.two p.2.val, B, hA, hB, ⟨Iso.refl _⟩⟩
  three_generations := rfl

/-- **A datum with one `q`**, from one unit `s`: a strand of degree two with `r = s ^ (-3)`, a strand of degree three with
`r = s ^ (-2)`, both with `q = s ^ 6`, and whole charges that cross by `s ^ (m n)`. -/
def oneQDatum (s : Rˣ) : UniverseDatum R :=
  { unitDatum s ![2, 3] (by decide) with
    strand := (![unitStrand (s ^ 3) 2 le_rfl, unitStrand (s ^ 2) 3 (Nat.le_succ 2)] : Fin 2 → StrandDatum R) }

/-- The two strands of `oneQDatum` have the same `q`. -/
theorem oneQDatum_q (s : Rˣ) :
    ((oneQDatum s).strand (0 : Fin 2)).q = ((oneQDatum s).strand (1 : Fin 2)).q := by
  change (s ^ 3) ^ 2 = (s ^ 2) ^ 3
  rw [← pow_mul, ← pow_mul]

theorem oneQDatum_generic [Nontrivial R] (s : Rˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : R) ^ m - 1)) :
    ∀ j, ((oneQDatum s).strand j).Generic := by
  have h : ∀ e : ℕ, 0 < e → ∀ m : ℕ, 0 < m → IsUnit (((s ^ e : Rˣ) : R) ^ m - 1) := fun e he m hm => by
    rw [Units.val_pow_eq_pow_val, ← pow_mul]
    exact hs _ (Nat.mul_pos he hm)
  exact Fin.forall_fin_two.2 ⟨unitStrand_generic (s ^ 3) (h 3 three_pos) le_rfl,
    unitStrand_generic (s ^ 2) (h 2 two_pos) (Nat.le_succ 2)⟩

theorem oneQDatum_charge (s : Rˣ) (hs : ∀ m : ℕ, 0 < m → (s : R) ^ m ≠ 1) :
    ∀ m : ℕ, 0 < m → (((oneQDatum s).χ ⟨.ofAdd 1⟩ ⟨.ofAdd 1⟩ : R) ^ 2) ^ m ≠ 1 := fun m hm => by
  change (((s ^ ((1 : ℤ) * 1) : Rˣ) : R) ^ 2) ^ m ≠ 1
  rw [_root_.mul_one, zpow_one, ← pow_mul]
  exact hs _ (Nat.mul_pos two_pos hm)

/-- **The axioms are not empty.** Let `s` be a unit with `s ^ m - 1` a unit for every `m > 0`; over a field this says that `s`
is not a root of unity. Then the quantum universe of two strands of degrees two and three, both with `q = s ^ 6`,
and of whole charges, satisfies the axioms of the Standard Model, if the algebras of the strands are flat, as they are
over a field. -/
theorem axioms_hold [IsDomain R] [IsPrincipalIdealRing R] (s : Rˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : R) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ} (hk : k ≠ 0) :
    ∃ (D : UniverseDatum R) (i j : Fin D.n) (g : D.G) (M : Fin 3 → Position → D.Cat),
      Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
        (-2 * k) (3 * k) 3 M :=
  ⟨oneQDatum s, (0 : Fin 2), (1 : Fin 2), ⟨.ofAdd 1⟩, _, axioms_of_datum _ hf (show (0 : Fin 2) ≠ 1 by decide) rfl rfl
    (oneQDatum_generic s hs _) (oneQDatum_generic s hs _) (oneQDatum_q s) ⟨.ofAdd 1⟩
    (oneQDatum_charge s fun m hm => sub_ne_zero.1 (hs m hm).ne_zero) hk⟩

/-- **The rest of S0 does not give one `q`.** With `q = s ^ 2` on `V` and `q = s ^ 3` on `W` the line and the two strands are
elementary and split, with trivial determinants, and each crossing has two eigenvalues, but the two `q` are different. -/
theorem split_with_two_q [IsDomain R] [IsPrincipalIdealRing R] (s : Rˣ)
    (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : R) ^ m - 1)) (hf : (unitDatum s ![2, 3] (by decide)).Flat) :
    ∃ (D : UniverseDatum R) (i j : Fin D.n) (g : D.G),
      SplitStrands (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j) ∧
      HasTwoEigenvaluesAt (s ^ 2) (D.strand i).antiScalar (D.Y i) 2 ∧
      HasTwoEigenvaluesAt (s ^ 3) (D.strand j).antiScalar (D.Y j) 3 ∧ s ^ 2 ≠ s ^ 3 := by
  let D := unitDatum s ![2, 3] (by decide)
  have gi : (D.strand (0 : Fin 2)).Generic := unitStrand_generic s hs le_rfl
  have gj : (D.strand (1 : Fin 2)).Generic := unitStrand_generic s hs (Nat.le_succ 2)
  refine ⟨D, (0 : Fin 2), (1 : Fin 2), ⟨.ofAdd 1⟩, splitStrands_of_datum D hf (show (0 : Fin 2) ≠ 1 by decide) rfl rfl gi gj
    ⟨.ofAdd 1⟩ (fun m hm => ?_), twoEigenvaluesAt_of_datum D (0 : Fin 2) gi, twoEigenvaluesAt_of_datum D (1 : Fin 2) gj,
    fun h => ?_⟩
  · change (((s ^ ((1 : ℤ) * 1) : Rˣ) : R) ^ 2) ^ m ≠ 1
    rw [_root_.mul_one, zpow_one, ← pow_mul]
    exact sub_ne_zero.1 (hs _ (Nat.mul_pos two_pos hm)).ne_zero
  · have h1 : s = 1 := by rwa [pow_succ s 2, left_eq_mul] at h
    have h2 := (hs 1 one_pos).ne_zero
    rw [h1, Units.val_one, pow_one, sub_self] at h2
    exact h2 rfl

end QOU.StandardModel

import BraidKnotOctonion.QuantumSl2LinkDiagramRing
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# Residues at `ℏ = 0` in `K((ℏ))`

`HasRes x r`: the Laurent series `x` lies in `K⟦ℏ⟧` and its constant term is `r`. This is the
reduction `K⟦ℏ⟧ → K` at `ℏ = 0`, read on the subring `K⟦ℏ⟧ ⊆ K((ℏ))`. It is closed under the ring
operations, finite sums and products, and inverses (`Ring.inverse`) of elements whose residue is a
unit. `MRes` is the entrywise version for matrices, closed under products, Kronecker products,
determinants and inverses (through the adjugate) when the residue determinant is a unit.

Pure algebra over a commutative ring (§7c); over a field "unit" is "nonzero" and `Ring.inverse` is
`⁻¹`. No measured values.
-/

namespace QOU.Mass.QuantumSl2.Residue

open PowerSeries

variable {K : Type*} [CommRing K]

/-- `K((ℏ))`, written as Hahn series over `ℤ` (a ring; a field when `K` is). -/
local notation "𝕃" => HahnSeries ℤ K

/-- `x ∈ K⟦ℏ⟧ ⊆ K((ℏ))` with constant term `r`. -/
def HasRes (x : 𝕃) (r : K) : Prop :=
  ∃ f : K⟦X⟧, HahnSeries.ofPowerSeries ℤ K f = x ∧ constantCoeff f = r

theorem hasRes_ofPowerSeries (f : K⟦X⟧) :
    HasRes (HahnSeries.ofPowerSeries ℤ K f) (constantCoeff f) := ⟨f, rfl, rfl⟩

theorem hasRes_zero : HasRes (0 : 𝕃) 0 := ⟨0, by simp, by simp⟩

theorem hasRes_one : HasRes (1 : 𝕃) 1 := ⟨1, by simp, by simp⟩

theorem HasRes.add {x y : 𝕃} {r t : K} (hx : HasRes x r) (hy : HasRes y t) :
    HasRes (x + y) (r + t) := by
  obtain ⟨f, rfl, rfl⟩ := hx; obtain ⟨g, rfl, rfl⟩ := hy
  exact ⟨f + g, by simp, by simp⟩

theorem HasRes.mul {x y : 𝕃} {r t : K} (hx : HasRes x r) (hy : HasRes y t) :
    HasRes (x * y) (r * t) := by
  obtain ⟨f, rfl, rfl⟩ := hx; obtain ⟨g, rfl, rfl⟩ := hy
  exact ⟨f * g, by simp, by simp⟩

theorem HasRes.neg {x : 𝕃} {r : K} (hx : HasRes x r) : HasRes (-x) (-r) := by
  obtain ⟨f, rfl, rfl⟩ := hx
  exact ⟨-f, by simp, by simp⟩

theorem HasRes.sub {x y : 𝕃} {r t : K} (hx : HasRes x r) (hy : HasRes y t) :
    HasRes (x - y) (r - t) := by
  rw [sub_eq_add_neg, sub_eq_add_neg]; exact hx.add hy.neg

theorem hasRes_natCast (n : ℕ) : HasRes (n : 𝕃) (n : K) := ⟨n, by simp, by simp⟩

theorem hasRes_intCast (n : ℤ) : HasRes (n : 𝕃) (n : K) := ⟨n, by simp, by simp⟩

theorem HasRes.pow {x : 𝕃} {r : K} (hx : HasRes x r) (n : ℕ) : HasRes (x ^ n) (r ^ n) := by
  obtain ⟨f, rfl, rfl⟩ := hx
  exact ⟨f ^ n, by simp, by simp⟩

theorem HasRes.units_zsmul {x : 𝕃} {r : K} (hx : HasRes x r) (u : ℤˣ) :
    HasRes (u • x) (u • r) := by
  rw [Units.smul_def, Units.smul_def, zsmul_eq_mul, zsmul_eq_mul]
  exact (hasRes_intCast _).mul hx

theorem hasRes_ite (p : Prop) [Decidable p] {x y : 𝕃} {r t : K} (hx : HasRes x r)
    (hy : HasRes y t) : HasRes (if p then x else y) (if p then r else t) := by
  split_ifs <;> assumption

theorem HasRes.congr {x : 𝕃} {r r' : K} (hx : HasRes x r) (h : r = r') : HasRes x r' :=
  h ▸ hx

theorem hasRes_sum {ι : Type*} (s : Finset ι) {x : ι → 𝕃} {r : ι → K}
    (h : ∀ i ∈ s, HasRes (x i) (r i)) : HasRes (∑ i ∈ s, x i) (∑ i ∈ s, r i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using hasRes_zero
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha]
    exact (h a (Finset.mem_insert_self a s)).add
      (ih fun i hi => h i (Finset.mem_insert_of_mem hi))

theorem hasRes_prod {ι : Type*} (s : Finset ι) {x : ι → 𝕃} {r : ι → K}
    (h : ∀ i ∈ s, HasRes (x i) (r i)) : HasRes (∏ i ∈ s, x i) (∏ i ∈ s, r i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using hasRes_one
  | insert a s ha ih =>
    rw [Finset.prod_insert ha, Finset.prod_insert ha]
    exact (h a (Finset.mem_insert_self a s)).mul
      (ih fun i hi => h i (Finset.mem_insert_of_mem hi))

theorem hasRes_multiset_prod {α : Type*} (s : Multiset α) {x : α → 𝕃} {r : α → K}
    (h : ∀ a ∈ s, HasRes (x a) (r a)) :
    HasRes (s.map x).prod (s.map r).prod := by
  induction s using Multiset.induction_on with
  | empty => simpa using hasRes_one
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.prod_cons]
    exact (h a (Multiset.mem_cons_self a s)).mul
      (ih fun b hb => h b (Multiset.mem_cons_of_mem hb))

theorem HasRes.ne_zero {x : 𝕃} {r : K} (hx : HasRes x r) (hr : r ≠ 0) : x ≠ 0 := by
  obtain ⟨f, rfl, rfl⟩ := hx
  intro h
  apply hr
  rw [← map_zero (HahnSeries.ofPowerSeries ℤ K)] at h
  rw [HahnSeries.ofPowerSeries_injective h, map_zero]

/-- A ring hom commutes with `Ring.inverse` at a unit. -/
private theorem map_inverse {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) {x : A}
    (hx : IsUnit x) : f (Ring.inverse x) = Ring.inverse (f x) := by
  obtain ⟨u, rfl⟩ := hx
  have h : f (u : A) = ((Units.map (f : A →* B) u : Bˣ) : B) := rfl
  rw [Ring.inverse_unit, h, Ring.inverse_unit]
  rfl

/-- An element of `K⟦ℏ⟧` whose residue is a unit is a unit. -/
theorem HasRes.isUnit {x : 𝕃} {r : K} (hx : HasRes x r) (hr : IsUnit r) : IsUnit x := by
  obtain ⟨f, rfl, rfl⟩ := hx
  exact (PowerSeries.isUnit_iff_constantCoeff.mpr hr).map _

/-- **Inverse.** If the residue is a unit, `Ring.inverse x` has residue `Ring.inverse r`. -/
theorem HasRes.inverse {x : 𝕃} {r : K} (hx : HasRes x r) (hr : IsUnit r) :
    HasRes (Ring.inverse x) (Ring.inverse r) := by
  obtain ⟨f, rfl, rfl⟩ := hx
  have hf : IsUnit f := PowerSeries.isUnit_iff_constantCoeff.mpr hr
  exact ⟨Ring.inverse f, map_inverse _ hf, map_inverse _ hf⟩

theorem HasRes.mul_inverse {x y : 𝕃} {r t : K} (hx : HasRes x r) (hy : HasRes y t)
    (ht : IsUnit t) : HasRes (x * Ring.inverse y) (r * Ring.inverse t) :=
  hx.mul (hy.inverse ht)

/-- **Integer powers of units.** -/
theorem HasRes.units_zpow {u : 𝕃ˣ} {v : Kˣ} (hu : HasRes (u : 𝕃) (v : K)) (n : ℤ) :
    HasRes ((u ^ n : 𝕃ˣ) : 𝕃) ((v ^ n : Kˣ) : K) := by
  rcases n with n | n
  · simpa using hu.pow n
  · have h := (hu.pow (n + 1)).inverse ((v ^ (n + 1)).isUnit.map (MonoidHom.id K))
    rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, Ring.inverse_unit,
      Ring.inverse_unit] at h
    simpa only [zpow_negSucc] using h

/-! ### Matrices -/

/-- Entrywise residue of a matrix. -/
def MRes {m n : Type*} (A : Matrix m n 𝕃) (A₀ : Matrix m n K) : Prop :=
  ∀ i j, HasRes (A i j) (A₀ i j)

variable {l m n : Type*}

theorem MRes.congr' {A : Matrix m n 𝕃} {A₀ A₀' : Matrix m n K} (hA : MRes A A₀) (h : A₀ = A₀') :
    MRes A A₀' := h ▸ hA

theorem MRes.add {A B : Matrix m n 𝕃} {A₀ B₀ : Matrix m n K} (hA : MRes A A₀) (hB : MRes B B₀) :
    MRes (A + B) (A₀ + B₀) := fun i j => (hA i j).add (hB i j)

theorem MRes.mul [Fintype m] {A : Matrix l m 𝕃} {B : Matrix m n 𝕃} {A₀ : Matrix l m K}
    {B₀ : Matrix m n K} (hA : MRes A A₀) (hB : MRes B B₀) : MRes (A * B) (A₀ * B₀) :=
  fun i j => by
    simp only [Matrix.mul_apply]
    exact hasRes_sum _ fun k _ => (hA i k).mul (hB k j)

theorem MRes.smul {c : 𝕃} {r : K} (hc : HasRes c r) {A : Matrix m n 𝕃} {A₀ : Matrix m n K}
    (hA : MRes A A₀) : MRes (c • A) (r • A₀) := fun i j => by
  simp only [Matrix.smul_apply, smul_eq_mul]; exact hc.mul (hA i j)

theorem mres_one [DecidableEq m] : MRes (1 : Matrix m m 𝕃) (1 : Matrix m m K) := fun i j => by
  simp only [Matrix.one_apply]; exact hasRes_ite _ hasRes_one hasRes_zero

theorem mres_zero : MRes (0 : Matrix m n 𝕃) (0 : Matrix m n K) := fun _ _ => hasRes_zero

theorem MRes.pow [Fintype m] [DecidableEq m] {A : Matrix m m 𝕃} {A₀ : Matrix m m K}
    (hA : MRes A A₀) (k : ℕ) : MRes (A ^ k) (A₀ ^ k) := by
  induction k with
  | zero => simpa using mres_one
  | succ k ih => rw [pow_succ, pow_succ]; exact ih.mul hA

theorem mres_sum {ι : Type*} (s : Finset ι) {A : ι → Matrix m n 𝕃} {A₀ : ι → Matrix m n K}
    (h : ∀ i ∈ s, MRes (A i) (A₀ i)) : MRes (∑ i ∈ s, A i) (∑ i ∈ s, A₀ i) := fun a b => by
  simp only [Matrix.sum_apply]
  exact hasRes_sum _ fun i hi => h i hi a b

theorem MRes.kronecker {m' n' : Type*} {A : Matrix m n 𝕃} {B : Matrix m' n' 𝕃}
    {A₀ : Matrix m n K} {B₀ : Matrix m' n' K} (hA : MRes A A₀) (hB : MRes B B₀) :
    MRes (Matrix.kroneckerMap (· * ·) A B) (Matrix.kroneckerMap (· * ·) A₀ B₀) :=
  fun i j => by
    simp only [Matrix.kroneckerMap_apply]; exact (hA _ _).mul (hB _ _)

theorem MRes.submatrix {m' n' : Type*} {A : Matrix m n 𝕃} {A₀ : Matrix m n K}
    (hA : MRes A A₀) (f : m' → m) (g : n' → n) : MRes (A.submatrix f g) (A₀.submatrix f g) :=
  fun i j => hA (f i) (g j)

theorem mres_diagonal [DecidableEq m] {d : m → 𝕃} {d₀ : m → K} (h : ∀ i, HasRes (d i) (d₀ i)) :
    MRes (Matrix.diagonal d) (Matrix.diagonal d₀) := fun i j => by
  simp only [Matrix.diagonal_apply]; exact hasRes_ite _ (h i) hasRes_zero

theorem MRes.det [Fintype m] [DecidableEq m] {A : Matrix m m 𝕃} {A₀ : Matrix m m K}
    (hA : MRes A A₀) : HasRes A.det A₀.det := by
  rw [Matrix.det_apply, Matrix.det_apply]
  exact hasRes_sum _ fun σ _ => (hasRes_prod _ fun i _ => hA _ _).units_zsmul _

theorem MRes.updateRow [DecidableEq m] {A : Matrix m n 𝕃} {A₀ : Matrix m n K} (hA : MRes A A₀)
    (i : m) {v : n → 𝕃} {v₀ : n → K} (hv : ∀ j, HasRes (v j) (v₀ j)) :
    MRes (A.updateRow i v) (A₀.updateRow i v₀) := fun a b => by
  simp only [Matrix.updateRow_apply]; exact hasRes_ite _ (hv b) (hA a b)

theorem MRes.adjugate [Fintype m] [DecidableEq m] {A : Matrix m m 𝕃} {A₀ : Matrix m m K}
    (hA : MRes A A₀) : MRes A.adjugate A₀.adjugate := fun i j => by
  rw [Matrix.adjugate_apply, Matrix.adjugate_apply]
  refine (hA.updateRow j fun k => ?_).det
  simp only [Pi.single_apply]; exact hasRes_ite _ hasRes_one hasRes_zero

/-- **Inverse.** If the residue has a unit determinant, the inverse has the inverse residue. -/
theorem MRes.inv [Fintype m] [DecidableEq m] {A : Matrix m m 𝕃} {A₀ : Matrix m m K}
    (hA : MRes A A₀) (h₀ : IsUnit A₀.det) : MRes A⁻¹ A₀⁻¹ := by
  rw [Matrix.inv_def, Matrix.inv_def]
  exact MRes.smul (hA.det.inverse h₀) hA.adjugate

end QOU.Mass.QuantumSl2.Residue

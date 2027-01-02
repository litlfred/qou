import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.FreeAlgebra
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Prod
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.CoherenceLemmas
import QOU.StandardModel.PrescribedCurrentEmission

/-!
# The commutation relation that comes from summing over strands

Quanta are strands. `b i` puts a strand of type `i` in front, and `a i` takes one strand out: it
sums over all the strands, and a strand further back is first carried to the front by the crossing.
This is the symmetriser over strand orders, one strand at a time. For a crossing with coefficients
`t`, where `t j l i k` is the coefficient of `i ⊗ k` in the image of `j ⊗ l`, the operators obey
`a i * b j = δ_ij + ∑ k l, t j l i k * b k * a l` (`remove_add`). No commutation relation is assumed.

* `unit_crossing`: two maps out of the unit object cross trivially in every braided category. An
  invariant such as the photon of `def:photon` is such a map.
* `neutral_isModes`, `isVacuum`: so for photons the relation is the ordinary one,
  `a i * b j - b j * a i = δ_ij`, and the empty word is a vacuum.
* `neutral_photon_count`: the emission law therefore holds with no oscillator put in by hand.
* `fibre_uu`, `fibre_dd`: strands of the two-dimensional fibre, with the crossing scaled by `q` as in
  the symmetriser, obey a deformed relation with parameter `q ^ 2`.

This is the braided Fock construction of Pusz and Woronowicz (1989) and Bożejko and Speicher (1994).
Ring-first: `R` is any commutative ring; no measured value enters.

-- Ref: [pusz-woronowicz1989] [bozejko-speicher1994] docs/audits/2026-12-26-photon-emission-law.md
-/

namespace QOU.StandardModel.StrandSumQuantisation

/-! ## Neutral strands cross trivially -/

section Category

open CategoryTheory MonoidalCategory

universe v u

/-- **Neutral strands cross trivially.** Two maps `f`, `g` out of the unit object change places under
the braiding and nothing else happens. -/
theorem unit_crossing {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    {X Y : C} (f : 𝟙_ C ⟶ X) (g : 𝟙_ C ⟶ Y) :
    (f ⊗ₘ g) ≫ (β_ X Y).hom = g ⊗ₘ f := by
  rw [BraidedCategory.braiding_naturality]
  have h : (β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 _ := by
    rw [braiding_tensorUnit_left, unitors_equal, Iso.hom_inv_id]
  rw [h, Category.id_comp]

end Category

/-! ## Adding and removing a strand -/

section Strands

variable {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]

/-- Words in the strands, with coefficients. -/
abbrev Words (R ι : Type*) [CommRing R] := FreeAlgebra R ι

/-- Put a strand of type `i` in front. -/
def add (i : ι) : Module.End R (Words R ι) := LinearMap.mulLeft R (FreeAlgebra.ι R i)

/-- One step of the sum over strands. On a pair (word, results of removal) it puts the strand `j` in
front: either `j` itself is removed, or `j` crosses the strand that is. -/
def step (t : ι → ι → ι → ι → R) (j : ι) :
    Module.End R (Words R ι × (ι → Words R ι)) :=
  LinearMap.prod (add j ∘ₗ LinearMap.fst R _ _)
    (LinearMap.pi fun i => (if i = j then (1 : R) else 0) • LinearMap.fst R _ _
      + ∑ k, ∑ l, t j l i k • (add k ∘ₗ LinearMap.proj l ∘ₗ LinearMap.snd R _ _))

/-- The pair (word, results of removal) for every word, built strand by strand. -/
def run (t : ι → ι → ι → ι → R) : Words R ι →ₗ[R] Words R ι × (ι → Words R ι) :=
  (LinearMap.applyₗ ((1, 0) : Words R ι × (ι → Words R ι))) ∘ₗ
    (FreeAlgebra.lift R (step t)).toLinearMap

/-- Remove a strand of type `i`, summed over all the strands. -/
def remove (t : ι → ι → ι → ι → R) (i : ι) : Module.End R (Words R ι) :=
  LinearMap.proj i ∘ₗ LinearMap.snd R _ _ ∘ₗ run t

theorem run_ι_mul (t : ι → ι → ι → ι → R) (j : ι) (w : Words R ι) :
    run t (FreeAlgebra.ι R j * w) = step t j (run t w) := by
  simp [run]

theorem run_one (t : ι → ι → ι → ι → R) : run t (1 : Words R ι) = (1, 0) := by simp [run]

theorem run_fst (t : ι → ι → ι → ι → R) (w : Words R ι) : (run t w).1 = w := by
  have h : ∀ (w : Words R ι) (p : Words R ι × (ι → Words R ι)),
      (FreeAlgebra.lift R (step t) w p).1 = w * p.1 := by
    intro w
    induction w using FreeAlgebra.induction with
    | grade0 r => intro p; simp [Algebra.smul_def]
    | grade1 i => intro p; simp [step, add]
    | mul x y hx hy => intro p; simp [hx, hy, mul_assoc]
    | add x y hx hy => intro p; simp [hx, hy, add_mul]
  simpa [run] using h w (1, 0)

/-- **The relation from the sum over strands**, for any crossing `t`. -/
theorem remove_add (t : ι → ι → ι → ι → R) (i j : ι) :
    remove t i * add j = (if i = j then 1 else 0) + ∑ k, ∑ l, t j l i k • (add k * remove t l) := by
  ext w : 1
  have h : remove t i (add j w) = (step t j (run t w)).2 i := by
    simp only [remove, add, LinearMap.comp_apply, LinearMap.mulLeft_apply, run_ι_mul]; rfl
  rw [Module.End.mul_apply, h]
  simp only [step, LinearMap.prod_apply, Function.prod_apply, LinearMap.pi_apply, LinearMap.add_apply,
    LinearMap.smul_apply, LinearMap.fst_apply, run_fst, LinearMap.sum_apply, LinearMap.comp_apply,
    LinearMap.snd_apply, LinearMap.proj_apply, Module.End.mul_apply]
  congr 1
  split_ifs <;> simp

/-- Nothing can be removed from the empty word. -/
theorem remove_one (t : ι → ι → ι → ι → R) (i : ι) : remove t i (1 : Words R ι) = 0 := by
  simp [remove, run_one]

/-! ## Neutral strands: the photon -/

/-- The crossing of neutral strands: they change places. -/
def flip (j l i k : ι) : R := if i = l ∧ k = j then 1 else 0

theorem neutral_remove_add (i j : ι) :
    remove (flip (R := R)) i * add j = (if i = j then 1 else 0) + add j * remove flip i := by
  rw [remove_add]
  congr 1
  rw [Finset.sum_eq_single j, Finset.sum_eq_single i] <;>
    simp +contextual [flip, eq_comm]

/-- **The ordinary relation, derived.** Neutral strands are independent ordinary modes. -/
theorem neutral_isModes :
    PrescribedCurrentEmission.IsModes (remove (flip (R := R) (ι := ι))) add where
  ab i j := by rw [neutral_remove_add]; abel
  aa i j := by
    have key : ∀ m n (w : Words R ι), remove (flip (R := R)) m (FreeAlgebra.ι R n * w)
        = (if m = n then w else 0) + FreeAlgebra.ι R n * remove flip m w := by
      intro m n w
      have := congrArg (fun T => T w) (neutral_remove_add (R := R) m n)
      split_ifs at this ⊢ <;> simpa [add] using this
    have h : ∀ x w : Words R ι,
        remove (flip (R := R)) i (remove flip j w) = remove flip j (remove flip i w) →
        remove (flip (R := R)) i (remove flip j (x * w))
          = remove flip j (remove flip i (x * w)) := by
      intro x
      induction x using FreeAlgebra.induction with
      | grade0 r => intro w hw; rw [← Algebra.smul_def]; simp only [map_smul, hw]
      | grade1 k =>
        intro w hw
        simp only [key, map_add, hw]
        split_ifs <;> (try simp only [map_zero]) <;> abel
      | mul x y hx hy => intro w hw; rw [mul_assoc]; exact hx _ (hy _ hw)
      | add x y hx hy => intro w hw; simp only [add_mul, map_add, hx w hw, hy w hw]
    ext w : 1
    have := h w 1 (by rw [remove_one, remove_one, map_zero, map_zero])
    rw [mul_one] at this
    exact this

/-- The coefficient of the empty word after acting on the empty word. -/
def vacuum : Module.End R (Words R ι) →ₗ[R] R :=
  (FreeAlgebra.algebraMapInv (R := R) (X := ι)).toLinearMap ∘ₗ LinearMap.applyₗ 1

/-- The empty word is a vacuum, for every crossing. -/
theorem isVacuum (t : ι → ι → ι → ι → R) :
    PrescribedCurrentEmission.IsVacuum (remove t) add (vacuum (R := R) (ι := ι)) where
  add := map_add _
  smul r x := by rw [map_smul, smul_eq_mul]
  one := by simp [vacuum]
  ann i x := by simp [vacuum, remove_one]
  cre i x := by simp [vacuum, add, FreeAlgebra.algebraMapInv]

open PrescribedCurrentEmission in
/-- **The emission law without an assumed oscillator.** For neutral strands driven from the empty
word by a prescribed current, every factorial moment of the count is a power of the mean. -/
theorem neutral_photon_count (α β : ι → R) (k : ℕ) :
    vacuum (Polynomial.aeval (count (shift (remove flip) α) (shift add β)) (descPochhammer ℤ k))
      = (∑ i, β i * α i) ^ k :=
  vacuum_descPochhammer_count neutral_isModes (isVacuum flip) α β k

end Strands

/-! ## Strands of the two-dimensional fibre -/

section Fibre

variable {R : Type*} [CommRing R]

/-- The Jimbo crossing on the fibre with basis `0 = u`, `1 = d`, scaled by `q` as in the symmetriser
`∑ q ^ ℓ(w) T_w`: `uu ↦ q² uu`, `ud ↦ q du`, `du ↦ q ud + (q² - 1) du`, `dd ↦ q² dd`. -/
def fibre (q : R) (j l i k : Fin 2) : R :=
  if j = l then (if i = j ∧ k = j then q ^ 2 else 0)
  else (if i = l ∧ k = j then q else 0) + (if j = 1 ∧ i = 1 ∧ k = 0 then q ^ 2 - 1 else 0)

/-- Fibre strands of the first kind: a deformed relation with parameter `q ^ 2`. -/
theorem fibre_uu (q : R) :
    remove (fibre q) 0 * add 0 = 1 + q ^ 2 • (add 0 * remove (fibre q) 0) := by
  rw [remove_add]; simp [fibre, Fin.sum_univ_two]

/-- Fibre strands of the second kind also see the first kind. -/
theorem fibre_dd (q : R) :
    remove (fibre q) 1 * add 1 = 1 + ((q ^ 2 - 1) • (add 0 * remove (fibre q) 0)
      + q ^ 2 • (add 1 * remove (fibre q) 1)) := by
  rw [remove_add]; simp [fibre, Fin.sum_univ_two]

end Fibre

end QOU.StandardModel.StrandSumQuantisation

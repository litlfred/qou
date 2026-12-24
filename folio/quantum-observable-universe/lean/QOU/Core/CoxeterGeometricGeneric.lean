import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.Algebra.Group.Hom.End
import Mathlib.Data.Finsupp.Basic
import Mathlib.Tactic

/-!
# The geometric representation of a Coxeter system over a commutative ring

Lean for `prop:coxeter-geometric-representation-real-form` (bean qou-kc16), algebraic layer.

`HeckeTemperleyLieb.CoxeterGeometricRepresentationFull` builds the geometric representation
over `AlgebraicClosure ℚ` with a chosen primitive `2m`-th root of unity at each bond. This
module isolates what the construction needs from the form coefficients, so that it runs over
any commutative ring `R`:

* `GeomCoeff M R`: a symmetric coefficient function `b` with `b i i = 1`, `b i j = 0` at
  `mᵢⱼ = 2`, and at every bond `mᵢⱼ ≥ 3` the two facts the proof uses: every solution of the
  Chebyshev recursion `u(k+2) = (4bᵢⱼ² − 2) u(k+1) − u(k)` returns to `u 0` at step `mᵢⱼ`, and
  `2 − 2bᵢⱼ²` and `2` are not zero divisors;
* `formLinG`, `reflEndG`: the pairing `⟨αᵢ, ·⟩` and the reflection `v ↦ v − 2⟨αᵢ, v⟩ αᵢ` on
  `B →₀ R`, as additive endomorphisms (each is `R`-linear, `reflEndG_smul`); stated without the
  module API so that the file stays at pre-transcription stage T2;
* `reflEndG_mul_self`, `reflEndG_comm_of_eq_two`, `reflEndG_pair_pow_eq_one`,
  `reflEndG_isLiftable`: every Coxeter relation holds;
* `geomRepG`: the representation `W →* AddMonoid.End (B →₀ R)` of any Coxeter system.

The real form (`bᵢⱼ = −cos(π/mᵢⱼ)`) is the instance in
`QOU/Transcendental/Coxeter/GeometricRepresentationReal.lean`.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.
-/

namespace QOU.Core.CoxeterGeometricGeneric

variable {B : Type*} {R : Type*} [CommRing R]

/-- Coefficients of a geometric representation of the Coxeter matrix `M` over `R`. -/
structure GeomCoeff (M : CoxeterMatrix B) (R : Type*) [CommRing R] where
  /-- The form coefficient `⟨αᵢ, αⱼ⟩`. -/
  b : B → B → R
  diag : ∀ i, b i i = 1
  symm : ∀ i j, b i j = b j i
  of_two : ∀ i j, i ≠ j → M i j = 2 → b i j = 0
  periodic : ∀ i j, i ≠ j → 3 ≤ M i j → ∀ u : ℕ → R,
    (∀ k, u (k + 2) = (4 * b i j ^ 2 - 2) * u (k + 1) - u k) → u (M i j) = u 0
  regular : ∀ i j, i ≠ j → 3 ≤ M i j → ∀ x : R, (2 - 2 * b i j ^ 2) * x = 0 → x = 0
  two_regular : ∀ x : R, 2 * x = 0 → x = 0

variable {M : CoxeterMatrix B} (G : GeomCoeff M R)

/-- The pairing functional `⟨αᵢ, ·⟩`. -/
noncomputable def formLinG (i : B) : (B →₀ R) →+ R :=
  Finsupp.liftAddHom fun j => AddMonoidHom.mulLeft (G.b i j)

theorem formLinG_single (i j : B) (c : R) : formLinG G i (Finsupp.single j c) = G.b i j * c := by
  simp [formLinG]

theorem formLinG_smul (i : B) (r : R) (v : B →₀ R) : formLinG G i (r • v) = r * formLinG G i v := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add v w hv hw => rw [smul_add, map_add, map_add, hv, hw, mul_add]
  | single j c => rw [Finsupp.smul_single, formLinG_single, formLinG_single, smul_eq_mul]; ring

/-- The reflection `v ↦ v − 2⟨αᵢ, v⟩ αᵢ`. -/
noncomputable def reflEndG (i : B) : AddMonoid.End (B →₀ R) :=
  AddMonoidHom.id _ - (Finsupp.singleAddHom i).comp ((AddMonoidHom.mulLeft 2).comp (formLinG G i))

theorem reflEndG_apply (i : B) (v : B →₀ R) :
    reflEndG G i v = v - Finsupp.single i (2 * formLinG G i v) := rfl

/-- Each reflection is `R`-linear. -/
theorem reflEndG_smul (i : B) (r : R) (v : B →₀ R) : reflEndG G i (r • v) = r • reflEndG G i v := by
  rw [reflEndG_apply, reflEndG_apply, formLinG_smul, smul_sub, Finsupp.smul_single, smul_eq_mul]
  congr 2; ring

theorem reflEndG_mul_self (i : B) : reflEndG G i * reflEndG G i = 1 := by
  apply AddMonoidHom.ext
  intro v
  show reflEndG G i (reflEndG G i v) = v
  have h : formLinG G i (reflEndG G i v) = -(formLinG G i v) := by
    rw [reflEndG_apply, map_sub, formLinG_single, G.diag]; ring
  rw [reflEndG_apply G i (reflEndG G i v), h, reflEndG_apply, mul_neg, Finsupp.single_neg]
  abel

theorem reflEndG_comm_of_eq_two {i j : B} (hne : i ≠ j) (hm : M i j = 2) :
    reflEndG G i * reflEndG G j = reflEndG G j * reflEndG G i := by
  have hc : G.b i j = 0 := G.of_two i j hne hm
  have hc' : G.b j i = 0 := by rw [← G.symm]; exact hc
  apply AddMonoidHom.ext
  intro v
  show reflEndG G i (reflEndG G j v) = reflEndG G j (reflEndG G i v)
  rw [reflEndG_apply G j v, reflEndG_apply G i (v - _), map_sub,
    formLinG_single, hc, zero_mul, sub_zero,
    reflEndG_apply G i v, reflEndG_apply G j (v - _), map_sub,
    formLinG_single, hc', zero_mul, sub_zero]
  abel

theorem reflEndG_pair_apply (i j : B) (w : B →₀ R) :
    (reflEndG G i * reflEndG G j) w
      = w - Finsupp.single j (2 * formLinG G j w)
          - Finsupp.single i (2 * (formLinG G i w - 2 * G.b i j * formLinG G j w)) := by
  show reflEndG G i (reflEndG G j w) = _
  rw [reflEndG_apply G j w, reflEndG_apply G i (w - _), map_sub, formLinG_single]
  congr 2
  ring

/-- **`(fᵢfⱼ)^m = 1` at every bond `m ≥ 3`.** The pair `(⟨αᵢ, gᵏw⟩, ⟨αⱼ, gᵏw⟩)` obeys the
Chebyshev recursion with trace `4c² − 2`, so it is `m`-periodic; the accumulated corrections
then satisfy a linear system with determinant `2(2 − 2c²)`, so they vanish. -/
theorem reflEndG_pair_pow_eq_one {i j : B} (hij : i ≠ j) (hm3 : 3 ≤ M i j) :
    (reflEndG G i * reflEndG G j) ^ M i j = 1 := by
  set m := M i j with hm
  set c := G.b i j with hcdef
  set g := reflEndG G i * reflEndG G j with hg
  apply AddMonoidHom.ext
  intro w
  show (g ^ m) w = (1 : AddMonoid.End (B →₀ R)) w
  set X : ℕ → R := fun k => formLinG G i ((g ^ k) w)
  set Y : ℕ → R := fun k => formLinG G j ((g ^ k) w)
  have hpow : ∀ k, (g ^ (k + 1)) w = g ((g ^ k) w) := by
    intro k; rw [pow_succ']; rfl
  have hXrec : ∀ k, X (k + 1) = -(X k) + 2 * c * Y k := by
    intro k
    show formLinG G i ((g ^ (k + 1)) w) = _
    rw [hpow, hg, reflEndG_pair_apply, map_sub, map_sub, formLinG_single, formLinG_single,
      G.diag]
    ring
  have hYrec : ∀ k, Y (k + 1) = -(2 * c) * X k + (4 * c ^ 2 - 1) * Y k := by
    intro k
    show formLinG G j ((g ^ (k + 1)) w) = _
    rw [hpow, hg, reflEndG_pair_apply, map_sub, map_sub, formLinG_single, formLinG_single,
      G.diag, G.symm j i]
    ring
  have hX2 : ∀ k, X (k + 2) = (4 * c ^ 2 - 2) * X (k + 1) - X k := by
    intro k
    rw [hXrec (k + 1), hYrec k, hXrec k]; ring
  have hY2 : ∀ k, Y (k + 2) = (4 * c ^ 2 - 2) * Y (k + 1) - Y k := by
    intro k
    rw [hYrec (k + 1), hYrec k, hXrec k]; ring
  have hXper : X m = X 0 := G.periodic i j hij hm3 X hX2
  have hYper : Y m = Y 0 := G.periodic i j hij hm3 Y hY2
  set Sx := ∑ k ∈ Finset.range m, X k with hSx
  set Sy := ∑ k ∈ Finset.range m, Y k with hSy
  have hshiftX : ∑ k ∈ Finset.range m, X (k + 1) = Sx + X m - X 0 := by
    have h1 := Finset.sum_range_succ' X m
    have h2 := Finset.sum_range_succ X m
    rw [h2, ← hSx] at h1
    linear_combination -h1
  have hshiftY : ∑ k ∈ Finset.range m, Y (k + 1) = Sy + Y m - Y 0 := by
    have h1 := Finset.sum_range_succ' Y m
    have h2 := Finset.sum_range_succ Y m
    rw [h2, ← hSy] at h1
    linear_combination -h1
  have hsumX : ∑ k ∈ Finset.range m, X (k + 1) = -Sx + 2 * c * Sy := by
    rw [Finset.sum_congr rfl (fun k _ => hXrec k), Finset.sum_add_distrib,
      Finset.sum_neg_distrib, ← Finset.mul_sum]
  have hsumY : ∑ k ∈ Finset.range m, Y (k + 1) = -(2 * c) * Sx + (4 * c ^ 2 - 1) * Sy := by
    rw [Finset.sum_congr rfl (fun k _ => hYrec k), Finset.sum_add_distrib,
      ← Finset.mul_sum, ← Finset.mul_sum]
  have E1 : 2 * Sx - 2 * c * Sy = 0 := by
    have h := hsumX; rw [hshiftX, hXper] at h; linear_combination h
  have E2 : (2 - 4 * c ^ 2) * Sy + 2 * c * Sx = 0 := by
    have h := hsumY; rw [hshiftY, hYper] at h; linear_combination h
  have hSy0 : Sy = 0 :=
    G.regular i j hij hm3 Sy (by linear_combination E2 - c * E1)
  have hSx0 : Sx = 0 := G.two_regular Sx (by linear_combination E1 + 2 * c * hSy0)
  have hform : ∀ k, (g ^ k) w
      = w - Finsupp.single j (2 * ∑ r ∈ Finset.range k, Y r)
          - Finsupp.single i (2 * ∑ r ∈ Finset.range k, (X r - 2 * c * Y r)) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have happ : g ((g ^ k) w)
          = (g ^ k) w - Finsupp.single j (2 * Y k)
              - Finsupp.single i (2 * (X k - 2 * c * Y k)) := by
        have h := reflEndG_pair_apply G i j ((g ^ k) w)
        rw [← hg] at h
        exact h
      rw [hpow k, happ, ih, Finset.sum_range_succ, Finset.sum_range_succ,
        mul_add, mul_add, Finsupp.single_add, Finsupp.single_add]
      abel
  rw [hform m, show ∑ r ∈ Finset.range m, (X r - 2 * c * Y r) = Sx - 2 * c * Sy from by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum], ← hSy, hSx0, hSy0]
  simp

/-- **Every Coxeter relation holds** for the reflections of a `GeomCoeff`. -/
theorem reflEndG_isLiftable : M.IsLiftable (reflEndG G) := by
  intro i j
  by_cases hij : i = j
  · subst hij
    rw [M.diagonal, pow_one, reflEndG_mul_self]
  · rcases Nat.lt_or_ge (M i j) 3 with h3 | h3
    · have h1 := M.off_diagonal i j hij
      rcases (show M i j = 0 ∨ M i j = 2 from by omega) with h | h
      · rw [h, pow_zero]
      · rw [h, (show Commute (reflEndG G i) (reflEndG G j) from
          reflEndG_comm_of_eq_two G hij h).mul_pow, pow_two, pow_two,
          reflEndG_mul_self, reflEndG_mul_self, one_mul]
    · exact reflEndG_pair_pow_eq_one G hij h3

/-- The geometric representation `W →* End(B →₀ R)` of a Coxeter system. -/
noncomputable def geomRepG {W : Type*} [Group W] (cs : CoxeterSystem M W) :
    W →* AddMonoid.End (B →₀ R) :=
  cs.lift ⟨reflEndG G, reflEndG_isLiftable G⟩

theorem geomRepG_simple {W : Type*} [Group W] (cs : CoxeterSystem M W) (i : B) :
    geomRepG G cs (cs.simple i) = reflEndG G i :=
  cs.lift_apply_simple (reflEndG_isLiftable G) i

end QOU.Core.CoxeterGeometricGeneric

import MathlibExt.Cluster.QuantumSpiderMove
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.NormNum

/-!
# A quantum spider move in which every hypothesis holds

The lattice is `ℤ²` with the determinant form, `K` is a commutative ring, and the elements
`1 + q ^ (2 i + 1)` are units for a unit `q`. The quantum torus acts on the functions `ℤ → K` by
`(X_{(a, b)} f)(n) = q ^ (a (2 n - b)) f (n - b)`. The class `(1, 0)` acts by multiplication with
`q ^ (2 n)`, so the factors `1 + q ^ (2 i + 1) X_{(1, 0)}` are units.

* `isTorus_rep`, `factors_rep`: the representation;
* `quantum_hamiltonian_example`: a spider move on a graph with four white and four black vertices,
  with the central face of class `(1, 0)`;
* `quantum_hamiltonian_rat`: the case `K = ℚ`, `q = 2`.
-/

namespace MathlibExt.Cluster.SpiderMove.Example

open QuantumMutation AddMonoidAlgebra

variable {K : Type*} [CommRing K]

/-- The determinant form on `ℤ²`. -/
def form : ℤ × ℤ →+ ℤ × ℤ →+ ℤ :=
  AddMonoidHom.mk' (fun v => AddMonoidHom.mk' (fun w => v.1 * w.2 - v.2 * w.1)
    fun w w' => by simp only [Prod.fst_add, Prod.snd_add]; ring)
    fun v v' => by
      refine AddMonoidHom.ext fun w => ?_
      change (v.1 + v'.1) * w.2 - (v.2 + v'.2) * w.1
        = (v.1 * w.2 - v.2 * w.1) + (v'.1 * w.2 - v'.2 * w.1)
      ring

@[simp] theorem form_apply (v w : ℤ × ℤ) : form v w = v.1 * w.2 - v.2 * w.1 := rfl

/-- The action of the quantum torus on the functions `ℤ → K`. -/
def rep (q : Kˣ) (v : ℤ × ℤ) : Module.End K (ℤ → K) where
  toFun f n := ((q ^ (v.1 * (2 * n - v.2)) : Kˣ) : K) * f (n - v.2)
  map_add' f f' := by ext n; simp [mul_add]
  map_smul' r f := by ext n; simp [mul_left_comm]

theorem rep_apply (q : Kˣ) (v : ℤ × ℤ) (f : ℤ → K) (n : ℤ) :
    rep q v f n = ((q ^ (v.1 * (2 * n - v.2)) : Kˣ) : K) * f (n - v.2) := rfl

theorem isTorus_rep (q : Kˣ) : IsTorus q form (rep q) where
  zero := by ext f n; simp [rep_apply]
  mul v w := by
    refine LinearMap.ext fun f => funext fun n => ?_
    rw [Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply, rep_apply, rep_apply, rep_apply,
      smul_eq_mul, ← mul_assoc, ← mul_assoc, ← Units.val_mul, ← Units.val_mul, ← zpow_add,
      ← zpow_add, form_apply, Prod.fst_add, Prod.snd_add, sub_sub]
    congr 3
    ring

/-- Multiplication by a function without zeros, as a unit. -/
def mulUnit (u : ℤ → Kˣ) : (Module.End K (ℤ → K))ˣ where
  val := { toFun := fun f n => (u n : K) * f n
           map_add' := fun f f' => by ext n; simp [mul_add]
           map_smul' := fun r f => by ext n; simp [mul_left_comm] }
  inv := { toFun := fun f n => ((u n)⁻¹ : Kˣ) * f n
           map_add' := fun f f' => by ext n; simp [mul_add]
           map_smul' := fun r f => by ext n; simp [mul_left_comm] }
  val_inv := by
    refine LinearMap.ext fun f => funext fun n => ?_
    exact Units.mul_inv_cancel_left (u n) (f n)
  inv_val := by
    refine LinearMap.ext fun f => funext fun n => ?_
    exact Units.inv_mul_cancel_left (u n) (f n)

/-- The factors `1 + q ^ (2 i + 1) X_{(1, 0)}`. -/
noncomputable def factor (q : Kˣ) (hq : ∀ i : ℤ, IsUnit (1 + ((q ^ (2 * i + 1) : Kˣ) : K))) (i : ℤ) :
    (Module.End K (ℤ → K))ˣ :=
  mulUnit fun n => (hq (i + n)).unit

theorem factors_rep (q : Kˣ) (hq : ∀ i : ℤ, IsUnit (1 + ((q ^ (2 * i + 1) : Kˣ) : K))) :
    Factors q (rep q (1, 0)) (factor q hq) := by
  intro i
  refine LinearMap.ext fun f => funext fun n => ?_
  change (1 + ((q ^ (2 * (i + n) + 1) : Kˣ) : K)) * f n
    = f n + ((q ^ (2 * i + 1) : Kˣ) : K) * (((q ^ (1 * (2 * n - 0)) : Kˣ) : K) * f (n - 0))
  rw [sub_zero, sub_zero, ← mul_assoc, ← Units.val_mul, ← zpow_add, add_mul, one_mul,
    show 2 * (i + n) + 1 = 2 * i + 1 + 1 * (2 * n) by ring]

/-- The pairing hypothesis for the edge vectors `a = f = 0`, `b = c = e = (0, 1)`, `d = (1, 1)`,
with two white vertices outside that are joined to all four external vertices. -/
theorem isLocal_example : IsLocal (R := K) (O := Fin 2) (form (1, 0)) (id : Fin 4 → Fin 4)
    (fun _ _ => mono K 0) (0, 0) (0, 1) (0, 1) (1, 1) (0, 1) (0, 0) (0, 1) 0 0 where
  a := by simp
  b := by simp
  c := by simp
  d := by simp
  e := by simp
  f := by simp
  outside _ _ := Homog.single _ _ _
  reference := by simp

theorem vectorMutation_example : VectorMutation ((1, 0) : ℤ × ℤ) (0, 0) (0, 1) (0, 1) (1, 1) (0, 1)
    (0, 0) (0, 1) (0, 0) (1, 0) (0, 0) (0, 0) (0, 1) (0, 1) (0, 1) := by
  constructor <;> decide

/-- The spider move of `quantum_hamiltonian_eq` for these vectors, for every function `g` with
`g (v + (1, 0)) = g v`. -/
theorem quantum_hamiltonian_example (q : Kˣ) (hq : ∀ i : ℤ, IsUnit (1 + ((q ^ (2 * i + 1) : Kˣ) : K)))
    {g : ℤ × ℤ → K} (hg : ∀ v, g (v + (1, 0)) = g v) :
    quantize g (mutate form (rep q) (1, 0) (factor q hq)) (mono K (-(0, 1)) *
        partition (O := Fin 2) (extend (id : Fin 4 → Fin 4) (after (mono K (0, 0)) (mono K (1, 0))
          (mono K (0, 0)) (mono K (0, 0)) (mono K (0, 1)) (mono K (0, 1)))) fun _ _ => mono K 0)
      = quantize g (rep q) (mono K (-(0, 1)) *
        partition (O := Fin 2) (extend (id : Fin 4 → Fin 4) (before (mono K (0, 0)) (mono K (0, 1))
          (mono K (0, 1)) (mono K (1, 1)) (mono K (0, 1)) (mono K (0, 0)))) fun _ _ => mono K 0) :=
  quantum_hamiltonian_eq Function.injective_id (fun v => by rw [form_apply]; ring) (isTorus_rep q)
    (factors_rep q hq) hg isLocal_example vectorMutation_example

theorem two_factor (i : ℤ) :
    IsUnit (1 + (((Units.mk0 (2 : ℚ) two_ne_zero) ^ (2 * i + 1) : ℚˣ) : ℚ)) := by
  rw [Units.val_zpow_eq_zpow_val, Units.val_mk0]
  have : (0 : ℚ) < 2 ^ (2 * i + 1) := zpow_pos (by norm_num) _
  exact IsUnit.mk0 _ (by linarith)

/-- The hypotheses hold over `ℚ` with `q = 2`. -/
theorem quantum_hamiltonian_rat {g : ℤ × ℤ → ℚ} (hg : ∀ v, g (v + (1, 0)) = g v) :
    quantize g (mutate form (rep (Units.mk0 (2 : ℚ) two_ne_zero)) (1, 0) (factor _ two_factor))
        (mono ℚ (-(0, 1)) * partition (O := Fin 2) (extend (id : Fin 4 → Fin 4)
          (after (mono ℚ (0, 0)) (mono ℚ (1, 0)) (mono ℚ (0, 0)) (mono ℚ (0, 0)) (mono ℚ (0, 1))
            (mono ℚ (0, 1)))) fun _ _ => mono ℚ 0)
      = quantize g (rep (Units.mk0 (2 : ℚ) two_ne_zero)) (mono ℚ (-(0, 1)) *
        partition (O := Fin 2) (extend (id : Fin 4 → Fin 4) (before (mono ℚ (0, 0)) (mono ℚ (0, 1))
          (mono ℚ (0, 1)) (mono ℚ (1, 1)) (mono ℚ (0, 1)) (mono ℚ (0, 0)))) fun _ _ => mono ℚ 0) :=
  quantum_hamiltonian_example (Units.mk0 (2 : ℚ) two_ne_zero) two_factor hg

end MathlibExt.Cluster.SpiderMove.Example

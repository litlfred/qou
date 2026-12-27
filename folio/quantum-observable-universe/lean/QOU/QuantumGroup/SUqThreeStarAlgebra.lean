import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Star.Module
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.Tactic.NoncommRing

set_option autoImplicit false

/-!
# The `*`-algebra of the quantum group `SU_q(3)`

Woronowicz's presentation of twisted `SU(3)`. The generators are `u i j` and their adjoints
`v i j = (u i j)*` for `i, j : Fin 3`. The relations say that `u` is unitary,

`∑ₖ u i k · (u j k)* = δ i j`,  `∑ₖ (u k i)* · u k j = δ i j`,

and that `u` fixes a tensor `E`,

`∑ E a b c · u i a · u j b · u k c = E i j k`,

together with the adjoint of the last relation. `Alg E` is this algebra for any real tensor `E`,
and `SUq3 q = Alg (epsq q)`, where `epsq q` is `(-q) ^ (number of inversions)` on permutations and
`0` elsewhere. At `q = 1` it is the algebra of polynomial functions on `SU(3)`, and for `q ≠ 1` the
generators do not commute.

* `Alg.lift`: the universal property.
* The `*`-structure, with `star (u i j) = v i j`.
* `Alg.comul`: the comultiplication `u i j ↦ ∑ₖ u i k ⊗ u k j`.
* `Alg.centre`: for `ω³ = 1`, `ω ω̄ = 1`, the character `u i j ↦ ω δ i j`, and `Alg.rot`, the
  automorphism `u i j ↦ ω u i j`. This is the centre `ℤ/3`.
-/

namespace QOU.QuantumGroup.SUqThree

open Finset
open scoped TensorProduct

/-- Labels of the generators: `(i, j, true)` is `u i j` and `(i, j, false)` its adjoint. -/
abbrev Gen := Fin 3 × Fin 3 × Bool

/-- What a family of elements must satisfy to define a map out of the algebra. -/
structure Rels (E : Fin 3 → Fin 3 → Fin 3 → ℝ) {B : Type*} [Ring B] [Algebra ℂ B]
    (u v : Fin 3 → Fin 3 → B) : Prop where
  uv : ∀ i j, ∑ k, u i k * v j k = if i = j then 1 else 0
  vu : ∀ i j, ∑ k, v k i * u k j = if i = j then 1 else 0
  det : ∀ i j k, ∑ a, ∑ b, ∑ c, (E a b c : ℂ) • (u i a * u j b * u k c) = (E i j k : ℂ) • 1
  det' : ∀ i j k, ∑ a, ∑ b, ∑ c, (E a b c : ℂ) • (v k c * v j b * v i a) = (E i j k : ℂ) • 1

/-- A generator in the free algebra. -/
noncomputable def gen (i j : Fin 3) (s : Bool) : FreeAlgebra ℂ Gen := FreeAlgebra.ι ℂ (i, j, s)

/-- The relations. -/
inductive Rel (E : Fin 3 → Fin 3 → Fin 3 → ℝ) : FreeAlgebra ℂ Gen → FreeAlgebra ℂ Gen → Prop
  | uv (i j : Fin 3) : Rel E (∑ k, gen i k true * gen j k false) (if i = j then 1 else 0)
  | vu (i j : Fin 3) : Rel E (∑ k, gen k i false * gen k j true) (if i = j then 1 else 0)
  | det (i j k : Fin 3) : Rel E
      (∑ a, ∑ b, ∑ c, (E a b c : ℂ) • (gen i a true * gen j b true * gen k c true))
      ((E i j k : ℂ) • 1)
  | det' (i j k : Fin 3) : Rel E
      (∑ a, ∑ b, ∑ c, (E a b c : ℂ) • (gen k c false * gen j b false * gen i a false))
      ((E i j k : ℂ) • 1)

/-- The algebra with these generators and relations. -/
def Alg (E : Fin 3 → Fin 3 → Fin 3 → ℝ) : Type := RingQuot (Rel E)

namespace Alg

variable (E : Fin 3 → Fin 3 → Fin 3 → ℝ)

noncomputable instance : Ring (Alg E) := inferInstanceAs (Ring (RingQuot (Rel E)))
noncomputable instance : Algebra ℂ (Alg E) := inferInstanceAs (Algebra ℂ (RingQuot (Rel E)))

/-- The quotient map. -/
noncomputable def mk : FreeAlgebra ℂ Gen →ₐ[ℂ] Alg E := RingQuot.mkAlgHom ℂ (Rel E)

/-- The image of a generator. -/
noncomputable def x (g : Gen) : Alg E := mk E (FreeAlgebra.ι ℂ g)

/-- The matrix entries. -/
noncomputable def u (i j : Fin 3) : Alg E := x E (i, j, true)

/-- The adjoints of the matrix entries. -/
noncomputable def v (i j : Fin 3) : Alg E := x E (i, j, false)

theorem mk_rel {a b : FreeAlgebra ℂ Gen} (h : Rel E a b) : mk E a = mk E b :=
  RingQuot.mkAlgHom_rel ℂ h

theorem mk_gen (i j : Fin 3) (s : Bool) : mk E (gen i j s) = x E (i, j, s) := rfl

theorem rels : Rels E (u E) (v E) where
  uv i j := by
    have := mk_rel E (.uv i j)
    simpa only [map_sum, map_mul, mk_gen, apply_ite (mk E), map_one, map_zero] using this
  vu i j := by
    have := mk_rel E (.vu i j)
    simpa only [map_sum, map_mul, mk_gen, apply_ite (mk E), map_one, map_zero] using this
  det i j k := by
    have := mk_rel E (.det i j k)
    simpa only [map_sum, map_mul, map_smul, mk_gen, map_one] using this
  det' i j k := by
    have := mk_rel E (.det' i j k)
    simpa only [map_sum, map_mul, map_smul, mk_gen, map_one] using this

variable {E}

/-- **Universal property.** -/
noncomputable def lift {B : Type*} [Ring B] [Algebra ℂ B] {u' v' : Fin 3 → Fin 3 → B}
    (h : Rels E u' v') : Alg E →ₐ[ℂ] B :=
  RingQuot.liftAlgHom ℂ ⟨FreeAlgebra.lift ℂ fun g : Gen =>
    if g.2.2 then u' g.1 g.2.1 else v' g.1 g.2.1, by
      intro a b hab
      cases hab with
      | uv i j => simpa [gen, apply_ite] using h.uv i j
      | vu i j => simpa [gen, apply_ite] using h.vu i j
      | det i j k =>
        simp only [map_sum, map_smul, map_mul, map_one, gen, FreeAlgebra.lift_ι_apply]
        exact h.det i j k
      | det' i j k =>
        simp only [map_sum, map_smul, map_mul, map_one, gen, FreeAlgebra.lift_ι_apply]
        exact h.det' i j k⟩

theorem lift_x {B : Type*} [Ring B] [Algebra ℂ B] {u' v' : Fin 3 → Fin 3 → B}
    (h : Rels E u' v') (g : Gen) :
    lift h (x E g) = if g.2.2 then u' g.1 g.2.1 else v' g.1 g.2.1 := by
  have h1 : lift h (mk E (FreeAlgebra.ι ℂ g)) = _ := RingQuot.liftAlgHom_mkAlgHom_apply ..
  rw [x, h1, FreeAlgebra.lift_ι_apply]

theorem lift_u {B : Type*} [Ring B] [Algebra ℂ B] {u' v' : Fin 3 → Fin 3 → B}
    (h : Rels E u' v') (i j : Fin 3) : lift h (u E i j) = u' i j := by rw [u, lift_x]; rfl

theorem lift_v {B : Type*} [Ring B] [Algebra ℂ B] {u' v' : Fin 3 → Fin 3 → B}
    (h : Rels E u' v') (i j : Fin 3) : lift h (v E i j) = v' i j := by rw [v, lift_x]; rfl

/-- Two algebra maps that agree on the generators are equal. -/
theorem hom_ext {B : Type*} [Ring B] [Algebra ℂ B] {f g : Alg E →ₐ[ℂ] B}
    (h : ∀ s, f (x E s) = g (x E s)) : f = g :=
  RingQuot.ringQuot_ext' ℂ f g (FreeAlgebra.hom_ext (funext h))

/-! ### The adjoint -/

/-- `B` with the opposite product and conjugate scalars. -/
def ConjOp (B : Type*) : Type _ := Bᵐᵒᵖ

instance (B : Type*) [Ring B] : Ring (ConjOp B) := inferInstanceAs (Ring Bᵐᵒᵖ)
noncomputable instance (B : Type*) [Ring B] [Algebra ℂ B] : Algebra ℂ (ConjOp B) :=
  Algebra.compHom Bᵐᵒᵖ (starRingEnd ℂ)

/-- An element of `B` in `ConjOp B`. -/
def cop {B : Type*} (b : B) : ConjOp B := MulOpposite.op b

/-- Back to `B`. -/
def uncop {B : Type*} (b : ConjOp B) : B := MulOpposite.unop b

theorem cop_smul {B : Type*} [Ring B] [Algebra ℂ B] (c : ℂ) (b : B) :
    c • cop b = cop (star c • b) := rfl

theorem cop_mul {B : Type*} [Ring B] (a b : B) : cop a * cop b = cop (b * a) := rfl

theorem cop_sum {B ι : Type*} [Ring B] (s : Finset ι) (f : ι → B) :
    ∑ i ∈ s, cop (f i) = cop (∑ i ∈ s, f i) :=
  (map_sum (MulOpposite.opAddEquiv (α := B)) f s).symm

theorem rels_star : Rels E (fun i j => cop (v E i j)) (fun i j => cop (u E i j)) where
  uv i j := by
    simp only [cop_mul, cop_sum]
    rw [(rels E).uv j i]
    by_cases h : i = j
    · rw [if_pos h, if_pos h.symm]; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]; rfl
  vu i j := by
    simp only [cop_mul, cop_sum]
    rw [(rels E).vu j i]
    by_cases h : i = j
    · rw [if_pos h, if_pos h.symm]; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]; rfl
  det i j k := by
    have h1 : (1 : ConjOp (Alg E)) = cop 1 := rfl
    simp only [cop_mul, h1, cop_smul, cop_sum, Complex.star_def, Complex.conj_ofReal, ← mul_assoc]
    rw [(rels E).det' i j k]
  det' i j k := by
    have h1 : (1 : ConjOp (Alg E)) = cop 1 := rfl
    simp only [cop_mul, h1, cop_smul, cop_sum, Complex.star_def, Complex.conj_ofReal, ← mul_assoc]
    rw [(rels E).det i j k]

/-- The adjoint as an algebra map to the conjugate opposite algebra. -/
noncomputable def starHom : Alg E →ₐ[ℂ] ConjOp (Alg E) := lift rels_star

theorem starHom_x (i j : Fin 3) (s : Bool) :
    uncop (starHom (x E (i, j, s))) = x E (i, j, !s) := by
  rw [starHom, lift_x]; cases s <;> rfl

theorem uncop_smul (c : ℂ) (b : ConjOp (Alg E)) : uncop (c • b) = star c • uncop b := rfl

/-- The adjoint applied twice, as an algebra map. -/
noncomputable def starTwice : Alg E →ₐ[ℂ] Alg E where
  toFun a := uncop (starHom (uncop (starHom a)))
  map_one' := by rw [map_one]; exact congrArg uncop (map_one starHom)
  map_mul' a b := by
    rw [map_mul]
    exact congrArg uncop (map_mul starHom (uncop (starHom b)) (uncop (starHom a)))
  map_zero' := by rw [map_zero]; exact congrArg uncop (map_zero starHom)
  map_add' a b := by
    rw [map_add]
    exact congrArg uncop (map_add starHom (uncop (starHom a)) (uncop (starHom b)))
  commutes' c := by
    rw [Algebra.algebraMap_eq_smul_one, map_smul, uncop_smul, map_smul, uncop_smul, star_star,
      map_one]
    exact congrArg (fun z => c • uncop z) (map_one starHom)

theorem starTwice_eq (a : Alg E) : uncop (starHom (uncop (starHom a))) = a := by
  have h : starTwice (E := E) = AlgHom.id ℂ _ := hom_ext fun ⟨i, j, s⟩ => by
    change uncop (starHom (uncop (starHom (x E (i, j, s))))) = x E (i, j, s)
    rw [starHom_x, starHom_x, Bool.not_not]
  exact congrArg (fun f : Alg E →ₐ[ℂ] Alg E => f a) h

noncomputable instance : StarRing (Alg E) where
  star a := uncop (starHom a)
  star_involutive := starTwice_eq
  star_mul a b := congrArg uncop (map_mul starHom a b)
  star_add a b := congrArg uncop (map_add starHom a b)

noncomputable instance : StarModule ℂ (Alg E) where
  star_smul c a := congrArg uncop (map_smul starHom c a)

theorem star_x (i j : Fin 3) (s : Bool) : star (x E (i, j, s)) = x E (i, j, !s) := starHom_x i j s

theorem star_u (i j : Fin 3) : star (u E i j) = v E i j := star_x i j true

theorem star_v (i j : Fin 3) : star (v E i j) = u E i j := star_x i j false

/-! ### Comultiplication and centre -/

theorem sum_reverse {M : Type*} [AddCommMonoid M] (F : Fin 3 → Fin 3 → Fin 3 → M) :
    ∑ a, ∑ b, ∑ c, F a b c = ∑ c, ∑ b, ∑ a, F a b c := by
  rw [sum_comm, sum_congr rfl fun b _ => sum_comm, sum_comm]

theorem sum_swap {M : Type*} [AddCommMonoid M]
    (F : Fin 3 × Fin 3 × Fin 3 → Fin 3 × Fin 3 × Fin 3 → M) :
    ∑ a, ∑ b, ∑ c, ∑ a', ∑ b', ∑ c', F (a, b, c) (a', b', c') =
      ∑ a', ∑ b', ∑ c', ∑ a, ∑ b, ∑ c, F (a, b, c) (a', b', c') := by
  simpa only [Fintype.sum_prod_type] using
    sum_comm (s := (univ : Finset (Fin 3 × Fin 3 × Fin 3))) (t := univ) (f := F)

/-- A triple product of sums of tensors, contracted with coefficients on the right factor. -/
theorem sum_triple {A : Type*} [Ring A] [Algebra ℂ A] (e : Fin 3 → Fin 3 → Fin 3 → ℂ)
    (X Y Z : Fin 3 → A) (P Q S : Fin 3 → Fin 3 → A) :
    ∑ a, ∑ b, ∑ c, e a b c • ((∑ k, X k ⊗ₜ[ℂ] P k a) * (∑ k, Y k ⊗ₜ[ℂ] Q k b) *
        (∑ k, Z k ⊗ₜ[ℂ] S k c)) =
      ∑ a', ∑ b', ∑ c', (X a' * Y b' * Z c') ⊗ₜ[ℂ]
        ∑ a, ∑ b, ∑ c, e a b c • (P a' a * Q b' b * S c' c) := by
  have key : ∀ a b c, (∑ k, X k ⊗ₜ[ℂ] P k a) * (∑ k, Y k ⊗ₜ[ℂ] Q k b) * (∑ k, Z k ⊗ₜ[ℂ] S k c) =
      ∑ a', ∑ b', ∑ c', (X a' * Y b' * Z c') ⊗ₜ[ℂ] (P a' a * Q b' b * S c' c) := fun a b c => by
    rw [sum_mul_sum, sum_mul]
    refine sum_congr rfl fun a' _ => ?_
    rw [sum_mul_sum]
    refine sum_congr rfl fun b' _ => sum_congr rfl fun c' _ => ?_
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul]
  simp only [key, smul_sum, TensorProduct.tmul_sum, TensorProduct.tmul_smul]
  exact sum_swap fun x y => e x.1 x.2.1 x.2.2 •
    ((X y.1 * Y y.2.1 * Z y.2.2) ⊗ₜ[ℂ] (P y.1 x.1 * Q y.2.1 x.2.1 * S y.2.2 x.2.2))

theorem rels_comul : Rels E (fun i j => ∑ k, u E i k ⊗ₜ[ℂ] u E k j)
    (fun i j => ∑ k, v E i k ⊗ₜ[ℂ] v E k j) where
  uv i j := by
    simp only [sum_mul_sum, Algebra.TensorProduct.tmul_mul_tmul]
    calc _ = ∑ a, ∑ b, (u E i a * v E j b) ⊗ₜ[ℂ] (∑ k, u E a k * v E b k) := by
          rw [sum_comm]
          refine sum_congr rfl fun a _ => ?_
          rw [sum_comm]
          exact sum_congr rfl fun b _ => by rw [TensorProduct.tmul_sum]
      _ = ∑ a, (u E i a * v E j a) ⊗ₜ[ℂ] (1 : Alg E) := by
          refine sum_congr rfl fun a _ => ?_
          rw [sum_eq_single a (fun b _ hb => by
            rw [(rels E).uv a b, if_neg (Ne.symm hb), TensorProduct.tmul_zero]) (by simp),
            (rels E).uv a a, if_pos rfl]
      _ = _ := by
          rw [← TensorProduct.sum_tmul, (rels E).uv i j]
          split_ifs
          · rfl
          · exact TensorProduct.zero_tmul _ _
  vu i j := by
    simp only [sum_mul_sum, Algebra.TensorProduct.tmul_mul_tmul]
    calc _ = ∑ a, ∑ b, (∑ k, v E k a * u E k b) ⊗ₜ[ℂ] (v E a i * u E b j) := by
          rw [sum_comm]
          refine sum_congr rfl fun a _ => ?_
          rw [sum_comm]
          exact sum_congr rfl fun b _ => by rw [TensorProduct.sum_tmul]
      _ = ∑ a, (1 : Alg E) ⊗ₜ[ℂ] (v E a i * u E a j) := by
          refine sum_congr rfl fun a _ => ?_
          rw [sum_eq_single a (fun b _ hb => by
            rw [(rels E).vu a b, if_neg (Ne.symm hb), TensorProduct.zero_tmul]) (by simp),
            (rels E).vu a a, if_pos rfl]
      _ = _ := by
          rw [← TensorProduct.tmul_sum, (rels E).vu i j]
          split_ifs
          · rfl
          · exact TensorProduct.tmul_zero _ _
  det i j k := by
    rw [sum_triple (fun a b c => (E a b c : ℂ)) (u E i) (u E j) (u E k) (u E) (u E) (u E)]
    simp only [(rels E).det, TensorProduct.tmul_smul]
    simp only [TensorProduct.smul_tmul', ← TensorProduct.sum_tmul, (rels E).det]
    rfl
  det' i j k := by
    rw [sum_reverse, sum_triple (fun c b a => (E a b c : ℂ)) (v E k) (v E j) (v E i) (v E) (v E)
      (v E), sum_reverse]
    have h : ∀ a b c, ∑ x, ∑ y, ∑ z, (E z y x : ℂ) • (v E c x * v E b y * v E a z) =
        (E a b c : ℂ) • 1 := fun a b c => by rw [sum_reverse, (rels E).det']
    simp only [h, TensorProduct.tmul_smul]
    simp only [TensorProduct.smul_tmul', ← TensorProduct.sum_tmul, (rels E).det']
    rfl

/-- **Comultiplication.** -/
noncomputable def comul : Alg E →ₐ[ℂ] Alg E ⊗[ℂ] Alg E := lift rels_comul

theorem comul_u (i j : Fin 3) : comul (u E i j) = ∑ k, u E i k ⊗ₜ[ℂ] u E k j := lift_u _ i j

theorem comul_v (i j : Fin 3) : comul (v E i j) = ∑ k, v E i k ⊗ₜ[ℂ] v E k j := lift_v _ i j

/-- Multiplying `u` by `ω` and `v` by `ω'` keeps the relations. -/
theorem rels_scale {B : Type*} [Ring B] [Algebra ℂ B] {u' v' : Fin 3 → Fin 3 → B}
    (h : Rels E u' v') {ω ω' : ℂ} (h1 : ω * ω' = 1) (h3 : ω ^ 3 = 1) (h3' : ω' ^ 3 = 1) :
    Rels E (fun i j => ω • u' i j) (fun i j => ω' • v' i j) where
  uv i j := by
    simp only [smul_mul_smul_comm, h1, one_smul]; exact h.uv i j
  vu i j := by
    simp only [smul_mul_smul_comm, mul_comm ω' ω, h1, one_smul]; exact h.vu i j
  det i j k := by
    have h3 : ω * ω * ω = 1 := by rw [← h3]; ring
    simp only [smul_mul_smul_comm, h3, one_smul]; exact h.det i j k
  det' i j k := by
    have h3 : ω' * ω' * ω' = 1 := by rw [← h3']; ring
    simp only [smul_mul_smul_comm, h3, one_smul]; exact h.det' i j k

/-- The identity matrix over `ℂ` satisfies the relations. -/
theorem rels_one : Rels E (B := ℂ) (fun i j => if i = j then 1 else 0)
    (fun i j => if i = j then 1 else 0) where
  uv i j := by fin_cases i <;> fin_cases j <;> simp
  vu i j := by fin_cases i <;> fin_cases j <;> simp
  det i j k := by simp
  det' i j k := by simp

variable {ω ω' : ℂ}

/-- The automorphism `u ↦ ω u`. -/
noncomputable def rot (h1 : ω * ω' = 1) (h3 : ω ^ 3 = 1) (h3' : ω' ^ 3 = 1) :
    Alg E →ₐ[ℂ] Alg E := lift (rels_scale (rels E) h1 h3 h3')

/-- The character `u ↦ ω · 1`: a point of the centre. -/
noncomputable def centre (h1 : ω * ω' = 1) (h3 : ω ^ 3 = 1) (h3' : ω' ^ 3 = 1) :
    Alg E →ₐ[ℂ] ℂ := lift (rels_scale rels_one h1 h3 h3')

/-- `rot` is the comultiplication followed by `centre` on the first factor. -/
theorem rot_eq (h1 : ω * ω' = 1) (h3 : ω ^ 3 = 1) (h3' : ω' ^ 3 = 1) (a : Alg E) :
    rot h1 h3 h3' a = Algebra.TensorProduct.lid ℂ (Alg E)
      (Algebra.TensorProduct.map (centre h1 h3 h3') (AlgHom.id ℂ _) (comul a)) := by
  have h : rot (E := E) h1 h3 h3' = ((Algebra.TensorProduct.lid ℂ (Alg E)).toAlgHom.comp
      (Algebra.TensorProduct.map (centre h1 h3 h3') (AlgHom.id ℂ _))).comp comul := by
    refine hom_ext fun ⟨i, j, s⟩ => ?_
    cases s
    · change rot h1 h3 h3' (v E i j) = Algebra.TensorProduct.lid ℂ (Alg E)
        (Algebra.TensorProduct.map (centre h1 h3 h3') (AlgHom.id ℂ _) (comul (v E i j)))
      rw [comul_v, rot, lift_v]
      simp [centre, lift_v]
    · change rot h1 h3 h3' (u E i j) = Algebra.TensorProduct.lid ℂ (Alg E)
        (Algebra.TensorProduct.map (centre h1 h3 h3') (AlgHom.id ℂ _) (comul (u E i j)))
      rw [comul_u, rot, lift_u]
      simp [centre, lift_u]
  exact congrArg (fun f : Alg E →ₐ[ℂ] Alg E => f a) h

end Alg

/-- The twisted antisymmetric tensor: `(-q) ^ (number of inversions)` on permutations. -/
def epsq (q : ℝ) : Fin 3 → Fin 3 → Fin 3 → ℝ
  | 0, 1, 2 => 1
  | 0, 2, 1 => -q
  | 1, 0, 2 => -q
  | 1, 2, 0 => q ^ 2
  | 2, 0, 1 => q ^ 2
  | 2, 1, 0 => -q ^ 3
  | _, _, _ => 0

/-- The `*`-algebra of `SU_q(3)`. -/
abbrev SUq3 (q : ℝ) : Type := Alg (epsq q)

end QOU.QuantumGroup.SUqThree

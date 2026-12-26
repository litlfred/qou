import FothLeitner2003.GradedDerivation
import FothLeitner2003.SchoutenJacobi
import Mathlib.LinearAlgebra.ExteriorAlgebra.Grading
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.RingTheory.Derivation.Lie

/-!
# The Schouten bracket of multivector fields

A Lie–Rinehart algebra (`LieRinehart K A L`) is a commutative `K`-algebra `A` and a Lie ring `L`
that is an `A`-module, together with an `A`-linear action of `L` on `A` by derivations, such that
`[x, f y] = f [x, y] + x(f) y`. For a manifold `M` take `K = ℝ`, `A = C^∞(M)` and `L = χ(M)`, the
vector fields. Then `⋀_A L` is the algebra of multivector fields. No basis of `L`, no finiteness and
no projectivity is assumed.

`schouten_bracket` is [fothleitner2003, Prop. 3.2]: there is exactly one `K`-bilinear bracket on
`⋀_A L` that extends the Lie bracket of `L` and the action of `L` on `A`, has degree `-1` and
satisfies

1. `[P, Q] = (-1)^{pq} [Q, P]` (`br_symm`);
2. `[P, Q ∧ R] = [P, Q] ∧ R + (-1)^{pq+q} Q ∧ [P, R]` (`br_leibniz`);

and it satisfies the Jacobi identity (`br_jacobi`)

3. `(-1)^{p(r-1)} [P, [Q, R]] + (-1)^{q(p-1)} [Q, [R, P]] + (-1)^{r(q-1)} [R, [P, Q]] = 0`,

written here with `r + 1` in place of `r - 1`, which has the same parity. If `A` acts faithfully on
`L`, the action of `L` on `A` need not be prescribed (`IsSchoutenBracket.extendsAnchor`).

**Construction.** By `tder_exists` a twisted derivation of `⋀_A L` is given by its values on
functions and vectors. The Lie derivative `L_x` (`lieD`) is the derivation with `L_x f = x(f)` and
`L_x y = [x, y]`. For `P` of degree `p` the map `[P, ·]` (`brP`) is the derivation twisted by the
`(p+1)`-st power of the grade involution, with `[P, f] = df ⌋ P` and `[P, y] = (-1)^p L_y P`. The
condition on `D₀ (f y)` is the identity `L_{f y} P = f L_y P - y ∧ (df ⌋ P)` (`lieD_smul`).

**Identities.** The Leibniz rule and the degree hold by construction. Anti-symmetry follows from the
Leibniz rule in the first argument (`ι_mul_br`), where both sides are twisted derivations of the
second argument with the same values on generators. For the Jacobi identity both sides are twisted
derivations of `R` (`comm_tder`), so it is enough that `R` is a function or a vector; anti-symmetry
moves the generator to the front, and three rounds reduce to generators.

-- Ref: [fothleitner2003, Prop. 3.2], recalled there from [vaisman1994].
-/

namespace FothLeitner2003.Multivector

open ExteriorAlgebra SchoutenLie

section Grading

variable {A M : Type*} [CommRing A] [AddCommGroup M] [Module A M]

local notation "B" => ExteriorAlgebra A M

/-- The `n`-th power of the grade involution. -/
noncomputable def tw (n : ℕ) : B →ₐ[A] B :=
  (CliffordAlgebra.involute (Q := (0 : QuadraticForm A M)) : B →ₐ[A] B) ^ n

lemma tw_zero (w : B) : tw 0 w = w := rfl

lemma tw_succ (n : ℕ) (w : B) : tw (n + 1) w = tw n (tw 1 w) := by
  rw [tw, tw, tw, pow_succ, pow_one]; rfl

lemma tw_tw (m n : ℕ) (w : B) : tw m (tw n w) = tw (m + n) w := by
  rw [tw, tw, tw, pow_add]; rfl

lemma tw_one_ι (x : M) : tw 1 (ι A x) = -ι A x := by
  rw [tw, pow_one]; exact CliffordAlgebra.involute_ι x

lemma tw_ι (n : ℕ) (x : M) : tw n (ι A x) = (-1 : A) ^ n • ι A x := by
  induction n with
  | zero => rw [tw_zero, pow_zero, one_smul]
  | succ n ih => rw [tw_succ, tw_one_ι, map_neg, ih, pow_succ, mul_neg_one, neg_smul]

lemma mem_zero {w : B} : w ∈ (⋀[A]^0 M) ↔ ∃ a, algebraMap A B a = w := by
  rw [show (⋀[A]^0 M : Submodule A B) = 1 from pow_zero _, Submodule.mem_one]

lemma alg_mem (a : A) : algebraMap A B a ∈ (⋀[A]^0 M) := mem_zero.2 ⟨a, rfl⟩

lemma ι_mul_mem {n : ℕ} (x : M) {w : B} (hw : w ∈ (⋀[A]^n M)) : ι A x * w ∈ (⋀[A]^(n + 1) M) := by
  change _ ∈ LinearMap.range (ι A : M →ₗ[A] B) ^ (n + 1)
  rw [pow_succ']
  exact Submodule.mul_mem_mul ⟨x, rfl⟩ hw

lemma mem_mul {m n : ℕ} {v w : B} (hv : v ∈ (⋀[A]^m M)) (hw : w ∈ (⋀[A]^n M)) :
    v * w ∈ (⋀[A]^(m + n) M) := by
  change _ ∈ LinearMap.range (ι A : M →ₗ[A] B) ^ (m + n)
  rw [pow_add]
  exact Submodule.mul_mem_mul hv hw

lemma vec_mem (x : M) : ι A x ∈ (⋀[A]^1 M) := by simp

/-- Induction on a homogeneous element. -/
theorem hom_ind {C : ℕ → B → Prop} (alg : ∀ a, C 0 (algebraMap A B a))
    (add : ∀ n x y, C n x → C n y → C n (x + y))
    (mul : ∀ n u x, x ∈ (⋀[A]^n M) → C n x → C (n + 1) (ι A u * x)) :
    ∀ {n : ℕ} {w : B}, w ∈ (⋀[A]^n M) → C n w
  | 0, w, hw => by obtain ⟨a, rfl⟩ := mem_zero.1 hw; exact alg a
  | n + 1, w, hw => by
    change w ∈ LinearMap.range (ι A : M →ₗ[A] B) ^ (n + 1) at hw
    rw [pow_succ'] at hw
    refine Submodule.mul_induction_on hw ?_ (add (n + 1))
    rintro _ ⟨u, rfl⟩ x hx
    exact mul n u x hx (hom_ind alg add mul hx)

lemma tw_one_hom {n : ℕ} {w : B} (hw : w ∈ (⋀[A]^n M)) : tw 1 w = (-1 : A) ^ n • w := by
  refine hom_ind (C := fun n w => tw 1 w = (-1 : A) ^ n • w) (fun a => ?_) (fun n x y hx hy => ?_)
    (fun n u x _ hx => ?_) hw
  · (try dsimp only); rw [AlgHom.commutes, pow_zero, one_smul]
  · (try dsimp only at hx hy ⊢); rw [map_add, hx, hy, smul_add]
  · (try dsimp only at hx ⊢)
    rw [map_mul, hx, tw_one_ι, pow_succ, mul_neg_one, neg_smul, neg_mul, mul_smul_comm]

lemma tw_hom (m : ℕ) {n : ℕ} {w : B} (hw : w ∈ (⋀[A]^n M)) :
    tw m w = (-1 : A) ^ (m * n) • w := by
  induction m with
  | zero => rw [tw_zero, zero_mul, pow_zero, one_smul]
  | succ m ih => rw [tw_succ, tw_one_hom hw, map_smul, ih, smul_smul, ← pow_add]; ring_nf

lemma tw_two (m : ℕ) (w : B) : tw (m + 2) w = tw m w := by
  rw [← tw_tw]; congr 1
  induction w using left_induction with
  | alg a => exact AlgHom.commutes _ a
  | add x y hx hy => rw [map_add, hx, hy]
  | mul u x hx => rw [map_mul, hx, tw_ι, neg_one_sq, one_smul]

/-- A vector moves past `w` at the price of the grade involution. -/
lemma ι_mul_comm (x : M) (w : B) : ι A x * w = tw 1 w * ι A x := by
  induction w using left_induction with
  | alg a => rw [AlgHom.commutes, Algebra.commutes]
  | add v w hv hw => rw [mul_add, map_add, add_mul, hv, hw]
  | mul u w hw =>
    rw [map_mul, tw_one_ι, mul_assoc, ← hw, ← mul_assoc, ← mul_assoc,
      eq_neg_of_add_eq_zero_left (ι_add_mul_swap x u), neg_mul, neg_mul, neg_mul]

/-- Graded commutativity. -/
lemma hom_mul_comm {n : ℕ} {v : B} (hv : v ∈ (⋀[A]^n M)) (w : B) : v * w = tw n w * v := by
  refine hom_ind (C := fun n v => ∀ w, v * w = tw n w * v) (fun a w => ?_) (fun n x y hx hy w => ?_)
    (fun n u x _ hx w => ?_) hv w
  · rw [tw_zero, Algebra.commutes]
  · rw [add_mul, mul_add, hx, hy]
  · rw [mul_assoc, hx, ← mul_assoc, ι_mul_comm, tw_tw, add_comm 1 n, mul_assoc]

/-- The degree `n - 1` part, which is `0` for `n = 0`. -/
noncomputable def low : ℕ → Submodule A B
  | 0 => ⊥
  | n + 1 => ⋀[A]^n M

lemma ι_mul_low (x : M) : ∀ {n : ℕ} {w : B}, w ∈ (low n : Submodule A B) → ι A x * w ∈ (⋀[A]^n M)
  | 0, w, hw => by rw [(Submodule.mem_bot A).1 hw, mul_zero]; exact Submodule.zero_mem _
  | n + 1, w, hw => ι_mul_mem x hw

/-- An additive condition may be checked on homogeneous elements. -/
theorem hom_cases {C : B → Prop} (add : ∀ x y, C x → C y → C (x + y))
    (hom : ∀ n, ∀ x ∈ (⋀[A]^n M), C x) (w : B) : C w :=
  DirectSum.Decomposition.inductionOn (fun i : ℕ => ⋀[A]^i M) (hom 0 0 (Submodule.zero_mem _))
    (fun m => hom _ _ m.2) add w

lemma isTDer_cl (d : Module.Dual A M) : IsTDer (tw 1) (cl d).toAddMonoidHom := by
  intro x y
  change cl d (x * y) = tw 1 x * cl d y + cl d x * y
  induction x using left_induction with
  | alg a =>
    have h : cl d (algebraMap A B a) = 0 := by
      rw [Algebra.algebraMap_eq_smul_one, map_smul, cl_one, smul_zero]
    rw [AlgHom.commutes, h, zero_mul, add_zero, ← Algebra.smul_def, map_smul, Algebra.smul_def]
  | add v w hv hw => rw [add_mul, map_add, map_add, map_add, add_mul, add_mul, hv, hw]; abel
  | mul u w hw =>
    rw [mul_assoc, cl_mul, hw, cl_mul, map_mul, tw_one_ι, sub_mul, mul_add, smul_mul_assoc]
    simp only [neg_mul, mul_assoc]; abel

lemma cl_alg (d : Module.Dual A M) (a : A) : cl d (algebraMap A B a) = 0 := by
  rw [Algebra.algebraMap_eq_smul_one, map_smul, cl_one, smul_zero]

lemma cl_ι (d : Module.Dual A M) (x : M) : cl d (ι A x) = algebraMap A B (d x) := by
  have h := cl_mul d x 1
  rwa [mul_one, cl_one, mul_zero, sub_zero, ← Algebra.algebraMap_eq_smul_one] at h

lemma cl_low (d : Module.Dual A M) {n : ℕ} {w : B} (hw : w ∈ (⋀[A]^n M)) :
    cl d w ∈ (low n : Submodule A B) := by
  refine hom_ind (C := fun n w => cl d w ∈ (low n : Submodule A B)) (fun a => ?_)
    (fun n x y hx hy => ?_) (fun n u x hx ih => ?_) hw
  · (try dsimp only); rw [cl_alg]; exact Submodule.zero_mem _
  · (try dsimp only); rw [map_add]; exact Submodule.add_mem _ hx hy
  · (try dsimp only); rw [cl_mul]
    exact Submodule.sub_mem _ (Submodule.smul_mem _ _ hx) (ι_mul_low u ih)

lemma sgn_sq (n : ℕ) : (-1 : A) ^ n * (-1) ^ n = 1 := by
  rw [← mul_pow, neg_one_mul, neg_neg, one_pow]

lemma tw_ι_mul_hom (y : M) {p : ℕ} {w : B} (hw : w ∈ (⋀[A]^p M)) :
    tw (p + 1) (ι A y) * tw 1 w + tw 1 w * ι A y = 0 := by
  rw [tw_ι, smul_mul_assoc, ι_mul_comm, tw_tw, tw_two 0, tw_zero, tw_one_hom hw, smul_mul_assoc,
    pow_succ, mul_neg_one, neg_smul, neg_add_cancel]

lemma tw_ι_mul_low (y : M) : ∀ {p : ℕ} {w : B}, w ∈ (low p : Submodule A B) →
    tw (p + 1) (ι A y) * w = w * ι A y
  | 0, w, hw => by rw [(Submodule.mem_bot A).1 hw, mul_zero, zero_mul]
  | p + 1, w, hw => by
    rw [tw_two, tw_ι, smul_mul_assoc, ι_mul_comm, tw_one_hom hw, smul_mul_assoc, smul_smul, sgn_sq,
      one_smul]

/-- A vector moves past `w` from the right. -/
lemma mul_comm_ι (w : B) (x : M) : w * ι A x = ι A x * tw 1 w := by
  rw [ι_mul_comm, tw_tw, tw_two 0, tw_zero]

lemma IsTDer.add {σ : B →ₐ[A] B} {D D' : B →+ B} (h : IsTDer σ D) (h' : IsTDer σ D') :
    IsTDer σ (D + D') := fun x y => by
  rw [AddMonoidHom.add_apply, AddMonoidHom.add_apply, AddMonoidHom.add_apply, h, h', mul_add,
    add_mul]
  abel

end Grading

/-- A Lie–Rinehart algebra: a commutative `K`-algebra `A` and a Lie ring `L` that is an `A`-module
and acts on `A` by derivations. For a manifold, `A = C^∞(M)` and `L` is the Lie algebra of vector
fields. -/
class LieRinehart (K A L : Type*) [CommRing K] [CommRing A] [Algebra K A] [LieRing L]
    [Module A L] where
  /-- The action of `L` on functions. -/
  anchor : L →ₗ[A] Derivation K A A
  anchor_lie : ∀ (x y : L) (f : A), anchor ⁅x, y⁆ f = anchor x (anchor y f) - anchor y (anchor x f)
  lie_smul : ∀ (x : L) (f : A) (y : L), ⁅x, f • y⁆ = f • ⁅x, y⁆ + anchor x f • y

section Bracket

variable (K : Type*) {A L : Type*} [CommRing K] [CommRing A] [Algebra K A] [LieRing L] [Module A L]
  [LieRinehart K A L]

local notation "B" => ExteriorAlgebra A L
local notation "ρ" => LieRinehart.anchor (K := K) (A := A) (L := L)

/-- The differential of a function, as a covector: `x ↦ x f`. -/
def dif (f : A) : Module.Dual A L where
  toFun x := ρ x f
  map_add' x y := by rw [map_add]; rfl
  map_smul' a x := by rw [map_smul]; rfl

lemma dif_apply (f : A) (x : L) : dif K f x = ρ x f := rfl

lemma dif_mul (f g : A) : dif (L := L) K (f * g) = f • dif K g + g • dif K f :=
  LinearMap.ext fun x => (ρ x).leibniz f g

lemma dif_add (f g : A) : dif (L := L) K (f + g) = dif K f + dif K g :=
  LinearMap.ext fun x => map_add (ρ x) f g

lemma cl_add (d e : Module.Dual A L) (w : B) : cl (d + e) w = cl d w + cl e w := by
  rw [cl, map_add]; rfl

lemma cl_smul (a : A) (d : Module.Dual A L) (w : B) : cl (a • d) w = a • cl d w := by
  rw [cl, map_smul]; rfl

lemma smul_lie' (x y : L) (f : A) : ⁅f • y, x⁆ = f • ⁅y, x⁆ - ρ x f • y := by
  rw [← lie_skew, LieRinehart.lie_smul (K := K), ← lie_skew x y, smul_neg]; abel

/-! ### The Lie derivative -/

/-- Data of the Lie derivative along `x`. -/
noncomputable def lieData (x : L) : TData A L where
  σ := tw 0
  δ := (algebraMap A B).toAddMonoidHom.comp (ρ x).toLinearMap.toAddMonoidHom
  D₀ := AddMonoidHom.mk' (fun y => ι A ⁅x, y⁆) fun y z => by
    change ι A ⁅x, y + z⁆ = _; rw [lie_add, map_add]
  δ_mul f g := by
    change algebraMap A B (ρ x (f * g)) = f • algebraMap A B (ρ x g) + g • algebraMap A B (ρ x f)
    rw [Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, map_mul, map_mul,
      Algebra.smul_def, Algebra.smul_def]
  D₀_smul f y := by
    change ι A ⁅x, f • y⁆ = f • ι A ⁅x, y⁆ + algebraMap A B (ρ x f) * ι A y
    rw [LieRinehart.lie_smul (K := K), map_add, map_smul, map_smul, ← Algebra.smul_def]
  comm f y := (Algebra.commutes (ρ x f) (ι A y)).symm
  sq y := ι_add_mul_swap y ⁅x, y⁆

/-- The Lie derivative along `x`. -/
noncomputable def lieD (x : L) : B →+ B :=
  AddMonoidHom.mk' (lieData K x).der (lieData K x).der_add

lemma lieD_mul (x : L) (v w : B) : lieD K x (v * w) = v * lieD K x w + lieD K x v * w :=
  (lieData K x).der_mul v w

lemma lieD_alg (x : L) (f : A) : lieD K x (algebraMap A B f) = algebraMap A B (ρ x f) :=
  (lieData K x).der_algebraMap f

lemma lieD_ι (x y : L) : lieD K x (ι A y) = ι A ⁅x, y⁆ := (lieData K x).der_ι y

lemma lieD_mem (x : L) {n : ℕ} {w : B} (hw : w ∈ (⋀[A]^n L)) : lieD K x w ∈ (⋀[A]^n L) := by
  refine hom_ind (C := fun n w => lieD K x w ∈ (⋀[A]^n L)) (fun a => ?_)
    (fun n x y hx hy => ?_) (fun n u w hw ih => ?_) hw
  · (try dsimp only); rw [lieD_alg]; exact alg_mem _
  · (try dsimp only); rw [map_add]; exact Submodule.add_mem _ hx hy
  · (try dsimp only); rw [lieD_mul, lieD_ι]
    exact Submodule.add_mem _ (ι_mul_mem u ih) (ι_mul_mem _ hw)

/-- Dependence on the vector field: `L_{f y} P = f L_y P - y ∧ (df ⌋ P)`. -/
lemma lieD_smul (f : A) (y : L) (w : B) :
    lieD K (f • y) w = f • lieD K y w - ι A y * cl (dif K f) w := by
  induction w using left_induction with
  | alg a =>
    rw [lieD_alg, lieD_alg, cl_alg, mul_zero, sub_zero, map_smul, Algebra.smul_def, ← map_mul]; rfl
  | add v w hv hw => rw [map_add, map_add, map_add, hv, hw, mul_add, smul_add]; abel
  | mul u w hw =>
    rw [lieD_mul, lieD_mul, lieD_ι, lieD_ι, hw, cl_mul, smul_lie' K, map_sub, map_smul, map_smul,
      dif_apply]
    have h : ι A u * (ι A y * cl (dif K f) w) = -(ι A y * (ι A u * cl (dif K f) w)) := by
      rw [← mul_assoc, ← mul_assoc, eq_neg_of_add_eq_zero_left (ι_add_mul_swap u y), neg_mul]
    rw [mul_sub, mul_sub, h, sub_mul, smul_add, mul_smul_comm, mul_smul_comm, smul_mul_assoc,
      smul_mul_assoc]
    abel

lemma lieD_add (x y : L) (w : B) : lieD K (x + y) w = lieD K x w + lieD K y w := by
  induction w using left_induction with
  | alg a => rw [lieD_alg, lieD_alg, lieD_alg, map_add ρ x y, Derivation.add_apply, map_add]
  | add v w hv hw => rw [map_add, map_add, map_add, hv, hw]; abel
  | mul u w hw =>
    rw [lieD_mul, lieD_mul, lieD_mul, lieD_ι, lieD_ι, lieD_ι, hw, add_lie, map_add, mul_add,
      add_mul]
    abel

/-! ### The bracket -/

/-- Data of the bracket with a homogeneous `P` of degree `p`. -/
noncomputable def brData (p : ℕ) (P : ⋀[A]^p L) : TData A L where
  σ := tw (p + 1)
  δ := AddMonoidHom.mk' (fun f => cl (dif K f) P.1) fun f g => by
    change cl (dif K (f + g)) P.1 = _; rw [dif_add, cl_add]
  D₀ := AddMonoidHom.mk' (fun y => tw 1 (lieD K y P.1)) fun y z => by
    change tw 1 (lieD K (y + z) P.1) = _; rw [lieD_add, map_add]
  δ_mul f g := by
    change cl (dif K (f * g)) P.1 = f • cl (dif K g) P.1 + g • cl (dif K f) P.1
    rw [dif_mul, cl_add, cl_smul, cl_smul]
  D₀_smul f y := by
    change tw 1 (lieD K (f • y) P.1) = f • tw 1 (lieD K y P.1) + cl (dif K f) P.1 * ι A y
    rw [lieD_smul, map_sub, map_smul, ι_mul_comm, map_mul, tw_tw, tw_one_ι, mul_neg, sub_neg_eq_add,
      show 1 + 1 = 0 + 2 from rfl, tw_two, tw_zero]
  comm f y := tw_ι_mul_low y (cl_low (dif K f) P.2)
  sq y := tw_ι_mul_hom y (lieD_mem K y P.2)

/-- The bracket with a homogeneous element. -/
noncomputable def brP (p : ℕ) (P : ⋀[A]^p L) : B →+ B :=
  AddMonoidHom.mk' (brData K p P).der (brData K p P).der_add

lemma brP_tder (p : ℕ) (P : ⋀[A]^p L) : IsTDer (tw (p + 1)) (brP K p P) := (brData K p P).der_mul

lemma brP_alg (p : ℕ) (P : ⋀[A]^p L) (f : A) :
    brP K p P (algebraMap A B f) = cl (dif K f) P.1 := (brData K p P).der_algebraMap f

lemma brP_ι (p : ℕ) (P : ⋀[A]^p L) (y : L) :
    brP K p P (ι A y) = tw 1 (lieD K y P.1) := (brData K p P).der_ι y

lemma brP_add (p : ℕ) (P Q : ⋀[A]^p L) : brP K p (P + Q) = brP K p P + brP K p Q := by
  refine tder_ext (brP_tder K p _) ((brP_tder K p P).add (brP_tder K p Q)) (fun f => ?_) fun x => ?_
  · rw [AddMonoidHom.add_apply, brP_alg, brP_alg, brP_alg, Submodule.coe_add, map_add]
  · rw [AddMonoidHom.add_apply, brP_ι, brP_ι, brP_ι, Submodule.coe_add, map_add, map_add]

/-- **The Schouten bracket** on `⋀_A L`, as a biadditive map. -/
noncomputable def br : B →+ B →+ B :=
  (DirectSum.toAddMonoid fun p => AddMonoidHom.mk' (brP K p) (brP_add K p)).comp
    (DirectSum.decomposeAddEquiv fun i : ℕ => ⋀[A]^i L).toAddMonoidHom

lemma br_hom {p : ℕ} {P : B} (hP : P ∈ (⋀[A]^p L)) : br K P = brP K p ⟨P, hP⟩ := by
  change DirectSum.toAddMonoid _ (DirectSum.decompose (fun i : ℕ => ⋀[A]^i L) P) = _
  rw [DirectSum.decompose_of_mem (fun i : ℕ => ⋀[A]^i L) hP, DirectSum.toAddMonoid_of]; rfl

lemma br_tder {p : ℕ} {P : B} (hP : P ∈ (⋀[A]^p L)) : IsTDer (tw (p + 1)) (br K P) := by
  rw [br_hom K hP]; exact brP_tder K p _

lemma br_alg (P : B) (f : A) : br K P (algebraMap A B f) = cl (dif K f) P := by
  refine hom_cases (C := fun P => br K P (algebraMap A B f) = cl (dif K f) P) (fun P Q hP hQ => ?_)
    (fun p P hP => ?_) P
  · (try dsimp only at hP hQ ⊢); rw [map_add, AddMonoidHom.add_apply, hP, hQ, map_add]
  · (try dsimp only); rw [br_hom K hP, brP_alg]

lemma br_ι (P : B) (y : L) : br K P (ι A y) = tw 1 (lieD K y P) := by
  refine hom_cases (C := fun P => br K P (ι A y) = tw 1 (lieD K y P)) (fun P Q hP hQ => ?_)
    (fun p P hP => ?_) P
  · (try dsimp only at hP hQ ⊢); rw [map_add, AddMonoidHom.add_apply, hP, hQ, map_add, map_add]
  · (try dsimp only); rw [br_hom K hP, brP_ι]

/-- `[f, Q] = df ⌋ Q`. -/
lemma alg_br (f : A) (Q : B) : br K (algebraMap A B f) Q = cl (dif K f) Q := by
  refine DFunLike.congr_fun (tder_ext (br_tder K (alg_mem (M := L) f))
    (isTDer_cl (dif K f)) (fun g => ?_) fun x => ?_) Q
  · rw [br_alg, cl_alg]; exact (cl_alg _ _).symm
  · rw [br_ι, lieD_alg, AlgHom.commutes]; exact (cl_ι (dif K f) x).symm

/-- `[x, Q] = L_x Q`. -/
lemma ι_br (x : L) (Q : B) : br K (ι A x) Q = lieD K x Q := by
  have h : IsTDer (tw 2) (lieD (A := A) K x) := fun v w => by
    rw [lieD_mul, show 2 = 0 + 2 from rfl, tw_two, tw_zero]
  refine DFunLike.congr_fun (tder_ext (br_tder K (vec_mem x)) h (fun g => ?_) fun y => ?_) Q
  · rw [br_alg, cl_ι, lieD_alg]; rfl
  · rw [br_ι, lieD_ι, lieD_ι, tw_one_ι, ← map_neg, lie_skew]

/-- The Leibniz rule in the first argument: `[y ∧ S, P] = S ∧ [y, P] - y ∧ [S, P]`. -/
lemma ι_mul_br (y : L) {s : ℕ} {S : B} (hS : S ∈ (⋀[A]^s L)) (P : B) :
    br K (ι A y * S) P = S * lieD K y P - ι A y * br K S P := by
  have h1 : IsTDer (tw s) (br K (ι A y * S)) := fun v w => by
    rw [br_tder K (ι_mul_mem y hS), tw_two]
  have h2 : IsTDer (tw s) ((AddMonoidHom.mulLeft S).comp (lieD K y) -
      (AddMonoidHom.mulLeft (ι A y)).comp (br K S)) := fun v w => by
    change S * lieD K y (v * w) - ι A y * br K S (v * w) =
      tw s v * (S * lieD K y w - ι A y * br K S w) + (S * lieD K y v - ι A y * br K S v) * w
    rw [lieD_mul, br_tder K hS, mul_add, mul_add, ← mul_assoc S v, hom_mul_comm hS v,
      ← mul_assoc (ι A y) (tw (s + 1) v), ι_mul_comm y (tw (s + 1) v), tw_tw,
      show 1 + (s + 1) = s + 2 by ring, tw_two]
    simp only [mul_sub, sub_mul, mul_assoc]; abel
  refine DFunLike.congr_fun (tder_ext h1 h2 (fun f => ?_) fun z => ?_) P
  · change _ = S * lieD K y (algebraMap A B f) - ι A y * br K S (algebraMap A B f)
    rw [br_alg, br_alg, lieD_alg, cl_mul, dif_apply, ← Algebra.commutes, Algebra.smul_def]
  · change _ = S * lieD K y (ι A z) - ι A y * br K S (ι A z)
    rw [br_ι, br_ι, lieD_mul, lieD_ι, lieD_ι, map_add, map_mul, map_mul, tw_one_ι, tw_one_ι,
      ← lie_skew y z, map_neg, mul_neg, mul_comm_ι, neg_mul, neg_mul]
    abel

/-- A sign comes out of the first argument. -/
lemma br_smul_neg_one (n : ℕ) (P Q : B) : br K ((-1 : A) ^ n • P) Q = (-1 : A) ^ n • br K P Q := by
  rcases neg_one_pow_eq_or A n with h | h <;> rw [h] <;> simp

/-- Anti-symmetry, for homogeneous `P` and any `Q`. -/
lemma br_comm {p : ℕ} {P : B} (hP : P ∈ (⋀[A]^p L)) (Q : B) : br K P Q = br K (tw p Q) P := by
  refine hom_cases (C := fun Q => br K P Q = br K (tw p Q) P) (fun Q R hQ hR => ?_)
    (fun q Q hQ => ?_) Q
  · (try dsimp only at hQ hR ⊢); rw [map_add, hQ, hR, map_add, map_add, AddMonoidHom.add_apply]
  refine hom_ind (C := fun _ Q => br K P Q = br K (tw p Q) P) (fun f => ?_) (fun _ Q R hQ hR => ?_)
    (fun q u S hS ih => ?_) hQ
  · (try dsimp only); rw [AlgHom.commutes, br_alg, alg_br]
  · (try dsimp only at hQ hR ⊢); rw [map_add, hQ, hR, map_add, map_add, AddMonoidHom.add_apply]
  · (try dsimp only at ih ⊢)
    have hS' : tw p S ∈ (⋀[A]^q L) := by rw [tw_hom p hS]; exact Submodule.smul_mem _ _ hS
    have hL := lieD_mem K u hP
    rw [br_tder K hP, ih, map_mul, tw_ι, tw_ι, smul_mul_assoc, smul_mul_assoc, br_smul_neg_one,
      ι_mul_br K u hS', br_ι, tw_one_hom hL, ← hom_mul_comm hL S, pow_succ, smul_sub,
      smul_mul_assoc, mul_neg_one, neg_smul]
    abel

/-- The bracket has degree `-1`. -/
theorem br_mem {p q : ℕ} {P Q : B} (hP : P ∈ (⋀[A]^p L)) (hQ : Q ∈ (⋀[A]^q L)) :
    br K P Q ∈ (low (p + q) : Submodule A B) := by
  refine hom_ind (C := fun q Q => br K P Q ∈ (low (p + q) : Submodule A B)) (fun f => ?_)
    (fun _ Q R hQ hR => ?_) (fun q u S hS ih => ?_) hQ
  · (try dsimp only); rw [br_alg]; exact cl_low _ hP
  · (try dsimp only); rw [map_add]; exact Submodule.add_mem _ hQ hR
  · (try dsimp only)
    rw [br_tder K hP, br_ι, tw_ι, smul_mul_assoc, tw_one_hom (lieD_mem K u hP), smul_mul_assoc]
    exact Submodule.add_mem _ (Submodule.smul_mem _ _ (ι_mul_low u ih))
      (Submodule.smul_mem _ _ (mem_mul (lieD_mem K u hP) hS))

/-- **Anti-symmetry.** -/
theorem br_symm {p q : ℕ} {P Q : B} (hP : P ∈ (⋀[A]^p L)) (hQ : Q ∈ (⋀[A]^q L)) :
    br K P Q = (-1 : A) ^ (p * q) • br K Q P := by
  rw [br_comm K hP, tw_hom p hQ, br_smul_neg_one]

/-- **Leibniz rule.** -/
theorem br_leibniz {p q : ℕ} {P Q : B} (hP : P ∈ (⋀[A]^p L)) (hQ : Q ∈ (⋀[A]^q L)) (R : B) :
    br K P (Q * R) = br K P Q * R + (-1 : A) ^ (p * q + q) • (Q * br K P R) := by
  rw [br_tder K hP, tw_hom _ hQ, smul_mul_assoc, add_comm, add_mul, one_mul]

/-! ### The Jacobi identity -/

lemma br_sign_smul (n : ℕ) (P Q : B) : br K P ((-1 : A) ^ n • Q) = (-1 : A) ^ n • br K P Q := by
  rcases neg_one_pow_eq_or A n with h | h <;> rw [h] <;> simp

lemma low_tder {n : ℕ} {X : B} (hX : X ∈ (low n : Submodule A B)) : IsTDer (tw n) (br K X) := by
  match n, hX with
  | 0, hX => rw [(Submodule.mem_bot A).1 hX, map_zero]; intro x y; simp
  | n + 1, hX => exact br_tder K hX

lemma low_symm {n r : ℕ} {X R : B} (hX : X ∈ (low n : Submodule A B)) (hR : R ∈ (⋀[A]^r L)) :
    br K X R = (-1 : A) ^ ((n + 1) * r) • br K R X := by
  match n, hX with
  | 0, hX => rw [(Submodule.mem_bot A).1 hX, map_zero, map_zero, smul_zero]; rfl
  | n + 1, hX =>
    rw [br_symm K hX hR, show (n + 1 + 1) * r = n * r + 2 * r by ring, pow_add, pow_mul _ 2,
      neg_one_sq, one_pow, mul_one]

lemma tw_low (m : ℕ) {n : ℕ} {X : B} (hX : X ∈ (low n : Submodule A B)) :
    tw m X = (-1 : A) ^ (m * (n + 1)) • X := by
  match n, hX with
  | 0, hX => rw [(Submodule.mem_bot A).1 hX, map_zero, smul_zero]
  | n + 1, hX =>
    rw [tw_hom m hX, show m * (n + 1 + 1) = m * n + 2 * m by ring, pow_add, pow_mul _ 2,
      neg_one_sq, one_pow, mul_one]

/-- The bracket with `Q ∈ ⋀^q` changes the degree by `q + 1` modulo `2`. -/
lemma tw_br (m : ℕ) {q : ℕ} {Q : B} (hQ : Q ∈ (⋀[A]^q L)) (x : B) :
    tw m (br K Q x) = (-1 : A) ^ (m * (q + 1)) • br K Q (tw m x) := by
  refine hom_cases (C := fun x => tw m (br K Q x) = (-1 : A) ^ (m * (q + 1)) • br K Q (tw m x))
    (fun x y hx hy => ?_) (fun n x hx => ?_) x
  · (try dsimp only at hx hy ⊢); rw [map_add, map_add, hx, hy, map_add, map_add, smul_add]
  · (try dsimp only)
    rw [tw_low m (br_mem K hQ hx), tw_hom m hx, br_sign_smul, smul_smul, ← pow_add]
    congr 2; ring

/-- The graded commutator of two brackets is a twisted derivation. -/
lemma comm_tder {p q : ℕ} {P Q : B} (hP : P ∈ (⋀[A]^p L)) (hQ : Q ∈ (⋀[A]^q L)) (x y : B) :
    br K P (br K Q (x * y)) - (-1 : A) ^ ((p + 1) * (q + 1)) • br K Q (br K P (x * y)) =
      tw (p + q) x * (br K P (br K Q y) - (-1 : A) ^ ((p + 1) * (q + 1)) • br K Q (br K P y)) +
      (br K P (br K Q x) - (-1 : A) ^ ((p + 1) * (q + 1)) • br K Q (br K P x)) * y := by
  have h1 := tw_br K (p + 1) hQ x
  have h2 := tw_br K (q + 1) hP x
  rw [mul_comm (q + 1)] at h2
  rw [br_tder K hQ, br_tder K hP x, map_add, map_add, br_tder K hP, br_tder K hP, br_tder K hQ,
    br_tder K hQ, h1, h2, tw_tw, tw_tw, show p + 1 + (q + 1) = p + q + 2 by ring,
    show q + 1 + (p + 1) = p + q + 2 by ring, tw_two]
  rcases neg_one_pow_eq_or A ((p + 1) * (q + 1)) with h | h <;> rw [h] <;>
  · simp only [one_smul, neg_smul, mul_sub, sub_mul, neg_mul, mul_neg]
    abel

/-- The Jacobi identity in derivation form. -/
def Jac (p q : ℕ) (P Q R : B) : Prop :=
  br K P (br K Q R) = (-1 : A) ^ (p + 1) • br K (br K P Q) R +
    (-1 : A) ^ ((p + 1) * (q + 1)) • br K Q (br K P R)

/-- **Reduction to generators.** The Jacobi identity for `P`, `Q` and all `R` follows from the
cases where `R` is a function or a vector. -/
lemma jac_of_gen {p q : ℕ} {P Q : B} (hP : P ∈ (⋀[A]^p L)) (hQ : Q ∈ (⋀[A]^q L))
    (hf : ∀ f, Jac K p q P Q (algebraMap A B f)) (hx : ∀ x, Jac K p q P Q (ι A x)) (R : B) :
    Jac K p q P Q R := by
  have hPQ := low_tder K (br_mem K hP hQ)
  have hm := fun u S => comm_tder K hP hQ (ι A u) S
  simp only [Jac, ← sub_eq_iff_eq_add] at hf hx ⊢
  induction R using left_induction with
  | alg f => exact hf f
  | add x y hx hy =>
    simp only [map_add, smul_add] at hx hy ⊢
    rw [← hx, ← hy]; abel
  | mul u S hS => rw [hm, hS, hx, hPQ, smul_add, mul_smul_comm, smul_mul_assoc]

/-- Expand all signs in `(-1)^p`, `(-1)^q`, `(-1)^r`. -/
local macro "split_signs" l:(Lean.Parser.Tactic.location)? : tactic =>
  `(tactic| simp only [mul_add, add_mul, pow_add, pow_mul, mul_one, one_mul, pow_one, one_pow,
    one_smul, smul_add, smul_smul, neg_mul, mul_neg, neg_neg, neg_smul, smul_neg] $[$l]?)

/-- Exchange of the last two arguments. -/
lemma Jac.swap {p q r : ℕ} {P Q R : B} (hP : P ∈ (⋀[A]^p L)) (hQ : Q ∈ (⋀[A]^q L))
    (hR : R ∈ (⋀[A]^r L)) (h : Jac K p r P R Q) : Jac K p q P Q R := by
  unfold Jac at h ⊢
  rw [br_symm K hR hQ, br_sign_smul, low_symm K (br_mem K hP hR) hQ,
    ← one_smul A (br K R (br K P Q)), ← sgn_sq (A := A) ((p + q + 1) * r), mul_smul,
    ← low_symm K (br_mem K hP hQ) hR] at h
  rcases neg_one_pow_eq_or A p with hp | hp <;> rcases neg_one_pow_eq_or A q with hq | hq <;>
  rcases neg_one_pow_eq_or A r with hr | hr <;>
  · simp only [mul_add, add_mul, pow_add, pow_mul, zero_mul, mul_zero, one_mul, mul_one,
      pow_zero, pow_one, one_smul, smul_add, smul_smul, neg_mul, mul_neg, neg_neg, neg_smul,
      smul_neg, one_pow, add_zero, zero_add] at h ⊢
    simp only [hp, hq, hr, one_pow, one_smul, neg_smul, mul_one, mul_neg, neg_neg] at h ⊢
    first
    | linear_combination (norm := module) (1 : A) • h
    | linear_combination (norm := module) (-1 : A) • h

/-- Rotation of the three arguments. -/
lemma Jac.rotate {p q r : ℕ} {P Q R : B} (hP : P ∈ (⋀[A]^p L)) (hQ : Q ∈ (⋀[A]^q L))
    (hR : R ∈ (⋀[A]^r L)) (h : Jac K r p R P Q) : Jac K p q P Q R := by
  unfold Jac at h ⊢
  rw [br_symm K hR hP, br_smul_neg_one, br_symm K hR hQ, br_sign_smul,
    low_symm K (br_mem K hP hR) hQ,
    ← one_smul A (br K R (br K P Q)), ← sgn_sq (A := A) ((p + q + 1) * r), mul_smul,
    ← low_symm K (br_mem K hP hQ) hR] at h
  rcases neg_one_pow_eq_or A p with hp | hp <;> rcases neg_one_pow_eq_or A q with hq | hq <;>
  rcases neg_one_pow_eq_or A r with hr | hr <;>
  · simp only [mul_add, add_mul, pow_add, pow_mul, zero_mul, mul_zero, one_mul, mul_one,
      pow_zero, pow_one, one_smul, smul_add, smul_smul, neg_mul, mul_neg, neg_neg, neg_smul,
      smul_neg, one_pow, add_zero, zero_add] at h ⊢
    simp only [hp, hq, hr, one_pow, one_smul, neg_smul, mul_one, mul_neg, neg_neg] at h ⊢
    first
    | linear_combination (norm := module) (1 : A) • h
    | linear_combination (norm := module) (-1 : A) • h

/-- Functions, in degree `0`, and vectors, in degree `1`. -/
def Gen (d : ℕ) (w : B) : Prop := (d = 0 ∧ ∃ f, w = algebraMap A B f) ∨ (d = 1 ∧ ∃ x, w = ι A x)

lemma Gen.mem {d : ℕ} {w : B} (h : Gen d w) : w ∈ (⋀[A]^d L) := by
  rcases h with ⟨rfl, f, rfl⟩ | ⟨rfl, x, rfl⟩
  exacts [alg_mem (M := L) f, vec_mem x]

lemma jac_gen_gen {p q : ℕ} {P Q : B} (hP : Gen p P) (hQ : Gen q Q) (R : B) :
    Jac K p q P Q R := by
  have h1 : ∀ x f, br K (ι A x) (algebraMap A B f) = algebraMap A B (ρ x f) := fun x f => by
    rw [ι_br, lieD_alg]
  have h2 : ∀ x f, br K (algebraMap A B f) (ι A x) = algebraMap A B (ρ x f) := fun x f => by
    rw [alg_br, cl_ι, dif_apply]
  have h3 : ∀ f g, br K (algebraMap A B f) (algebraMap A B g) = 0 := fun f g => by
    rw [alg_br, cl_alg]
  have h4 : ∀ x y : L, br K (ι A x) (ι A y) = ι A ⁅x, y⁆ := fun x y => by rw [ι_br, lieD_ι]
  refine jac_of_gen K hP.mem hQ.mem (fun f => ?_) (fun z => ?_) R <;>
  rcases hP with ⟨rfl, g, rfl⟩ | ⟨rfl, x, rfl⟩ <;> rcases hQ with ⟨rfl, k, rfl⟩ | ⟨rfl, y, rfl⟩ <;>
  simp [Jac, h1, h2, h3, h4, LieRinehart.anchor_lie, pow_succ]
  abel

lemma jac_gen {p q : ℕ} {P Q : B} (hP : Gen p P) (hQ : Q ∈ (⋀[A]^q L)) (R : B) :
    Jac K p q P Q R :=
  jac_of_gen K hP.mem hQ
    (fun f => (jac_gen_gen K hP (Or.inl ⟨rfl, f, rfl⟩) Q).swap K hP.mem hQ (alg_mem (M := L) f))
    (fun x => (jac_gen_gen K hP (Or.inr ⟨rfl, x, rfl⟩) Q).swap K hP.mem hQ (vec_mem x)) R

/-- **The Jacobi identity in derivation form.** -/
theorem jac {p q : ℕ} {P Q : B} (hP : P ∈ (⋀[A]^p L)) (hQ : Q ∈ (⋀[A]^q L)) (R : B) :
    Jac K p q P Q R :=
  jac_of_gen K hP hQ
    (fun f => (jac_gen K (Or.inl ⟨rfl, f, rfl⟩) hP Q).rotate K hP hQ (alg_mem (M := L) f))
    (fun x => (jac_gen K (Or.inr ⟨rfl, x, rfl⟩) hP Q).rotate K hP hQ (vec_mem x)) R

/-- **Jacobi identity** [fothleitner2003, Prop. 3.2 (3)], with `r + 1` in place of `r - 1`. -/
theorem br_jacobi {p q r : ℕ} {P Q R : B} (hP : P ∈ (⋀[A]^p L)) (hQ : Q ∈ (⋀[A]^q L))
    (hR : R ∈ (⋀[A]^r L)) :
    (-1 : A) ^ (p * (r + 1)) • br K P (br K Q R) + (-1 : A) ^ (q * (p + 1)) • br K Q (br K R P) +
      (-1 : A) ^ (r * (q + 1)) • br K R (br K P Q) = 0 := by
  have h := jac K hP hQ R
  unfold Jac at h
  rw [h, br_symm K hR hP, br_sign_smul, low_symm K (br_mem K hP hQ) hR]
  rcases neg_one_pow_eq_or A p with hp | hp <;> rcases neg_one_pow_eq_or A q with hq | hq <;>
  rcases neg_one_pow_eq_or A r with hr | hr <;>
  · split_signs
    simp only [hp, hq, hr, one_pow, one_smul, neg_smul, mul_one, mul_neg, neg_neg]
    module

/-! ### Proposition 3.2 -/

section Main

variable [Module K L] [IsScalarTower K A L]

lemma br_smul_right (k : K) (P Q : B) : br K P (k • Q) = k • br K P Q := by
  have hk : dif (L := L) K (algebraMap K A k) = 0 :=
    LinearMap.ext fun x => (ρ x).map_algebraMap k
  have hs : ∀ w : B, k • w = algebraMap A B (algebraMap K A k) * w := fun w => by
    rw [← Algebra.smul_def, algebraMap_smul]
  refine hom_cases (C := fun P => br K P (k • Q) = k • br K P Q) (fun P P' hP hP' => ?_)
    (fun p P hP => ?_) P
  · (try dsimp only at hP hP' ⊢)
    rw [map_add, AddMonoidHom.add_apply, AddMonoidHom.add_apply, hP, hP', smul_add]
  · (try dsimp only)
    rw [hs, br_tder K hP, AlgHom.commutes, br_alg, hk, hs, cl, map_zero, LinearMap.zero_apply,
      zero_mul, add_zero]

lemma br_smul_left (k : K) (P Q : B) : br K (k • P) Q = k • br K P Q := by
  refine hom_cases (C := fun P => br K (k • P) Q = k • br K P Q) (fun P P' hP hP' => ?_)
    (fun p P hP => ?_) P
  · (try dsimp only at hP hP' ⊢)
    rw [smul_add, map_add, map_add, AddMonoidHom.add_apply, AddMonoidHom.add_apply, hP, hP',
      smul_add]
  · have hP' : k • P ∈ (⋀[A]^p L) := by
      rw [← algebraMap_smul A k P]; exact Submodule.smul_mem _ _ hP
    (try dsimp only)
    rw [br_comm K hP, br_comm K hP', br_smul_right]

/-- **The Schouten bracket** of a Lie–Rinehart algebra, as a `K`-bilinear map. -/
noncomputable def schoutenLR : B →ₗ[K] B →ₗ[K] B :=
  LinearMap.mk₂ K (fun P Q => br K P Q) (fun P P' => DFunLike.congr_fun (map_add (br K) P P'))
    (br_smul_left K) (fun P => map_add (br K P)) (fun k P Q => br_smul_right K k P Q)

/-- The conditions of [fothleitner2003, Prop. 3.2] on a bracket on `⋀_A L`: it extends the Lie
bracket of `L`, has degree `-1`, is anti-symmetric and satisfies the Leibniz rule. -/
structure IsSchoutenBracket (S : B →ₗ[K] B →ₗ[K] B) : Prop where
  lie : ∀ x y : L, S (ι A x) (ι A y) = ι A ⁅x, y⁆
  degree : ∀ (p q : ℕ) (P Q : B), P ∈ (⋀[A]^p L) → Q ∈ (⋀[A]^q L) →
    S P Q ∈ (low (p + q) : Submodule A B)
  symm : ∀ (p q : ℕ) (P Q : B), P ∈ (⋀[A]^p L) → Q ∈ (⋀[A]^q L) →
    S P Q = (-1 : A) ^ (p * q) • S Q P
  leibniz : ∀ (p q : ℕ) (P Q R : B), P ∈ (⋀[A]^p L) → Q ∈ (⋀[A]^q L) →
    S P (Q * R) = S P Q * R + (-1 : A) ^ (p * q + q) • (Q * S P R)

/-- The bracket of a vector field with a function is the derivative of the function. -/
def ExtendsAnchor (S : B →ₗ[K] B →ₗ[K] B) : Prop :=
  ∀ (x : L) (f : A), S (ι A x) (algebraMap A B f) = algebraMap A B (ρ x f)

theorem schoutenLR_isSchoutenBracket : IsSchoutenBracket K (schoutenLR (A := A) (L := L) K) where
  lie x y := (ι_br K x _).trans (lieD_ι K x y)
  degree _ _ _ _ hP hQ := br_mem K hP hQ
  symm _ _ _ _ hP hQ := br_symm K hP hQ
  leibniz _ _ _ _ R hP hQ := br_leibniz K hP hQ R

theorem schoutenLR_extendsAnchor : ExtendsAnchor K (schoutenLR (A := A) (L := L) K) :=
  fun x f => (ι_br K x _).trans (lieD_alg K x f)

variable {K}

/-- If `A` acts faithfully on `L`, the Leibniz rule and the bracket of vector fields determine the
bracket of a vector field with a function. -/
theorem IsSchoutenBracket.extendsAnchor {S : B →ₗ[K] B →ₗ[K] B} (h : IsSchoutenBracket K S)
    (hL : ∀ a : A, (∀ x : L, a • x = 0) → a = 0) : ExtendsAnchor K S := by
  intro x f
  obtain ⟨c, hc⟩ := mem_zero.1 (h.degree 1 0 _ _ (vec_mem x) (alg_mem f))
  rw [← hc]
  refine congrArg _ (sub_eq_zero.1 (hL _ fun y => ?_))
  have h1 := h.leibniz 1 0 _ _ (ι A y) (vec_mem x) (alg_mem f)
  rw [← hc, h.lie, ← Algebra.smul_def, ← map_smul, h.lie, LieRinehart.lie_smul (K := K),
    ← Algebra.smul_def, ← Algebra.smul_def, mul_zero, pow_zero, one_smul, ← map_smul, ← map_smul,
    ← map_add] at h1
  have h2 := (ι_inj A _ _).1 h1
  rw [sub_smul, sub_eq_zero]
  rw [add_comm] at h2
  exact (add_right_cancel h2).symm

/-- **Uniqueness.** -/
theorem IsSchoutenBracket.unique {S S' : B →ₗ[K] B →ₗ[K] B} (h : IsSchoutenBracket K S)
    (h' : IsSchoutenBracket K S') (ha : ExtendsAnchor K S) (ha' : ExtendsAnchor K S') : S = S' := by
  have step : ∀ {p : ℕ} {P : B}, P ∈ (⋀[A]^p L) →
      (∀ f, S P (algebraMap A B f) = S' P (algebraMap A B f)) →
      (∀ x, S P (ι A x) = S' P (ι A x)) → ∀ Q, S P Q = S' P Q := by
    intro p P hP hf hx Q
    induction Q using left_induction with
    | alg f => exact hf f
    | add x y hx hy => rw [map_add, map_add, hx, hy]
    | mul u R hR =>
      rw [h.leibniz p 1 _ _ _ hP (vec_mem u), h'.leibniz p 1 _ _ _ hP (vec_mem u), hx, hR]
  have hsymm : ∀ {T : B →ₗ[K] B →ₗ[K] B}, IsSchoutenBracket K T → ∀ {p : ℕ} {P : B},
      P ∈ (⋀[A]^p L) → ∀ f, T P (algebraMap A B f) = T (algebraMap A B f) P := by
    intro T hT p P hP f
    rw [hT.symm p 0 _ _ hP (alg_mem f), mul_zero, pow_zero, one_smul]
  have fn : ∀ f Q, S (algebraMap A B f) Q = S' (algebraMap A B f) Q := fun f => by
    refine step (alg_mem f) (fun g => ?_) fun x => ?_
    · exact ((Submodule.mem_bot A).1 (h.degree 0 0 _ _ (alg_mem f) (alg_mem g))).trans
        ((Submodule.mem_bot A).1 (h'.degree 0 0 _ _ (alg_mem f) (alg_mem g))).symm
    · rw [← hsymm h (vec_mem x), ← hsymm h' (vec_mem x), ha, ha']
  have vec : ∀ x Q, S (ι A x) Q = S' (ι A x) Q := fun x =>
    step (vec_mem x) (fun f => by rw [ha, ha']) fun y => by rw [h.lie, h'.lie]
  refine LinearMap.ext fun P => LinearMap.ext fun Q => ?_
  refine hom_cases (C := fun P => S P Q = S' P Q) (fun P P' hP hP' => ?_) (fun p P hP => ?_) P
  · (try dsimp only at hP hP' ⊢)
    rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, hP, hP']
  · refine step hP (fun f => ?_) (fun x => ?_) Q
    · rw [hsymm h hP, hsymm h' hP, fn]
    · rw [h.symm p 1 _ _ hP (vec_mem x), h'.symm p 1 _ _ hP (vec_mem x), vec]

variable (K A L)

/-- **Proposition 3.2 of [fothleitner2003] for a Lie–Rinehart algebra** `(A, L)` over `K`. There is
exactly one `K`-bilinear bracket on `⋀_A L` that extends the Lie bracket of `L` and the action of
`L` on `A`, has degree `-1`, is anti-symmetric and satisfies the Leibniz rule. It satisfies the
Jacobi identity. If `A` acts faithfully on `L`, the action of `L` on `A` need not be prescribed. -/
theorem schouten_bracket :
    ∃ S : B →ₗ[K] B →ₗ[K] B, IsSchoutenBracket K S ∧ ExtendsAnchor K S ∧
      (∀ (p q r : ℕ) (P Q R : B), P ∈ (⋀[A]^p L) → Q ∈ (⋀[A]^q L) → R ∈ (⋀[A]^r L) →
        (-1 : A) ^ (p * (r + 1)) • S P (S Q R) + (-1 : A) ^ (q * (p + 1)) • S Q (S R P) +
          (-1 : A) ^ (r * (q + 1)) • S R (S P Q) = 0) ∧
      (∀ S', IsSchoutenBracket K S' → ExtendsAnchor K S' → S' = S) ∧
      ((∀ a : A, (∀ x : L, a • x = 0) → a = 0) → ∀ S', IsSchoutenBracket K S' → S' = S) :=
  have h := schoutenLR_isSchoutenBracket (A := A) (L := L) K
  have ha := schoutenLR_extendsAnchor (A := A) (L := L) K
  ⟨schoutenLR K, h, ha, fun _ _ _ _ _ _ hP hQ hR => br_jacobi K hP hQ hR,
    fun _ h' ha' => h'.unique h ha' ha, fun hL _ h' => h'.unique h (h'.extendsAnchor hL) ha⟩

end Main

end Bracket

/-! ### Examples -/

/-- The derivations of a commutative algebra, for example the vector fields on a manifold as the
derivations of its algebra of smooth functions. -/
instance derivationLieRinehart (K A : Type*) [CommRing K] [CommRing A] [Algebra K A] :
    LieRinehart K A (Derivation K A A) where
  anchor := LinearMap.id
  anchor_lie x y f := Derivation.commutator_apply (D1 := x) (D2 := y) f
  lie_smul x f y := Derivation.ext fun g => by
    simp [Derivation.commutator_apply]; ring

/-- A Lie algebra over `K`, acting by zero on `A = K`: left-invariant multivector fields. -/
def lieAlgebraLieRinehart (K L : Type*) [CommRing K] [LieRing L] [LieAlgebra K L] :
    LieRinehart K K L where
  anchor := 0
  anchor_lie x y f := by simp
  lie_smul x f y := by simp

/-- On the exterior algebra of a Lie algebra with a finite basis this is the bracket of
`SchoutenLie`. -/
theorem schoutenLR_eq_schouten {K L β : Type*} [CommRing K] [LieRing L] [LieAlgebra K L] [Fintype β]
    (b : Module.Basis β K L) :
    letI := lieAlgebraLieRinehart K L
    schoutenLR (A := K) (L := L) K = schouten b :=
  letI := lieAlgebraLieRinehart K L
  have h := schoutenLR_isSchoutenBracket (A := K) (L := L) K
  IsSchouten.unique ⟨h.lie, h.symm, h.leibniz⟩
    ⟨schouten_ι b, fun _ _ _ _ => symm_hom b, fun _ _ _ _ R hP hQ => leibniz_hom b hP hQ R⟩

end FothLeitner2003.Multivector

import MathlibExt.AnnularSkein.Closure
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# The skein module of the solid torus: the twist and the Hopf pairing

The Kauffman bracket skein module of `S¹ × D²` is `K[z]`, with the basis `e_0 = 1`, `e_1 = z`,
`e_{n+2} = z e_{n+1} - e_n`. The literature recalls two facts about it, and this file proves both
from the Temperley–Lieb diagrams:

* `twist_closure`: a full twist of the solid torus is the linear map `t` with
  `t(e_n) = (-1)^n A^{n² + 2n} e_n`.
* `hopf_closure`: cabling the Hopf link gives the bilinear form with `⟨f, e_n⟩ = f(λ_n) ⟨e_n⟩`,
  `λ_n = -A^{2n+2} - A^{-2n-2}`.

Hypothesis: the quantum integers are units, so that the Jones–Wenzl idempotents exist.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, §1, eqs. (2)–(4)
-/

set_option autoImplicit false

namespace MathlibExt.AnnularSkein

open RTL.JW Polynomial

variable {K T : Type*} [CommRing K] [Ring T] [Algebra K T] {A B : K} {e : ℕ → T}

/-! ### Eigenvalues on the Jones–Wenzl idempotents -/

/-- The eigenvalue `μ_n = (-1)^n A^{n² + 2n}` of the twist. -/
def twistVal (A : K) (n : ℕ) : K := (-1) ^ n * A ^ (n ^ 2 + 2 * n)

/-- `λ_n = -A^{2n+2} - A^{-2n-2}`. -/
def circleVal (A B : K) (n : ℕ) : K := -(A ^ (2 * n + 2) + B ^ (2 * n + 2))

section Eigen

variable (h : TLRel A B e) (hA : A * B = 1) (hΔ : ∀ j, IsUnit (Δ (loopVal A B) j))
include h hΔ

theorem cross_jonesWenzl {n i : ℕ} (h1 : 1 ≤ i) (h2 : i < n) :
    cross A B e i * p (loopVal A B) e n = A • p (loopVal A B) e n := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have := ((jw (h m) (fun j _ => hΔ j)).1 m le_rfl).kill i h1 (by omega)
  rw [cross, add_mul, smul_mul_assoc, smul_mul_assoc, this.1, one_mul, smul_zero, add_zero]

theorem loopStrand_jonesWenzl {n : ℕ} : ∀ m, m + 1 ≤ n →
    loopStrand A B e (m + 1) * p (loopVal A B) e n = A ^ (2 * m) • p (loopVal A B) e n
  | 0, _ => by simp [loopStrand]
  | m + 1, hm => by
    have h1 := cross_jonesWenzl h hΔ (n := n) (i := m + 1) (by omega) (by omega)
    rw [show loopStrand A B e (m + 1 + 1) = cross A B e (m + 1) * loopStrand A B e (m + 1) *
      cross A B e (m + 1) from rfl, mul_assoc, h1, mul_smul_comm, mul_assoc,
      loopStrand_jonesWenzl m (by omega), mul_smul_comm, h1, smul_smul, smul_smul]
    congr 1; ring

include hA

theorem meridian_jonesWenzl {n : ℕ} : ∀ m, m ≤ n →
    meridian A B e m * p (loopVal A B) e n = circleVal A B m • p (loopVal A B) e n
  | 0, _ => by simp [meridian, circleVal, loopVal]
  | m + 1, hm => by
    rw [meridian, add_mul, smul_mul_assoc, smul_mul_assoc, loopStrand_jonesWenzl h hΔ m hm,
      meridian_jonesWenzl m (by omega), smul_smul, smul_smul, ← add_smul]
    congr 1
    unfold circleVal
    linear_combination (-A ^ (2 * m) * (A * B + 1)) * hA

omit hA in
theorem fullTwist_jonesWenzl {n : ℕ} : ∀ m, m ≤ n →
    fullTwist A B e m * p (loopVal A B) e n = twistVal A m • p (loopVal A B) e n
  | 0, _ => by simp [fullTwist, twistVal]
  | m + 1, hm => by
    rw [fullTwist, smul_mul_assoc, mul_assoc, loopStrand_jonesWenzl h hΔ m hm, mul_smul_comm,
      fullTwist_jonesWenzl m (by omega), smul_smul, smul_smul]
    congr 1
    unfold twistVal
    ring

end Eigen

/-! ### The skein module `K[z]` of the solid torus -/

/-- The eigenbasis `e_0 = 1`, `e_1 = z`, `e_{n+2} = z e_{n+1} - e_n` of `K[z]`. -/
noncomputable def eigen (K : Type*) [CommRing K] (n : ℕ) : K[X] := Δ (X : K[X]) n

/-- The basis vector `n - 1`, which is `0` for `n = 0`. -/
noncomputable def below (K : Type*) [CommRing K] : ℕ → (ℕ →₀ K)
  | 0 => 0
  | m + 1 => Finsupp.single m 1

/-- Multiplication by `z` in the coordinates of the eigenbasis: `e_n ↦ e_{n+1} + e_{n-1}`. -/
noncomputable def shift (K : Type*) [CommRing K] : (ℕ →₀ K) →ₗ[K] (ℕ →₀ K) :=
  Finsupp.linearCombination K fun n =>
    Finsupp.single (n + 1) 1 + below K n

/-- The coordinates of a polynomial in the eigenbasis. -/
noncomputable def coords (K : Type*) [CommRing K] : K[X] →ₗ[K] (ℕ →₀ K) :=
  (LinearMap.applyₗ (Finsupp.single 0 (1 : K))).comp (aeval (shift K)).toLinearMap

theorem coords_eigen : ∀ n, coords K (eigen K n) = Finsupp.single n 1
  | 0 => by simp [coords, eigen, Δ]
  | 1 => by simp [coords, eigen, Δ, shift, below]
  | n + 2 => by
    have hX : ∀ f : K[X], coords K (X * f) = shift K (coords K f) := by
      intro f; simp [coords]
    rw [show eigen K (n + 2) = X * eigen K (n + 1) - eigen K n from rfl, map_sub, hX,
      coords_eigen (n + 1), coords_eigen n]
    simp [shift, below]

/-- The linear map on `K[z]` with the values `v n` on the eigenbasis. -/
noncomputable def onEigen {W : Type*} [AddCommGroup W] [Module K W] (v : ℕ → W) : K[X] →ₗ[K] W :=
  (Finsupp.linearCombination K v).comp (coords K)

theorem onEigen_eigen {W : Type*} [AddCommGroup W] [Module K W] (v : ℕ → W) (n : ℕ) :
    onEigen v (eigen K n) = v n := by
  simp [onEigen, coords_eigen]

theorem eigen_span (f : K[X]) : f ∈ Submodule.span K (Set.range (eigen K)) := by
  have hX : ∀ g ∈ Submodule.span K (Set.range (eigen K)),
      X * g ∈ Submodule.span K (Set.range (eigen K)) := by
    intro g hg
    induction hg using Submodule.span_induction with
    | mem g hg =>
      obtain ⟨n, rfl⟩ := hg
      match n with
      | 0 => exact Submodule.subset_span ⟨1, by simp [eigen, Δ]⟩
      | n + 1 =>
        have : X * eigen K (n + 1) = eigen K (n + 2) + eigen K n := by
          rw [show eigen K (n + 2) = X * eigen K (n + 1) - eigen K n from rfl]; ring
        rw [this]
        exact add_mem (Submodule.subset_span ⟨_, rfl⟩) (Submodule.subset_span ⟨_, rfl⟩)
    | zero => simp
    | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
    | smul r a _ ha => rw [mul_smul_comm]; exact Submodule.smul_mem _ r ha
  induction f using Polynomial.induction_on' with
  | add p q hp hq => exact add_mem hp hq
  | monomial n a =>
    rw [← smul_X_eq_monomial]
    refine Submodule.smul_mem _ a ?_
    induction n with
    | zero => exact Submodule.subset_span ⟨0, by simp [eigen, Δ]⟩
    | succ n ih => rw [pow_succ']; exact hX _ ih

/-- Two linear maps that agree on the eigenbasis are equal. -/
theorem ext_eigen {W : Type*} [AddCommGroup W] [Module K W] {f g : K[X] →ₗ[K] W}
    (hfg : ∀ n, f (eigen K n) = g (eigen K n)) : f = g := by
  refine LinearMap.ext fun x => ?_
  have hx := eigen_span x
  induction hx using Submodule.span_induction with
  | mem x hx => obtain ⟨n, rfl⟩ := hx; exact hfg n
  | zero => simp
  | add a b _ _ ha hb => rw [map_add, map_add, ha, hb]
  | smul r a _ ha => rw [map_smul, map_smul, ha]

/-- **The twist map** `t` of the solid torus, by its eigenvalues. -/
noncomputable def twist (A : K) : K[X] →ₗ[K] K[X] := onEigen fun n => twistVal A n • eigen K n

/-- The Kauffman bracket of the standard solid torus in `S³`: a core becomes a trivial circle. -/
noncomputable def bracket (A B : K) : K[X] →ₗ[K] K := (aeval (loopVal A B)).toLinearMap

/-- **The Hopf pairing** `⟨f, g⟩`, by its values `⟨f, e_n⟩ = f(λ_n) ⟨e_n⟩` (Masbaum (4)). -/
noncomputable def hopf (A B : K) (f : K[X]) : K[X] →ₗ[K] K :=
  onEigen fun n => f.eval (circleVal A B n) * bracket A B (eigen K n)

section Closure

variable {cl : ℕ → T →ₗ[K] K[X]} (h : TLRel A B e) (hA : A * B = 1)
  (C : AnnularClosure (loopVal A B) e X cl) (hΔ : ∀ j, IsUnit (Δ (loopVal A B) j))
include h hA C hΔ

/-- **The twist eigenvalues** (Masbaum (3)). A full twist of the solid torus sends the closure of
`x` to the closure of `x` followed by the full twist of the `n` ribbons; this is the linear map `t`
with `t(e_n) = (-1)^n A^{n² + 2n} e_n`. -/
theorem twist_closure (n : ℕ) {x : T} (hx : x ∈ strands K e n) :
    twist A (cl n x) = cl n (x * fullTwist A B e n) :=
  (cl_mul_central h C hΔ (u := fullTwist A B e) (ν := twistVal A) fullTwist_mem
    (fun _ _ hx => fullTwist_central h hA hx) (fun n => (e_fullTwist h hA n).1)
    (fun _ => fullTwist_jonesWenzl h hΔ _ le_rfl) (twist A)
    (fun n => onEigen_eigen _ n) n x hx).symm

omit h hA C hΔ in
theorem aeval_meridian_mem (f : K[X]) (n : ℕ) : aeval (meridian A B e n) f ∈ strands K e n := by
  have : aeval (meridian A B e n) f =
      ((aeval (⟨meridian A B e n, meridian_mem n⟩ : strands K e n) f : strands K e n) : T) := by
    rw [← Subalgebra.coe_val, ← Polynomial.aeval_algHom_apply]; rfl
  rw [this]; exact Subtype.property _

/-- **The Hopf pairing** (Masbaum (4)). Link the closure of `x` with cables of a meridian circle:
each core of `f` becomes a circle around the `n` strands. The bracket of this link is
`⟨f, cl x⟩`, where `⟨f, e_n⟩ = f(λ_n) ⟨e_n⟩`. -/
theorem hopf_closure (f : K[X]) (n : ℕ) {x : T} (hx : x ∈ strands K e n) :
    hopf A B f (cl n x) = bracket A B (cl n (x * aeval (meridian A B e n) f)) := by
  have key := cl_mul_central h C hΔ (u := fun n => aeval (meridian A B e n) f)
    (ν := fun n => f.eval (circleVal A B n)) (aeval_meridian_mem f)
    (fun n x hx => ?_) (fun n => ?_) (fun n => ?_)
    (onEigen fun n => f.eval (circleVal A B n) • eigen K n) (fun n => onEigen_eigen _ n) n x hx
  · rw [key]
    have : hopf A B f = (bracket A B).comp
        (onEigen fun n => f.eval (circleVal A B n) • eigen K n) := by
      refine ext_eigen fun n => ?_
      rw [LinearMap.comp_apply, hopf, onEigen_eigen, onEigen_eigen, map_smul, smul_eq_mul]
    rw [this]; rfl
  · have hc := meridian_central h hA hx
    induction f using Polynomial.induction_on' with
    | add p q hp hq => simp only [map_add]; exact hp.add_right hq
    | monomial k a =>
      beta_reduce
      rw [aeval_monomial]
      exact (show Commute x (algebraMap K T a) from (Algebra.commutes a x).symm).mul_right
        (hc.pow_right k)
  · obtain ⟨h1, h2⟩ := e_meridian h hA n
    have hc := (commute_far h le_rfl (meridian_mem (A := A) (B := B) (e := e) n)).eq
    have hk : ∀ k, e (n + 1) * meridian A B e (n + 2) ^ k = e (n + 1) * meridian A B e n ^ k := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        rw [pow_succ, ← mul_assoc, ih, (commute_far h le_rfl (pow_mem (meridian_mem n) k)).eq,
          mul_assoc, h1, ← mul_assoc, ← (commute_far h le_rfl (pow_mem (meridian_mem n) k)).eq,
          mul_assoc, pow_succ]
    induction f using Polynomial.induction_on' with
    | add p q hp hq => simp only [map_add, mul_add, hp, hq]
    | monomial k a =>
      beta_reduce
      rw [aeval_monomial, aeval_monomial, Algebra.commutes, Algebra.commutes, ← mul_assoc,
        ← mul_assoc, hk]
  · have hm := meridian_jonesWenzl h hA hΔ n (le_refl n)
    have hk : ∀ k, meridian A B e n ^ k * p (loopVal A B) e n =
        circleVal A B n ^ k • p (loopVal A B) e n := by
      intro k
      induction k with
      | zero => simp
      | succ k ih => rw [pow_succ, mul_assoc, hm, mul_smul_comm, ih, smul_smul, pow_succ']
    induction f using Polynomial.induction_on' with
    | add p q hp hq => simp only [map_add, add_mul, eval_add, add_smul, hp, hq]
    | monomial k a =>
      beta_reduce
      rw [aeval_monomial, mul_assoc, hk, eval_monomial, ← smul_smul, ← Algebra.smul_def]

end Closure

end MathlibExt.AnnularSkein

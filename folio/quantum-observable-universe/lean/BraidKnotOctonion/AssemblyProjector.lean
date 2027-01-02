import HeckeTemperleyLieb.TrivialCentralIdempotent
import BraidKnotOctonion.HeckeSemisimpleCriterion

/-!
# The assembly projector onto the symmetric block, over a commutative ring

`H = H_{n+1}(q²)` is the Iwahori–Hecke algebra with `T_i² = (q² - 1) T_i + q²`, and `gen i = q⁻¹ T_i`, so that
`gen i ^ 2 = (q - q⁻¹) gen i + 1`.

`assembly_projector_every_item`: if the integers `1 + q² + ⋯ + q^(2(k-1))`, `k ≤ n + 1`, are units, then
`E = P⁻¹ Σ_w T_w` is a central idempotent on which every generator acts as `q`; it is not zero if the ring is not;
`E H` is the line of the multiples of `E`; and `E` fixes every element on which the generators act as `q`. So `E` is the only
element with these properties. Conversely, if an idempotent `E = c Σ_w T_w` has a unit coefficient `c`, these integers are units.
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.AssemblyProjector

open Finset QOU.Hecke.TwBasis QOU.BraidKnot.HeckeMurphy QOU.BraidKnot.TrivialCentralIdempotent
open QOU.Hecke.SymmetricCoxeter (permCoxeterSystem)
open QOU.Hecke.IwahoriHecke (σ σ_quadratic)

variable {K : Type*} [CommRing K]

/-- The generators in the normalisation `σ_i² = (q - q⁻¹) σ_i + 1`. -/
noncomputable def gen (q : Kˣ) (n : ℕ) (i : Fin n) : QOU.Hecke.IwahoriHecke K ((q : K) ^ 2) n :=
  ((q⁻¹ : Kˣ) : K) • σ K ((q : K) ^ 2) n i

theorem gen_quadratic (q : Kˣ) (n : ℕ) (i : Fin n) :
    gen q n i * gen q n i = ((q : K) - ((q⁻¹ : Kˣ) : K)) • gen q n i + 1 := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
  have h1 : ((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K) * ((q : K) ^ 2 - 1) =
      ((q : K) - ((q⁻¹ : Kˣ) : K)) * ((q⁻¹ : Kˣ) : K) := by
    linear_combination ((q : K) * ((q⁻¹ : Kˣ) : K)) * hq
  have h2 : ((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K) * (q : K) ^ 2 = 1 := by
    linear_combination ((q : K) * ((q⁻¹ : Kˣ) : K) + 1) * hq
  rw [gen, smul_mul_smul_comm, σ_quadratic, smul_add, smul_smul, smul_smul, h1, h2, one_smul, ← smul_smul]

theorem gen_mul_iff (q : Kˣ) (n : ℕ) (i : Fin n) (a : QOU.Hecke.IwahoriHecke K ((q : K) ^ 2) n) :
    gen q n i * a = (q : K) • a ↔ σ K ((q : K) ^ 2) n i * a = ((q : K) ^ 2) • a := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
  rw [gen, smul_mul_assoc]
  constructor
  · intro h
    have := congrArg ((q : K) • ·) h
    simpa only [smul_smul, hq, one_smul, ← pow_two] using this
  · intro h
    rw [h, smul_smul]
    exact congrArg (· • a) (by linear_combination (q : K) * hq)

section line

variable {Q : K} {n : ℕ}

theorem Tw_mul {a : QOU.Hecke.IwahoriHecke K Q n} (ha : ∀ i, σ K Q n i * a = Q • a) (w : Equiv.Perm (Fin (n + 1))) :
    Tw K Q n w * a = Q ^ (permCoxeterSystem n).length w • a := by
  have key : ∀ (ω : List (Fin n)) (h : QOU.Hecke.IwahoriHecke K Q n) (c : K), h * a = c • a →
      ω.foldl (fun b i => σ K Q n i * b) h * a = (Q ^ ω.length * c) • a := fun ω => by
    induction ω with
    | nil => intro h c hh; simpa using hh
    | cons i ω ih =>
      intro h c hh
      have hstep : σ K Q n i * h * a = (Q * c) • a := by rw [mul_assoc, hh, mul_smul_comm, ha, smul_smul, mul_comm c Q]
      rw [List.foldl_cons, ih _ _ hstep, List.length_cons, pow_succ, mul_assoc]
  have hlen : (reducedWord n w).length = (permCoxeterSystem n).length w := by
    have hred := reducedWord_isReduced n w
    rw [CoxeterSystem.IsReduced, wordProd_reducedWord] at hred
    exact hred.symm
  rw [Tw, TwOf, key _ 1 1 (by simp), mul_one, hlen]

theorem x_mul {a : QOU.Hecke.IwahoriHecke K Q n} (ha : ∀ i, σ K Q n i * a = Q • a) :
    x K Q n * a = poincare K Q n • a := by
  have hx : x K Q n = ∑ w : Equiv.Perm (Fin (n + 1)), Tw K Q n w := rfl
  rw [hx, sum_mul, sum_congr rfl fun w _ => Tw_mul ha w, poincare, sum_smul]

theorem mul_x_mem_line (a : QOU.Hecke.IwahoriHecke K Q n) : ∃ c : K, a * x K Q n = c • x K Q n := by
  have ha : a ∈ Algebra.adjoin K (Set.range (σ K Q n)) := by
    rw [QOU.Hecke.IwahoriHecke.adjoin_range_σ]; exact Algebra.mem_top
  induction ha using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; exact ⟨Q, σ_mul_x K Q n i⟩
  | algebraMap r => exact ⟨r, by rw [Algebra.smul_def]⟩
  | add y z _ _ hy hz =>
    obtain ⟨c, hc⟩ := hy; obtain ⟨d, hd⟩ := hz
    exact ⟨c + d, by rw [add_mul, hc, hd, add_smul]⟩
  | mul y z _ _ hy hz =>
    obtain ⟨c, hc⟩ := hy; obtain ⟨d, hd⟩ := hz
    exact ⟨d * c, by rw [mul_assoc, hd, mul_smul_comm, hc, smul_smul]⟩

end line

theorem isUnit_poincare_iff' (Q : K) (n : ℕ) :
    IsUnit (poincare K Q n) ↔ ∀ k, k ≤ n + 1 → 1 ≤ k → IsUnit (∑ i ∈ range k, Q ^ i) := by
  rw [QOU.SchurWeyl.SemisimpleCriterion.poincare_eq_qFactGeo, QOU.SchurWeyl.SemisimpleCriterion.isUnit_qFactGeo_iff]
  refine ⟨fun h k hk h1 => ?_, fun h k h2 hk => h k hk (by omega)⟩
  rcases Nat.lt_or_ge k 2 with h3 | h3
  · obtain rfl : k = 1 := by omega
    simp
  · exact h k h3 hk

/-- **The symmetric assembly projector, every item.** -/
theorem assembly_projector_every_item (q : Kˣ) (n : ℕ) :
    (∀ i : Fin n, gen q n i * gen q n i = ((q : K) - ((q⁻¹ : Kˣ) : K)) • gen q n i + 1) ∧
    (IsUnit (poincare K ((q : K) ^ 2) n) ↔ ∀ k, k ≤ n + 1 → 1 ≤ k → IsUnit (∑ i ∈ range k, ((q : K) ^ 2) ^ i)) ∧
    (IsUnit (poincare K ((q : K) ^ 2) n) → ∃ E : QOU.Hecke.IwahoriHecke K ((q : K) ^ 2) n,
      (E * E = E ∧ (∀ i, gen q n i * E = (q : K) • E) ∧ (∀ a, a * E = E * a) ∧ (Nontrivial K → E ≠ 0) ∧
        (∀ a, ∃ c : K, a * E = c • E) ∧ (∃ c : Kˣ, E = (c : K) • ∑ w, Tw K ((q : K) ^ 2) n w) ∧
        ∀ a, (∀ i, gen q n i * a = (q : K) • a) → E * a = a) ∧
      ∀ E' : QOU.Hecke.IwahoriHecke K ((q : K) ^ 2) n, (∀ i, gen q n i * E' = (q : K) • E') → (∀ a, a * E' = E' * a) →
        (∀ a, (∀ i, gen q n i * a = (q : K) • a) → E' * a = a) → E' = E) ∧
    ∀ c : Kˣ, ((c : K) • x K ((q : K) ^ 2) n) * ((c : K) • x K ((q : K) ^ 2) n) = (c : K) • x K ((q : K) ^ 2) n →
      IsUnit (poincare K ((q : K) ^ 2) n) := by
  refine ⟨gen_quadratic q n, isUnit_poincare_iff' _ n, fun ⟨P, hP⟩ => ?_, fun c hc => ?_⟩
  · have hP' : poincare K ((q : K) ^ 2) n * ((P⁻¹ : Kˣ) : K) = 1 := by rw [← hP, Units.mul_inv]
    have fix : ∀ a, (∀ i, gen q n i * a = (q : K) • a) → e (q := (q : K) ^ 2) (n := n) ((P⁻¹ : Kˣ) : K) * a = a := fun a ha => by
      rw [e, smul_mul_assoc, x_mul fun i => (gen_mul_iff q n i a).1 (ha i), smul_smul, mul_comm, hP', one_smul]
    have act : ∀ i, gen q n i * e (q := (q : K) ^ 2) (n := n) ((P⁻¹ : Kˣ) : K) = (q : K) • e ((P⁻¹ : Kˣ) : K) := fun i =>
      (gen_mul_iff q n i _).2 (σ_mul_e _ i)
    refine ⟨e ((P⁻¹ : Kˣ) : K), ⟨e_mul_e hP', act, e_mem_center _, fun _ => e_ne_zero hP', fun a => ?_, ⟨P⁻¹, rfl⟩, fix⟩, ?_⟩
    · obtain ⟨c, hc⟩ := mul_x_mem_line a
      exact ⟨c, by rw [e, mul_smul_comm, hc, smul_comm]⟩
    · intro E h2 h3 h7
      exact (fix E h2).symm.trans ((h3 _).trans (h7 _ act))
  · rw [smul_mul_smul_comm, x_mul_x, smul_smul] at hc
    have h1 := congrArg (fun a => orbitMap K ((q : K) ^ 2) n a 1) hc
    simp only [map_smul, Finsupp.smul_apply, orbitMap_x_one, smul_eq_mul, mul_one] at h1
    have h2 : (c : K) * poincare K ((q : K) ^ 2) n = 1 := c.isUnit.mul_left_cancel (by linear_combination h1)
    exact isUnit_iff_exists_inv'.2 ⟨c, h2⟩

end QOU.BraidKnotOctonion.AssemblyProjector

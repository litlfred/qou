import HeckeTemperleyLieb.TLSpinChainMarkovTrace
import HeckeTemperleyLieb.TLPathModel
import QOU.Observations.QCltMarkovSecondMoment
import QOU.Core.QCltMarkovJonesSymmetric
import QOU.Observations.QCltMarkovShift
import QOU.Observations.QCltMarkovCumulantsGeneral
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# The spin-chain representation is symmetric, over any commutative ring

Basis-free part of `QOU.Transcendental.Observations.QCltMarkovJonesSymmetric` (bean `qou-tnz3`,
owner card 2026-12-24 "Yes, admit one module"). The spin chain `spinRepQ` of
`HeckeTemperleyLieb.TLSpinChainMarkovTrace` sends `TL_{n+1}(δ)` into `Module.End K (Spin n → K)`.
For an operator `f` on `ι → K`, `ι` finite, write `entry f a b = f(|a⟩)(b)`, its coefficient in the
standard basis; the generic part holds for every finite `ι`, so it also serves the path model.

* `entry_mul`: `entry (f * g) a b = Σ_c entry g a c · entry f c b`.
* `IsSymm f`: `entry f a b = entry f b a` for all `a, b`. It is closed under sums, scalars,
  products of symmetric operators that commute, and so under polynomials (`isSymm_aeval`).
* `isSymm_Eq`: each generator `Eq q qi i` is symmetric when `q · qi = 1`. Its block on
  `span(|01⟩, |10⟩)` is `[[q, −1], [−qi·q, qi]]` before this identity, and `qi·q = 1` makes it
  `[[q, −1], [−1, qi]]`.
* `isSymm_spinRepQ_S`: the image of `S_n = Σ_i (e_i − ε)` is symmetric.
* Over an ordered commutative ring: `wt_pos`, the configuration weights are positive when
  `q, qi > 0`, and `diagWeight_nonneg`, `Σ_τ w(τ) P(τ, τ) ≥ 0` for a symmetric idempotent `P`
  and nonnegative weights, because `P(τ, τ) = Σ_c P(τ, c)²`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.SpinChainSymmetric

open Finset Polynomial
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebSpinChainTwo
open QOU.HeckeTemperleyLieb.TLSpinChainMarkov
open QOU.Observations.QCltMarkovJonesSymmetric (put_eq_iff put_agree_comm)

section Ring

variable {K : Type*} [CommRing K] {n : ℕ}

section Generic

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The coefficient `f(|a⟩)(b)` of an operator in the configuration basis. -/
def entry (f : Module.End K (ι → K)) (a b : ι) : K := f (Pi.single a 1) b

theorem apply_eq_sum (f : Module.End K (ι → K)) (v : ι → K) (b : ι) :
    f v b = ∑ c, v c * entry f c b := by
  conv_lhs => rw [pi_eq_sum_univ v]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, entry]
  refine sum_congr rfl fun x _ => ?_
  rw [show (fun j => if x = j then (1 : K) else 0) = Pi.single x 1 from
    funext fun j => by simp [Pi.single_apply, eq_comm]]

theorem entry_mul (f g : Module.End K (ι → K)) (a b : ι) :
    entry (f * g) a b = ∑ c, entry g a c * entry f c b := by
  rw [entry, Module.End.mul_apply, apply_eq_sum]; rfl

/-- `f` is symmetric in the configuration basis. -/
def IsSymm (f : Module.End K (ι → K)) : Prop := ∀ a b, entry f a b = entry f b a

omit [Fintype ι] in
theorem isSymm_one : IsSymm (1 : Module.End K (ι → K)) := by
  intro a b
  simp only [entry, Module.End.one_apply, Pi.single_apply]
  by_cases h : a = b
  · subst h; rfl
  · rw [if_neg (Ne.symm h), if_neg h]

omit [Fintype ι] in
theorem IsSymm.add {f g : Module.End K (ι → K)} (hf : IsSymm f) (hg : IsSymm g) :
    IsSymm (f + g) := fun a b => by
  show entry f a b + entry g a b = entry f b a + entry g b a
  rw [hf a b, hg a b]

omit [Fintype ι] in
theorem IsSymm.smul {f : Module.End K (ι → K)} (hf : IsSymm f) (c : K) :
    IsSymm (c • f) := fun a b => by
  show c • entry f a b = c • entry f b a
  rw [hf a b]

omit [Fintype ι] in
theorem IsSymm.sub {f g : Module.End K (ι → K)} (hf : IsSymm f) (hg : IsSymm g) :
    IsSymm (f - g) := by
  rw [sub_eq_add_neg, ← neg_one_smul K g]; exact hf.add (hg.smul _)

omit [Fintype ι] in
theorem isSymm_sum {σ : Type*} [DecidableEq σ] (s : Finset σ) {f : σ → Module.End K (ι → K)}
    (h : ∀ i ∈ s, IsSymm (f i)) : IsSymm (∑ i ∈ s, f i) := by
  induction s using Finset.induction_on with
  | empty => intro a b; simp [entry]
  | insert j s hj ih =>
    rw [sum_insert hj]
    exact (h j (mem_insert_self j s)).add (ih fun i hi => h i (mem_insert_of_mem hi))

/-- For symmetric `f, g`, the coefficients of `f g` are those of `g f`, transposed. -/
theorem entry_mul_swap {f g : Module.End K (ι → K)} (hf : IsSymm f) (hg : IsSymm g)
    (a b : ι) : entry (f * g) a b = entry (g * f) b a := by
  rw [entry_mul, entry_mul]
  refine sum_congr rfl fun c _ => ?_
  rw [hg a c, hf c b, mul_comm]

theorem IsSymm.mul_of_commute {f g : Module.End K (ι → K)} (hf : IsSymm f) (hg : IsSymm g)
    (h : Commute f g) : IsSymm (f * g) := fun a b => by
  rw [entry_mul_swap hf hg, ← h.eq]

theorem IsSymm.pow {f : Module.End K (ι → K)} (hf : IsSymm f) (k : ℕ) : IsSymm (f ^ k) := by
  induction k with
  | zero => rw [pow_zero]; exact isSymm_one
  | succ k ih => rw [pow_succ]; exact ih.mul_of_commute hf (Commute.pow_left (Commute.refl f) k)

theorem isSymm_aeval {f : Module.End K (ι → K)} (hf : IsSymm f) (p : K[X]) :
    IsSymm (aeval f p) := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr => rw [map_add]; exact hp.add hr
  | monomial k c =>
    rw [aeval_monomial, ← Algebra.smul_def]
    exact (hf.pow k).smul c

end Generic

theorem isSymm_Eq {q qi : K} (hq : q * qi = 1) (i : Fin n) : IsSymm (Eq q qi i) := by
  intro a b
  simp only [entry, Eq_apply, Pi.single_apply]
  simp only [put_eq_iff b a i 0 1, put_eq_iff b a i 1 0, put_eq_iff a b i 0 1,
    put_eq_iff a b i 1 0, put_agree_comm a b i]
  by_cases hR : put a i (b i.castSucc) (b i.succ) = b
  · simp only [hR, and_true]
    generalize a i.castSucc = x, a i.succ = y, b i.castSucc = z, b i.succ = w
    fin_cases x <;> fin_cases y <;> fin_cases z <;> fin_cases w <;> simp [aq] <;>
      first | ring1 | linear_combination hq | linear_combination -hq
  · simp only [hR, and_false, if_false, mul_zero, sub_zero]

theorem isSymm_spinRepQ_S {q qi δ : K} (hq : q * qi = 1) (hδ : δ = q + qi) (ε : K) :
    IsSymm (spinRepQ hq hδ n (QOU.Observations.QCltMarkovSecondMoment.S (δ := δ) ε n)) := by
  simp only [QOU.Observations.QCltMarkovSecondMoment.S, QOU.Observations.QCltMarkovSecondMoment.X,
    map_sum, map_sub, AlgHom.commutes, QOU.Observations.QCltMarkovSecondMoment.gen, spinRepQ_e]
  refine isSymm_sum _ fun i _ => (isSymm_Eq hq i).sub ?_
  rw [Algebra.algebraMap_eq_smul_one]; exact isSymm_one.smul ε

/-! ### The normalised weighted trace -/

open QOU.MathlibExt.TemperleyLiebMarkov in
/-- The normalised weighted trace `f ↦ ε^{n+1} Σ_τ w(τ) f(τ, τ)`. -/
def trS (q qi ε : K) (n : ℕ) : Module.End K (Spin n → K) →ₗ[K] K := ε ^ (n + 1) • trw q qi n

theorem trS_apply (q qi ε : K) (f : Module.End K (Spin n → K)) :
    trS q qi ε n f = ε ^ (n + 1) * ∑ τ, wt q qi τ * entry f τ τ := rfl

open QOU.MathlibExt.TemperleyLiebMarkov in
theorem trS_spinRepQ {q qi δ ε : K} (hq : q * qi = 1) (hδ : δ = q + qi) (hε : δ * ε = 1)
    (x : TLFin K δ n) :
    trS q qi ε n (spinRepQ hq hδ n x) = (spinMarkovTower hq hδ hε).τ n x := rfl

open QOU.MathlibExt.TemperleyLiebMarkov in
/-- **Every Markov tower at `(δ, ε)` is the spin-chain weighted trace**, by uniqueness of the
Markov trace. -/
theorem tau_eq_trS {q qi δ ε : K} (hq : q * qi = 1) (hδ : δ = q + qi) (hε : δ * ε = 1)
    (T : MarkovTower δ ε) (x : TLFin K δ n) :
    T.τ n x = trS q qi ε n (spinRepQ hq hδ n x) := by
  rw [trS_spinRepQ hq hδ hε, QOU.Observations.QCltMarkovShift.tau_ext T]

open QOU.MathlibExt.TemperleyLiebMarkov in
/-- The moments of `S_n` under any Markov tower are weighted traces of powers of its image. -/
theorem mom_eq_trS {q qi δ ε : K} (hq : q * qi = 1) (hδ : δ = q + qi) (hε : δ * ε = 1)
    (T : MarkovTower δ ε) (k : ℕ) :
    QOU.Observations.QCltMarkovCumulantsGeneral.mom T n k =
      trS q qi ε n (spinRepQ hq hδ n (QOU.Observations.QCltMarkovSecondMoment.S (δ := δ) ε n) ^ k) := by
  rw [QOU.Observations.QCltMarkovCumulantsGeneral.mom, tau_eq_trS hq hδ hε T, map_pow]

open QOU.MathlibExt.TemperleyLiebMarkov in
theorem trS_one {q qi δ ε : K} (hq : q * qi = 1) (hδ : δ = q + qi) (hε : δ * ε = 1) :
    trS q qi ε n 1 = 1 := by
  rw [← map_one (spinRepQ hq hδ n), trS_spinRepQ hq hδ hε, QOU.Observations.QCltMarkovSecondMoment.tau_one]

/-! ### The path model

The path (RSOS) generators `Eop ν ν' i` of `HeckeTemperleyLieb.TLPathModel`, on functions of
paths in a finite symmetric graph, are symmetric in the path basis, and so is the image of
`S_n` under the path representation. -/

section PathModel

open QOU.MathlibExt.TemperleyLiebPath in
theorem isSymm_Eop {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop} [DecidableRel A]
    (hA : ∀ a b, A a b → A b a) (ν ν' : V → K) (i : Fin n) :
    IsSymm (QOU.MathlibExt.TemperleyLiebPath.Eop (A := A) ν ν' i) := by
  intro p q
  simp only [entry]
  rw [Eop_apply, Eop_apply]
  by_cases hag : Agree i q p
  · have hag' : Agree i p q := fun t ht => (hag t ht).symm
    rw [hag' _ (pa_ne_pb i), hag' _ (pc_ne_pb i)]
    split_ifs with hac
    · have hac' : p.1 (pa i) = p.1 (pc i) := by
        rw [hag' _ (pa_ne_pb i), hag' _ (pc_ne_pb i)]; exact hac
      have h2 := sum_single_upd hA ν hac' q
      rw [hag' _ (pa_ne_pb i)] at h2
      rw [sum_single_upd hA ν hac, h2, if_pos hag, if_pos hag']; ring
    · rfl
  · have hag' : ¬ Agree i p q := fun h => hag fun t ht => (h t ht).symm
    split_ifs with h1 h2 h2
    · rw [sum_single_upd hA ν h1, sum_single_upd hA ν h2, if_neg hag, if_neg hag', mul_zero,
        mul_zero]
    · rw [sum_single_upd hA ν h1, if_neg hag, mul_zero]
    · rw [sum_single_upd hA ν h2, if_neg hag', mul_zero]
    · rfl

open QOU.MathlibExt.TemperleyLiebPath in
theorem isSymm_repE_S {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
    [DecidableRel A] (hA : ∀ a b, A a b → A b a) {ν ν' : V → K} {δ : K}
    (hν : ∀ a, ν a * ν' a = 1) (heig : ∀ a, ∑ x ∈ univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2)
    (ε : K) :
    IsSymm (repE hA hν heig n (QOU.Observations.QCltMarkovSecondMoment.S (δ := δ) ε n)) := by
  simp only [QOU.Observations.QCltMarkovSecondMoment.S, QOU.Observations.QCltMarkovSecondMoment.X,
    map_sum, map_sub, AlgHom.commutes, QOU.Observations.QCltMarkovSecondMoment.gen, repE_e]
  refine isSymm_sum _ fun i _ => (isSymm_Eop hA ν ν' i).sub ?_
  rw [Algebra.algebraMap_eq_smul_one]; exact isSymm_one.smul ε

end PathModel

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {n : ℕ}

theorem wt_pos {q qi : K} (hq : 0 < q) (hqi : 0 < qi) (τ : Spin n) : 0 < wt q qi τ :=
  prod_pos fun t _ => by unfold g; split_ifs <;> assumption

/-- **A symmetric idempotent has a nonnegative weighted diagonal.** -/
theorem diagWeight_nonneg {ι : Type*} [Fintype ι] [DecidableEq ι] {P : Module.End K (ι → K)} (hS : IsSymm P) (hP : P * P = P)
    {w : ι → K} (hw : ∀ τ, 0 ≤ w τ) : 0 ≤ ∑ τ, w τ * entry P τ τ := by
  refine sum_nonneg fun τ _ => mul_nonneg (hw τ) ?_
  rw [← hP, entry_mul]
  refine sum_nonneg fun c _ => ?_
  rw [hS τ c]; exact mul_self_nonneg _

end Ordered

end QOU.Core.SpinChainSymmetric

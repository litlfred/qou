import Mathlib.Algebra.Polynomial.Roots
import Mathlib.RingTheory.RootsOfUnity.Basic
import Mathlib.NumberTheory.Cyclotomic.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Data.Set.Finite.Basic

/-!
# Rigidity of the polynomial / rational shadow from its root-of-unity values

`QOU/BraidKnot/BWVacuumRowHabiroRigidity.lean` states the keystone's "rigidity ⇒
no fit" content as a §3b class `HabiroRigidity`, whose content field
`root_injective` is **Habiro's injectivity theorem, carried as an unproved
hypothesis**. This file discharges that hypothesis — *not* for the Habiro ring,
but for the carrier the keystone's actual candidate lives on, where the same
conclusion is elementary and provable.

## Why the carrier matters (the dichotomy this file resolves)

The candidate boundary datum of `computations/habiro_interpolation_wlambda.py` is

    F_λ(q) = [mark λ]²_q / D(q)²,     D(q)² = Σ_{9 McKay nodes} [mark μ]²_q

Since `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`, the `(q − q⁻¹)` factors cancel and `F_λ` is
a **ratio of Laurent polynomials with integer coefficients** — as bean `qou-2v7k`
already recorded ("`d_q = [mark]_q` is a global Laurent polynomial, `Z(q)` is
rational; continuation is trivial"). That splits the two carriers cleanly:

| carrier | rigidity from root values | evaluable at `q₀ ≈ 1.10998` |
|---|---|---|
| Habiro ring `Ẑ[q]` | yes (Habiro injectivity, unproved here) | **no** — `HabiroDomainVanishing.lean` |
| polynomial / rational shadow | **yes — proved below** | yes (it is a rational function) |

The Habiro ring is *not* `q₀`-evaluable: its `(q;q)_k`-adic completion diverges at
real `q > 1`, which is the content of `qPochSelf_ne_zero_of_no_root_of_unity` in
`HabiroDomainVanishing.lean`. So the `evalQ0` field of `HabiroRigidity` is not
innocuous on that carrier — it postulates a map that does not exist there. On the
rational shadow, by contrast, both columns hold, and the rigidity needs no
miracle: it is `Polynomial.eq_of_infinite_eval_eq` plus the infinitude of the
roots of unity in any separably closed characteristic-zero field.

## What is proved here (sorry-free, purely algebraic)

* `setOf_isRootOfUnityK_infinite` / `setOf_isRootOfUnity_infinite` — the roots of
  unity in any separably closed characteristic-zero field `K` (and in particular
  `ℂ`) form an infinite set, proved algebraically via cyclotomic splitting
  (`IsSepClosed.isCyclotomicExtension`) and multiplicative order `orderOf`.
* `eq_of_eval_eq_on_rootsOfUnity` — two polynomials agreeing at every root of
  unity are **equal as polynomials**.
* `eval_eq_of_agree_on_rootsOfUnity` — hence they agree at *every* point, in
  particular at the substrate anchor `q₀`.
* `mul_eq_of_ratio_agree_on_rootsOfUnity` / `ratio_eval_eq_of_mul_eq` — the same
  for a **ratio** `N/D`, which is the shape `F_λ` actually has: agreement at the
  roots of unity forces `N₁·D₂ = N₂·D₁`, hence equal values wherever both
  denominators are nonzero.

## Quantitative degree margin on Σ(2,3,5)

This proves rigidity from agreement at **all** roots of unity, of which there are
infinitely many. The Σ(2,3,5) fibre geometry supplies **five** values and cannot
supply more: the Poincaré sphere has three exceptional fibres `(p₁,p₂,p₃) = (2,3,5)`
and two irreducible `SU(2)` flat connections (`D(2,3,5) = 2`, Fintushel–Stern),
giving `1 + 1 + 2 = 4` nontrivial roots plus `q = 1`.

Reducing `F_λ = (q^m − q^{−m})² / Σ_μ (q^{m_μ} − q^{−m_μ})²` to lowest terms
(marks `1,2,3,4,5,6,4,2,3`) gives per mark `m`:

    m:            1    2    3    4    5    6
    deg numer:   10   12   14   16   18   20
    deg denom:   20   20   20   20   20   20
    values to pin (deg N + deg D + 1):  31   33   35   37   39   41

Elementary rigidity on the rational shadow therefore requires 31–41 values where
the three exceptional fibres supply 5.

-- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716 (Theorem 4.9 root-of-unity specialization & Conjecture 5.1)
-- Ref: [habiro2008] (Habiro cyclotomic ring)
-- Ref: [fintushelstern1990] https://doi.org/10.1112/plms/s3-61.1.109
-- Ref: [leitner2026] docs/audits/2026-07-17-habiro-interpolation-wlambda.md
-/

namespace QOU.BraidKnot.Keystone

open Polynomial
open scoped Classical

/-- Algebraic root-of-unity predicate in an arbitrary monoid-with-one / field `K`. -/
def IsRootOfUnityK {K : Type*} [Monoid K] (z : K) : Prop :=
  ∃ n : ℕ, 0 < n ∧ z ^ n = 1

/-- `z` is a root of unity in `ℂ`: some strictly positive power of it is `1`. -/
def IsRootOfUnity (z : ℂ) : Prop := ∃ n : ℕ, 0 < n ∧ z ^ n = 1

private lemma exists_primRoot_sepClosed {K : Type*} [Field K] [IsSepClosed K] [CharZero K]
    (n : ℕ) (hn : n ≠ 0) :
    ∃ ζ : K, IsPrimitiveRoot ζ n := by
  haveI : NeZero (n : K) := ⟨Nat.cast_ne_zero.mpr hn⟩
  have hcyc := IsSepClosed.isCyclotomicExtension {n} K
    (fun _ h _ => Set.mem_singleton_iff.mp h ▸ ‹NeZero (n : K)›)
  exact @IsCyclotomicExtension.exists_isPrimitiveRoot {n} K K _ _ _ hcyc n
    (Set.mem_singleton n) hn

private noncomputable def primRootSucc (K : Type*) [Field K] [IsSepClosed K] [CharZero K]
    (n : ℕ) : K :=
  Classical.choose (exists_primRoot_sepClosed (K := K) (n + 1) (Nat.succ_ne_zero n))

private theorem isPrimitiveRoot_primRootSucc {K : Type*} [Field K] [IsSepClosed K] [CharZero K]
    (n : ℕ) : IsPrimitiveRoot (primRootSucc K n) (n + 1) :=
  Classical.choose_spec (exists_primRoot_sepClosed (K := K) (n + 1) (Nat.succ_ne_zero n))

private theorem primRootSucc_injective (K : Type*) [Field K] [IsSepClosed K] [CharZero K] :
    Function.Injective (primRootSucc K) := by
  intro n m h
  have hn : n + 1 = orderOf (primRootSucc K n) := (isPrimitiveRoot_primRootSucc n).eq_orderOf
  have hm : m + 1 = orderOf (primRootSucc K m) := (isPrimitiveRoot_primRootSucc m).eq_orderOf
  rw [h] at hn
  omega

/-- The roots of unity in any separably closed characteristic-zero field `K` form an infinite set. -/
theorem setOf_isRootOfUnityK_infinite (K : Type*) [Field K] [IsSepClosed K] [CharZero K] :
    {z : K | IsRootOfUnityK z}.Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := primRootSucc K) (primRootSucc_injective K) ?_
  intro n
  exact ⟨n + 1, Nat.succ_pos n, (isPrimitiveRoot_primRootSucc n).pow_eq_one⟩

/-- Polymorphic polynomial shadow rigidity over any separably closed characteristic-zero field. -/
theorem eq_of_eval_eq_on_rootsOfUnityK {K : Type*} [Field K] [IsSepClosed K] [CharZero K]
    {p q : Polynomial K}
    (h : ∀ z : K, IsRootOfUnityK z → p.eval z = q.eval z) : p = q := by
  refine Polynomial.eq_of_infinite_eval_eq p q ?_
  exact (setOf_isRootOfUnityK_infinite K).mono (fun z hz => h z hz)

/-- **The roots of unity in `ℂ` are infinite.** This is the input that makes the
rigidity below elementary: a polynomial identity may be tested on them. -/
theorem setOf_isRootOfUnity_infinite : {z : ℂ | IsRootOfUnity z}.Infinite :=
  setOf_isRootOfUnityK_infinite ℂ

/-- **Rigidity of the polynomial shadow.** Two polynomials over `ℂ` that agree at
every root of unity are equal. -/
theorem eq_of_eval_eq_on_rootsOfUnity {p q : Polynomial ℂ}
    (h : ∀ z : ℂ, IsRootOfUnity z → p.eval z = q.eval z) : p = q := by
  refine Polynomial.eq_of_infinite_eval_eq p q ?_
  exact setOf_isRootOfUnity_infinite.mono (fun z hz => h z hz)

/-- **The value is forced — unconditionally.** If two polynomial shadows carry the
same root-of-unity data then they take the same value at *every* point, in
particular at the substrate anchor `q₀`. -/
theorem eval_eq_of_agree_on_rootsOfUnity {p q : Polynomial ℂ}
    (h : ∀ z : ℂ, IsRootOfUnity z → p.eval z = q.eval z) (x : ℂ) :
    p.eval x = q.eval x := by
  rw [eq_of_eval_eq_on_rootsOfUnity h]

/-- **Rigidity for a ratio**, which is the shape `F_λ = [mark]²_q / D(q)²` has.
Agreement of the two quotients at every root of unity (where the denominators are
nonzero) forces the cross-multiplied polynomial identity. -/
theorem mul_eq_of_ratio_agree_on_rootsOfUnity {n₁ d₁ n₂ d₂ : Polynomial ℂ}
    (hd₁ : ∀ z : ℂ, IsRootOfUnity z → d₁.eval z ≠ 0)
    (hd₂ : ∀ z : ℂ, IsRootOfUnity z → d₂.eval z ≠ 0)
    (h : ∀ z : ℂ, IsRootOfUnity z → n₁.eval z / d₁.eval z = n₂.eval z / d₂.eval z) :
    n₁ * d₂ = n₂ * d₁ := by
  refine eq_of_eval_eq_on_rootsOfUnity ?_
  intro z hz
  have h₁ := hd₁ z hz
  have h₂ := hd₂ z hz
  have hz' := h z hz
  rw [div_eq_div_iff h₁ h₂] at hz'
  simp only [Polynomial.eval_mul]
  linear_combination hz'

/-- The cross-multiplied identity transports the value to any point where both
denominators are nonzero — the substrate anchor included. -/
theorem ratio_eval_eq_of_mul_eq {n₁ d₁ n₂ d₂ : Polynomial ℂ}
    (hmul : n₁ * d₂ = n₂ * d₁) {x : ℂ} (h₁ : d₁.eval x ≠ 0) (h₂ : d₂.eval x ≠ 0) :
    n₁.eval x / d₁.eval x = n₂.eval x / d₂.eval x := by
  have := congrArg (Polynomial.eval x) hmul
  simp only [Polynomial.eval_mul] at this
  rw [div_eq_div_iff h₁ h₂]
  linear_combination this

end QOU.BraidKnot.Keystone

import Mathlib

/-!
# Langlands duality on finite Hecke algebras with unequal parameters

Item 3 of `prop:quantum-langlands-dual`, finished. Over a commutative ring `R`:

* `Hecke m p` is the algebra presented by generators `T_s` (`s ∈ S`), the quadratic relations
  `(T_s - p_s)(T_s + 1) = 0`, and for `s ≠ t` with `m_st ≠ 0` the braid relation: the alternating
  words `T_s T_t T_s ⋯` and `T_t T_s T_t ⋯` of length `m_st` agree.
* `heckeDual`: with the Coxeter matrix read off from a Cartan matrix `A`, and `q_L` on long, `q_S` on
  short simple reflections, the Hecke algebra of the transpose `Aᵀ` with long and short exchanged and
  the parameters swapped is isomorphic to that of `A`, by `T_s ↦ T_s`.
* `symmetriser_dual`, `long_short_dual`: if `d` symmetrises `A` (`d_s a_st = d_t a_ts`), then `d⁻¹`
  symmetrises `Aᵀ`, and `d_s < d_t ↔ d⁻¹_t < d⁻¹_s`: the dual exchanges long and short roots.
-/

namespace QOU.Audit.HeckeLanglandsDual

open FreeAlgebra

variable {R : Type*} [CommRing R] {S : Type*}

/-- The alternating word `a b a b ⋯` of length `k` in the free algebra. -/
def altWord (a b : S) : ℕ → FreeAlgebra R S
  | 0 => 1
  | k + 1 => ι R a * altWord b a k

/-- Defining relations of the Hecke algebra with Coxeter matrix `m` and parameters `p`. -/
inductive Rel (m : S → S → ℕ) (p : S → R) : FreeAlgebra R S → FreeAlgebra R S → Prop
  | quad (s : S) : Rel m p ((ι R s - algebraMap R _ (p s)) * (ι R s + 1)) 0
  | braid (s t : S) (hst : s ≠ t) (hm : m s t ≠ 0) :
      Rel m p (altWord s t (m s t)) (altWord t s (m s t))

/-- The Iwahori–Hecke algebra with Coxeter matrix `m` and parameter function `p`. -/
abbrev Hecke (m : S → S → ℕ) (p : S → R) := RingQuot (Rel m p)

/-- Coxeter number from the product `a_st a_ts ∈ {0, 1, 2, 3}` (finite type). -/
def coxeterOfProduct : ℤ → ℕ
  | 0 => 2
  | 1 => 3
  | 2 => 4
  | 3 => 6
  | _ => 0

/-- The Coxeter matrix of a Cartan matrix. -/
def coxeterMatrix [DecidableEq S] (A : S → S → ℤ) (s t : S) : ℕ :=
  if s = t then 1 else coxeterOfProduct (A s t * A t s)

theorem coxeter_dual [DecidableEq S] (A : S → S → ℤ) :
    coxeterMatrix (fun s t => A t s) = coxeterMatrix A := by
  funext s t
  simp only [coxeterMatrix]
  rw [mul_comm]

/-- `q_L` on long simple reflections, `q_S` on short ones. -/
def params {R : Type*} (long : S → Bool) (qL qS : R) (s : S) : R := if long s then qL else qS

omit [CommRing R] in
theorem parameters_dual {R : Type*} (long : S → Bool) (qL qS : R) :
    params (fun s => !long s) qS qL = params long qL qS := by
  funext s
  cases h : long s <;> simp [params, h]

/-- Equal presentation data give the same Hecke algebra, generator to generator. -/
def congrEquiv {m m' : S → S → ℕ} {p p' : S → R} (hm : m' = m) (hp : p' = p) :
    Hecke m' p' ≃ₐ[R] Hecke m p := by
  subst hm; subst hp; exact AlgEquiv.refl

theorem congrEquiv_gen {m m' : S → S → ℕ} {p p' : S → R} (hm : m' = m) (hp : p' = p) (s : S) :
    congrEquiv hm hp (RingQuot.mkAlgHom R (Rel m' p') (ι R s))
      = RingQuot.mkAlgHom R (Rel m p) (ι R s) := by
  subst hm; subst hp; rfl

/-- **Langlands duality on finite Hecke algebras.** The Hecke algebra of the dual root system
(transposed Cartan matrix, long and short exchanged) with the parameters swapped is isomorphic, as an
`R`-algebra, to the Hecke algebra of the original, by `T_s ↦ T_s`. -/
def heckeDual [DecidableEq S] (A : S → S → ℤ) (long : S → Bool) (qL qS : R) :
    Hecke (coxeterMatrix (fun s t => A t s)) (params (fun s => !long s) qS qL)
      ≃ₐ[R] Hecke (coxeterMatrix A) (params long qL qS) :=
  congrEquiv (coxeter_dual A) (parameters_dual long qL qS)

theorem heckeDual_gen [DecidableEq S] (A : S → S → ℤ) (long : S → Bool) (qL qS : R) (s : S) :
    heckeDual A long qL qS (RingQuot.mkAlgHom R _ (ι R s)) = RingQuot.mkAlgHom R _ (ι R s) :=
  congrEquiv_gen _ _ s

/-- The inverse of a symmetriser symmetrises the transpose. -/
theorem symmetriser_dual {K : Type*} [Field K] (A : S → S → K) (d : S → K) (hd : ∀ s, d s ≠ 0)
    (hsym : ∀ s t, d s * A s t = d t * A t s) :
    ∀ s t, (d s)⁻¹ * A t s = (d t)⁻¹ * A s t := by
  intro s t
  have h := hsym s t
  field_simp [hd s, hd t]
  linear_combination -h

/-- Inverting a positive symmetriser reverses the order of root lengths: long and short swap. -/
theorem long_short_dual {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hb : 0 < b) : a < b ↔ b⁻¹ < a⁻¹ :=
  (inv_lt_inv₀ hb ha).symm

end QOU.Audit.HeckeLanglandsDual

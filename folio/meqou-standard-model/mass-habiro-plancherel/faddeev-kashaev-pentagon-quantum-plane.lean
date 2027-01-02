import QCalculus.KirillovPentagon

/-!
# The Faddeev–Kashaev pentagon in the quantum plane, with the corpus normalisation

`QCalculus.KirillovPentagon.kirillov_theorem_I` proves Kirillov's form of the pentagon
(Kirillov 1995, §2.5, Thm I, eq. (2.60)): in the completed quantum plane with `ab = p·ba`,

  `e_p(a) e_p(b) = e_p(b) e_p(-ba) e_p(a)`,   `e_p(x) = Σ_j x^j/(p;p)_j`.

The corpus quantum dilogarithm is `Φ_q(z) = ∏_{k≥1} (1 - q^{-k} z)^{-1}`
(`def:quantum-dilogarithm-disambiguation`). As a formal series in `p = q⁻¹` this is
`e_p(p z)`. It enters the pentagon only after the arguments are rescaled by `p`. This
file proves the rescaling step, so that the corpus form follows from Kirillov's.

## The rescaling

`gradeScale c f` multiplies the coefficient of `bᵏaⁿ` by `c^{k+n}`: it substitutes
`a ↦ c·a`, `b ↦ c·b`. The normal-ordering weight `p^{n₁k₂}` in `qmul` depends only on the
exponents, so `gradeScale c` is multiplicative (`gradeScale_qmul`). It therefore commutes
with powers and with `eSeries` (`gradeScale_eSeries`). Applying it to both sides of Kirillov's
identity gives the pentagon for the rescaled pair `(c·a, c·b)`
(`pentagon_rescaled`), which satisfies the same relation `(ca)(cb) = p·(cb)(ca)`
(`rescaled_generators_commutation`).

## The corpus form

Take `c = p`, `a = v`, `b = u`. The corpus relation `uv = q·vu` is `vu = p·uv`, which is
`ab = p·ba`. Then `e_p(p v) = Φ_q(v)`, `e_p(p u) = Φ_q(u)`, and
`e_p(-(pu)(pv)) = e_p(-p²·uv) = e_p(p·(-vu)) = Φ_q(-vu)`, because `vu = p·uv`.
So `pentagon_rescaled` with `c = p` reads

  `Φ_q(v) Φ_q(u) = Φ_q(u) Φ_q(-vu) Φ_q(v)`,   `uv = q·vu`.

The factor `-vu = -q⁻¹·uv` is the non-commutative factor: for commuting arguments the
identity would collapse to `Φ_q(-uv) = 1`, which is false.

Everything is over a commutative ring `K`. The only hypothesis is Kirillov's: every
`1 - p^(i+1)` is a unit (over a field: `p` is not a root of unity). No numerical value
of `p` enters, and no division beyond `Ring.inverse` of those units.

-- Ref: [kirillov1995] §2.5, Theorem I, eq. (2.60)
-- Ref: [faddeev_kashaev1994]
-/

namespace QOU.FaddeevKashaevPentagon

open Finset QCalculus.KirillovPentagon

variable {K : Type*} [CommRing K] (p : K)

/-- Graded rescaling: multiply the coefficient of `bᵏaⁿ` by `c^{k+n}`, i.e. substitute
`a ↦ c·a`, `b ↦ c·b`. -/
def gradeScale (c : K) (f : ℕ × ℕ → K) : ℕ × ℕ → K := fun kn => c ^ (kn.1 + kn.2) * f kn

/-- The graded rescaling is multiplicative for the normal-ordered product: the weight
`p^{n₁k₂}` depends only on exponents, and `c^{k₁+n₁}·c^{k₂+n₂} = c^{k+n}`. -/
theorem gradeScale_qmul (c : K) (f g : ℕ × ℕ → K) :
    qmul p (gradeScale c f) (gradeScale c g) = gradeScale c (qmul p f g) := by
  funext kn
  obtain ⟨k, n⟩ := kn
  simp only [qmul, gradeScale, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x hx
  apply Finset.sum_congr rfl
  intro y hy
  rw [mem_antidiagonal] at hx hy
  rw [← hx, ← hy]
  ring

/-- The unit `1 = mono (0,0) 1` is fixed by the rescaling. -/
theorem gradeScale_one (c : K) : gradeScale c (mono (0, 0) (1 : K)) = mono (0, 0) 1 := by
  funext kn
  obtain ⟨k, n⟩ := kn
  simp only [gradeScale, mono, Prod.mk.injEq]
  by_cases h : k = 0 ∧ n = 0
  · obtain ⟨rfl, rfl⟩ := h; simp
  · simp [h]

/-- Rescaling commutes with powers. -/
theorem gradeScale_qpow (c : K) (x : ℕ × ℕ → K) :
    ∀ j : ℕ, qpow p (gradeScale c x) j = gradeScale c (qpow p x j)
  | 0 => by simp only [qpow]; exact (gradeScale_one c).symm
  | j + 1 => by rw [qpow, qpow, gradeScale_qpow c x j, gradeScale_qmul]

/-- Rescaling commutes with the quantum exponential: `e_p(c·x) = (e_p(x))` rescaled. -/
theorem gradeScale_eSeries (c : K) (x : ℕ × ℕ → K) :
    eSeries p (gradeScale c x) = gradeScale c (eSeries p x) := by
  funext kn
  simp only [eSeries, gradeScale_qpow, gradeScale, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

/-- The rescaled generators `c·a`, `c·b` satisfy the same relation `(ca)(cb) = p·(cb)(ca)`. -/
theorem rescaled_generators_commutation (c : K) :
    qmul p (gradeScale c (gen_a (K := K))) (gradeScale c gen_b) =
      fun kn => p * qmul p (gradeScale c gen_b) (gradeScale c gen_a) kn := by
  rw [gradeScale_qmul, gradeScale_qmul, gen_a_mul_gen_b]
  funext kn
  simp only [gradeScale]
  ring

/-- **The Faddeev–Kashaev pentagon for the rescaled pair.** With `ab = p·ba` and every
`1 - p^(i+1)` a unit, for every `c : K`,

  `e_p(ca) e_p(cb) = e_p(cb) e_p(-(cb)(ca)) e_p(ca)`

in the completed quantum plane. At `c = p`, `a = v`, `b = u` this is the corpus form
`Φ_q(v) Φ_q(u) = Φ_q(u) Φ_q(-vu) Φ_q(v)` with `uv = q·vu`, `p = q⁻¹` (module docstring).
Proof: apply the multiplicative rescaling to both sides of Kirillov's Theorem I.
Cited result: arxiv-hep-th-9408113v2#theorem:I -/
theorem pentagon_rescaled (hp : ∀ i : ℕ, IsUnit (1 - p ^ (i + 1))) (c : K) :
    qmul p (eSeries p (gradeScale c gen_a)) (eSeries p (gradeScale c gen_b)) =
      qmul p (qmul p (eSeries p (gradeScale c gen_b))
          (eSeries p fun kn => -(qmul p (gradeScale c gen_b) (gradeScale c gen_a) kn)))
        (eSeries p (gradeScale c gen_a)) := by
  have hneg : (fun kn => -(qmul p (gradeScale c (gen_b (K := K))) (gradeScale c gen_a) kn)) =
      gradeScale c (fun kn => -(qmul p gen_b gen_a kn)) := by
    rw [gradeScale_qmul]
    funext kn
    simp only [gradeScale]
    ring
  rw [hneg, gradeScale_eSeries, gradeScale_eSeries, gradeScale_eSeries,
    gradeScale_qmul, gradeScale_qmul, gradeScale_qmul, (kirillov_theorem_I p hp).1]

/-- The corpus normalisation: the instance `c = p` of `pentagon_rescaled`. With `a = v`,
`b = u`, `p = q⁻¹`, the three series are `Φ_q(v)`, `Φ_q(u)` and `Φ_q(-vu)`
(module docstring), so this is `Φ_q(v) Φ_q(u) = Φ_q(u) Φ_q(-vu) Φ_q(v)` for `uv = q·vu`. -/
theorem faddeev_kashaev_pentagon_corpus_normalisation
    (hp : ∀ i : ℕ, IsUnit (1 - p ^ (i + 1))) :
    qmul p (eSeries p (gradeScale p gen_a)) (eSeries p (gradeScale p gen_b)) =
      qmul p (qmul p (eSeries p (gradeScale p gen_b))
          (eSeries p fun kn => -(qmul p (gradeScale p gen_b) (gradeScale p gen_a) kn)))
        (eSeries p (gradeScale p gen_a)) :=
  pentagon_rescaled p hp p

end QOU.FaddeevKashaevPentagon

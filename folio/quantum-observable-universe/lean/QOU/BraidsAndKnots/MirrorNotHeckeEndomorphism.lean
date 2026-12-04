import HeckeTemperleyLieb.IwahoriHecke

/-!
# The braid mirror `σ ↦ σ⁻¹` (with `q` fixed) is not an endomorphism of `H_n(q)`

Audit of `conj:p-from-braid-mirror` (2026-11-28). The block defines parity as
`σ_i^ε ↦ σ_i^{−ε}` with `q` held fixed, "on `B_n` (or its image in `H_n(q)`)".
On the braid group this is an automorphism. It does not descend to the Hecke
algebra: the inverse of a generator satisfies a different quadratic, so the
assignment does not respect the Hecke relation.

The argument uses only the trivial character `σ_i ↦ q` and the quadratic
relation, so it is stated twice:

* `mirror_forces` — for any algebra `A` with a character `χ`, an element `s`
  with `s² = c·s + 1` and `χ s = Q`, and an algebra endomorphism `φ` with
  `φ s · s = 1`: then `Q² − c·Q − 1 = 0` and `c·Q = 0`... in the symmetric
  convention `c = Q − Q⁻¹` this gives `2(Q² − 1) = 0`.
* `kt_mirror_forces` — on the qou Hecke algebra `IwahoriHecke K q n`
  (Kassel–Turaev convention `σ² = (q−1)σ + q`), any algebra endomorphism `φ`
  with `φ(σ_i)·σ_i = 1` for one `i` forces `(q − 1)(q + 1)² = 0`.

So for `q ∉ {1, −1}` in a domain, no such endomorphism exists. The
parameter-fixing involution that does exist is the sign twist
`σ ↦ −q·σ⁻¹` (Kassel–Turaev) / `σ ↦ −σ⁻¹` (symmetric convention).

Human-readable statement of `kt_mirror_forces`: *Let `K` be a commutative ring,
`q ∈ K`, and `H` the type-A Iwahori–Hecke algebra over `K` with generators
`σ_i` satisfying `σ_i² = (q−1)σ_i + q` and the braid relations. If an
algebra endomorphism `φ` of `H` sends some `σ_i` to a left inverse of `σ_i`,
then `(q − 1)(q + 1)² = 0` in `K`.*
-/

namespace QOU.BraidsAndKnots.MirrorNotHecke

open QOU.Hecke QOU.Hecke.IwahoriHecke

variable {K : Type*} [CommRing K]

/-- Abstract form: a left-inverse-sending endomorphism forces the character
value `Q` of `s` and the quadratic coefficient `c` to satisfy
`Q² = 1 + c·Q` and `1 = c·Q + Q²`, i.e. `(Q² − 1) − c·Q = 0` and
`(1 − Q²) − c·Q = 0` read from `s` and from `φ s`. We record the combined
consequence `2·(Q² − 1) = 0`, valid in the symmetric convention
`c·Q = Q² − 1`. -/
theorem mirror_forces {A : Type*} [Ring A] [Algebra K A]
    (χ : A →ₐ[K] K) (φ : A →ₐ[K] A) (s : A) (c Q : K)
    (hquad : s * s = c • s + 1) (hχ : χ s = Q) (hinv : φ s * s = 1) :
    Q * Q = c * Q + 1 ∧ (χ (φ s)) * Q = 1 ∧
      (χ (φ s)) * (χ (φ s)) = c * χ (φ s) + 1 := by
  have h1 := congrArg χ hquad
  have h2 := congrArg χ hinv
  have h3 := congrArg (fun x => χ (φ x)) hquad
  simp only [map_mul, map_add, map_smul, map_one, hχ, smul_eq_mul] at h1 h2 h3
  exact ⟨h1, h2, h3⟩

/-- In the symmetric convention (`c·Q = Q² − 1`, i.e. `c = Q − Q⁻¹`), the three
identities of `mirror_forces` force `2·(Q² − 1) = 0`. -/
theorem symmetric_mirror_forces (c Q t : K) (hc : c * Q = Q * Q - 1)
    (h2 : t * Q = 1) (h3 : t * t = c * t + 1) :
    2 * (Q * Q - 1) = 0 := by
  -- multiply `h3` by `Q²` and use `t·Q = 1`
  have : (t * Q) * (t * Q) = (c * Q) * (t * Q) + Q * Q := by
    have := congrArg (fun x => x * (Q * Q)) h3
    simp only at this
    calc (t * Q) * (t * Q) = (t * t) * (Q * Q) := by ring
      _ = (c * t + 1) * (Q * Q) := this
      _ = (c * Q) * (t * Q) + Q * Q := by ring
  rw [h2, hc] at this
  linear_combination -this

/-- The trivial character `σ_i ↦ q` of the qou Hecke algebra. -/
noncomputable def trivChar (q : K) (n : ℕ) : IwahoriHecke K q n →ₐ[K] K :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (fun _ => q), by
    intro a b h
    induction h with
    | quadratic i => simp [Algebra.smul_def]; ring
    | braid i hi => simp
    | commute i j h => simp⟩

theorem trivChar_σ (q : K) (n : ℕ) (i : Fin n) : trivChar q n (σ K q n i) = q := by
  simp only [trivChar, σ, mk]
  erw [RingQuot.liftAlgHom_mkAlgHom_apply]
  simp

/-- **The braid mirror does not descend to `H_n(q)`** (Kassel–Turaev
convention). If an algebra endomorphism `φ` of `IwahoriHecke K q n` sends
`σ_i` to a left inverse of `σ_i`, then `(q − 1)(q + 1)² = 0`. -/
theorem kt_mirror_forces (q : K) (n : ℕ) (φ : IwahoriHecke K q n →ₐ[K] IwahoriHecke K q n)
    (i : Fin n) (hinv : φ (σ K q n i) * σ K q n i = 1) :
    (q - 1) * (q + 1) ^ 2 = 0 := by
  set χ := trivChar q n
  have hχ : χ (σ K q n i) = q := trivChar_σ q n i
  have hq := σ_quadratic K q n i
  -- t := χ (φ σ_i)
  have h2 : χ (φ (σ K q n i)) * q = 1 := by
    have := congrArg χ hinv
    simpa [map_mul, hχ] using this
  have h3 : χ (φ (σ K q n i)) * χ (φ (σ K q n i))
      = (q - 1) * χ (φ (σ K q n i)) + q := by
    have := congrArg (fun x => χ (φ x)) hq
    simpa [map_mul, map_add, map_smul, Algebra.smul_def] using this
  set t := χ (φ (σ K q n i))
  have key : (t * q) * (t * q) = (q - 1) * (t * q) * q + q * (q * q) := by
    calc (t * q) * (t * q) = (t * t) * (q * q) := by ring
      _ = ((q - 1) * t + q) * (q * q) := by rw [h3]
      _ = (q - 1) * (t * q) * q + q * (q * q) := by ring
  rw [h2] at key
  linear_combination -key

/-- Over a domain, for `q ∉ {1, −1}` there is no such endomorphism. -/
theorem no_mirror_endomorphism [IsDomain K] (q : K) (n : ℕ) (hq1 : q ≠ 1) (hq2 : q ≠ -1)
    (i : Fin n) :
    ¬ ∃ φ : IwahoriHecke K q n →ₐ[K] IwahoriHecke K q n,
      φ (σ K q n i) * σ K q n i = 1 := by
  rintro ⟨φ, hφ⟩
  have h := kt_mirror_forces q n φ i hφ
  rcases mul_eq_zero.mp h with h | h
  · exact hq1 (sub_eq_zero.mp h)
  · exact hq2 (eq_neg_of_add_eq_zero_left (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h))

end QOU.BraidsAndKnots.MirrorNotHecke

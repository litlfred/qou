import QOU.Core.OntologicalTranscriptionAndCountingTower

/-!
# Habiro Cyclotomic `q`-Pochhammer Constructive Counting Tower (`habiroPochhammerCountingTower`)

Formalizes Kazuo Habiro's projective cyclotomic ring tower
`R_N = R[q] / ((q; q)_N)` (`(q; q)_N = ∏_{k=1}^N (1 - q^k)`) over an arbitrary commutative ring
`[CommRing R]` (`[habiro2002]`, `[habiro2004cyclotomic]`, milestone `qou-5vkl` / bean `qou-pt01`)
as an explicit `ConstructiveCountingTower` alongside `dyadicCountingTower` and `jetCountingTower`,
with `0` `[Field]`, `0` `Matrix`, `0` `Real` imports, and `0` `classical`.
-/

set_option autoImplicit false

namespace QOU.Core.HabiroPochhammerCountingTower

open Polynomial
open QOU.Core.OntologicalTranscriptionAndCountingTower

/-- Finite `q`-Pochhammer polynomial `(q; q)_N = ∏_{k=1}^N (1 - X^k) ∈ R[X]` over `[CommRing R]`. -/
noncomputable def habiroPochhammerPoly (R : Type*) [CommRing R] : ℕ → Polynomial R
  | 0 => 1
  | N + 1 => habiroPochhammerPoly R N * (1 - X ^ (N + 1))

/-- Exact divisibility `(q; q)_N ∣ (q; q)_{N+1}` in `R[X]`. -/
theorem habiroPochhammerPoly_dvd_succ (R : Type*) [CommRing R] (N : ℕ) :
    habiroPochhammerPoly R N ∣ habiroPochhammerPoly R (N + 1) :=
  ⟨1 - X ^ (N + 1), rfl⟩

/-- Descending principal ideal chain `((q; q)_{N+1}) ≤ ((q; q)_N)` in `R[X]`. -/
theorem habiroPochhammerIdeal_succ_le (R : Type*) [CommRing R] (N : ℕ) :
    Ideal.span ({habiroPochhammerPoly R (N + 1)} : Set (Polynomial R)) ≤
      Ideal.span ({habiroPochhammerPoly R N} : Set (Polynomial R)) :=
  Ideal.span_singleton_le_span_singleton.mpr (habiroPochhammerPoly_dvd_succ R N)

/-- Stage-`N` Habiro cyclotomic quotient ring `R[X] ⧸ ((q; q)_N)`. -/
abbrev HabiroQuotient (R : Type*) [CommRing R] (N : ℕ) : Type _ :=
  Polynomial R ⧸ Ideal.span ({habiroPochhammerPoly R N} : Set (Polynomial R))

/-- Coarse-graining ring homomorphism `R[X] ⧸ ((q; q)_{N+1}) →+* R[X] ⧸ ((q; q)_N)`. -/
noncomputable def habiroProj (R : Type*) [CommRing R] (N : ℕ) :
    HabiroQuotient R (N + 1) →+* HabiroQuotient R N :=
  Ideal.Quotient.factor (habiroPochhammerIdeal_succ_le R N)

/-- Stage-`N` specialization `R[X] →+* R[X] ⧸ ((q; q)_N)`. -/
noncomputable def habiroSpec (R : Type*) [CommRing R] (N : ℕ) :
    Polynomial R →+* HabiroQuotient R N :=
  Ideal.Quotient.mk (Ideal.span ({habiroPochhammerPoly R N} : Set (Polynomial R)))

/-- Coherence `(habiroProj R N).comp (habiroSpec R (N + 1)) = habiroSpec R N`. -/
theorem habiroProj_comp_habiroSpec (R : Type*) [CommRing R] (N : ℕ) :
    (habiroProj R N).comp (habiroSpec R (N + 1)) = habiroSpec R N :=
  RingHom.ext fun _ => rfl

/-- **Habiro Cyclotomic `q`-Pochhammer Counting Tower (`habiroPochhammerCountingTower`):**
instantiates `ConstructiveCountingTower` on `N ↦ R[q] ⧸ ((q; q)_N)` over any `[CommRing R]`
(`[habiro2002]`, `[habiro2004cyclotomic]`). -/
noncomputable def habiroPochhammerCountingTower (R : Type*) [CommRing R] :
    ConstructiveCountingTower (canonicalRingProcess (Polynomial R)).toAetherProcess where
  RingAt N := HabiroQuotient R N
  ringInst _ := inferInstance
  proj N := habiroProj R N
  spec N := habiroSpec R N
  spec_coherent N := habiroProj_comp_habiroSpec R N

/-- At stage `N`, `(q; q)_N` is killed identically by `(habiroPochhammerCountingTower R).spec N`. -/
theorem habiroSpec_pochhammer_eq_zero (R : Type*) [CommRing R] (N : ℕ) :
    (habiroPochhammerCountingTower R).spec N (habiroPochhammerPoly R N) = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (Set.mem_singleton _))

end QOU.Core.HabiroPochhammerCountingTower

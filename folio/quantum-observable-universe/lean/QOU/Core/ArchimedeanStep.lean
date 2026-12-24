import QOU.Core.CutLimit

/-!
# QOU.Core.ArchimedeanStep — the adelic shape of one transcendental result

Owner, 2026-12-04 (Carl): every result in `QOU/Transcendental/` reduces to one
single transcendental statement; everything before it is restated algebraically
(surreal cut, q-tower, Habiro, jets, finite level) "until the archimedean
functor". And: "formalize [the adelic split] as part of the transcendental
strangulation strategy".

The split is the adelic one.

* **Finite places: the q-tower.** The algebraic side is a tower of stages in a
  commutative ring `R` that agree modulo a decreasing chain of ideals (an
  `AdicCut`, e.g. the Habiro tower `((q;q)_n)`). Its locatedness is free:
  `AdicCut.stage_sub_mem`, no analysis and no axiom.
* **The real place: one located cut.** A ring map `real : R →+* K` into an
  ordered commutative ring realises the stages; the only analytic input is one explicit
  tail bound `|real sₘ − real sₙ| ≤ rate n` with `rate → 0`. From it the cut of
  the realised stages is located (`AdelicStep.located`), with no `[Coev]`.

This is the target form of primitive **T2** (an integer-index divided-power
tower summed at a point): the per-theorem strangler
(`scripts/transcendental-per-theorem-audit.py`) asks each module of
`QOU/Transcendental/` to name its one archimedean statement in its docstring as
`Archimedean step: T1|T2|T3 <decl>`. T1 (continuing a divided-power index from
`ℕ` to `ℂ`, Bohr–Mollerup) and T3 (a geometric or measure step) are analytic
by nature and stay in `QOU/Transcendental/`; their integer-index values are a
T2 tower of this shape.

No empirical value enters this file.
-/

namespace QOU.Core.ArchimedeanStep

open QOU.Core.LawvereCut QOU.Core.CutLimit

variable {R : Type*} [CommRing R]
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- One transcendental quantity in adelic form: a q-tower over `R` (the finite
places, algebraic), its realisation in an ordered commutative ring `K` (the real place),
and one explicit tail bound there (the single archimedean input). -/
structure AdelicStep (R : Type*) [CommRing R] (K : Type*) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] where
  /-- The algebraic tower: stages agreeing modulo decreasing ideals. -/
  tower : AdicCut R
  /-- Realisation at the real place. -/
  real : R →+* K
  /-- The archimedean tail rate. -/
  rate : ℕ → K
  /-- Tail bound: later realised stages stay within `rate n` of stage `n`. -/
  tail : ∀ n m, n ≤ m → |real (tower.stage m) - real (tower.stage n)| ≤ rate n
  /-- The rate gets below every positive tolerance. -/
  rate_small : ∀ ε : K, 0 < ε → ∃ n, rate n < ε

namespace AdelicStep

/-- The realised stages. -/
def realStage (S : AdelicStep R K) (n : ℕ) : K := S.real (S.tower.stage n)

/-- The real-place cut: eventual lower and upper bounds of the realised stages. -/
def realCut (S : AdelicStep R K) : Cut K := seqCut S.realStage

/-- **Finite places are free.** Later stages agree with stage `n` modulo the
`n`-th ideal. -/
theorem finite_compat (S : AdelicStep R K) {n m : ℕ} (h : n ≤ m) :
    S.tower.stage m - S.tower.stage n ∈ S.tower.ideal n :=
  S.tower.stage_sub_mem h

/-- **Finite resolution at stage `n`.** The interval `[sₙ − rₙ, sₙ + rₙ]`
brackets the real-place cut, so its resolution is `2 · rate n`. -/
theorem withinResolution (S : AdelicStep R K) (n : ℕ) :
    S.realCut.WithinResolution (2 * S.rate n) := by
  refine ⟨S.realStage n - S.rate n, S.realStage n + S.rate n, ⟨n, fun m hm => ?_⟩,
    ⟨n, fun m hm => ?_⟩, by ring_nf; exact le_refl _⟩
  · have := (abs_le.mp (S.tail n m hm)).1
    simp only [realStage] at this ⊢
    linarith
  · have := (abs_le.mp (S.tail n m hm)).2
    simp only [realStage] at this ⊢
    linarith

/-- **The real place is located.** The one archimedean input (the tail rate)
makes the real-place cut located, with no `[Coev]` instance. -/
theorem located [DenselyOrdered K] (S : AdelicStep R K) : S.realCut.Located := by
  intro ε hε
  obtain ⟨δ, hδ, hδε⟩ := exists_pos_add_self_lt hε
  obtain ⟨n, hn⟩ := S.rate_small δ hδ
  exact (S.withinResolution n).mono (by linarith)

/-- Any value the real-place cut contains is its limit, in the sense of
`CutLimit.ConvergesTo`. -/
theorem convergesTo [DenselyOrdered K] (S : AdelicStep R K) {L : K} (hL : S.realCut.Contains L) :
    ConvergesTo S.realStage L :=
  ⟨S.located, hL⟩

/-- The real place determines at most one value. -/
theorem eq_of_contains [DenselyOrdered K] (S : AdelicStep R K) {x y : K} (hx : S.realCut.Contains x)
    (hy : S.realCut.Contains y) : x = y :=
  S.located.eq_of_contains hx hy

end AdelicStep

end QOU.Core.ArchimedeanStep

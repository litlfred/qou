import Mathlib.Tactic

/-!
# Coevaluation and algebra morphisms as a source of the neutral `V` line (named choice N42)

Question (owner, 2026-12-05): is the V-valued vacuum, hence the neutral line of N42, supplied by the
coevaluation `𝟙 → V ⊗ V*` or by `U_q(sl₂)` algebra morphisms, so that it is algebra-valued rather than
a new postulate?

Setting as in `NeutralVLineSearch`: the charge is diagonal on the two lines of the doublet `V` with
values `h + yV` and `-h + yV`.

## Results (all scope-(b): a proved invariant, not a failed search)

* `no_invariant_vector`: a vector of the doublet killed by the raising and lowering operators (the
  counit condition for `Hom(𝟙, V)` in `Rep U_q(sl₂)`, `E = F = 0` on the invariant) is zero. So no
  algebra morphism `𝟙 → V` exists. The structure maps `ev`, `coev` and any twist or associator of a
  quasi-Hopf structure are morphisms in the category and do not change `Hom(𝟙, V)`.
* `coev_charge_zero`: the coevaluation element `v₀ ⊗ v⁰ + v₁ ⊗ v¹` is neutral for every `yV`, because
  the charge on `V*` is the negative of that on `V`. It lives in `V ⊗ V*`, and neutrality there
  carries no condition on `yV`.
* `neutral_vector_iff`: a nonzero charge-fixed vector of `V` exists iff `(yV − h)(yV + h) = 0`,
  which is N42. So N42 is exactly the existence of a V-valued vacuum fixed by the charge.
* `conjugate_doublet_symmetric`: the conjugate doublet `ε V*` (via `ev` and `Λ²V ≅ 𝟙`) has line
  charges `-yV ∓ h`; it has a neutral line iff `V` does. Duality does not break the symmetry.

None of these derives N42. The first shows the algebra cannot supply a V-valued vacuum; the third
shows what must be supplied.
-/

namespace QOU.StandardModel.NeutralVLineCoev

variable {K : Type*} [CommRing K]

/-- Raising operator on the doublet (the same matrices represent `U_q(sl₂)` on `V`). -/
def Eop (v : Fin 2 → K) : Fin 2 → K := ![v 1, 0]
/-- Lowering operator on the doublet. -/
def Fop (v : Fin 2 → K) : Fin 2 → K := ![0, v 0]

/-- No vector of the doublet is invariant under `E` and `F`: `Hom(𝟙, V) = 0`. -/
theorem no_invariant_vector (v : Fin 2 → K) (hE : Eop v = 0) (hF : Fop v = 0) : v = 0 := by
  have h1 : v 1 = 0 := by simpa [Eop] using congrFun hE 0
  have h0 : v 0 = 0 := by simpa [Fop] using congrFun hF 1
  funext i; fin_cases i <;> simp [h0, h1]

/-- Line charges on `V`. -/
def chargeV (yV h : K) : Fin 2 → K := ![h + yV, -h + yV]

/-- Line charges on `V*`: the negatives. -/
def chargeVdual (yV h : K) : Fin 2 → K := fun i => -(chargeV yV h i)

/-- The coevaluation `1 ↦ Σ vᵢ ⊗ vⁱ` has charge `chargeV i + chargeVdual i = 0` on each term. -/
theorem coev_charge_zero (yV h : K) (i : Fin 2) :
    chargeV yV h i + chargeVdual yV h i = 0 := by
  simp [chargeVdual]

/-- A nonzero charge-fixed vector of `V` exists iff a line is neutral, iff `(yV-h)(yV+h)=0`. -/
theorem neutral_vector_iff [IsDomain K] (yV h : K) :
    (∃ v : Fin 2 → K, v ≠ 0 ∧ ∀ i, chargeV yV h i * v i = 0) ↔ (yV - h) * (yV + h) = 0 := by
  constructor
  · rintro ⟨v, hv, hc⟩
    have h0 := hc 0
    have h1 := hc 1
    simp [chargeV] at h0 h1
    by_cases a : v 0 = 0
    · have b : v 1 ≠ 0 := by
        intro b; apply hv; funext i; fin_cases i <;> simp [a, b]
      have : -h + yV = 0 := by simpa [b] using h1
      have e : yV - h = 0 := by linear_combination this
      simp [e]
    · have : h + yV = 0 := by simpa [a] using h0
      have e : yV + h = 0 := by linear_combination this
      simp [e]
  · intro hp
    rcases mul_eq_zero.mp hp with e | e
    · refine ⟨![0, 1], ?_, ?_⟩
      · intro h; have := congrFun h 1; simp at this
      · intro i; fin_cases i <;> simp [chargeV]
        linear_combination e
    · refine ⟨![1, 0], ?_, ?_⟩
      · intro h; have := congrFun h 0; simp at this
      · intro i; fin_cases i <;> simp [chargeV]
        linear_combination e

/-- Conjugate doublet `ε V*`: the `ε` swaps the two lines of `V*`, so its charges are `-yV ∓ h`. -/
def chargeConj (yV h : K) : Fin 2 → K := ![-yV + h, -yV - h]

theorem conjugate_doublet_symmetric [IsDomain K] (yV h : K) :
    (∃ i, chargeConj yV h i = 0) ↔ (yV - h) * (yV + h) = 0 := by
  constructor
  · rintro ⟨i, hi⟩
    fin_cases i
    · simp [chargeConj] at hi
      have e : yV - h = 0 := by linear_combination -hi
      simp [e]
    · simp [chargeConj] at hi
      have e : yV + h = 0 := by linear_combination -hi
      simp [e]
  · intro hp
    rcases mul_eq_zero.mp hp with e | e
    · exact ⟨0, by simp [chargeConj]; linear_combination -e⟩
    · exact ⟨1, by simp [chargeConj]; linear_combination -e⟩

/-- **Schur for the doublet.** A diagonal charge `diag(a, b)` commuting with `E` is scalar (`F` gives the same):
`a = b`. So an abelian charge commuting with the SU(2) action has one value `yV` on all of `V`;
any SU(2)-equivariant construction (zero modes, coevaluation, Haar integral, Dirac operator on a
homogeneous space) is blind to that scalar. The split `±h` comes only from `T₃`, so the relation
`yV = ±h` of N42 compares the commutant scalar with the `T₃` unit and no equivariant datum fixes it. -/
theorem commutant_scalar (a b : K)
    (hE : ∀ v : Fin 2 → K, Eop (![a * v 0, b * v 1]) = ![a * (Eop v) 0, b * (Eop v) 1]) :
    a = b := by
  have h := congrFun (hE ![0, 1]) 0
  simpa [Eop] using h.symm

end QOU.StandardModel.NeutralVLineCoev

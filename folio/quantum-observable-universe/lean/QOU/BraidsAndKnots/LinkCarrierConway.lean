import HeckeTemperleyLieb.SkeinModuleFree
import QOU.BraidsAndKnots.LinkCarrierComponents

/-!
# The Conway polynomial of closed braids, and the HOMFLYPT polynomial at `a = −1`

Over a commutative ring `R` with `q · qi = 1` and `q − qi` a unit, the HOMFLYPT polynomial of
closed braids at `a = 1` is the **Conway polynomial** `∇` in the variable `z = q − qi`:

  `∇(L₊) − ∇(L₋) = z · ∇(L₀)`,   `∇(unknot) = 1`,

and it is the only function on `BraidClosure` with these two properties (`conway_unique`, from
`IsSkein.eq_homfly_smul`). With `q = t^{1/2}` this is the Alexander polynomial
`Δ(t) = ∇(t^{1/2} − t^{−1/2})`.

**The sign of a closed braid.** `closureSign (close b) = sign(π_b) · (−1)^m` for `b` on `m + 1`
strands, `π_b` its permutation. It is a function on `BraidClosure` (conjugation keeps the sign of
the permutation, and stabilisation flips both factors), it is `1` on the unknot, and it changes sign
between a crossing and its smoothing (one transposition fewer).

**`a = −1`.** The HOMFLYPT polynomial at `a = −1` is the sign times the Conway polynomial at the
same `z` (`homflyAt_neg_one`): `ε · ∇` satisfies the skein relation at `a = −1`, and the skein
relation determines the polynomial. The Jones polynomial is the HOMFLYPT polynomial at
`a = t^{−1}`, `z = t^{1/2} − t^{−1/2}`; at `t = −1` (`q = i`) this is `a = −1`, `z = 2i`, so
`V_L(−1) = ε(L) · Δ_L(−1)`. This is Jones 1985, Theorem 14, on closed braids, with the sign that
the choice of `t^{1/2}` produces made explicit.

Base ring: generic `[CommRing R]`. No `ℝ`, no division.

Cited result: s0273-0979-1985-15304-2#theorem:14 (closed-braid form)
-/

namespace QOU.LinkCarrier

open Equiv Equiv.Perm QOU.SchurWeyl.MarkovTraceAtOne

theorem sign_genPerm {n : ℕ} (i : Fin n) : sign (genPerm i) = -1 :=
  sign_swap (by rw [Ne, Fin.ext_iff]; simp)

theorem sign_extHom (n : ℕ) (π : Perm (Fin (n + 1))) : sign (extHom n π) = sign π := by
  change sign ((E n).symm.permCongr (optionCongr π)) = _
  rw [sign_permCongr, optionCongr_sign]

/-- The sign of a braid on `m + 1` strands: `sign(π_b) · (−1)^m`. -/
def braidSign (a : AnyBraid) : ℤ := (sign (permHom a.1 a.2) : ℤ) * (-1) ^ a.1

theorem braidSign_step {a b : AnyBraid} (h : MarkovStep a b) : braidSign a = braidSign b := by
  cases h with
  | conj m g b =>
    simp only [braidSign, _root_.map_mul, _root_.map_inv]
    rcases Int.units_eq_one_or (sign (permHom m g)) with hu | hu <;> simp [hu]
  | stabPos m b =>
    simp only [braidSign, _root_.map_mul, permHom_stab, permHom_σlast, sign_extHom, sign_genPerm,
      Units.val_mul, Units.val_neg, Units.val_one]
    ring
  | stabNeg m b =>
    simp only [braidSign, _root_.map_mul, permHom_stab, permHom_σlast_inv, sign_extHom,
      sign_genPerm, Units.val_mul, Units.val_neg, Units.val_one]
    ring

/-- **The sign of a closed braid.** -/
def closureSign : BraidClosure → ℤ := Quot.lift braidSign fun _ _ h => braidSign_step h

theorem closureSign_close (a : AnyBraid) : closureSign (close a) = braidSign a := rfl

@[simp] theorem closureSign_unknot : closureSign unknot = 1 := by
  rw [unknot, closureSign_close, braidSign, _root_.map_one, Perm.sign_one]
  rfl

theorem closureSign_cross {m : ℕ} (β γ : Braid m) (i : Fin m) :
    closureSign (close ⟨m, β * σ i * γ⟩) = -closureSign (close ⟨m, β * γ⟩) := by
  simp only [closureSign_close, braidSign, _root_.map_mul, permHom_σ, sign_genPerm, Units.val_mul,
    Units.val_neg, Units.val_one]
  ring

theorem closureSign_cross_inv {m : ℕ} (β γ : Braid m) (i : Fin m) :
    closureSign (close ⟨m, β * (σ i)⁻¹ * γ⟩) = -closureSign (close ⟨m, β * γ⟩) := by
  simp only [closureSign_close, braidSign, _root_.map_mul, _root_.map_inv, permHom_σ, sign_genPerm,
    Units.val_mul, Units.val_neg, Units.val_one, inv_neg, inv_one]
  ring

variable {R : Type*} [CommRing R] (q qi zinv : R) (hqi : q * qi = 1) (hz : (q - qi) * zinv = 1)

/-- **The Conway polynomial of a closed braid**, in the variable `z = q − qi`: the HOMFLYPT
polynomial at `a = 1`. -/
noncomputable def conway : BraidClosure → R := homflyAt q qi zinv 1 hqi hz

/-- The Conway skein relation `∇(L₊) − ∇(L₋) = z ∇(L₀)`. -/
theorem conway_skein (m : ℕ) (β γ : Braid m) (i : Fin m) :
    conway q qi zinv hqi hz (close ⟨m, β * σ i * γ⟩)
        - conway q qi zinv hqi hz (close ⟨m, β * (σ i)⁻¹ * γ⟩)
      = (q - qi) * conway q qi zinv hqi hz (close ⟨m, β * γ⟩) := by
  have h := homflyAt_isSkein q qi zinv 1 hqi hz m β γ i
  simpa only [one_smul, inv_one, smul_eq_mul] using h

@[simp] theorem conway_unknot : conway q qi zinv hqi hz unknot = 1 :=
  homflyAt_unknot q qi zinv 1 hqi hz

/-- **Uniqueness of the Conway polynomial.** A function on closed braids with the Conway skein
relation and value `1` at the unknot is `∇`. -/
theorem conway_unique {f : BraidClosure → R}
    (hf : ∀ (m : ℕ) (β γ : Braid m) (i : Fin m),
      f (close ⟨m, β * σ i * γ⟩) - f (close ⟨m, β * (σ i)⁻¹ * γ⟩) = (q - qi) * f (close ⟨m, β * γ⟩))
    (h1 : f unknot = 1) : f = conway q qi zinv hqi hz := by
  funext c
  have hs : IsSkein q qi (1 : Rˣ) f := by
    intro m β γ i
    simpa only [one_smul, inv_one, smul_eq_mul] using hf m β γ i
  rw [hs.eq_homfly_smul q qi zinv 1 hqi hz c, h1, smul_eq_mul, mul_one]
  rfl

/-- **The HOMFLYPT polynomial at `a = −1` is the sign times the Conway polynomial.** At
`q = i` this is Jones's `V_L(−1) = ε(L) · Δ_L(−1)` on closed braids. -/
theorem homflyAt_neg_one (c : BraidClosure) :
    homflyAt q qi zinv (-1) hqi hz c = (closureSign c : R) * conway q qi zinv hqi hz c := by
  set g : BraidClosure → R := fun c => (closureSign c : R) * conway q qi zinv hqi hz c with hg
  have hs : IsSkein q qi (-1 : Rˣ) g := by
    intro m β γ i
    have h := conway_skein q qi zinv hqi hz m β γ i
    simp only [hg, Units.smul_def, Units.val_neg, Units.val_one, inv_neg, inv_one, smul_eq_mul,
      closureSign_cross, closureSign_cross_inv, Int.cast_neg]
    linear_combination ((closureSign (close ⟨m, β * γ⟩) : R)) * h
  have := hs.eq_homfly_smul q qi zinv (-1) hqi hz c
  rw [hg] at this
  simp only [closureSign_unknot, Int.cast_one, conway_unknot, mul_one, smul_eq_mul] at this
  exact this.symm

end QOU.LinkCarrier

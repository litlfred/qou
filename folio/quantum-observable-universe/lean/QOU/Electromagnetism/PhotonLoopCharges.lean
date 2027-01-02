import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic

/-!
# One photon emitted and reabsorbed: which rules give the square of the electric charge

A state has the charges `(t, y) = (2 T, 6 Y)`, both whole, so that `6 Q = 3 t + y`. In this order
the neutrino is `(1, -3)`, the left electron `(-1, -3)`, the right one `(0, -6)`, the up quark `(1, 1)` and `(0, 4)`,
the down quark `(-1, 1)` and `(0, -2)`, the `W` boson `(2, 0)`, and the charge of the vacuum `(-1, 3)`.

* `vertex_of_neutral_neutrino`: an additive vertex that vanishes on the neutrino is a multiple of `Q`.
* `blind_vertex`: an additive vertex that does not see the component of a doublet, as every morphism of an
  elementary strand, cannot vanish on the neutrino and not on the electron.
* `screened_exchange`: the exchange of `T` and `Y` minus its part along the charge of the vacuum is `Q²` times one factor.
* `factor_free`: that factor takes every value, up to one exception, when the exchange of `Y` is free.
* `no_charge_quotient`: the crossings of `T` and `Y` pass to the quotient by the charge of the vacuum only if they are trivial.
* `hecke_on_line`: a Hecke generator acts on a line by one of two numbers, whatever the charge.

Nothing here says which rule is the photon, and no measured value occurs.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.PhotonLoopCharges

/-- Six times the electric charge of a state `(2 T, 6 Y)`. -/
def sixQ (p : ℤ × ℤ) : ℤ := 3 * p.1 + p.2

/-- An additive map of the charges is fixed by its values on `T` and on `Y`. -/
lemma additive_eq {M : Type*} [AddCommGroup M] (f : ℤ × ℤ →+ M) (p : ℤ × ℤ) :
    f p = p.1 • f (1, 0) + p.2 • f (0, 1) := by
  rw [← map_zsmul, ← map_zsmul, ← map_add]
  congr 1
  ext <;> simp

/-- **A vertex that is additive and vanishes on the neutrino is a multiple of the electric charge.** -/
theorem vertex_of_neutral_neutrino {M : Type*} [AddCommGroup M] (f : ℤ × ℤ →+ M) (h : f (1, -3) = 0) (p : ℤ × ℤ) :
    f p = sixQ p • f (0, 1) := by
  have h3 : f (1, 0) = (3 : ℤ) • f (0, 1) := by
    rw [additive_eq f (1, -3)] at h
    simp only [one_smul, neg_smul] at h
    exact add_neg_eq_zero.1 h
  rw [additive_eq f p, h3, smul_smul, ← add_smul, sixQ, mul_comm]

/-- **The table.** The square of such a vertex, with `r` its value on the unit of `Y`: neutrino, left and right electron, left and
right up quark, left and right down quark, `W` boson, proton `uud`, neutron `udd`. -/
theorem table {R : Type*} [CommRing R] (f : ℤ × ℤ →+ R) (h : f (1, -3) = 0) :
    let r := f (0, 1)
    f (1, -3) ^ 2 = 0 ∧ f (-1, -3) ^ 2 = 36 * r ^ 2 ∧ f (0, -6) ^ 2 = 36 * r ^ 2 ∧
    f (1, 1) ^ 2 = 16 * r ^ 2 ∧ f (0, 4) ^ 2 = 16 * r ^ 2 ∧
    f (-1, 1) ^ 2 = 4 * r ^ 2 ∧ f (0, -2) ^ 2 = 4 * r ^ 2 ∧
    f (2, 0) ^ 2 = 36 * r ^ 2 ∧
    f ((1, 1) + (1, 1) + (-1, 1)) ^ 2 = 36 * r ^ 2 ∧ f ((1, 1) + (-1, 1) + (-1, 1)) ^ 2 = 0 := by
  have e := fun p => vertex_of_neutral_neutrino f h p
  refine ⟨by rw [h]; ring, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    · rw [e]
      simp only [sixQ, zsmul_eq_mul, Prod.fst_add, Prod.snd_add]
      push_cast
      ring

/-- **A vertex that does not see the component of a doublet fails.** If it is additive, equal on the two components and zero on
the neutrino, it is zero on the left and on the right electron. -/
theorem blind_vertex {M : Type*} [AddCommGroup M] (f : ℤ × ℤ →+ M) (hb : f (1, -3) = f (-1, -3)) (h : f (1, -3) = 0) :
    f (-1, -3) = 0 ∧ f (0, -6) = 0 := by
  have h1 : f (-1, -3) = 0 := hb ▸ h
  refine ⟨h1, ?_⟩
  have : ((0, -6) : ℤ × ℤ) = (1, -3) + (-1, -3) := by decide
  rw [this, map_add, h, h1, add_zero]

/-- **The exchange with the direction of the vacuum removed.** `a` and `b` are the exchanges of `T` and of `Y`, and the vacuum has
the charges `(-1/2, 1/2)`, here doubled. Multiplied by the vacuum's own exchange `a + b`, what is left is `a b Q²`. -/
theorem screened_exchange {R : Type*} [CommRing R] (a b T Y : R) :
    (a + b) * (a * T ^ 2 + b * Y ^ 2) - (b * Y - a * T) ^ 2 = a * b * (T + Y) ^ 2 := by
  ring

/-- The same for two different states. -/
theorem screened_exchange_pair {R : Type*} [CommRing R] (a b T Y T' Y' : R) :
    (a + b) * (a * T * T' + b * Y * Y') - (b * Y - a * T) * (b * Y' - a * T') = a * b * (T + Y) * (T' + Y') := by
  ring

/-- **The common factor is free.** For a given exchange `a` of `T`, every `e` with `a - e` a unit is the factor
`a b / (a + b)` for one exchange `b` of `Y`. -/
theorem factor_free {R : Type*} [CommRing R] (a e : R) (h : IsUnit (a - e)) : ∃! b : R, (a + b) * e = a * b := by
  obtain ⟨v, hv⟩ := h.exists_left_inv
  refine ⟨v * (a * e), ?_, fun b hb => ?_⟩
  · change (a + v * (a * e)) * e = a * (v * (a * e))
    linear_combination (-(a * e)) * hv
  · linear_combination (-b) * hv - v * hb

/-- **The crossings do not pass to the quotient by the charge of the vacuum.** Let `(t, y)` and `(t', y')` go around each
other by `p ^ (t t') c ^ (y y')`; for `V` this is the diagonal part of the crossing. If the charge `(-1, 3)` of the vacuum goes around every state trivially, then `p = 1`
and `c ^ 3 = 1`. -/
theorem no_charge_quotient {G : Type*} [CommGroup G] (p c : G)
    (h : ∀ t y : ℤ, p ^ (-1 * t) * c ^ (3 * y) = 1) : p = 1 ∧ c ^ 3 = 1 := by
  constructor
  · simpa using h (-1) 0
  · have := h 0 1
    rw [mul_zero, zpow_zero, one_mul, mul_one] at this
    exact_mod_cast this

/-- **First order.** A line whose unit charge crosses itself by `1 + ε` with `ε² = 0` has the crossing `1 + m² ε` in charge `m`. -/
theorem first_order {R : Type*} [CommRing R] (ε : R) (h : ε ^ 2 = 0) (m : ℕ) : (1 + ε) ^ m ^ 2 = 1 + (m : R) ^ 2 * ε := by
  have key : ∀ n : ℕ, (1 + ε) ^ n = 1 + n * ε := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, ih]; push_cast; linear_combination (n : R) * h
  rw [key]; push_cast; ring

/-- **A Hecke generator does not see the charge of a line.** On copies of a line it is a number `z`, and the quadratic relation leaves
`z = q` or `z = -q⁻¹`. -/
theorem hecke_on_line {R : Type*} [CommRing R] [IsDomain R] (q : Rˣ) (z : R)
    (h : (z - q) * (z + ((q⁻¹ : Rˣ) : R)) = 0) : z = q ∨ z = -((q⁻¹ : Rˣ) : R) :=
  (mul_eq_zero.1 h).imp sub_eq_zero.1 eq_neg_of_add_eq_zero_left

/-- In particular the crossing of the empty strand with itself, which is `1`, is a Hecke generator only if `q = 1` or `q = -1`. -/
theorem hecke_on_vacuum {R : Type*} [CommRing R] [IsDomain R] (q : Rˣ)
    (h : ((1 : R) - q) * (1 + ((q⁻¹ : Rˣ) : R)) = 0) : q = 1 ∨ q = -1 := by
  rcases hecke_on_line q 1 h with h | h
  · exact .inl (Units.ext h.symm)
  · right
    have h1 : ((q⁻¹ : Rˣ) : R) = -1 := by rw [h, neg_neg]
    have h2 : q⁻¹ = -1 := Units.ext (by rw [h1]; simp)
    rw [← inv_inv q, h2, inv_neg, inv_one]

end QOU.Electromagnetism.PhotonLoopCharges

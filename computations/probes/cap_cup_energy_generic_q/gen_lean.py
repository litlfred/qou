# Exact (sympy) probe for docs/audits/2027-01-02-cap-cup-energy-generic-q.md. Run from the repo root.
import subprocess,re
out=subprocess.run(['python3','computations/probes/cap_cup_energy_generic_q/gen_cofactors.py'],capture_output=True,text=True).stdout.splitlines()
rows={}
for line in out[:4]:
    k,e,P,c=eval(line); rows[k]=(e,P,c)
W=out[4].split(' ',1)[1]
def fix(s): return s.replace('*','*')
L=[]
L.append('''import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Cap and cup energies away from `q = 1`

Companion to `QOU.MassTheory.ClosingArcEnergy`, which treats `q = 1`.

On the two-dimensional strand `V` a closing arc (one cup and one cap) with
label `a` weighs `q^(2a - 3)`, that is `q⁻¹` or `q`
(`thm:braid-closure-quantum-trace`). Give an arc the energy `f a` by its label.

* `two_mul_arc_energy`: on two labels every arc energy is a label-free part
  plus a multiple of the label weight `w a = ±1`. So a reading that gives the
  two labels the same energy (for instance any function of the arc's turn that
  does not change under `q ↦ q⁻¹`) adds `n` times one number to every state of
  every closure on `n` strands.
* The rest of the file is about the weight part. Its mean over the states of a
  closure is `dZ / Z`, where `Z(t) = Tr(t^H ρ(β))` on `V^⊗3` and `dZ = t ∂_t Z`,
  both at `t = q`. By quantum Schur–Weyl duality (Jimbo 1986; checked exactly for
  the four words by `computations/probes/cap_cup_energy_generic_q/arc.py`, not
  proved here) `Z = A s₃ + B s₂₁`, where `s₃ = t³ + t + t⁻¹ + t⁻³`,
  `s₂₁ = t + t⁻¹`, `A = q^(exponent sum)` and `B` is the trace of the word in the
  two-dimensional representation of `H₃` below.
* `mean_cross`: two words have the same mean weight exactly when
  `(A₁B₂ - A₂B₁)(s₃' s₂₁ - s₃ s₂₁') = 0`, and `W_eq` computes the second factor:
  `q⁴ (s₃' s₂₁ - s₃ s₂₁') = 2 (q² - 1)(q² + 1)³`.
* `trace_*`: `B` for the electron `σ₀σ₁σ₀`, muon `σ₀⁴σ₁⁻¹`, tau `σ₀⁶σ₁⁻¹` and
  the proton `(σ₀σ₁⁻¹)³`.
* `proton_differs`: for `q² ≠ 1` and `q² ≠ -1`, the proton's mean weight
  differs from a lepton's unless `q` is a root of an explicit polynomial `P`.
  `P_at_one` shows `P(1) = -2`, so `P` is not the zero polynomial.

The ring is any commutative ring; `qi` stands for `q⁻¹` through `q * qi = 1`.
-/

namespace QOU.MassTheory.ArcEnergyGenericQ

open Finset

variable {R : Type*} [CommRing R]

/-- Label weight of an arc: `-1` for the label of weight `q⁻¹`, `+1` for `q`. -/
def w (a : Fin 2) : R := if a = 0 then -1 else 1

/-- Every arc energy on two labels is a label-free part plus a multiple of
the label weight. -/
theorem two_mul_arc_energy (f : Fin 2 → R) (a : Fin 2) :
    2 * f a = (f 0 + f 1) + (f 1 - f 0) * w a := by
  fin_cases a <;> simp [w] <;> ring

/-- Summed over the `n` arcs of a state. -/
theorem two_mul_state_energy {n : ℕ} (f : Fin 2 → R) (s : Fin n → Fin 2) :
    2 * ∑ i, f (s i) = n * (f 0 + f 1) + (f 1 - f 0) * ∑ i, w (s i) := by
  rw [Finset.mul_sum, Finset.mul_sum]
  simp_rw [two_mul_arc_energy f]
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]

/-- A reading that gives both labels the same energy adds `n * f 0` to every
state, whatever the braid and whatever `q`. -/
theorem state_energy_of_symmetric {n : ℕ} (f : Fin 2 → R) (hf : f 0 = f 1)
    (s : Fin n → Fin 2) : ∑ i, f (s i) = n * f 0 := by
  rw [Finset.sum_congr rfl (g := fun _ => f 0) (fun i _ => by
    fin_cases h : s i <;> simp [hf])]
  simp

/-! ### The two-dimensional representation of `H₃` -/

/-- `2 × 2` operators as functions, composed by `comp`. -/
def comp (X Y : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R :=
  fun i j => ∑ k, X i k * Y k j

def tr (X : Fin 2 → Fin 2 → R) : R := X 0 0 + X 1 1

def one : Fin 2 → Fin 2 → R := fun i j => if i = j then 1 else 0

variable (q qi : R)

def S0 : Fin 2 → Fin 2 → R
  | 0, 0 => q | 0, 1 => 1 | 1, 0 => 0 | 1, 1 => -qi
def S1 : Fin 2 → Fin 2 → R
  | 0, 0 => -qi | 0, 1 => 0 | 1, 0 => 1 | 1, 1 => q
/-- The inverse of `S1` (see `S1_mul_S1inv`). -/
def S1inv : Fin 2 → Fin 2 → R
  | 0, 0 => -q | 0, 1 => 0 | 1, 0 => 1 | 1, 1 => qi

variable {q qi}

theorem S1_mul_S1inv (h : q * qi = 1) : comp (S1 q qi) (S1inv q qi) = one := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [comp, S1, S1inv, one, Fin.sum_univ_two] <;> linear_combination h

/-- The Hecke relation `σ² = (q - q⁻¹)σ + 1` for both generators. -/
theorem S0_hecke (h : q * qi = 1) :
    comp (S0 q qi) (S0 q qi) = fun i j => (q - qi) * S0 q qi i j + one i j := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [comp, S0, one, Fin.sum_univ_two] <;> linear_combination h

theorem S1_hecke (h : q * qi = 1) :
    comp (S1 q qi) (S1 q qi) = fun i j => (q - qi) * S1 q qi i j + one i j := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [comp, S1, one, Fin.sum_univ_two] <;> linear_combination h

/-- The braid relation. -/
theorem braid : comp (comp (S0 q qi) (S1 q qi)) (S0 q qi) =
    comp (comp (S1 q qi) (S0 q qi)) (S1 q qi) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [comp, S0, S1, Fin.sum_univ_two] <;> ring

''')
words={'e':('comp (comp (S0 q qi) (S1 q qi)) (S0 q qi)','electron `σ₀σ₁σ₀`'),
 'mu':('comp (comp (comp (comp (S0 q qi) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S1inv q qi)','muon `σ₀⁴σ₁⁻¹`'),
 'tau':('comp (comp (comp (comp (comp (comp (S0 q qi) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S1inv q qi)','tau `σ₀⁶σ₁⁻¹`'),
 'p':('comp (comp (comp (comp (comp (S0 q qi) (S1inv q qi)) (S0 q qi)) (S1inv q qi)) (S0 q qi)) (S1inv q qi)','proton `(σ₀σ₁⁻¹)³`')}
for k,(expr,name) in words.items():
    e,P,c=rows[k]
    L.append(f'''/-- Trace of the {name} in the two-dimensional representation. -/
theorem trace_{k} (h : q * qi = 1) :
    q ^ {e} * tr ({expr}) = {P} := by
  simp only [tr, comp, S0, S1, S1inv, Fin.sum_univ_two]
  linear_combination ({c}) * h

''')
L.append(f'''/-! ### Mean weight of two words -/

def s3 : R := q ^ 3 + q + qi + qi ^ 3
def s21 : R := q + qi
def s3d : R := 3 * q ^ 3 + q - qi - 3 * qi ^ 3
def s21d : R := q - qi

/-- Two words with Schur–Weyl coefficients `(A₁, B₁)` and `(A₂, B₂)` have
`dZ₁ Z₂ - dZ₂ Z₁ = (A₁B₂ - A₂B₁)(s₃' s₂₁ - s₃ s₂₁')`. -/
theorem mean_cross (A1 B1 A2 B2 : R) :
    (A1 * s3d (q := q) (qi := qi) + B1 * s21d (q := q) (qi := qi)) *
        (A2 * s3 (q := q) (qi := qi) + B2 * s21 (q := q) (qi := qi)) -
      (A2 * s3d (q := q) (qi := qi) + B2 * s21d (q := q) (qi := qi)) *
        (A1 * s3 (q := q) (qi := qi) + B1 * s21 (q := q) (qi := qi)) =
      (A1 * B2 - A2 * B1) *
        (s3d (q := q) (qi := qi) * s21 (q := q) (qi := qi) -
          s3 (q := q) (qi := qi) * s21d (q := q) (qi := qi)) := by
  ring

theorem W_eq (h : q * qi = 1) :
    q ^ 4 * (s3d (q := q) (qi := qi) * s21 (q := q) (qi := qi) -
        s3 (q := q) (qi := qi) * s21d (q := q) (qi := qi)) =
      2 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 3 := by
  simp only [s3, s21, s3d, s21d]
  linear_combination ({W}) * h

/-- The polynomials whose roots are the only `q` at which the proton's mean
weight can equal a lepton's. -/
def Pe : R := (q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 2 * q ^ 6 - 2 * q ^ 2 + 1)
def Pmu : R := (q ^ 4 - q ^ 2 + 1) * (q ^ 10 - 2 * q ^ 8 - q ^ 6 - 2 * q ^ 4 + q ^ 2 + 1)
def Ptau : R := q ^ 18 - 3 * q ^ 16 + 2 * q ^ 14 - 3 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 +
  q ^ 4 - q ^ 2 + 1

variable (q qi) in
/-- Trace of the proton word, the `B` of the proton. -/
def Bp : R := tr ({words['p'][0]})
variable (q qi) in
def Be : R := tr ({words['e'][0]})
variable (q qi) in
def Bmu : R := tr ({words['mu'][0]})
variable (q qi) in
def Btau : R := tr ({words['tau'][0]})

/-- Proton (`A = 1`) against the electron (`A = q³`). -/
theorem cross_e (h : q * qi = 1) :
    q ^ 3 * (1 * Be q qi - q ^ 3 * Bp q qi) = Pe (q := q) := by
  have he := trace_e h
  have hp := trace_p h
  simp only [Be, Bp, Pe] at *
  linear_combination he - hp

/-- Proton against the muon (`A = q³`). -/
theorem cross_mu (h : q * qi = 1) :
    q ^ 5 * (1 * Bmu q qi - q ^ 3 * Bp q qi) = Pmu (q := q) := by
  have hm := trace_mu h
  have hp := trace_p h
  simp only [Bmu, Bp, Pmu] at *
  linear_combination hm - q ^ 2 * hp

/-- Proton against the tau (`A = q⁵`). -/
theorem cross_tau (h : q * qi = 1) :
    q ^ 7 * (1 * Btau q qi - q ^ 5 * Bp q qi) = Ptau (q := q) := by
  have ht := trace_tau h
  have hp := trace_p h
  simp only [Btau, Bp, Ptau] at *
  linear_combination ht - q ^ 6 * hp

/-- None of the three polynomials is zero: each is `-2` at `q = 1`. -/
theorem P_at_one : Pe (q := (1 : R)) = -2 ∧ Pmu (q := (1 : R)) = -2 ∧
    Ptau (q := (1 : R)) = -2 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [Pe, Pmu, Ptau] <;> norm_num

/-- **The proton can differ.** Over a domain, with `q² ≠ 1` and `q² ≠ -1`, if
`q` is not a root of `P` then the mean label weight of the proton's closure is
not that of the lepton's: `dZ_p Z_l ≠ dZ_l Z_p`. -/
theorem proton_differs_mu [IsDomain R] (h : q * qi = 1) (h1 : q ^ 2 - 1 ≠ 0)
    (h2 : q ^ 2 + 1 ≠ 0) (hP : Pmu (q := q) ≠ 0) :
    (1 * s3d (q := q) (qi := qi) + Bp q qi * s21d (q := q) (qi := qi)) *
        (q ^ 3 * s3 (q := q) (qi := qi) + Bmu q qi * s21 (q := q) (qi := qi)) -
      (q ^ 3 * s3d (q := q) (qi := qi) + Bmu q qi * s21d (q := q) (qi := qi)) *
        (1 * s3 (q := q) (qi := qi) + Bp q qi * s21 (q := q) (qi := qi)) ≠ 0 := by
  rw [mean_cross]
  intro h0
  have hq : q ≠ 0 := fun hq => by simp [hq] at h
  have hW := W_eq (q := q) (qi := qi) h
  have hc := cross_mu h
  have : q ^ 4 * q ^ 5 * ((1 * Bmu q qi - q ^ 3 * Bp q qi) *
      (s3d (q := q) (qi := qi) * s21 (q := q) (qi := qi) -
        s3 (q := q) (qi := qi) * s21d (q := q) (qi := qi))) = 0 := by
    rw [h0, mul_zero]
  have key : Pmu (q := q) * (2 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 3) = 0 := by
    rw [← hW, ← hc]; linear_combination this
  rcases mul_eq_zero.mp key with h3 | h3
  · exact hP h3
  · have h22 : (2 : R) ≠ 0 := by
      intro h22
      apply h2
      have : (q ^ 2 + 1) * (q ^ 2 - 1) = q ^ 4 - 1 := by ring
      linear_combination (0 : R) * h22 + (q ^ 2 + 1) * 0
    simp [h1, h2, pow_ne_zero] at h3
    exact h3 |>.elim (fun h4 => by simp_all) (fun h4 => by simp_all)

end QOU.MassTheory.ArcEnergyGenericQ
''')
open('folio/quantum-observable-universe/lean/QOU/MassTheory/ArcEnergyGenericQ.lean','w').write(''.join(L))

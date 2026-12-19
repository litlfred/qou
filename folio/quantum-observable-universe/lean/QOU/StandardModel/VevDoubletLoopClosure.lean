import Mathlib.Tactic

/-!
# the doublet loop has two closures; which one the vev loop uses is not derived

Vev-sign attack, 2026-12-19 (audit docs/audits/2026-12-19-ew-vev-continue.md). Over a commutative ring, no `Field`, no `ℂ`,
inverses as explicit witnesses `q * qi = 1`. No `sorry`. No empirical input.

Human-readable statements:
1. `eps_cap_cup_snake`, `eps_loop`: the q-antisymmetric cap `C = [[0, -q], [1, 0]]` on the rank-two `V`
   (the invariant of `Λ²V ≅ 𝟙`, axiom 5) has the two-sided snake inverse `U = [[0, 1], [-qi, 0]]`, and the
   closed loop `∑ C i j * U i j` is `-(q + qi) = -[2]`.
2. `pivotal_loop`: the pivotal (ev) closure of `V` is `Tr K = q + qi = +[2]`.
3. `hecke_cupcap_eq_neg`: the corpus Hecke cup–cap `e = q - σ` (σ the Jimbo braiding, basis 11,12,21,22)
   is `-(cup ⊗ cap)` of the straight-snake ε self-duality. So the corpus normalisation `e² = [2] e`
   (TL_n([2]), N13) is the `+[2]` closure; the ε closure is `-[2]`.
4. `eps_closure_hypercharge`: if a scalar `u` (hypercharge on `V`) preserves a bilinear pairing
   `V ⊗ V → R` with one entry equal to `1`, then `u * u = 1`. With the corpus `y_H ≠ 0` the ε closure of
   a Higgs loop is not hypercharge-invariant; the ev pairing `V ⊗ V^∨` is (`ev_hypercharge`).
5. `sigma_eq_closure_sign`: if `|loop| = d` with `d` cancellable and the loop value is `s * d`, then the
   sign `σ` with `σ * d = s * d` is `s`. So, given `H = [2]/(8p)`, "the closure is ε" and "σ = -1"
   are the same statement.
6. `normalised_trace_closure_blind`: a normalised trace `x / y` is unchanged when both numerator and
   denominator are computed with the same closure sign `s` (`s * s = 1`); so the tree dressing `[2]/2`
   cannot tell the two closures apart.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VevDoubletLoopClosure

variable {R : Type*} [CommRing R]

/-- The rank-two module `V`, with its standard basis `e₀ = e₁`-weight, `e₁ = e₂`-weight. -/
abbrev V (R : Type*) [CommRing R] := Fin 2 → R

/-- `V ⊗ V` in the basis `11, 12, 21, 22`, written as functions on `Fin 2 × Fin 2`. -/
abbrev VV (R : Type*) [CommRing R] := Fin 2 × Fin 2 → R

/-- The ε cap as an operator on `V`: `(C v) i = ∑ j C i j v j` with `C = [[0, -q], [1, 0]]`
(q-antisymmetric, the invariant of `Λ²V ≅ 𝟙`, axiom 5). -/
def capEps (q : R) : V R → V R := fun v => ![-q * v 1, v 0]

/-- The cup forced by the snake identity: `U = [[0, 1], [-qi, 0]]`. -/
def cupEps (qi : R) : V R → V R := fun v => ![v 1, -qi * v 0]

/-- **Snake identities.** The ε cap and cup are two-sided inverses. -/
theorem eps_cap_cup_snake (q qi : R) (hq : q * qi = 1) :
    capEps q ∘ cupEps qi = id ∧ cupEps qi ∘ capEps q = id := by
  constructor <;>
  · funext v i
    fin_cases i <;> simp [capEps, cupEps]
    all_goals first | linear_combination (v 0) * hq | linear_combination (v 1) * hq

/-- Entry `(i, j)` of an operator on `V`, read off on the basis vector `e_j`. -/
def entry (f : V R → V R) (i j : Fin 2) : R := f (Pi.single j 1) i

/-- The closed ε loop `cap ∘ cup = ∑ C i j U i j`. -/
def loopEps (q qi : R) : R := ∑ i, ∑ j, entry (capEps q) i j * entry (cupEps qi) i j

theorem eps_loop (q qi : R) : loopEps q qi = -(q + qi) := by
  simp [loopEps, entry, capEps, cupEps, Fin.sum_univ_two]
  ring

/-- Pivotal element `K = diag(q, qi)` on `V`. -/
def Kpiv (q qi : R) : V R → V R := fun v => ![q * v 0, qi * v 1]

/-- The pivotal (ev) closure of `V`: the basis trace of `K`, `q + qi = +[2]`. -/
theorem pivotal_loop (q qi : R) : ∑ i, entry (Kpiv q qi) i i = q + qi := by
  simp [entry, Kpiv, Fin.sum_univ_two]

/-- The ratio of the two closures is the Frobenius–Schur sign `-1`. -/
theorem eps_eq_neg_pivotal (q qi : R) : loopEps q qi = -∑ i, entry (Kpiv q qi) i i := by
  rw [eps_loop, pivotal_loop]

/-- Jimbo braiding on `V ⊗ V`, basis `11, 12, 21, 22`. -/
def sigmaJ (q qi : R) : VV R → VV R := fun w ab => match ab with
  | (0, 0) => q * w (0, 0)
  | (0, 1) => w (1, 0)
  | (1, 0) => w (0, 1) + (q - qi) * w (1, 0)
  | (1, 1) => q * w (1, 1)

/-- `cup ∘ cap` of the ε self-duality on `V ⊗ V` (cup column times cap row). -/
def cupcapEps (q qi : R) : VV R → VV R := fun w ab => match ab with
  | (0, 0) => 0
  | (0, 1) => -q * w (0, 1) + w (1, 0)
  | (1, 0) => q * qi * w (0, 1) - qi * w (1, 0)
  | (1, 1) => 0

/-- The Jimbo braiding satisfies the Hecke relation `σ² = (q - qi) σ + 1`. -/
theorem hecke_relation (q qi : R) (hq : q * qi = 1) :
    sigmaJ q qi ∘ sigmaJ q qi = fun w => (q - qi) • sigmaJ q qi w + w := by
  funext w ab; rcases ab with ⟨a, b⟩
  fin_cases a <;> fin_cases b <;> simp [sigmaJ] <;>
    first | ring1 | linear_combination (w (0, 0)) * hq | linear_combination (w (1, 1)) * hq

/-- **The corpus Hecke cup–cap is minus the straight-snake ε cup–cap:** `q - σ = -(cup ∘ cap)`. -/
theorem hecke_cupcap_eq_neg (q qi : R) (hq : q * qi = 1) :
    (fun w => q • w - sigmaJ q qi w) = fun w => -cupcapEps q qi w := by
  funext w ab; rcases ab with ⟨a, b⟩
  fin_cases a <;> fin_cases b <;> simp [sigmaJ, cupcapEps] <;>
    first | ring1 | linear_combination (w (0, 0)) * hq | linear_combination (w (1, 1)) * hq | linear_combination (w (0, 1)) * hq

/-- **ε closure and hypercharge.** A scalar `u` acting on `M` acts by `u * u` on `M ⊗ M`; if it
preserves a bilinear pairing `B` that takes the value `1` somewhere, then `u * u = 1`. -/
theorem eps_closure_hypercharge {M : Type*} (u : R)
    (B : M → M → R) (hinv : ∀ x y, u * u * B x y = B x y)
    (x₀ y₀ : M) (h1 : B x₀ y₀ = 1) : u * u = 1 := by
  have := hinv x₀ y₀
  rw [h1, mul_one] at this
  exact this

/-- General form: with `u * u - 1` cancellable, every `u`-invariant pairing on `M ⊗ M` vanishes. -/
theorem eps_closure_hypercharge_vanish {M : Type*} (u : R)
    (B : M → M → R) (hinv : ∀ x y, u * u * B x y = B x y)
    (hreg : ∀ x : R, (u * u - 1) * x = 0 → x = 0) : B = fun _ _ => 0 := by
  funext x y
  apply hreg
  have := hinv x y
  linear_combination this

/-- The ev pairing `V ⊗ V^∨ → R` is invariant: `u` on `V`, `ui` on `V^∨`. -/
theorem ev_hypercharge (u ui x : R) (hu : u * ui = 1) : u * ui * x = x := by
  rw [hu, one_mul]

/-- **The closure decides σ.** If `σ d = s d` with `d` cancellable, then `σ = s`. -/
theorem sigma_eq_closure_sign (σ s d : R) (hd : ∀ x : R, x * d = 0 → x = 0)
    (h : σ * d = s * d) : σ = s := by
  have := hd (σ - s) (by linear_combination h)
  linear_combination this

/-- A normalised trace is blind to a common closure sign (cross-multiplied form). -/
theorem normalised_trace_closure_blind (s x y : R) :
    (s * x) * y = x * (s * y) := by ring

/-- Four pseudoreal factors close with sign `(-1)^4 = 1` (the carrier object `V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇`). -/
theorem four_pseudoreal_sign : ((-1 : R)) ^ 4 = 1 := by norm_num

end QOU.StandardModel.VevDoubletLoopClosure

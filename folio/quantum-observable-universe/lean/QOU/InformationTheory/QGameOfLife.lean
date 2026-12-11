import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic

/-!
# `QOU.Information.QGameOfLife` — Convention-D $q$-Game of Life Algebra (`prop:q-game-of-life`, `qou-nmqd` & `qou-54tg`)

Compiled library formalisation of `prop:q-game-of-life` (`q-game-of-life.md`, `q-game-of-life-proof.md`),
resolving the Lean/narrative divergences of beans `qou-nmqd` and `qou-54tg` over `[CommRing R]`
(`0 sorry`, `0` `[Field]` binders, `0` `Real.*`, `0` self-assuming projections):

1. **§1 — Hecke Crossing Invertibility vs Non-Involutivity & Non-Unitarity (`qou-54tg`, `qou-nmqd` Finding 2):**
   - From the quadratic Hecke relation `σ^2 = (q - q⁻¹) • σ + 1` over `[CommRing R]` (`q : Rˣ`),
     constructs the explicit inverse `heckeCrossingInv q σ = σ - (q - q⁻¹) • 1` and proves
     two-sided invertibility (`σ * σ_inv = 1 ∧ σ_inv * σ = 1`, hence `IsUnit σ`).
   - Proves `heckeCrossingInv q σ = σ ↔ (q : R) = ((q⁻¹ : Rˣ) : R)` (assuming `1 : A` is `R`-torsion-free,
     or directly in `R`): away from `q = q⁻¹`, the crossing is **not** an involution (`qou-54tg`),
     and its quadratic eigenvalues `(q, -q⁻¹)` do not lie on the unit circle for `q^2 ≠ 1`
     (`heckeEigenvalues_not_unit_sq_at_two`, `qou-nmqd` Finding 2).

2. **§2 — Multi-Gate Automaton Tick & Reverse-Order Circuit Inversion (`QOU.Information.qGameOfLife`):**
   - Replaces the former self-assuming `qGameOfLife T := T` (`hT ↦ hT`) stub with genuine list-level
     gate composition:
     * `qGameOfLifeAlgebraTick words = words.prod` in any ring `A`, proving by list induction that
       a product of Hecke crossings has explicit reverse-order two-sided inverse
       `(words.reverse.map inv).prod` (`qGameOfLifeAlgebraTick_isUnit`);
     * `qGameOfLife localGates` (`lean.ref` target `QOU.Information.qGameOfLife`), proving by list
       induction that `qGameOfLife invGates.reverse` is a two-sided inverse of `qGameOfLife localGates`
       whenever `(localGates, invGates)` are pairwise inverse gates (`qGameOfLife_bijective_of_gate_inverses`),
       establishing reversibility without assuming `Function.Involutive` or unitarity.

3. **§3 — Convention-D Well-Definedness Amplitudes (`qou-nmqd` Finding 1 & 2026-08-30 Owner Ruling):**
   - Encodes division-free cleared numerators and denominators of the Convention-D (`z = q^3/(q^2+1)`)
     Toffoli amplitudes (`q-game-of-life.md` eqs.):
     $$P_{7,7}^D(q) = \frac{q^3(q^4 + 1)}{(q^2 + 1)^2}, \qquad
       P_{7,6}^D(q) = -\frac{(q - 1)(q + 1)(q^6 + q^4 + 2q^2 + 1)}{2q(q^2 + 1)^2}.$$
   - **`toffoliDiagD_pos_everywhere`**: for every `q > 0` in any strict ordered commutative ring `R`,
     both `0 < toffoliDiagNumD q` and `0 < toffoliDiagDenD q` (witnessed at `q = 1/3 ∈ ℚ` below the
     retired Convention-C `1/φ^2` mark: `P_{7,7}^D` has **no** positive root).
   - **`toffoliQAndD_eq_zero_iff_eq_one` & `toffoliQAndD_ne_zero_iff_ne_one`**: for every `q > 0`,
     `0 < toffoliQAndDenD q` and `toffoliQAndNumD q = 0 ↔ q = 1`, establishing the exact well-definedness
     domain `q ≠ 1` (containing the aether `q_0 > 1`).
   - **`toffoliQAndD_sign_dichotomy`**: proves `0 < toffoliQAndNumD q` on `0 < q < 1` and
     `toffoliQAndNumD q < 0` on `1 < q`, recording why strict positivity vs non-vanishing give
     opposite verdicts on `q > 1`.
   - **`toffoliQAndNumD_laurent_ne_zero` & `qGameOfLife_stable`**: proves non-vanishing in
     `R_q = LaurentPolynomial ℤ`.

-- Ref: [leitner2026] prop:q-game-of-life
-- Ref: [bennett1973], [toffoli1980], [fredkin1982], [pena2022], [shi2002], [aharonov2003]
-/

namespace QOU.Information

/-! ## §1 — Hecke Crossing Explicit Inverse, Non-Involutivity & Eigenvalue Modulus -/

section HeckeCrossingInvertibility

/-- Explicit inverse candidate `σ - (q - q⁻¹) • 1` for a Hecke generator satisfying
`σ^2 = (q - q⁻¹) • σ + 1` (`q-game-of-life.md` item 4). -/
def heckeCrossingInv {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (q : Rˣ) (σ : A) : A :=
  σ - ((q : R) - ((q⁻¹ : Rˣ) : R)) • (1 : A)

/-- **Two-Sided Invertibility from the Hecke Quadratic Relation (`0 sorry`, `[CommRing R]`):**
Whenever `σ^2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1`, `heckeCrossingInv q σ` is both a right and a
left inverse of `σ`, so `IsUnit σ` holds without any unitarity or involutivity assumption. -/
theorem heckeCrossing_mul_inv_and_inv_mul
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (q : Rˣ) {σ : A}
    (hquad : σ ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1) :
    σ * heckeCrossingInv q σ = 1 ∧
    heckeCrossingInv q σ * σ = 1 ∧
    IsUnit σ := by
  set h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
  have hright : σ * (σ - h • (1 : A)) = 1 := by
    rw [mul_sub, ← sq, hquad, Algebra.mul_smul_comm, mul_one, add_sub_cancel_left]
  have hleft : (σ - h • (1 : A)) * σ = 1 := by
    rw [sub_mul, ← sq, hquad, Algebra.smul_mul_assoc, one_mul, add_sub_cancel_left]
  exact ⟨hright, hleft, ⟨⟨σ, heckeCrossingInv q σ, hright, hleft⟩, rfl⟩⟩

/-- **Involutivity Criterion (`qou-54tg`):** in a faithful `R`-algebra (`Function.Injective (algebraMap R A)`),
`heckeCrossingInv q σ = σ` holds if and only if `(q : R) = ((q⁻¹ : Rˣ) : R)`. -/
theorem heckeCrossing_involutive_iff_classical
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (hinj : Function.Injective (algebraMap R A))
    (q : Rˣ) (σ : A) :
    heckeCrossingInv q σ = σ ↔ (q : R) = ((q⁻¹ : Rˣ) : R) := by
  unfold heckeCrossingInv
  rw [sub_eq_self, ← Algebra.algebraMap_eq_smul_one, ← map_zero (algebraMap R A),
    hinj.eq_iff, sub_eq_zero]

/-- Concrete non-involutivity & non-unitarity witness at `q = 2 ∈ ℚˣ`:
`2 ≠ 2⁻¹` (so `heckeCrossingInv` ≠ `σ`) and the Hecke eigenvalues `(q, -q⁻¹) = (2, -1/2)` do NOT have
unit square (`2^2 ≠ 1`), forbidding orthogonality/unitarity (`qou-nmqd` Finding 2). -/
theorem heckeCrossing_not_involutive_nor_unit_eigenvalues_at_two :
    let q2 : ℚˣ := ⟨2, 1 / 2, by norm_num, by norm_num⟩
    ((q2 : ℚ) ≠ ((q2⁻¹ : ℚˣ) : ℚ)) ∧
    ((q2 : ℚ) ^ 2 ≠ 1) ∧
    ((-((q2⁻¹ : ℚˣ) : ℚ)) ^ 2 ≠ 1) := by
  intro q2
  change (2 : ℚ) ≠ 1 / 2 ∧ (2 : ℚ) ^ 2 ≠ 1 ∧ (-(1 / 2 : ℚ)) ^ 2 ≠ 1
  norm_num

/-- **Shifted crossings are units (`0 sorry`, `[CommRing R]`):** if `σ² = hσ + 1` then
`(σ + d)(σ − (h + d)) = (1 − dh − d²)·1` on both sides, so `σ + d` is a unit as soon as the scalar
`1 − dh − d²` is a unit of `R`. With `h = q − q⁻¹` this scalar factors as `−(q + d)(d − q⁻¹)`
(`heckeShift_scalar_factor`), the product of the two eigenvalues `q + d` and `−q⁻¹ + d` of `σ + d`. -/
theorem heckeShift_mul_eq
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (h d : R) {σ : A} (hquad : σ ^ 2 = h • σ + 1) :
    (σ + d • (1 : A)) * (σ - (h + d) • (1 : A)) = (1 - d * h - d ^ 2) • (1 : A) ∧
    (σ - (h + d) • (1 : A)) * (σ + d • (1 : A)) = (1 - d * h - d ^ 2) • (1 : A) := by
  have hσ : σ * σ = algebraMap R A h * σ + 1 := by rw [← sq, hquad, Algebra.smul_def]
  have hcD : σ * algebraMap R A d = algebraMap R A d * σ := (Algebra.commutes d σ).symm
  have hcH : σ * algebraMap R A h = algebraMap R A h * σ := (Algebra.commutes h σ).symm
  have hHD : algebraMap R A h * algebraMap R A d = algebraMap R A d * algebraMap R A h := by
    rw [← map_mul, ← map_mul, mul_comm]
  simp only [Algebra.smul_def, mul_one, map_sub, map_add, map_mul, map_one, sq]
  constructor
  · simp only [add_mul, mul_add, mul_sub, hσ, hcD, hcH]
    abel
  · simp only [add_mul, mul_add, sub_mul, hσ, hcD, hHD]
    abel

/-- `1 − d(q − q⁻¹) − d² = −(q + d)(d − q⁻¹)` for a unit `q`: the scalar of `heckeShift_mul_eq` is
minus the product of the two eigenvalues of the shifted crossing. -/
theorem heckeShift_scalar_factor {R : Type*} [CommRing R] (q : Rˣ) (d : R) :
    1 - d * ((q : R) - ((q⁻¹ : Rˣ) : R)) - d ^ 2 = -(((q : R) + d) * (d - ((q⁻¹ : Rˣ) : R))) := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  linear_combination -hqq

/-- **A shifted crossing is a unit when both shifted eigenvalues are** (`[CommRing R]`):
`IsUnit (q + d)` and `IsUnit (d − q⁻¹)` give `IsUnit (σ + d)`. -/
theorem heckeShift_isUnit
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (q : Rˣ) (d : R) {σ : A}
    (hquad : σ ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1)
    (h1 : IsUnit ((q : R) + d)) (h2 : IsUnit (d - ((q⁻¹ : Rˣ) : R))) :
    IsUnit (σ + d • (1 : A)) := by
  set h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
  obtain ⟨hR, hL⟩ := heckeShift_mul_eq h d hquad
  have hc : IsUnit (1 - d * h - d ^ 2) := by
    rw [heckeShift_scalar_factor q d]; exact (h1.mul h2).neg
  obtain ⟨u, hu⟩ := hc
  refine ⟨⟨σ + d • (1 : A), ((↑u⁻¹ : R)) • (σ - (h + d) • (1 : A)), ?_, ?_⟩, rfl⟩
  · rw [mul_smul_comm, hR, smul_smul, ← hu, Units.inv_mul, one_smul]
  · rw [smul_mul_assoc, hL, smul_smul, ← hu, Units.inv_mul, one_smul]

/-- **The shifts of the `q`-Toffoli factors are units for every `q > 0`** (ordered commutative ring
in which positive elements are units, e.g. any ordered field): for `d` between `0` and
`−(q − q⁻¹) = q⁻¹ − q`, the shifted eigenvalue `q + d` lies between `q` and `q⁻¹`, so is positive, and
`d − q⁻¹` lies between `−q⁻¹` and `−q`, so is negative; hence `σ + d` is a unit. This covers
the three shifts `d ∈ {0, −ħ/2, −ħ}` of `prop:toffoli-lp-stability` item 4. The field step
"positive implies invertible" is the named hypothesis `hunit`. -/
theorem heckeShift_isUnit_of_between
    {K A : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Ring A] [Algebra K A]
    (hunit : ∀ x : K, 0 < x → IsUnit x)
    (q : Kˣ) (hq : 0 < (q : K)) (d : K) {σ : A}
    (hquad : σ ^ 2 = ((q : K) - ((q⁻¹ : Kˣ) : K)) • σ + 1)
    (hd : (0 ≤ d ∧ d ≤ ((q⁻¹ : Kˣ) : K) - q) ∨ (((q⁻¹ : Kˣ) : K) - q ≤ d ∧ d ≤ 0)) :
    IsUnit (σ + d • (1 : A)) := by
  have hqi : 0 < ((q⁻¹ : Kˣ) : K) := by
    have hmul : (0 : K) < (q : K) * ((q⁻¹ : Kˣ) : K) := by rw [q.mul_inv]; exact one_pos
    exact pos_of_mul_pos_right hmul hq.le
  have hpos : 0 < (q : K) + d := by rcases hd with ⟨h0, h1⟩ | ⟨h0, h1⟩ <;> linarith
  have hneg : 0 < ((q⁻¹ : Kˣ) : K) - d := by rcases hd with ⟨h0, h1⟩ | ⟨h0, h1⟩ <;> linarith
  have h2 : IsUnit (d - ((q⁻¹ : Kˣ) : K)) := by
    rw [← neg_sub]; exact (hunit _ hneg).neg
  exact heckeShift_isUnit q d hquad (hunit _ hpos) h2

/-- **All-proton Toffoli factorisation:** if `σ₀² = hσ₀ + 1` then `σ₁ + hσ₀σ₁ = σ₀²σ₁`, so the all-proton
`T_q` is a product of two crossings and hence a unit. -/
theorem toffoli_allProton_eq_sq_mul
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (h : R) {σ₀ σ₁ : A} (hquad : σ₀ ^ 2 = h • σ₀ + 1) :
    σ₁ + h • (σ₀ * σ₁) = σ₀ ^ 2 * σ₁ := by
  rw [hquad, add_mul, one_mul, smul_mul_assoc, add_comm]

/-- **Every product of shifted crossings is a unit** (`prf:q-game-of-life`, Toffoli factors): a
`q`-Toffoli gate written as a product of factors `σᵢ + dᵢ`, each `σᵢ` a Hecke crossing and each shift
`dᵢ` between `0` and `q⁻¹ − q`, is a unit for every `q > 0`, over any ordered commutative ring in which
positive elements are units (`hunit`; every ordered field). -/
theorem qToffoli_factors_isUnit
    {K A : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Ring A] [Algebra K A]
    (hunit : ∀ x : K, 0 < x → IsUnit x)
    (q : Kˣ) (hq : 0 < (q : K)) (factors : List (A × K))
    (hfac : ∀ p ∈ factors, p.1 ^ 2 = ((q : K) - ((q⁻¹ : Kˣ) : K)) • p.1 + 1 ∧
      ((0 ≤ p.2 ∧ p.2 ≤ ((q⁻¹ : Kˣ) : K) - q) ∨ (((q⁻¹ : Kˣ) : K) - q ≤ p.2 ∧ p.2 ≤ 0))) :
    IsUnit (factors.map (fun p => p.1 + p.2 • (1 : A))).prod := by
  induction factors with
  | nil => simp
  | cons p ps ih =>
    rw [List.map_cons, List.prod_cons]
    obtain ⟨hquad, hd⟩ := hfac p (by simp)
    exact (heckeShift_isUnit_of_between hunit q hq p.2 hquad hd).mul
      (ih (fun x hx => hfac x (by simp [hx])))

end HeckeCrossingInvertibility

/-! ## §2 — Multi-Gate Automaton Tick & Reverse-Order Circuit Reversibility -/

section AutomatonComposition

/-- Ring-level automaton tick multiplying a finite sequence of local Hecke gate elements in `A`. -/
def qGameOfLifeAlgebraTick {A : Type*} [Ring A] (gates : List A) : A :=
  gates.prod

/-- **Reverse-Order Two-Sided Circuit Inverse (`0 sorry`):**
If `gates` and `invGates` have matching length and every paired `(g, gInv)` satisfies
`g * gInv = 1 ∧ gInv * g = 1`, then `qGameOfLifeAlgebraTick invGates.reverse` is a two-sided
multiplicative inverse of `qGameOfLifeAlgebraTick gates`, hence `IsUnit (qGameOfLifeAlgebraTick gates)`. -/
theorem qGameOfLifeAlgebraTick_mul_reverse_inv
    {A : Type*} [Ring A] :
    ∀ (gates invGates : List A),
      gates.length = invGates.length →
      (∀ p ∈ List.zip gates invGates, p.1 * p.2 = 1 ∧ p.2 * p.1 = 1) →
      qGameOfLifeAlgebraTick gates * qGameOfLifeAlgebraTick invGates.reverse = 1 ∧
      qGameOfLifeAlgebraTick invGates.reverse * qGameOfLifeAlgebraTick gates = 1 ∧
      IsUnit (qGameOfLifeAlgebraTick gates)
  | [], [], _, _ => by simp [qGameOfLifeAlgebraTick]
  | _ :: _, [], hlen, _ => by simp at hlen
  | [], _ :: _, hlen, _ => by simp at hlen
  | g :: gs, gi :: gis, hlen, hpair => by
    have hhead : g * gi = 1 ∧ gi * g = 1 :=
      hpair (g, gi) (by simp)
    have htail_pair : ∀ p ∈ List.zip gs gis, p.1 * p.2 = 1 ∧ p.2 * p.1 = 1 :=
      fun p hp => hpair p (by simp [hp])
    obtain ⟨hR, hL, _⟩ :=
      qGameOfLifeAlgebraTick_mul_reverse_inv gs gis (Nat.succ.inj hlen) htail_pair
    unfold qGameOfLifeAlgebraTick at hR hL ⊢
    simp only [List.prod_cons, List.reverse_cons, List.prod_append, List.prod_nil, mul_one]
    have hright : g * gs.prod * (gis.reverse.prod * gi) = 1 := by
      calc g * gs.prod * (gis.reverse.prod * gi)
          = g * (gs.prod * gis.reverse.prod) * gi := by group
        _ = g * 1 * gi := by rw [hR]
        _ = g * gi := by rw [mul_one]
        _ = 1 := hhead.1
    have hleft : gis.reverse.prod * gi * (g * gs.prod) = 1 := by
      calc gis.reverse.prod * gi * (g * gs.prod)
          = gis.reverse.prod * (gi * g) * gs.prod := by group
        _ = gis.reverse.prod * 1 * gs.prod := by rw [hhead.2]
        _ = gis.reverse.prod * gs.prod := by rw [mul_one]
        _ = 1 := hL
    exact ⟨hright, hleft, ⟨⟨g * gs.prod, gis.reverse.prod * gi, hright, hleft⟩, rfl⟩⟩

/-- **Corollary — Hecke Crossing Circuits Are Units (`0 sorry`):**
In any `R`-algebra `A`, the automaton tick formed from any finite list of Hecke crossings
(`∀ g ∈ gates, g^2 = (q - q⁻¹) • g + 1`) is a unit in `A`, with explicit inverse
`qGameOfLifeAlgebraTick ((gates.map (heckeCrossingInv q)).reverse)`. -/
theorem qGameOfLifeAlgebraTick_isUnit_of_heckeCrossings
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (q : Rˣ) (gates : List A)
    (hquad : ∀ g ∈ gates, g ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • g + 1) :
    qGameOfLifeAlgebraTick gates *
      qGameOfLifeAlgebraTick ((gates.map (heckeCrossingInv q)).reverse) = 1 ∧
    IsUnit (qGameOfLifeAlgebraTick gates) := by
  have hpairs :
      ∀ p ∈ List.zip gates (gates.map (heckeCrossingInv q)), p.1 * p.2 = 1 ∧ p.2 * p.1 = 1 := by
    induction gates with
    | nil => simp
    | cons g gs ih =>
      intro p hp
      simp only [List.map_cons, List.zip_cons_cons, List.mem_cons] at hp
      rcases hp with rfl | hmem
      · have hinv := heckeCrossing_mul_inv_and_inv_mul q (hquad g (by simp))
        exact ⟨hinv.1, hinv.2.1⟩
      · exact ih (fun x hx => hquad x (by simp [hx])) p hmem
  have hall := qGameOfLifeAlgebraTick_mul_reverse_inv
    gates (gates.map (heckeCrossingInv q)) (by simp) hpairs
  exact ⟨hall.1, hall.2.2⟩

/-- **The $q$-Game of Life cellular-automaton tick (`lean.ref`: `QOU.Information.qGameOfLife`):**
applies a finite schedule `localGates : List (L → L)` of local $q$-Toffoli transformations sequentially
across a state space `L`. -/
def qGameOfLife {L : Type*} (localGates : List (L → L)) (s : L) : L :=
  localGates.foldl (fun acc g => g acc) s

/-- **Reverse-Schedule Invertibility & Bijectivity (`0 sorry`, `0` `Involutive` / `unitary` assumptions):**
Whenever `localGates` and `invGates` have matching length and every paired `(g, gi)` satisfies
`Function.LeftInverse gi g ∧ Function.RightInverse gi g`, running `qGameOfLife invGates.reverse`
inverts `qGameOfLife localGates` on both sides, so `Function.Bijective (qGameOfLife localGates)`. -/
theorem qGameOfLife_reversible_of_gate_inverses
    {L : Type*} :
    ∀ (localGates invGates : List (L → L)),
      localGates.length = invGates.length →
      (∀ p ∈ List.zip localGates invGates,
        Function.LeftInverse p.2 p.1 ∧ Function.RightInverse p.2 p.1) →
      Function.LeftInverse (qGameOfLife invGates.reverse) (qGameOfLife localGates) ∧
      Function.RightInverse (qGameOfLife invGates.reverse) (qGameOfLife localGates) ∧
      Function.Bijective (qGameOfLife localGates)
  | [], [], _, _ => by
    refine ⟨fun _ => rfl, fun _ => rfl, Function.bijective_id⟩
  | _ :: _, [], hlen, _ => by simp at hlen
  | [], _ :: _, hlen, _ => by simp at hlen
  | g :: gs, gi :: gis, hlen, hpair => by
    have hhead : Function.LeftInverse gi g ∧ Function.RightInverse gi g :=
      hpair (g, gi) (by simp)
    have htail : ∀ p ∈ List.zip gs gis,
        Function.LeftInverse p.2 p.1 ∧ Function.RightInverse p.2 p.1 :=
      fun p hp => hpair p (by simp [hp])
    obtain ⟨hL_tail, hR_tail, _⟩ :=
      qGameOfLife_reversible_of_gate_inverses gs gis (Nat.succ.inj hlen) htail
    have hfold_append : ∀ (xs : List (L → L)) (f : L → L) (x : L),
        qGameOfLife (xs ++ [f]) x = f (qGameOfLife xs x) := by
      intro xs f x
      simp [qGameOfLife, List.foldl_append]
    have hleft : Function.LeftInverse (qGameOfLife (gi :: gis).reverse) (qGameOfLife (g :: gs)) := by
      intro x
      rw [List.reverse_cons, hfold_append]
      show gi (qGameOfLife gis.reverse (qGameOfLife gs (g x))) = x
      rw [hL_tail (g x), hhead.1 x]
    have hright : Function.RightInverse (qGameOfLife (gi :: gis).reverse) (qGameOfLife (g :: gs)) := by
      intro x
      show qGameOfLife gs (g (qGameOfLife (gi :: gis).reverse x)) = x
      rw [List.reverse_cons, hfold_append, hhead.2 (qGameOfLife gis.reverse x), hR_tail x]
    exact ⟨hleft, hright, hleft.injective, hright.surjective⟩

end AutomatonComposition

/-! ## §3 — Convention-D Well-Definedness Amplitudes (`P_{7,7}^D > 0` & `P_{7,6}^D ≠ 0 ↔ q ≠ 1`) -/

section ConventionDWellDefinedness

/-- Cleared numerator `q^3 * (q^4 + 1)` of the Convention-D Toffoli diagonal
`P_{7,7}^D(q) = q^3(q^4 + 1) / (q^2 + 1)^2` (`q-game-of-life.md`). -/
def toffoliDiagNumD {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 3 * (q ^ 4 + 1)

/-- Cleared denominator `(q^2 + 1)^2` of `P_{7,7}^D(q)`. -/
def toffoliDiagDenD {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 + 1) ^ 2

/-- Cleared numerator `-(q - 1)(q + 1)(q^6 + q^4 + 2q^2 + 1)` of the Convention-D $q$-AND amplitude
`P_{7,6}^D(q) = -(q - 1)(q + 1)(q^6 + q^4 + 2q^2 + 1) / (2q(q^2 + 1)^2)` (`q-game-of-life.md`). -/
def toffoliQAndNumD {R : Type*} [CommRing R] (q : R) : R :=
  -(q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)

/-- Cleared denominator `2 * q * (q^2 + 1)^2` of `P_{7,6}^D(q)`. -/
def toffoliQAndDenD {R : Type*} [CommRing R] (q : R) : R :=
  2 * q * (q ^ 2 + 1) ^ 2

/-- **Positivity of `P_{7,7}^D` across all `q > 0` (`qou-nmqd` Finding 1, `0 sorry`):**
Under Convention D (`z = q^3/(q^2+1)`), both `toffoliDiagNumD q` and `toffoliDiagDenD q` are strictly
positive for every `q > 0` — there is **no** positive root (and in particular no `1/φ^2` threshold). -/
theorem toffoliDiagD_pos_everywhere
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) :
    0 < toffoliDiagNumD q ∧ 0 < toffoliDiagDenD q := by
  unfold toffoliDiagNumD toffoliDiagDenD
  exact ⟨by positivity, by positivity⟩

/-- Concrete rational check at `q = 1 / 3 ∈ ℚ` (`1/3 < 0.38196 < 1/φ^2`), confirming `P_{7,7}^D`
remains strictly positive below the excised Convention-C threshold. -/
theorem toffoliDiagD_pos_at_one_third :
    0 < toffoliDiagNumD (1 / 3 : ℚ) ∧ 0 < toffoliDiagDenD (1 / 3 : ℚ) := by
  unfold toffoliDiagNumD toffoliDiagDenD
  norm_num

/-- Strict positivity of the auxiliary factor `(q + 1)(q^6 + q^4 + 2q^2 + 1)` and denominator
`toffoliQAndDenD q` for all `q > 0`. -/
theorem toffoliQAndD_aux_and_den_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) :
    0 < (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1) ∧
    0 < toffoliQAndDenD q := by
  unfold toffoliQAndDenD
  exact ⟨by positivity, by positivity⟩

/-- **Exact Convention-D Zero Locus (`qou-nmqd` 2026-08-30 Owner Ruling, `0 sorry`):**
On `q > 0`, `toffoliQAndNumD q = 0` holds **if and only if** `q = 1` (the classical limit), so the
non-vanishing well-definedness condition `toffoliQAndNumD q ≠ 0` holds iff `q ≠ 1`. -/
theorem toffoliQAndD_eq_zero_iff_eq_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) :
    toffoliQAndNumD q = 0 ↔ q = 1 := by
  have haux_pos : 0 < (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1) :=
    (toffoliQAndD_aux_and_den_pos hq).1
  have hrewrite :
      toffoliQAndNumD q = -(q - 1) * ((q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) := by
    unfold toffoliQAndNumD; ring
  rw [hrewrite, mul_eq_zero]
  constructor
  · rintro (hneg | habs)
    · linarith
    · exact False.elim ((ne_of_gt haux_pos) habs)
  · intro hq1
    left
    rw [hq1]
    ring

theorem toffoliQAndD_ne_zero_iff_ne_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) :
    toffoliQAndNumD q ≠ 0 ↔ q ≠ 1 :=
  not_congr (toffoliQAndD_eq_zero_iff_eq_one hq)

/-- **Sign Dichotomy Across `q = 1` (`qou-nmqd`):**
For `0 < q < 1`, `0 < toffoliQAndNumD q`, whereas for `1 < q` (which contains the aether `q_0`),
`toffoliQAndNumD q < 0` (hence non-zero, explaining why non-vanishing includes `q > 1` while strict
positivity excludes it). -/
theorem toffoliQAndD_sign_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) :
    (q < 1 → 0 < toffoliQAndNumD q) ∧
    (1 < q → toffoliQAndNumD q < 0) := by
  have haux_pos : 0 < (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1) :=
    (toffoliQAndD_aux_and_den_pos hq).1
  have hrewrite :
      toffoliQAndNumD q = (1 - q) * ((q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) := by
    unfold toffoliQAndNumD; ring
  rw [hrewrite]
  refine ⟨fun hlt => mul_pos (sub_pos.mpr hlt) haux_pos,
    fun hgt => mul_neg_of_neg_of_pos (sub_neg.mpr hgt) haux_pos⟩

/-- Laurent-polynomial ring `R_q = LaurentPolynomial ℤ` and canonical aether indeterminate `q_param = T 1`. -/
abbrev R_q := LaurentPolynomial ℤ

noncomputable def q_param : R_q := LaurentPolynomial.T 1

noncomputable def qAnd_amplitude : R_q := q_param - 1

/-- Non-vanishing of `q_param - 1` AND of the full Convention-D numerator `toffoliQAndNumD q_param`
in `R_q = LaurentPolynomial ℤ` (`0 sorry`). -/
theorem qGameOfLife_stable :
    qAnd_amplitude ≠ 0 ∧ toffoliQAndNumD q_param ≠ 0 := by
  have h1 : qAnd_amplitude ≠ 0 := by
    unfold qAnd_amplitude q_param
    have hX : (Polynomial.X - 1 : Polynomial ℤ) ≠ 0 := by
      simpa using Polynomial.X_sub_C_ne_zero (1 : ℤ)
    have htl : (LaurentPolynomial.T 1 - 1 : R_q) = Polynomial.toLaurent (Polynomial.X - 1) := by
      rw [map_sub, Polynomial.toLaurent_X, map_one]
    rw [htl]
    intro h0
    exact hX (Polynomial.toLaurent_injective (h0.trans (map_zero _).symm))
  have h2 : toffoliQAndNumD q_param ≠ 0 := by
    have hP_ne : toffoliQAndNumD (Polynomial.X : Polynomial ℤ) ≠ 0 := by
      intro h0
      have hev := congrArg (Polynomial.eval (2 : ℤ)) h0
      simp only [toffoliQAndNumD, Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_sub,
        Polynomial.eval_neg, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one,
        Polynomial.eval_ofNat, Polynomial.eval_zero] at hev
      norm_num at hev
    have htl : toffoliQAndNumD q_param =
        Polynomial.toLaurent (toffoliQAndNumD (Polynomial.X : Polynomial ℤ)) := by
      unfold toffoliQAndNumD q_param
      simp only [map_mul, map_add, map_sub, map_neg, map_pow, map_one, map_ofNat,
        Polynomial.toLaurent_X]
    rw [htl]
    intro h0
    exact hP_ne (Polynomial.toLaurent_injective (h0.trans (map_zero _).symm))
  exact ⟨h1, h2⟩

end ConventionDWellDefinedness

/-! ## §4 — Capstone for `prop:q-game-of-life` -/

section Capstone

/-- **The `q`-Game of Life: reversibility and well-definedness** (`prop:q-game-of-life`, item 4 and
the well-definedness condition). Over an ordered commutative ring `R` and any `R`-algebra `A`, with `q > 0`:

* every finite schedule of Hecke crossings (`σ² = (q − q⁻¹)σ + 1`) is a unit of `A`, with inverse the
  reversed schedule of `σ − (q − q⁻¹)` — reversibility from the quadratic relation alone;
* a Hecke crossing equals its own inverse only at `q = q⁻¹` (faithful `A`), so the gate is not an
  involution away from the classical point;
* the cleared numerator and denominator of `P_{7,7}(q) = q³(q⁴+1)/(q²+1)²` are strictly positive;
* the cleared `q`-AND numerator of `P_{7,6}(q)` vanishes exactly at `q = 1`, and its denominator
  `2q(q²+1)²` is positive.

Items 2 (universality at `q = 1`, cited), 3 (the rule circuit, a construction) and 5 (the bandwidth
budget) are not part of this statement. -/
theorem qGameOfLife_reversible_and_well_defined
    {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A] [Algebra R A]
    (q : Rˣ) (hq : 0 < (q : R)) (gates : List A)
    (hquad : ∀ g ∈ gates, g ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • g + 1)
    (hinj : Function.Injective (algebraMap R A)) :
    (qGameOfLifeAlgebraTick gates *
        qGameOfLifeAlgebraTick ((gates.map (heckeCrossingInv q)).reverse) = 1 ∧
      IsUnit (qGameOfLifeAlgebraTick gates)) ∧
    (∀ σ : A, heckeCrossingInv q σ = σ ↔ (q : R) = ((q⁻¹ : Rˣ) : R)) ∧
    (0 < toffoliDiagNumD (q : R) ∧ 0 < toffoliDiagDenD (q : R)) ∧
    (toffoliQAndNumD (q : R) = 0 ↔ (q : R) = 1) ∧
    0 < toffoliQAndDenD (q : R) :=
  ⟨qGameOfLifeAlgebraTick_isUnit_of_heckeCrossings q gates hquad,
   fun σ => heckeCrossing_involutive_iff_classical hinj q σ,
   toffoliDiagD_pos_everywhere hq,
   toffoliQAndD_eq_zero_iff_eq_one hq,
   (toffoliQAndD_aux_and_den_pos hq).2⟩

end Capstone

end QOU.Information

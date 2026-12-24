import Mathlib.Tactic

/-!
# The FCC site-sum Coulomb energy and the cell reading `c_fcc`: the algebraic part

**Algebraic part** of `QOU.Transcendental.Nuclear.FccBallCoulombLimit` (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e), same namespace. Block `prop:fcc-site-sum-ball-limit`,
issue #14462, structural-gaps dossier item A.

Lattice units: the FCC lattice `Λ = {x ∈ ℤ³ : x₁ + x₂ + x₃ even}` (nearest-neighbour distance `√2`,
cell volume `2`). For `A` sites, `T_A` is the ordered-pair Coulomb sum (`T = 2S`), `ρ_A` the radius of
the ball of volume `2A` (`2p·ρ_A³ = 3A`, `p` standing for `π`) and `t_A` the cube root of `A`. With
spacing `d = (3/2)ℓ` the effective uniform-ball coefficient is `c_E(A) = 9A(A−1)/(5·s·t_A·T_A)`, `s`
standing for `√2`. `π` and `√2` are parameters `p`, `s` with only the hypotheses used (`p > 0`,
`s > 0`, `s² = 2`), as in `QOU.Nuclear.OneDensityOneLength`.

* `rho_eq`, `c_eq` (ordered commutative ring): `ρ_A = ρ₁·t_A`, and the cell coefficient
  (`32·p·s·c³ = 81`) satisfies `2s·c = 3ρ₁`. Division-free; the quotients live in the archimedean step.
* `FccBallSiteSumBound` (class, **no instance**): the `O(A)` bound `|5ρ·T − 6A²| ≤ K·A·ρ` for every
  ball filling of `Λ`, for a pair weight `w` (at `ℝ`, `w m = 1/√m`). Proved in the narrative proof
  (cubic-symmetric cell smearing, then Newton's shell theorem); bean qou-ver3.
* `FccBallSiteSumBound.bound_seq` (proved under the class): the bound along any sequence of ball
  fillings, in the form the limit theorem takes.

No measured value appears.
-/

namespace QOU.Nuclear.FccBallCoulombLimit

section OrderedRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The radius of the ball of `n` cells is `ρ₁` times the cube root of `n`. -/
theorem rho_eq (p ρ1 ρn tn n : K) (hp : 0 < p) (h1pos : 0 < ρ1) (hnpos : 0 < ρn) (ht0 : 0 < tn)
    (h1 : 2 * p * ρ1 ^ 3 = 3) (hn : 2 * p * ρn ^ 3 = 3 * n) (ht : tn ^ 3 = n) :
    ρn = ρ1 * tn := by
  have key : ρn ^ 3 = (ρ1 * tn) ^ 3 := by
    have hπ : (2 * p) ≠ 0 := by positivity
    apply mul_left_cancel₀ hπ
    rw [mul_pow, ht, hn]
    linear_combination (-n) * h1
  exact (pow_left_inj₀ hnpos.le (mul_pos h1pos ht0).le (by norm_num : (3 : ℕ) ≠ 0)).mp key

/-- The cell coefficient `c` (`32·p·s·c³ = 81`, `s² = 2`) satisfies `2s·c = 3ρ₁`, `ρ₁` the radius of
one cell's ball (`2p·ρ₁³ = 3`): `c = 3ρ₁/(2√2)`. -/
theorem c_eq (p s r c : K) (hp : 0 < p) (hs0 : 0 < s) (hs : s ^ 2 = 2) (hr0 : 0 < r)
    (hr : 2 * p * r ^ 3 = 3) (hc0 : 0 < c) (hc : 32 * p * s * c ^ 3 = 81) : 2 * s * c = 3 * r := by
  have key : (2 * s * c) ^ 3 = (3 * r) ^ 3 := by
    have hπ : (2 * p * s) ≠ 0 := by positivity
    apply mul_left_cancel₀ hπ
    linear_combination s * hc - 27 * s * hr + (16 * p * c ^ 3 * (s ^ 2 + 2) - 32 * p * c ^ 3) * hs
  exact (pow_left_inj₀ (by positivity) (by positivity) (by norm_num : (3 : ℕ) ≠ 0)).mp key

end OrderedRing

/-! ## The site sums of the FCC ball (premise) -/

/-- A site of `ℤ³`. -/
abbrev Site := ℤ × ℤ × ℤ

/-- The FCC lattice: coordinate sum even (nearest-neighbour distance `√2`, cell volume `2`). -/
def IsFcc (x : Site) : Prop := Even (x.1 + x.2.1 + x.2.2)

/-- Squared length. -/
def normSq (x : Site) : ℤ := x.1 ^ 2 + x.2.1 ^ 2 + x.2.2 ^ 2

/-- `P` is a **ball filling** of the FCC lattice: FCC sites, all within some squared radius `N`, and
containing every FCC site strictly inside it. The first `A` sites in order of `|x|` form one,
whatever the order inside the last shell. -/
def IsBallFilling (P : Finset Site) : Prop :=
  (∀ x ∈ P, IsFcc x) ∧ ∃ N : ℤ, (∀ x ∈ P, normSq x ≤ N) ∧ ∀ x, IsFcc x → normSq x < N → x ∈ P

/-- The ordered-pair sum `Σ_{x ≠ y} w(|x − y|²)` (at `ℝ`, `w m = 1/√m` gives the Coulomb sum). -/
def pairSum {K : Type*} [AddCommMonoid K] (w : ℤ → K) (P : Finset Site) : K :=
  ∑ q ∈ P.offDiag, w (normSq (q.1 - q.2))

/-- **Premise (no instance): the FCC site sum is the uniform-ball energy up to `O(A)`.** For every
ball filling `P` with `A` sites and the radius `ρ` of the ball of volume `2A` (`2p·ρ³ = 3A`),
`|5ρ·T − 6A²| ≤ K·A·ρ` with `T = pairSum w P`, i.e. `|S_A − (3/5)A²/ρ| ≤ (K/10)·A`. The intended
instance is `K = ℝ`, `p = π`, `w m = 1/√m`; the narrative proof of `prop:fcc-site-sum-ball-limit`
proves it there (bean qou-ver3 tracks the Lean). -/
class FccBallSiteSumBound (K : Type*) [CommRing K] [LinearOrder K] (p : K) (w : ℤ → K) : Prop where
  bound : ∃ Kb : K, ∀ P : Finset Site, IsBallFilling P → ∀ ρ : K, 0 < ρ →
    2 * p * ρ ^ 3 = 3 * P.card → |5 * ρ * pairSum w P - 6 * (P.card : K) ^ 2| ≤ Kb * P.card * ρ

/-- Under the premise, a sequence of ball fillings with `n` sites satisfies the bound of the limit
theorem `fccSiteSumBall_limit`. -/
theorem FccBallSiteSumBound.bound_seq {K : Type*} [CommRing K] [LinearOrder K] {p : K} {w : ℤ → K}
    [h : FccBallSiteSumBound K p w] (P : ℕ → Finset Site) (hP : ∀ n, IsBallFilling (P n))
    (hcard : ∀ n, (P n).card = n) (ρ : ℕ → K) (hρ0 : ∀ n, 1 ≤ n → 0 < ρ n)
    (hρ : ∀ n, 1 ≤ n → 2 * p * ρ n ^ 3 = 3 * n) :
    ∃ Kb : K, ∀ n, 1 ≤ n →
      |5 * ρ n * pairSum w (P n) - 6 * (n : K) ^ 2| ≤ Kb * n * ρ n := by
  obtain ⟨Kb, hK⟩ := h.bound
  refine ⟨Kb, fun n hn => ?_⟩
  have := hK (P n) (hP n) (ρ n) (hρ0 n hn) (by rw [hcard n]; exact hρ n hn)
  simpa [hcard n] using this

end QOU.Nuclear.FccBallCoulombLimit

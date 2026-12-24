import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Equiv
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Group
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.Algebra.Hom
import Mathlib.LinearAlgebra.Span.Basic

/-!
# The reachable pair terms are closed under `Q_A ↦ 1 − Q_B`, `Q_B ↦ 1 − Q_A`

Two nucleon blocks on six strands carry the core `C = V_A³ V_B³`, `V = σ_lo σ_{lo+1}⁻¹`. For an
insertion `X` from the Hecke image `H`, the sector response is
`T_X(s) = tr(Π_s · C · X)` and the pair shift is `ΔE_X(s) = T_X(s) / T_1(s)`. The `K^{⊗6}`
weight is a scalar on each sector and cancels in `ΔE`, so it is left out here. That uses
that the six strands are all in the blocks: with spectator strands between the blocks `K` is not
a scalar on a sector, `θ` sends it to `K⁻¹`, and the symmetry fails
(`np_more_strands_probe.py`).

**The symmetry.** Flipping every strand (`u ↔ d`) and reversing the strand order is conjugation
`θ` by a permutation matrix. It sends `σ_i` to `σ_{4−i}`, so it sends the core to its inverse
`C⁻¹ = V_B⁻³ V_A⁻³`, and the sector `(a, b)` to `(3 − b, 3 − a)`. The inverse core is conjugate
to the core inside the blocks: with the half twist `Δ = σ_lo σ_{lo+1} σ_lo`, the braid relation
gives `Δ V Δ⁻¹ = V⁻¹` (`halfTwist_conj_core`). `Δ` acts inside each block, so it commutes with
the sector projectors. Hence `θ(C) = D C D⁻¹` with `D = Δ_A Δ_B` in `H`, and
`T_X(s) = T_{X'}(σ s)` with `X' = D⁻¹ θ(X) D` again in `H` (`readout_sectorSymm`). The set of
reachable pair shifts is closed under precomposition with the sector involution.

In charges `Q = a − 1` the sector involution is `(Q_A, Q_B) ↦ (1 − Q_B, 1 − Q_A)`. It sends the
pair term `c + κ (Q_A − β)(Q_B − α)` to `c + κ (Q_A − (1 − α))(Q_B − (1 − β))`
(`pairTerm_comp_swap`). So if the reachable pair terms with `κ ≠ 0` all share one pair
`(α, β)`, then `α + β = 1` (`alpha_add_beta_eq_one_of_unique_ray`), and the Coulomb form
`α = β = 0` is not reachable (`not_coulomb_of_unique_ray`).

An insertion fixed by `X ↦ D⁻¹ θ(X) D` has equal responses on the proton pair `(1, 1)` and the
neutron pair `(0, 0)` (`readout_eq_of_fixed`). That is the structural reason the `R`-compatible
`U_q` pair Casimir and the KZ monodromy give `pp = nn`.

**The bar symmetry, for any number of strands.** A second symmetry needs no hypothesis on how
the weight sits on a sector. `ψ = transpose ∘ Ad F ∘ bar` (`F` flips `u ↔ d` on every strand,
`bar : q ↦ q⁻¹`) reverses products, sends `σ_i` to `σ_i⁻¹`, fixes `K^{⊗N}`, and sends the core to
`E C E⁻¹` with `E = Δ_A Δ_B` (`readout_barSymm`). In charges it acts by
`(Q_A, Q_B) ↦ (1 − Q_A, 1 − Q_B)` together with `q ↦ q⁻¹`, and sends the pair term with
parameters `(α, β)` to the one with `(1 − σα, 1 − σβ)` (`pairTerm_bar_flip`). So if every
reachable pair term with `κ ≠ 0` has the same `α₀`, then `α₀ + σ α₀ = 1`
(`alpha_add_bar_eq_one_of_pinned_alpha`), and the Coulomb form, which has `α = 0`, is not
reachable (`not_coulomb_of_pinned_alpha`). This covers spectator strands between the blocks,
where `β` is free and the sector involution fails. With both symmetries and a unique ray,
`β₀ = σ α₀`, i.e. `β(q) = α(q⁻¹)` (`beta_eq_bar_alpha_of_unique_ray`). The local relations
behind `ψ` are checked over `ℚ(q)` by `np_pair_term_bar_symmetry_check.py`; that `α` is pinned
is the computer-algebra result of `np_more_strands_symbolic_probe.py` over `ℚ(q)` for
`N ≤ 10` and is a hypothesis here (`_of_pinned_alpha`).

**Spectators after the pair, for any number of strands.** Put `m` spectator strands to the right
of both blocks. The weighted partial trace `E` over them satisfies `tr_N(j y · X) = tr_6(y · E X)`
by definition, and `E (y ⊗ 1) = (q + q⁻¹)^m y`. So every response on `N` strands is a response of
`E X` on six (`readout_partialTrace`), and the spans of the reachable pair shifts coincide
(`span_shift_eq`), given that `E` sends the `N`-strand Hecke image into the six-strand one. That
last hypothesis is the statement that the right partial quantum trace is a `U_q(sl₂)`-module map,
so it preserves commutants, which by Jimbo's Schur–Weyl duality are the Hecke images
[jimbo1986]; it is not formalised here. It is also where the side matters: a spectator to
the left of a block is not removed by a module map, and the probe finds the Coulomb form reachable
with one leading spectator (`np_more_strands_symbolic_probe.py`, layouts `L7b`, `L8o`).

**Scope.** The abstract readout symmetry is proved here for any ring with a trace, an
automorphism preserving it, and the stated relations; the 64 × 64 Jimbo instances of those
relations (`J Ř_i J = Ř_{4−i}`, `J C J = C⁻¹`, `D C D⁻¹ = C⁻¹`) are verified exactly over
`ℚ(q)` by `np_pair_term_sector_symmetry_check.py`, not in Lean. The uniqueness of the reachable
ray (rank 2 of the affine-bilinear system) is the computer-algebra result of
`np_all_q_symbolic_probe.py` over `ℚ(q)` at `n = 6`; here it is a hypothesis, named in the
theorem names (`_of_unique_ray`). What this file adds is that `α + β = 1` is forced by a symmetry
of the readout rather than being a coincidence of the elimination.
-/

namespace QOU.QBeta.PairTermSectorSymmetry

/-! ### The half twist conjugates the core to its inverse -/

section Braid

variable {G : Type*} [Group G]

/-- With the braid relation `a b a = b a b`, the half twist `Δ = a b a` swaps `a` and `b`. -/
theorem halfTwist_conj_left (a b : G) (h : a * b * a = b * a * b) :
    (a * b * a) * a * (a * b * a)⁻¹ = b := by
  rw [mul_inv_eq_iff_eq_mul, show b * (a * b * a) = (b * a * b) * a by group, ← h]

theorem halfTwist_conj_right (a b : G) (h : a * b * a = b * a * b) :
    (a * b * a) * b * (a * b * a)⁻¹ = a := by
  rw [mul_inv_eq_iff_eq_mul, show a * b * a * b = a * (b * a * b) by group, ← h]

/-- The half twist conjugates `V = a b⁻¹` to `V⁻¹ = b a⁻¹`. -/
theorem halfTwist_conj_core (a b : G) (h : a * b * a = b * a * b) :
    (a * b * a) * (a * b⁻¹) * (a * b * a)⁻¹ = (a * b⁻¹)⁻¹ := by
  have hl := halfTwist_conj_left a b h
  have hr := halfTwist_conj_right a b h
  set Δ := a * b * a
  have hr' : Δ * b⁻¹ * Δ⁻¹ = a⁻¹ := by
    rw [← hr]; group
  calc Δ * (a * b⁻¹) * Δ⁻¹ = (Δ * a * Δ⁻¹) * (Δ * b⁻¹ * Δ⁻¹) := by group
    _ = b * a⁻¹ := by rw [hl, hr']
    _ = (a * b⁻¹)⁻¹ := by group

/-- Hence it conjugates every power of the core to the same power of its inverse. -/
theorem halfTwist_conj_core_pow (a b : G) (h : a * b * a = b * a * b) (n : ℕ) :
    (a * b * a) * (a * b⁻¹) ^ n * (a * b * a)⁻¹ = ((a * b⁻¹)⁻¹) ^ n := by
  rw [← halfTwist_conj_core a b h]
  induction n with
  | zero => group
  | succ n ih => rw [pow_succ, pow_succ, ← ih]; group

end Braid

/-! ### The readout is symmetric under the sector involution -/

section Readout

variable {A K ι : Type*} [Ring A]

/-- The sector response `T_X(s) = tr(P_s · C · X)`. -/
def readout (tr : A → K) (P : ι → A) (C X : A) (s : ι) : K := tr (P s * C * X)

/-- If an automorphism `θ` preserves the trace, sends the projectors to the projectors of the
involuted sectors, and sends the core to `D C D⁻¹` with `D` a unit commuting with the
projectors, then the response of `X` at `s` is the response of `D⁻¹ θ(X) D` at `σ s`. -/
theorem readout_sectorSymm (tr : A → K) (htr : ∀ x y, tr (x * y) = tr (y * x))
    (θ : A ≃+* A) (hθ : ∀ x, tr (θ x) = tr x) (P : ι → A) (σ : ι → ι)
    (hP : ∀ s, θ (P s) = P (σ s)) (C : A) (D : Aˣ)
    (hC : θ C = D * C * ↑D⁻¹) (hD : ∀ s, (D : A) * P s = P s * D) (X : A) (s : ι) :
    readout tr P C X s = readout tr P C (↑D⁻¹ * θ X * D) (σ s) := by
  unfold readout
  rw [← hθ (P s * C * X), map_mul, map_mul, hP, hC]
  -- tr(P' D C D⁻¹ θX) = tr(P' C D⁻¹ θX D)
  calc tr (P (σ s) * (↑D * C * ↑D⁻¹) * θ X)
      = tr (↑D * (P (σ s) * C * (↑D⁻¹ * θ X))) := by
          rw [← mul_assoc, ← mul_assoc, ← hD]; noncomm_ring
    _ = tr (P (σ s) * C * (↑D⁻¹ * θ X) * ↑D) := by
          rw [htr]
    _ = tr (P (σ s) * C * (↑D⁻¹ * θ X * ↑D)) := by noncomm_ring

/-- The insertion `1` maps to `1`, so the normalising response is symmetric on its own. -/
theorem readout_one_sectorSymm (tr : A → K) (htr : ∀ x y, tr (x * y) = tr (y * x))
    (θ : A ≃+* A) (hθ : ∀ x, tr (θ x) = tr x) (P : ι → A) (σ : ι → ι)
    (hP : ∀ s, θ (P s) = P (σ s)) (C : A) (D : Aˣ)
    (hC : θ C = D * C * ↑D⁻¹) (hD : ∀ s, (D : A) * P s = P s * D) (s : ι) :
    readout tr P C 1 s = readout tr P C 1 (σ s) := by
  rw [readout_sectorSymm tr htr θ hθ P σ hP C D hC hD 1 s]
  simp

/-- An insertion fixed by `X ↦ D⁻¹ θ(X) D` has the same response at `s` and at `σ s`. For the
two-block sector involution this puts the proton pair and the neutron pair in one orbit, so such
an insertion gives `pp = nn`. The `R`-compatible `U_q` pair Casimir and the KZ monodromy
`β_AB²` are fixed (`np_pair_term_sector_symmetry_check.py`, check 6); the opposite-coproduct
Casimir is not. -/
theorem readout_eq_of_fixed (tr : A → K) (htr : ∀ x y, tr (x * y) = tr (y * x))
    (θ : A ≃+* A) (hθ : ∀ x, tr (θ x) = tr x) (P : ι → A) (σ : ι → ι)
    (hP : ∀ s, θ (P s) = P (σ s)) (C : A) (D : Aˣ)
    (hC : θ C = D * C * ↑D⁻¹) (hD : ∀ s, (D : A) * P s = P s * D) (X : A)
    (hX : ↑D⁻¹ * θ X * ↑D = X) (s : ι) :
    readout tr P C X s = readout tr P C X (σ s) := by
  rw [readout_sectorSymm tr htr θ hθ P σ hP C D hC hD X s, hX]

end Readout

/-! ### Pair terms under `(Q_A, Q_B) ↦ (1 − Q_B, 1 − Q_A)` -/

section PairTerm

variable {K : Type*} [CommRing K] [IsDomain K]

/-- The affine-bilinear pair term `c + κ (Q_A − β)(Q_B − α)`. -/
def pairTerm (c κ α β : K) (x y : K) : K := c + κ * (x - β) * (y - α)

theorem pairTerm_comp_swap (c κ α β x y : K) :
    pairTerm c κ α β (1 - y) (1 - x) = pairTerm c κ (1 - β) (1 - α) x y := by
  unfold pairTerm; ring

/-- A pair term is determined by its values on the four charge pairs in `{0, 1}²`. -/
theorem pairTerm_params_eq (c κ α β c' κ' α' β' : K) (hκ : κ ≠ 0)
    (h : ∀ x ∈ ({0, 1} : Set K), ∀ y ∈ ({0, 1} : Set K),
      pairTerm c κ α β x y = pairTerm c' κ' α' β' x y) :
    κ = κ' ∧ α = α' ∧ β = β' := by
  have h00 := h 0 (by simp) 0 (by simp)
  have h01 := h 0 (by simp) 1 (by simp)
  have h10 := h 1 (by simp) 0 (by simp)
  have h11 := h 1 (by simp) 1 (by simp)
  unfold pairTerm at h00 h01 h10 h11
  have hk : κ = κ' := by linear_combination h11 - h10 - h01 + h00
  subst hk
  refine ⟨rfl, ?_, ?_⟩
  · have : κ * (α - α') = 0 := by linear_combination h00 - h10
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left hκ)
  · have : κ * (β - β') = 0 := by linear_combination h00 - h01
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left hκ)

/-- **`α + β = 1`.** Let `Reach` be a set of functions of the charge pair, closed under the
sector involution, and suppose every pair term in it with `κ ≠ 0` has the same `(α₀, β₀)`
(the unique-ray hypothesis). If some pair term with `κ ≠ 0` is reachable, then
`α₀ + β₀ = 1`. -/
theorem alpha_add_beta_eq_one_of_unique_ray (Reach : Set (K → K → K))
    (hswap : ∀ f ∈ Reach, (fun x y => f (1 - y) (1 - x)) ∈ Reach)
    (α₀ β₀ : K)
    (hray : ∀ c κ α β, κ ≠ 0 → pairTerm c κ α β ∈ Reach → α = α₀ ∧ β = β₀)
    (c κ α β : K) (hκ : κ ≠ 0) (hf : pairTerm c κ α β ∈ Reach) :
    α₀ + β₀ = 1 := by
  obtain ⟨hα, hβ⟩ := hray c κ α β hκ hf
  have hg : pairTerm c κ (1 - β) (1 - α) ∈ Reach := by
    have := hswap _ hf
    simpa [pairTerm_comp_swap] using this
  obtain ⟨hα', -⟩ := hray c κ (1 - β) (1 - α) hκ hg
  rw [← hα, ← hβ] at *
  linear_combination -hα'

/-- **No Coulomb pair term.** Under the same hypotheses the Coulomb form
`c + κ Q_A Q_B` (`α = β = 0`) with `κ ≠ 0` is not reachable. -/
theorem not_coulomb_of_unique_ray (Reach : Set (K → K → K))
    (hswap : ∀ f ∈ Reach, (fun x y => f (1 - y) (1 - x)) ∈ Reach)
    (α₀ β₀ : K)
    (hray : ∀ c κ α β, κ ≠ 0 → pairTerm c κ α β ∈ Reach → α = α₀ ∧ β = β₀)
    (c κ : K) (hκ : κ ≠ 0) : pairTerm c κ 0 0 ∉ Reach := by
  intro hf
  have hsum := alpha_add_beta_eq_one_of_unique_ray Reach hswap α₀ β₀ hray c κ 0 0 hκ hf
  obtain ⟨h0, h0'⟩ := hray c κ 0 0 hκ hf
  rw [← h0, ← h0'] at hsum
  norm_num at hsum

end PairTerm

/-! ### The bar symmetry: `q ↦ q⁻¹` together with `Q ↦ 1 − Q` in both blocks -/

section Bar

variable {A K ι : Type*} [Ring A]

/-- **Readout under an anti-automorphism.** Let `ψ` reverse products and act on the trace by a
map `σ` of the scalars (for the Jimbo representation, `ψ = transpose ∘ Ad F ∘ bar`, with `F`
the flip `u ↔ d` on every strand and `bar : q ↦ q⁻¹`, and `σ = bar`). Suppose `ψ` sends the
sector projectors to projectors, the core commutes with the projectors, and `ψ(C) = E C E⁻¹`
with `E` a unit commuting with the projectors. Then the response of `X` at `s`, after `σ`, is
the response of `E⁻¹ ψ(X) E` at `τ s`. No hypothesis is put on how a weight sits on a sector:
a weight `K` with `ψ(K) = K` is absorbed into `tr`. -/
theorem readout_barSymm (tr : A → K) (htr : ∀ x y, tr (x * y) = tr (y * x))
    (σ : K → K) (ψ : A → A) (hψ : ∀ x y, ψ (x * y) = ψ y * ψ x)
    (hψtr : ∀ x, tr (ψ x) = σ (tr x)) (P : ι → A) (τ : ι → ι)
    (hP : ∀ s, ψ (P s) = P (τ s)) (C : A) (hCP : ∀ s, C * P s = P s * C) (E : Aˣ)
    (hC : ψ C = E * C * ↑E⁻¹) (hE : ∀ s, (E : A) * P s = P s * E) (X : A) (s : ι) :
    σ (readout tr P C X s) = readout tr P C (↑E⁻¹ * ψ X * E) (τ s) := by
  unfold readout
  have hEi : (↑E⁻¹ : A) * P (τ s) = P (τ s) * ↑E⁻¹ := by
    calc (↑E⁻¹ : A) * P (τ s) = ↑E⁻¹ * (P (τ s) * ↑E) * ↑E⁻¹ := by
          simp [mul_assoc]
      _ = ↑E⁻¹ * (↑E * P (τ s)) * ↑E⁻¹ := by rw [hE]
      _ = P (τ s) * ↑E⁻¹ := by rw [← mul_assoc, Units.inv_mul, one_mul]
  rw [← hψtr, hψ, hψ, hP, hC]
  calc tr (ψ X * (↑E * C * ↑E⁻¹ * P (τ s)))
      = tr ((ψ X * ↑E * C) * (↑E⁻¹ * P (τ s))) := by noncomm_ring
    _ = tr ((↑E⁻¹ * P (τ s)) * (ψ X * ↑E * C)) := htr _ _
    _ = tr (C * (P (τ s) * (↑E⁻¹ * ψ X * ↑E))) := by
          rw [hEi, show P (τ s) * ↑E⁻¹ * (ψ X * ↑E * C) = (P (τ s) * ↑E⁻¹ * ψ X * ↑E) * C by
            noncomm_ring, htr]
          congr 1; noncomm_ring
    _ = tr (P (τ s) * C * (↑E⁻¹ * ψ X * ↑E)) := by
          rw [← mul_assoc, hCP]

end Bar

section BarPairTerm

variable {K : Type*} [CommRing K] [IsDomain K]

/-- The bar flip of a pair term: applying `σ` to its values at `(1 − σx, 1 − σy)` gives the pair
term with `σ` applied to `c, κ` and parameters `(1 − σα, 1 − σβ)`. -/
theorem pairTerm_bar_flip (σ : K ≃+* K) (hσ : ∀ x, σ (σ x) = x) (c κ α β x y : K) :
    σ (pairTerm c κ α β (1 - σ x) (1 - σ y)) = pairTerm (σ c) (σ κ) (1 - σ α) (1 - σ β) x y := by
  unfold pairTerm
  simp only [map_add, map_mul, map_sub, map_one, hσ]
  ring

/-- **A pinned `α` satisfies `α + σ α = 1`.** Let `Reach` be closed under the bar flip, and
suppose every reachable pair term with `κ ≠ 0` has the same `α₀` (only `α` is pinned; `β` may be
free, as with spectator strands between the blocks). If some pair term with `κ ≠ 0` is reachable,
then `α₀ + σ α₀ = 1`. -/
theorem alpha_add_bar_eq_one_of_pinned_alpha (Reach : Set (K → K → K)) (σ : K ≃+* K)
    (hσ : ∀ x, σ (σ x) = x)
    (hbar : ∀ f ∈ Reach, (fun x y => σ (f (1 - σ x) (1 - σ y))) ∈ Reach) (α₀ : K)
    (hpin : ∀ c κ α β, κ ≠ 0 → pairTerm c κ α β ∈ Reach → α = α₀)
    (c κ α β : K) (hκ : κ ≠ 0) (hf : pairTerm c κ α β ∈ Reach) :
    α₀ + σ α₀ = 1 := by
  have hα := hpin c κ α β hκ hf
  have hg : pairTerm (σ c) (σ κ) (1 - σ α) (1 - σ β) ∈ Reach := by
    have := hbar _ hf
    simpa [pairTerm_bar_flip σ hσ] using this
  have hκ' : σ κ ≠ 0 := by
    intro h; exact hκ (by simpa using congrArg σ.symm h)
  have hα' := hpin (σ c) (σ κ) (1 - σ α) (1 - σ β) hκ' hg
  rw [hα] at hα'
  linear_combination -hα'

/-- **No Coulomb pair term, from a pinned `α` and the bar flip.** The Coulomb form has `α = 0`,
and `0 + σ 0 ≠ 1`. This needs neither the sector involution nor a unique ray, so it applies with
spectator strands between the blocks. -/
theorem not_coulomb_of_pinned_alpha (Reach : Set (K → K → K)) (σ : K ≃+* K)
    (hσ : ∀ x, σ (σ x) = x)
    (hbar : ∀ f ∈ Reach, (fun x y => σ (f (1 - σ x) (1 - σ y))) ∈ Reach) (α₀ : K)
    (hpin : ∀ c κ α β, κ ≠ 0 → pairTerm c κ α β ∈ Reach → α = α₀)
    (c κ β : K) (hκ : κ ≠ 0) : pairTerm c κ 0 β ∉ Reach := by
  intro hf
  have hsum := alpha_add_bar_eq_one_of_pinned_alpha Reach σ hσ hbar α₀ hpin c κ 0 β hκ hf
  have h0 := hpin c κ 0 β hκ hf
  rw [← h0] at hsum
  simp at hsum

/-- **`β(q) = α(q⁻¹)`.** With both the sector involution and the bar flip, a unique ray
`(α₀, β₀)` satisfies `β₀ = σ α₀`. -/
theorem beta_eq_bar_alpha_of_unique_ray (Reach : Set (K → K → K)) (σ : K ≃+* K)
    (hσ : ∀ x, σ (σ x) = x)
    (hswap : ∀ f ∈ Reach, (fun x y => f (1 - y) (1 - x)) ∈ Reach)
    (hbar : ∀ f ∈ Reach, (fun x y => σ (f (1 - σ x) (1 - σ y))) ∈ Reach) (α₀ β₀ : K)
    (hray : ∀ c κ α β, κ ≠ 0 → pairTerm c κ α β ∈ Reach → α = α₀ ∧ β = β₀)
    (c κ α β : K) (hκ : κ ≠ 0) (hf : pairTerm c κ α β ∈ Reach) :
    β₀ = σ α₀ := by
  have h1 := alpha_add_beta_eq_one_of_unique_ray Reach hswap α₀ β₀ hray c κ α β hκ hf
  have h2 := alpha_add_bar_eq_one_of_pinned_alpha Reach σ hσ hbar α₀
    (fun c κ α β hκ h => (hray c κ α β hκ h).1) c κ α β hκ hf
  linear_combination h1 - h2

end BarPairTerm

/-! ### Spectator strands outside the pair change nothing -/

section PartialTrace

variable {K A B ι : Type*} [CommRing K] [Ring A] [Algebra K A] [Ring B] [Algebra K B]

/-- **The readout on more strands factors through a conditional expectation.** `B` is the
algebra of the six block strands, `A` that of all `N` strands, `j : B → A` the embedding
`y ↦ y ⊗ 1`, and `E : A → B` the weighted partial trace over the spectator strands, with
`trA (j y * X) = trB (y * E X)`. Projectors and core live on the block strands. Then the
response of `X` on `N` strands is the response of `E X` on six. -/
theorem readout_partialTrace (trA : A →ₗ[K] K) (trB : B →ₗ[K] K) (j : B →ₐ[K] A)
    (E : A →ₗ[K] B) (hE : ∀ y X, trA (j y * X) = trB (y * E X)) (P : ι → B) (C X : A)
    (C₀ : B) (hC : C = j C₀) (s : ι) :
    readout trA (fun s => j (P s)) C X s = readout trB P C₀ (E X) s := by
  unfold readout
  rw [hC, ← map_mul, hE]

/-- The pair shifts `ΔE_X(s) = T_X(s) / T_1(s)` on `N` strands. -/
noncomputable def shiftA (trA : A →ₗ[K] K) (P : ι → B) (j : B →ₐ[K] A) (C₀ : B) (X : A)
    (s : ι) : K :=
  readout trA (fun s => j (P s)) (j C₀) X s *
    Ring.inverse (readout trA (fun s => j (P s)) (j C₀) 1 s)

/-- The pair shifts on the six block strands. -/
noncomputable def shiftB (trB : B →ₗ[K] K) (P : ι → B) (C₀ : B) (Y : B) (s : ι) : K :=
  readout trB P C₀ Y s * Ring.inverse (readout trB P C₀ 1 s)

/-- **The reachable pair shifts are the same with or without outside spectators.** If the
partial trace sends `HA` into `HB`, the embedding sends `HB` into `HA`, and
`E (j y) = d • y` with `d` a unit (for one spectator strand of `U_q(sl₂)`, `d = q + q⁻¹`), then the
`K`-span of the pair shifts reachable on `N` strands equals the span of those reachable on six. -/
theorem span_shift_eq (trA : A →ₗ[K] K) (trB : B →ₗ[K] K) (j : B →ₐ[K] A) (E : A →ₗ[K] B)
    (hE : ∀ y X, trA (j y * X) = trB (y * E X)) (d : K) (hd : IsUnit d)
    (hEj : ∀ y, E (j y) = d • y) (P : ι → B) (C₀ : B)
    (HA : Submodule K A) (HB : Submodule K B) (hEH : ∀ X ∈ HA, E X ∈ HB)
    (hjH : ∀ y ∈ HB, j y ∈ HA) :
    Submodule.span K {f | ∃ X ∈ HA, f = shiftA trA P j C₀ X} =
      Submodule.span K {f | ∃ Y ∈ HB, f = shiftB trB P C₀ Y} := by
  have hT : ∀ X s, readout trA (fun s => j (P s)) (j C₀) X s = readout trB P C₀ (E X) s :=
    fun X s => readout_partialTrace trA trB j E hE P (j C₀) X C₀ rfl s
  have h1 : ∀ s, readout trB P C₀ (E 1) s = d * readout trB P C₀ 1 s := by
    intro s
    rw [show (1 : A) = j 1 from (map_one j).symm, hEj]
    unfold readout
    rw [mul_smul_comm, map_smul, smul_eq_mul]
  -- each shift on N strands is d⁻¹ times a shift on six, and conversely
  have hdd : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hd
  have hA : ∀ X, shiftA trA P j C₀ X = Ring.inverse d • shiftB trB P C₀ (E X) := by
    intro X; funext s
    simp only [shiftA, shiftB, hT, h1, Pi.smul_apply, smul_eq_mul]
    rw [Ring.mul_inverse_rev]
    ring
  have hB : ∀ Y, shiftB trB P C₀ Y = d • shiftA trA P j C₀ (j (Ring.inverse d • Y)) := by
    intro Y
    rw [hA, hEj, smul_smul, hdd, one_smul, smul_smul, hdd,
      one_smul]
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro f ⟨X, hX, rfl⟩
    rw [hA]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨E X, hEH X hX, rfl⟩)
  · rw [Submodule.span_le]
    rintro f ⟨Y, hY, rfl⟩
    rw [hB]
    exact Submodule.smul_mem _ _
      (Submodule.subset_span ⟨j (Ring.inverse d • Y), hjH _ (HB.smul_mem _ hY), rfl⟩)

end PartialTrace

end QOU.QBeta.PairTermSectorSymmetry

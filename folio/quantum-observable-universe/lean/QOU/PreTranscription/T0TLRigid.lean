import QOU.PreTranscription.T0TLFusionPieri
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# `TLRigid`: the Temperley–Lieb package for a rigid generator `V` (Conditional, no instance)

Collects what a rigid generating object `V` with a quadratic braiding supplies:
the Hecke relation for `σ`, the loop relation `e² = [2]e` for `e = q − σ`
(derived, `hecke_cupcap_sq`), and the Pieri link between Jones–Wenzl
projectors (`PieriLink`).  From it we derive the Pieri trace step and the
fibre-rank recurrence `r(k+2) + r k = n · r(k+1)`; for `n = 2` the ranks are `k + 1`.

Hypotheses, not proved here: rigidity of `V`, generic `q`, semisimplicity of
`TL_n([2])` (N13), and the Wenzl partial-trace identity inside `PieriLink`.
There is no instance of `TLRigid`.  No measured value enters.
-/
namespace QOU.PreTranscription
section TLRigid
variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- Rigid generator package: Hecke relation for `σ` plus the Pieri link of its
Jones–Wenzl projectors.  Conditional; no instance. -/
class TLRigid (q qi : K) (σ : A) (p pm x y : ℕ → A) (c : ℕ → K) : Prop where
  inv : q * qi = 1
  hecke : σ * σ = (q - qi) • σ + 1
  pieri : PieriLink p pm x y c

variable {q qi : K} {σ : A} {p pm x y : ℕ → A} {c : ℕ → K}

/-- Loop relation `e² = [2] e`, `[2] = q + q⁻¹`, for `e = q − σ`. -/
theorem TLRigid.loop [h : TLRigid q qi σ p pm x y c] :
    (q • (1 : A) - σ) * (q • (1 : A) - σ) = (q + qi) • (q • (1 : A) - σ) :=
  hecke_cupcap_sq q qi σ h.inv h.hecke

/-- Pieri trace step from `TLRigid`. -/
theorem TLRigid.trace_step [h : TLRigid q qi σ p pm x y c]
    {M : Type*} [AddCommGroup M] [Module K M] (τ : A →ₗ[K] M)
    (hτ : ∀ a b, τ (a * b) = τ (b * a)) (k : ℕ) :
    τ (p (k + 1)) = τ (p k) - τ (pm k) := by
  haveI := h.pieri
  exact trace_pieri (p := p) (pm := pm) (x := x) (y := y) (c := c) τ hτ k

/-- Fibre-rank recurrence from the fusion rule `V₁ ⊗ V_k = V_{k+1} ⊕ V_{k-1}`
and monoidal `τ`: `r(k+2) + r k = n · r(k+1)`, `r 0 = 1`, `r 1 = n`. -/
def FusionRank (n : ℤ) (r : ℕ → ℤ) : Prop :=
  r 0 = 1 ∧ r 1 = n ∧ ∀ k, r (k + 2) + r k = n * r (k + 1)

/-- Rank two forces `r k = k + 1`. -/
theorem fusionRank_two {r : ℕ → ℤ} (h : FusionRank 2 r) : ∀ k, r k = k + 1 := by
  obtain ⟨h0, h1, hs⟩ := h
  have key : ∀ k, r k = k + 1 ∧ r (k + 1) = k + 2 := by
    intro k
    induction k with
    | zero => exact ⟨by simpa using h0, by simpa using h1⟩
    | succ k ih =>
      refine ⟨by push_cast; linarith [ih.2], ?_⟩
      have := hs k
      push_cast
      linarith [ih.1, ih.2]
  intro k
  exact (key k).1

/-- Rank `n ≥ 3` gives at least doubling: `r(k+1) ≥ 2 r k`, `r k ≥ 1`. -/
theorem fusionRank_ge_three {n : ℤ} (hn : 3 ≤ n) {r : ℕ → ℤ} (h : FusionRank n r) :
    ∀ k, r (k + 1) ≥ 2 * r k ∧ r k ≥ 1 := by
  obtain ⟨h0, h1, hs⟩ := h
  intro k
  induction k with
  | zero => constructor <;> simp [h0, h1] <;> linarith
  | succ k ih =>
    obtain ⟨a, b⟩ := ih
    have := hs k
    constructor
    · nlinarith
    · linarith
end TLRigid
end QOU.PreTranscription
#print axioms QOU.PreTranscription.fusionRank_two
#print axioms QOU.PreTranscription.fusionRank_ge_three
#print axioms QOU.PreTranscription.TLRigid.trace_step

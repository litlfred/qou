import Mathlib.Tactic
import QOU.BringsSurface.PatchLocality
import QOU.BringsSurface.LocalSlotProjectors
import QOU.BringsSurface.OneLoopDefect

/-!
# The rewriting / graph dictionary, row by row

Bean `qou-n93b`. Pure algebra and double counting; no physical reading.

Each row of the dictionary between the three Hecke rewriting rules (far commutation, the
quadratic rule, the braid move), the trace, and the triangulated patch is one theorem here.

| Rewriting rule | Algebra / graph statement | Theorem |
|---|---|---|
| far commutation `sᵢsⱼ → sⱼsᵢ`, `|i−j| ≥ 2` | disjointly supported operators commute | `far_slide` |
| quadratic rule `s² → h s + 1` | every power of `s` reduces to `a s + b` | `pow_normal_form` |
| quadratic rule, at `h = q − q⁻¹` | `sⁿ = qⁿ P₊ + (−q⁻¹)ⁿ P₋` | `pow_proj` |
| no rule fires (increasing chain) | `τ(s₀ s₁ ⋯ sₙ₋₁) = zⁿ = ∏ τ(sᵢ)` | `chain_trace`, `chain_factors` |
| braid overlap `s₀s₁s₀` | defect `z(1 + h z − z²)` | `braid_overlap_defect` |
| corners and hinges of a patch | `3·#faces = 2·#interior + #boundary edges` | `corner_hinge_count` |
| cut between two generator ranges | `τ(Y X) = τ(Y) τ(X)`, `τ(X′Y′YX) = τ(Y′Y) τ(XX′)` | `cut_trace`, `paired_cut_trace` |

Row 6 takes as a hypothesis that the conditional expectation onto the lower algebra sends the
upper generator range to scalars; this holds for the Markov trace tower but is not proved here.

The general Gröbner–Shirshov machinery (reductions, compositions, the diamond lemma) is in the
`UGB.GrobnerShirshov` package; this file proves only the consequences used by the slot and loop
results, and makes no claim that a given presentation is a Gröbner–Shirshov basis.
-/

namespace QOU.Brings.Dictionary

open Finset

/-! ## Row 1: far commutation is disjoint support -/

/-- **Far commutation.** Two operators acting as the identity off disjoint coordinate sets
commute, so a far-commutation rewrite never changes the operator. -/
theorem far_slide {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    {A B : Matrix n n R} {S T : Finset n} (hST : Disjoint S T)
    (hA : PatchLocality.SupportedOn A S) (hB : PatchLocality.SupportedOn B T) :
    A * B = B * A :=
  PatchLocality.supported_comm hST hA hB

/-! ## Row 2: the quadratic rule gives the slot normal form -/

section Quadratic

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- **Every power reduces to the slot normal form** `a s + b` under `s² → h s + 1`. -/
theorem pow_normal_form (h : K) (s : A) (hrel : s * s = h • s + 1) (n : ℕ) :
    ∃ a b : K, s ^ n = a • s + b • (1 : A) := by
  induction n with
  | zero => exact ⟨0, 1, by simp⟩
  | succ n ih =>
    obtain ⟨a, b, e⟩ := ih
    refine ⟨a * h + b, a, ?_⟩
    have : (a • s + b • (1 : A)) * s = a • (s * s) + b • s := by
      rw [add_mul, smul_mul_assoc, smul_mul_assoc, one_mul]
    rw [pow_succ, e, this, hrel]
    module

/-- `P₋ P₊ = 0`. -/
theorem proj_orth' (q : Kˣ) (s : A) (hd : IsUnit ((q : K) + ↑q⁻¹))
    (hrel : s * s = ((q : K) - ↑q⁻¹) • s + 1) :
    LocalSlot.Pm q s * LocalSlot.Pp q s = 0 := by
  have h1 := LocalSlot.proj_sum q s hd
  have e : LocalSlot.Pm q s = 1 - LocalSlot.Pp q s := by rw [← h1]; abel
  rw [e, sub_mul, one_mul, LocalSlot.proj_plus_idem q s hd hrel, sub_self]

/-- **The reduced power in the projector basis:** `sⁿ = qⁿ P₊ + (−q⁻¹)ⁿ P₋`. The two
coefficients are the two eigenvalues raised to `n`, so the normal form is diagonal. -/
theorem pow_proj (q : Kˣ) (s : A) (hd : IsUnit ((q : K) + ↑q⁻¹))
    (hrel : s * s = ((q : K) - ↑q⁻¹) • s + 1) (n : ℕ) :
    s ^ n = (q : K) ^ n • LocalSlot.Pp q s + (-((q⁻¹ : Kˣ) : K)) ^ n • LocalSlot.Pm q s := by
  set P := LocalSlot.Pp q s
  set M := LocalSlot.Pm q s
  have hPP : P * P = P := LocalSlot.proj_plus_idem q s hd hrel
  have hMM : M * M = M := LocalSlot.proj_minus_idem q s hd hrel
  have hPM : P * M = 0 := LocalSlot.proj_orth q s hrel
  have hMP : M * P = 0 := proj_orth' q s hd hrel
  induction n with
  | zero => simp [P, M, LocalSlot.proj_sum q s hd]
  | succ n ih =>
    rw [pow_succ, ih]
    conv_lhs => rw [show s = (q : K) • P + (-((q⁻¹ : Kˣ) : K)) • M from LocalSlot.s_decomp q s hd]
    simp only [add_mul, mul_add, smul_mul_smul_comm, hPP, hMM, hPM, hMP, smul_zero, add_zero,
      zero_add, pow_succ]

end Quadratic

/-! ## Row 3: an increasing chain, where no rule fires, factors -/

section Chain

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- The increasing chain `g 0 * g 1 * ⋯ * g (n−1)`. -/
def chain (g : ℕ → A) : ℕ → A
  | 0 => 1
  | n + 1 => chain g n * g n

/-- The first `n` generators lie in the `n`-th algebra of a tower. -/
theorem chain_mem (g : ℕ → A) (B : ℕ → Subalgebra K A) (hmono : Monotone B)
    (hg : ∀ n, g n ∈ B (n + 1)) : ∀ n, chain g n ∈ B n
  | 0 => (B 0).one_mem
  | n + 1 => (B (n + 1)).mul_mem (hmono n.le_succ (chain_mem g B hmono hg n)) (hg n)

/-- **Markov peel.** If `τ(x · g n) = z τ(x)` for every `x` in the `n`-th algebra of the tower,
then `τ(g 0 ⋯ g (n−1)) = zⁿ`. -/
theorem chain_trace (τ : A →ₗ[K] K) (z : K) (g : ℕ → A) (B : ℕ → Subalgebra K A)
    (hmono : Monotone B) (hg : ∀ n, g n ∈ B (n + 1)) (hone : τ 1 = 1)
    (hmark : ∀ n, ∀ x ∈ B n, τ (x * g n) = z * τ x) (n : ℕ) :
    τ (chain g n) = z ^ n := by
  induction n with
  | zero => simp [chain, hone]
  | succ n ih =>
    rw [chain, hmark n _ (chain_mem g B hmono hg n), ih, pow_succ, mul_comm]

/-- **The chain trace is the product of its slot traces.** -/
theorem chain_factors (τ : A →ₗ[K] K) (z : K) (g : ℕ → A) (B : ℕ → Subalgebra K A)
    (hmono : Monotone B) (hg : ∀ n, g n ∈ B (n + 1)) (hone : τ 1 = 1)
    (hmark : ∀ n, ∀ x ∈ B n, τ (x * g n) = z * τ x) (n : ℕ) :
    τ (chain g n) = ∏ i ∈ range n, τ (g i) := by
  have hgen : ∀ i, τ (g i) = z := fun i => by
    have := hmark i 1 (B i).one_mem
    rwa [one_mul, hone, mul_one] at this
  rw [chain_trace τ z g B hmono hg hone hmark n, Finset.prod_congr rfl (fun i _ => hgen i),
    prod_const, card_range]

/-! ## Row 4: the braid overlap carries the defect -/

/-- **The braid overlap `s₀ s₁ s₀` revisits strand 0, and its trace is off the product of slot
traces by `z (1 + h z − z²)`.** -/
theorem braid_overlap_defect (τ : A →ₗ[K] K) (s₀ s₁ : A) (h z : K)
    (hcyc : ∀ x y : A, τ (x * y) = τ (y * x)) (hone : τ 1 = 1) (h0 : τ s₀ = z)
    (h1 : τ s₁ = z) (hrel : s₀ * s₀ = h • s₀ + 1)
    (hmark : τ ((s₀ * s₀) * s₁) = z * τ (s₀ * s₀)) :
    τ (s₀ * s₁ * s₀) - τ s₀ * τ s₁ * τ s₀ = z * (1 + h * z - z ^ 2) :=
  OneLoop.loop_defect τ.toAddMonoidHom (fun r x => τ.map_smul r x) s₀ s₁ h z hcyc hone h0 h1 hrel hmark

/-! ## Row 6: a cut between two generator ranges factors the trace -/

/-- **Cut factorization.** Let `E` be a `τ`-preserving, left `B`-linear map whose values on `C`
are scalars. Then `τ(b c) = τ(b) τ(c)` for `b ∈ B`, `c ∈ C`. -/
theorem cut_trace (τ : A →ₗ[K] K) (E : A →ₗ[K] A) (B C : Subalgebra K A)
    (hτE : ∀ y, τ (E y) = τ y) (hmod : ∀ b ∈ B, ∀ y, E (b * y) = b * E y)
    (hC : ∀ c ∈ C, E c = τ c • (1 : A)) {b c : A} (hb : b ∈ B) (hc : c ∈ C) :
    τ (b * c) = τ b * τ c := by
  rw [← hτE, hmod b hb, hC c hc, mul_smul_comm, mul_one, map_smul, smul_eq_mul, mul_comm]

/-- **Paired cut factorization.** For `x = Y X` with `Y′ Y ∈ B` and `X X′ ∈ C`, a cyclic `τ`
gives `τ(X′ Y′ · Y X) = τ(Y′ Y) τ(X X′)`. -/
theorem paired_cut_trace (τ : A →ₗ[K] K) (E : A →ₗ[K] A) (B C : Subalgebra K A)
    (hcyc : ∀ x y : A, τ (x * y) = τ (y * x))
    (hτE : ∀ y, τ (E y) = τ y) (hmod : ∀ b ∈ B, ∀ y, E (b * y) = b * E y)
    (hC : ∀ c ∈ C, E c = τ c • (1 : A)) {X X' Y Y' : A} (hY : Y' * Y ∈ B)
    (hX : X * X' ∈ C) :
    τ (X' * Y' * (Y * X)) = τ (Y' * Y) * τ (X * X') := by
  have e : τ (X' * Y' * (Y * X)) = τ ((Y' * Y) * (X * X')) := by
    rw [show X' * Y' * (Y * X) = X' * (Y' * Y * X) by noncomm_ring, hcyc, mul_assoc (Y' * Y)]
  rw [e, cut_trace τ E B C hτE hmod hC hY hX]

end Chain

/-! ## Row 5: corners and hinges of a triangulated patch -/

section Patch

variable {F E : Type*} [Fintype F] [Fintype E] (inc : F → E → Prop) [∀ f e, Decidable (inc f e)]

/-- The faces containing edge `e`. -/
def facesOf (e : E) : Finset F := univ.filter fun f => inc f e

/-- **Corner/edge double count.** If every face has three edges, `3·#faces` is the sum over
edges of the number of faces on that edge. -/
theorem three_faces_eq_sum (h3 : ∀ f, (univ.filter (inc f)).card = 3) :
    3 * Fintype.card F = ∑ e, (facesOf inc e).card := by
  have hc : ∀ f, (univ.filter (inc f)).card = ∑ e, if inc f e then 1 else 0 := fun f => by
    rw [Finset.card_filter]
  calc 3 * Fintype.card F = ∑ f : F, (univ.filter (inc f)).card := by
        simp [h3, mul_comm]
    _ = ∑ e, (facesOf inc e).card := by
        simp only [hc, facesOf, Finset.card_filter]
        exact Finset.sum_comm

/-- **Corners and hinges.** In a patch where every face has three edges and every edge lies on
one face (boundary) or two (interior hinge), `3·#faces = 2·#interior + #boundary`. -/
theorem corner_hinge_count (h3 : ∀ f, (univ.filter (inc f)).card = 3)
    (h12 : ∀ e, (facesOf inc e).card = 1 ∨ (facesOf inc e).card = 2) :
    3 * Fintype.card F =
      2 * (univ.filter fun e => (facesOf inc e).card = 2).card +
        (univ.filter fun e => (facesOf inc e).card = 1).card := by
  rw [three_faces_eq_sum inc h3]
  have hsplit : ∀ e, (facesOf inc e).card =
      (if (facesOf inc e).card = 2 then 2 else 0) +
        (if (facesOf inc e).card = 1 then 1 else 0) := by
    intro e; rcases h12 e with h | h <;> simp [h]
  rw [Finset.sum_congr rfl (fun e _ => hsplit e), Finset.sum_add_distrib]
  simp [Finset.sum_ite, mul_comm]

end Patch

end QOU.Brings.Dictionary

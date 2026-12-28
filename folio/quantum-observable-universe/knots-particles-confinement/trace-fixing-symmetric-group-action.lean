import HeckeTemperleyLieb.OcneanuTraceAnyRing
import HeckeTemperleyLieb.HeckeRegularRep
import Mathlib.GroupTheory.Perm.ViaEmbedding
import Mathlib.RepresentationTheory.Basic

/-!
# Symmetric group actions on a Hecke algebra that fix the Markov trace

`R` is a commutative ring, `q`, `qi`, `z` are any elements of `R`, and `H_{n+1}` is the Hecke algebra
with the Markov trace `tr` of parameter `z`.

* `sum_trace_eq_card_mul` — if a finite group `G` acts linearly and fixes a functional `t`, then
  `∑_g t (g x) = |G| t x`. So the factor `|S_5| = 120` is the order of the group and nothing else.
* `basisAct` — a group that permutes a basis and fixes one basis vector `b₀` with `t b₀ = 1` acts
  linearly with `t` fixed: `x ↦ P_g x + (t x - t (P_g x)) b₀`, where `P_g` permutes the basis.
* `exists_traceFixing_action` — for `k + 1 ≤ (n+1)!` the group `S_k` acts faithfully on `H_{n+1}`, and
  the action fixes the trace and the unit. For `k = 5` this holds from three strands on
  (`exists_traceFixing_S5`).
* `trace_conj` — conjugation by units also fixes the trace.

-- Ref: [leitner2026] prop:trace-fixing-symmetric-group-action
-- Ref: [jones1987] (the Markov trace)
-/

namespace QOU.Observations.TraceFixingAction

open QOU.SchurWeyl

section General

variable {R M G I : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Group G]

/-- **The group sum of a fixed functional** is the order of the group times the functional. -/
theorem sum_trace_eq_card_mul [Fintype G] (ρ : Representation R G M) (t : M →ₗ[R] R)
    (h : ∀ g x, t (ρ g x) = t x) (x : M) : ∑ g, t (ρ g x) = (Fintype.card G : R) * t x := by
  simp [h]

variable (b : Module.Basis I R M) (φ : G →* Equiv.Perm I)

/-- The linear map that permutes the basis `b` by `φ g`. -/
noncomputable def permMap (g : G) : M →ₗ[R] M := b.constr ℕ fun i => b (φ g i)

theorem permMap_basis (g : G) (i : I) : permMap b φ g (b i) = b (φ g i) := b.constr_basis ℕ _ i

theorem permMap_one : permMap b φ 1 = LinearMap.id := b.ext fun i => by simp [permMap_basis]

theorem permMap_mul (g h : G) (x : M) : permMap b φ (g * h) x = permMap b φ g (permMap b φ h x) :=
  LinearMap.congr_fun (b.ext (f₁ := permMap b φ (g * h)) (f₂ := permMap b φ g ∘ₗ permMap b φ h)
    fun i => by simp [permMap_basis]) x

/-- **The action that fixes a functional `t`**: `x ↦ P_g x + (t x - t (P_g x)) b₀`. -/
noncomputable def basisAct (t : M →ₗ[R] R) (i₀ : I) (h₀ : t (b i₀) = 1) (hφ : ∀ g, φ g i₀ = i₀) :
    Representation R G M where
  toFun g := permMap b φ g + (t - t ∘ₗ permMap b φ g).smulRight (b i₀)
  map_one' := by ext x; simp [permMap_one]
  map_mul' g h := by
    ext x
    simp only [LinearMap.add_apply, LinearMap.smulRight_apply, LinearMap.sub_apply,
      LinearMap.comp_apply, Module.End.mul_apply, map_add, map_smul, permMap_mul, permMap_basis, hφ,
      h₀]
    module

variable {b φ} {t : M →ₗ[R] R} {i₀ : I} (h₀ : t (b i₀) = 1) (hφ : ∀ g, φ g i₀ = i₀)

theorem basisAct_apply (g : G) (x : M) :
    basisAct b φ t i₀ h₀ hφ g x = permMap b φ g x + (t x - t (permMap b φ g x)) • b i₀ := rfl

theorem trace_basisAct (g : G) (x : M) : t (basisAct b φ t i₀ h₀ hφ g x) = t x := by
  rw [basisAct_apply, map_add, map_smul, h₀, smul_eq_mul, mul_one, add_sub_cancel]

theorem basisAct_unit (g : G) : basisAct b φ t i₀ h₀ hφ g (b i₀) = b i₀ := by
  rw [basisAct_apply, permMap_basis, hφ, sub_self, zero_smul, add_zero]

theorem basisAct_injective [Nontrivial R] (h : Function.Injective φ) :
    Function.Injective (basisAct b φ t i₀ h₀ hφ) := by
  intro g g' e
  refine h (Equiv.ext fun i => ?_)
  by_contra hne
  have hi : i ≠ i₀ := fun hi => hne (by rw [hi, hφ, hφ])
  have hg : φ g i ≠ i₀ := fun hc => hi ((φ g).injective (hc.trans (hφ g).symm))
  have := congrArg (fun y => b.repr y (φ g i)) (LinearMap.congr_fun e (b i))
  simp [basisAct_apply, permMap_basis, hg.symm, Ne.symm hne] at this

end General

section Hecke

variable (R : Type*) [CommRing R] (q qi z : R)

/-- **`S_k` acts on `H_{n+1}` with the trace and the unit fixed**, faithfully, as soon as `H_{n+1}` has
`k` standard basis vectors besides `1`. The group sum multiplies the trace by `k!`. -/
-- Ref: [leitner2026] prop:trace-fixing-symmetric-group-action
theorem exists_traceFixing_action [Nontrivial R] {n k : ℕ} (hk : k + 1 ≤ (n + 1).factorial) :
    ∃ ρ : Representation R (Equiv.Perm (Fin k)) (Hecke R q qi n), Function.Injective ρ ∧
      (∀ g x, OcneanuTraceAnyRing.tr q qi z n (ρ g x) = OcneanuTraceAnyRing.tr q qi z n x) ∧
      (∀ g, ρ g 1 = 1) ∧
      ∀ x, ∑ g, OcneanuTraceAnyRing.tr q qi z n (ρ g x)
        = (k.factorial : R) * OcneanuTraceAnyRing.tr q qi z n x := by
  have hc : Fintype.card (Fin k) ≤ Fintype.card {w : Equiv.Perm (Fin (n + 1)) // w ≠ 1} := by
    rw [Fintype.card_fin, Fintype.card_subtype_compl, Fintype.card_perm, Fintype.card_fin,
      Fintype.card_subtype_eq]
    omega
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le hc
  let e' : Fin k ↪ Equiv.Perm (Fin (n + 1)) := e.trans (Function.Embedding.subtype _)
  have hb : HeckeCoset.stdBasisAny q qi n 1 = 1 := by
    rw [HeckeCoset.stdBasisAny_apply, HeckeCoset.stdElt_one]
  have h₀ : OcneanuTraceAnyRing.tr q qi z n (HeckeCoset.stdBasisAny q qi n 1) = 1 := by
    rw [hb, OcneanuTraceAnyRing.tr_one]
  have hφ : ∀ g, Equiv.Perm.viaEmbeddingHom e' g 1 = 1 := fun g =>
    Equiv.Perm.viaEmbedding_apply_of_notMem g e' 1 fun ⟨i, hi⟩ => (e i).2 hi
  refine ⟨basisAct (HeckeCoset.stdBasisAny q qi n) (Equiv.Perm.viaEmbeddingHom e') _ 1 h₀ hφ,
    basisAct_injective h₀ hφ (Equiv.Perm.viaEmbeddingHom_injective e'), trace_basisAct h₀ hφ,
    fun g => ?_, fun x => ?_⟩
  · have := basisAct_unit h₀ hφ g
    rwa [hb] at this
  · rw [sum_trace_eq_card_mul _ _ (trace_basisAct h₀ hφ), Fintype.card_perm, Fintype.card_fin]

/-- **The case of `S_5`**: it acts as above on `H_{n+1}` for every `n + 1 ≥ 3`, with factor `120`. -/
theorem exists_traceFixing_S5 [Nontrivial R] {n : ℕ} (hn : 2 ≤ n) :
    ∃ ρ : Representation R (Equiv.Perm (Fin 5)) (Hecke R q qi n), Function.Injective ρ ∧
      (∀ g x, OcneanuTraceAnyRing.tr q qi z n (ρ g x) = OcneanuTraceAnyRing.tr q qi z n x) ∧
      (∀ g, ρ g 1 = 1) ∧
      ∀ x, ∑ g, OcneanuTraceAnyRing.tr q qi z n (ρ g x)
        = 120 * OcneanuTraceAnyRing.tr q qi z n x := by
  have h := exists_traceFixing_action R q qi z (n := n) (k := 5)
    (le_trans (by decide) (Nat.factorial_le (Nat.succ_le_succ hn)))
  exact_mod_cast h

variable {R}

/-- **Conjugation by a unit fixes the Markov trace.** So every homomorphism from a group to the units
of `H_{n+1}` gives an action by algebra automorphisms that fixes the trace. -/
theorem trace_conj (n : ℕ) (u : (Hecke R q qi n)ˣ) (x : Hecke R q qi n) :
    OcneanuTraceAnyRing.tr q qi z n (u * x * ↑u⁻¹) = OcneanuTraceAnyRing.tr q qi z n x := by
  exact ((OcneanuTraceAnyRing.ocneanuTraceFamily q qi z).tr_cyclic n _ _).trans
    (congrArg _ (Units.inv_mul_cancel_left u x))

end Hecke

end QOU.Observations.TraceFixingAction

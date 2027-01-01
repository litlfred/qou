/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.MarkovTraceRingLevel

/-!
# Uniqueness of the Markov trace on the Hecke tower, for every `n`, over a commutative ring

Serves the uniqueness item of `thm:markov-trace-ring-level`.

`H n = Hecke K q qi n` has generators `σ_0, …, σ_{n-1}` (the paper's `H_{n+1}`), and
`ι : H n → H (n+1)` is the tower inclusion. Write `σ = σ_n` for the last generator of
`H (n+1)`.

## The decomposition (`span_eq_top`)

`H (n+1) = ι(H n) + ι(H n) · σ · ι(H n)` as a `K`-module. The span on the right contains `1`
and is closed under right multiplication by each generator. For `σ_i` with `i < n` this is
clear. For `σ` itself, the only case to check is `ι(b) σ ι(c) σ`, and by induction `c` is
either in the image of `H (n-1)` (then `ι c` commutes with `σ`, and `σ² = (q − q⁻¹)σ + 1`)
or of the form `ι(b') σ_{n-1} ι(c')` (then the braid relation
`σ σ_{n-1} σ = σ_{n-1} σ σ_{n-1}` moves `σ` into the middle).

## Uniqueness (`markov_trace_unique`)

Two families of `K`-linear functionals `τ, τ'` on the tower with the same value at `1 ∈ H 0`,
the trace property, `τ(ι x) = τ(x)` and the Markov move `τ(ι(x) σ) = z τ(x)` (for the same
`z`) are equal at every level: on `ι(b) σ ι(c)` the trace property and the Markov move give
`τ(ι(b) σ ι(c)) = τ(ι(c b) σ) = z τ(c b)`, which the level below determines. No field, no
negative Markov move, no `ℂ`.

`markov_trace_ring_level_unique` combines this with the existence theorem
`MarkovTraceRingLevel.markov_trace_ring_level`: at `z = q³(1 + q²)⁻¹` the normalised
Ocneanu trace is the only Markov trace.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.MarkovTraceUniqueness

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion

variable (K : Type*) [CommRing K] (q qi : K)

/-- The tower inclusion `H n → H (n+1)`. -/
noncomputable abbrev ι (n : ℕ) : Hecke K q qi n →ₐ[K] Hecke K q qi (n + 1) :=
  heckeIncl K q qi n

/-- The last generator `σ_n` of `H (n+1)`. -/
noncomputable abbrev σl (n : ℕ) : Hecke K q qi (n + 1) := Hecke.σ K q qi (n + 1) (Fin.last n)

/-- The generating set of the decomposition `ι(H n) + ι(H n) σ_n ι(H n)`. -/
def genSet (n : ℕ) : Set (Hecke K q qi (n + 1)) :=
  Set.range (fun a : Hecke K q qi n => ι K q qi n a) ∪
    Set.range (fun bc : Hecke K q qi n × Hecke K q qi n =>
      ι K q qi n bc.1 * σl K q qi n * ι K q qi n bc.2)

/-- The decomposition `ι(H n) + ι(H n) σ_n ι(H n)`, as a submodule. -/
noncomputable def S (n : ℕ) : Submodule K (Hecke K q qi (n + 1)) :=
  Submodule.span K (genSet K q qi n)

theorem incl_mem (n : ℕ) (a : Hecke K q qi n) : ι K q qi n a ∈ S K q qi n :=
  Submodule.subset_span (Or.inl ⟨a, rfl⟩)

theorem mid_mem (n : ℕ) (b c : Hecke K q qi n) :
    ι K q qi n b * σl K q qi n * ι K q qi n c ∈ S K q qi n :=
  Submodule.subset_span (Or.inr ⟨(b, c), rfl⟩)

/-- Every element of `H 0` is a scalar. -/
theorem mem_bot_zero (c : Hecke K q qi 0) : c ∈ (⊥ : Subalgebra K (Hecke K q qi 0)) := by
  have h := adjoin_range_σ_eq_top K q qi 0
  have he : Set.range (Hecke.σ K q qi 0) = ∅ := Set.range_eq_empty _
  rw [he, Algebra.adjoin_empty] at h
  rw [h]; trivial

/-- The image of `H n` inside `H (n+2)` commutes with the last generator `σ_{n+1}`. -/
theorem incl_incl_comm (n : ℕ) (a : Hecke K q qi n) :
    ι K q qi (n + 1) (ι K q qi n a) * σl K q qi (n + 1) =
      σl K q qi (n + 1) * ι K q qi (n + 1) (ι K q qi n a) := by
  let f : Hecke K q qi n →ₐ[K] Hecke K q qi (n + 2) := (ι K q qi (n + 1)).comp (ι K q qi n)
  have hrange : f.range ≤ Subalgebra.centralizer K {σl K q qi (n + 1)} := by
    rw [← Algebra.map_top, ← adjoin_range_σ_eq_top K q qi n, AlgHom.map_adjoin,
      Algebra.adjoin_le_iff]
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff]
    rintro y rfl
    simp only [f, AlgHom.comp_apply, heckeIncl_σ]
    have hc : ((i.castSucc.castSucc : Fin (n + 2)) : ℕ) + 2 ≤ ((Fin.last (n + 1)) : ℕ) := by
      simp only [Fin.coe_castSucc, Fin.val_last]; omega
    exact (Hecke.σ_commute K q qi (n + 2) (Fin.last (n + 1)) i.castSucc.castSucc hc)
  have hm : f a ∈ Subalgebra.centralizer K {σl K q qi (n + 1)} := hrange ⟨a, rfl⟩
  rw [Subalgebra.mem_centralizer_iff] at hm
  exact (hm _ rfl).symm

/-- If `ι c` commutes with `σ`, then `ι(b) σ ι(c) σ` is in the decomposition. -/
theorem mid_sq_mem_of_comm (n : ℕ) (b c : Hecke K q qi n)
    (hc : ι K q qi n c * σl K q qi n = σl K q qi n * ι K q qi n c) :
    ι K q qi n b * σl K q qi n * ι K q qi n c * σl K q qi n ∈ S K q qi n := by
  have e : ι K q qi n b * σl K q qi n * ι K q qi n c * σl K q qi n =
      ι K q qi n (b * c) * (σl K q qi n * σl K q qi n) := by
    calc ι K q qi n b * σl K q qi n * ι K q qi n c * σl K q qi n
        = ι K q qi n b * (σl K q qi n * ι K q qi n c) * σl K q qi n := by noncomm_ring
      _ = ι K q qi n b * (ι K q qi n c * σl K q qi n) * σl K q qi n := by rw [hc]
      _ = ι K q qi n (b * c) * (σl K q qi n * σl K q qi n) := by rw [map_mul]; noncomm_ring
  rw [e, Hecke.σ_quadratic, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  refine Submodule.add_mem _ (Submodule.smul_mem _ _ ?_) (Submodule.smul_mem _ _ (incl_mem K q qi n _))
  have := mid_mem K q qi n (b * c) 1
  rwa [map_one, mul_one] at this

/-- Right multiplication by the last generator `σ` preserves the decomposition, given the
decomposition one level down. -/
theorem mul_last_mem (n : ℕ)
    (hP : ∀ b c : Hecke K q qi n,
      ι K q qi n b * σl K q qi n * ι K q qi n c * σl K q qi n ∈ S K q qi n)
    {x : Hecke K q qi (n + 1)} (hx : x ∈ S K q qi n) : x * σl K q qi n ∈ S K q qi n := by
  induction hx using Submodule.span_induction with
  | mem y hy =>
      rcases hy with ⟨a, rfl⟩ | ⟨⟨b, c⟩, rfl⟩
      · have := mid_mem K q qi n a 1
        rwa [map_one, mul_one] at this
      · exact hP b c
  | zero => simp
  | add x y _ _ hx hy => rw [add_mul]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ hx

/-- Right multiplication by a lower generator `σ_i` (`i < n`) preserves the decomposition. -/
theorem mul_low_mem (n : ℕ) (i : Fin n) {x : Hecke K q qi (n + 1)} (hx : x ∈ S K q qi n) :
    x * Hecke.σ K q qi (n + 1) i.castSucc ∈ S K q qi n := by
  have hσ : Hecke.σ K q qi (n + 1) i.castSucc = ι K q qi n (Hecke.σ K q qi n i) :=
    (heckeIncl_σ K q qi n i).symm
  rw [hσ]
  induction hx using Submodule.span_induction with
  | mem y hy =>
      rcases hy with ⟨a, rfl⟩ | ⟨⟨b, c⟩, rfl⟩
      · rw [← map_mul]; exact incl_mem K q qi n _
      · rw [mul_assoc, ← map_mul]; exact mid_mem K q qi n b _
  | zero => simp
  | add x y _ _ hx hy => rw [add_mul]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ hx

/-- If the decomposition holds for right multiplication by `σ`, it is everything. -/
theorem S_eq_top_of (n : ℕ)
    (hP : ∀ b c : Hecke K q qi n,
      ι K q qi n b * σl K q qi n * ι K q qi n c * σl K q qi n ∈ S K q qi n) :
    S K q qi n = ⊤ := by
  have hspan := Algebra.adjoin_eq_span (R := K) (Set.range (Hecke.σ K q qi (n + 1)))
  rw [adjoin_range_σ_eq_top K q qi (n + 1)] at hspan
  refine top_unique ?_
  rw [← Algebra.top_toSubmodule, hspan, Submodule.span_le]
  intro x hx
  induction hx using Submonoid.closure_induction_right with
  | one =>
      have := incl_mem K q qi n 1
      rwa [map_one] at this
  | mul_right x _ y hy ih =>
      obtain ⟨j, rfl⟩ := hy
      rcases Fin.eq_castSucc_or_eq_last j with ⟨i, rfl⟩ | rfl
      · exact mul_low_mem K q qi n i ih
      · exact mul_last_mem K q qi n hP ih

/-- **The decomposition `H (n+1) = ι(H n) + ι(H n) σ_n ι(H n)`, for every `n`.** -/
theorem span_eq_top : ∀ n : ℕ, S K q qi n = ⊤
  | 0 => S_eq_top_of K q qi 0 (fun b c => by
      obtain ⟨k, rfl⟩ := Algebra.mem_bot.mp (mem_bot_zero K q qi c)
      exact mid_sq_mem_of_comm K q qi 0 b _ (by
        rw [AlgHom.commutes, Algebra.commutes]))
  | m + 1 => S_eq_top_of K q qi (m + 1) (fun b c => by
      have hc : c ∈ S K q qi m := by rw [span_eq_top m]; trivial
      -- the property is additive and homogeneous in `c`
      let P : Submodule K (Hecke K q qi (m + 1)) :=
        { carrier := {c | ι K q qi (m + 1) b * σl K q qi (m + 1) * ι K q qi (m + 1) c *
              σl K q qi (m + 1) ∈ S K q qi (m + 1)}
          add_mem' := by
            intro x y hx hy
            simp only [Set.mem_setOf_eq, map_add, mul_add, add_mul] at hx hy ⊢
            exact Submodule.add_mem _ hx hy
          zero_mem' := by simp
          smul_mem' := by
            intro r x hx
            simp only [Set.mem_setOf_eq, map_smul, mul_smul_comm, smul_mul_assoc] at hx ⊢
            exact Submodule.smul_mem _ _ hx }
      have hle : S K q qi m ≤ P := by
        rw [S, Submodule.span_le]
        rintro y (⟨a, rfl⟩ | ⟨⟨b', c'⟩, rfl⟩)
        · -- `ι a` commutes with the last generator
          exact mid_sq_mem_of_comm K q qi (m + 1) b _ (incl_incl_comm K q qi m a)
        · -- braid case: `σ σ_m σ = σ_m σ σ_m`
          show ι K q qi (m + 1) b * σl K q qi (m + 1) *
              ι K q qi (m + 1) (ι K q qi m b' * σl K q qi m * ι K q qi m c') *
              σl K q qi (m + 1) ∈ S K q qi (m + 1)
          have hσm : ι K q qi (m + 1) (σl K q qi m) =
              Hecke.σ K q qi (m + 2) (Fin.last m).castSucc := heckeIncl_σ K q qi (m + 1) _
          have hb1 := incl_incl_comm K q qi m b'
          have hc1 := incl_incl_comm K q qi m c'
          have hbr : Hecke.σ K q qi (m + 2) (Fin.last m).castSucc * σl K q qi (m + 1) *
              Hecke.σ K q qi (m + 2) (Fin.last m).castSucc =
              σl K q qi (m + 1) * Hecke.σ K q qi (m + 2) (Fin.last m).castSucc *
                σl K q qi (m + 1) := by
            have h := Hecke.σ_braid K q qi (m + 2) (Fin.last m).castSucc
              (by simp only [Fin.coe_castSucc, Fin.val_last]; omega)
            have hidx : (⟨((Fin.last m).castSucc : Fin (m + 2)).val + 1,
                (by simp only [Fin.coe_castSucc, Fin.val_last]; omega)⟩ : Fin (m + 2)) =
                Fin.last (m + 1) := by
              ext; simp
            rw [hidx] at h
            exact h
          set s := σl K q qi (m + 1)
          set t := Hecke.σ K q qi (m + 2) (Fin.last m).castSucc
          set B := ι K q qi (m + 1) (ι K q qi m b')
          set Cc := ι K q qi (m + 1) (ι K q qi m c')
          have e : ι K q qi (m + 1) b * s *
              ι K q qi (m + 1) (ι K q qi m b' * σl K q qi m * ι K q qi m c') * s =
              ι K q qi (m + 1) (b * ι K q qi m b' * σl K q qi m) * s *
                ι K q qi (m + 1) (σl K q qi m * ι K q qi m c') := by
            simp only [map_mul, hσm]
            -- both sides are `ι b · B · (t s t) · Cc` after moving `B`, `Cc` past `s`
            calc ι K q qi (m + 1) b * s * (B * t * Cc) * s
                = ι K q qi (m + 1) b * (s * B) * t * (Cc * s) := by noncomm_ring
              _ = ι K q qi (m + 1) b * B * (s * t * s) * Cc := by
                  rw [← hb1, hc1]; noncomm_ring
              _ = ι K q qi (m + 1) b * B * (t * s * t) * Cc := by rw [hbr]
              _ = ι K q qi (m + 1) b * B * t * s * (t * Cc) := by noncomm_ring
          rw [e]
          exact mid_mem K q qi (m + 1) _ _
      exact hle hc)

/-- **Uniqueness of the Markov trace, every level.** -/
theorem markov_trace_unique (z : K) (τ τ' : (n : ℕ) → Hecke K q qi n →ₗ[K] K)
    (h0 : τ 0 1 = τ' 0 1)
    (htr : ∀ n (x y : Hecke K q qi n), τ n (x * y) = τ n (y * x))
    (htr' : ∀ n (x y : Hecke K q qi n), τ' n (x * y) = τ' n (y * x))
    (hι : ∀ n (x : Hecke K q qi n), τ (n + 1) (ι K q qi n x) = τ n x)
    (hι' : ∀ n (x : Hecke K q qi n), τ' (n + 1) (ι K q qi n x) = τ' n x)
    (hM : ∀ n (x : Hecke K q qi n), τ (n + 1) (ι K q qi n x * σl K q qi n) = z * τ n x)
    (hM' : ∀ n (x : Hecke K q qi n), τ' (n + 1) (ι K q qi n x * σl K q qi n) = z * τ' n x) :
    ∀ n, τ n = τ' n
  | 0 => by
      ext c
      obtain ⟨k, rfl⟩ := Algebra.mem_bot.mp (mem_bot_zero K q qi c)
      rw [Algebra.algebraMap_eq_smul_one, map_smul, map_smul, h0]
  | n + 1 => by
      have ih := markov_trace_unique z τ τ' h0 htr htr' hι hι' hM hM' n
      refine LinearMap.ext_on (span_eq_top K q qi n) ?_
      have key : ∀ (t : (n : ℕ) → Hecke K q qi n →ₗ[K] K),
          (∀ n (x y : Hecke K q qi n), t n (x * y) = t n (y * x)) →
          (∀ n (x : Hecke K q qi n), t (n + 1) (ι K q qi n x * σl K q qi n) = z * t n x) →
          ∀ b c : Hecke K q qi n,
            t (n + 1) (ι K q qi n b * σl K q qi n * ι K q qi n c) = z * t n (c * b) := by
        intro t ht hm b c
        rw [ht, ← mul_assoc, ← map_mul, hm]
      rintro y (⟨a, rfl⟩ | ⟨⟨b, c⟩, rfl⟩)
      · rw [hι, hι', ih]
      · simp only
        rw [key τ htr hM, key τ' htr' hM', ih]

/-- **At `z = q³(1 + q²)⁻¹` the normalised Ocneanu trace is the only Markov trace.** Any family
of linear functionals with `τ(1) = 1` on `H 0`, the trace property, `τ ∘ ι = τ` and
`τ(ι(x) σ_n) = q³(1 + q²)⁻¹ τ(x)` is `normalizedOcneanuTrace` at `d = 2`. -/
theorem markov_trace_ring_level_unique {q qi : K} (hqi : q * qi = 1) {dinv : K}
    (hdinv : (1 + q ^ 2) * dinv = 1) (τ : (n : ℕ) → Hecke K q qi n →ₗ[K] K)
    (h0 : τ 0 1 = 1)
    (htr : ∀ n (x y : Hecke K q qi n), τ n (x * y) = τ n (y * x))
    (hι : ∀ n (x : Hecke K q qi n), τ (n + 1) (ι K q qi n x) = τ n x)
    (hM : ∀ n (x : Hecke K q qi n),
      τ (n + 1) (ι K q qi n x * σl K q qi n) = (q ^ 3 * dinv) * τ n x) (n : ℕ) :
    τ n = GeneralNOcneanuMarkovTraceTower.normalizedOcneanuTrace K hqi 2 dinv n := by
  have E := fun m (x y : Hecke K q qi m) =>
    MarkovTraceRingLevel.markov_trace_ring_level K hqi hdinv m x y
  refine markov_trace_unique K q qi (q ^ 3 * dinv) τ _ ?_ htr
    (fun m x y => (E m x y).2.1) hι (fun m x => (E m x x).2.2.1) hM
    (fun m x => (E m x x).2.2.2.1) n
  rw [h0, (E 0 1 1).1]

/-- **Bundled** (`thm:markov-trace-ring-level-unique`): the decomposition and uniqueness for any `z`
over any commutative ring with unit `q`, and (when `1 + q²` is a unit) uniqueness of the
ring-level Markov trace at `z = q³(1 + q²)⁻¹`. -/
theorem markov_trace_ring_level_uniqueness {q qi : K} (hqi : q * qi = 1) :
    (∀ n, S K q qi n = ⊤) ∧
      (∀ (z : K) (τ τ' : (n : ℕ) → Hecke K q qi n →ₗ[K] K),
        τ 0 1 = τ' 0 1 →
        (∀ n (x y : Hecke K q qi n), τ n (x * y) = τ n (y * x)) →
        (∀ n (x y : Hecke K q qi n), τ' n (x * y) = τ' n (y * x)) →
        (∀ n (x : Hecke K q qi n), τ (n + 1) (ι K q qi n x) = τ n x) →
        (∀ n (x : Hecke K q qi n), τ' (n + 1) (ι K q qi n x) = τ' n x) →
        (∀ n (x : Hecke K q qi n), τ (n + 1) (ι K q qi n x * σl K q qi n) = z * τ n x) →
        (∀ n (x : Hecke K q qi n), τ' (n + 1) (ι K q qi n x * σl K q qi n) = z * τ' n x) →
        ∀ n, τ n = τ' n) ∧
      (∀ {dinv : K} (hdinv : (1 + q ^ 2) * dinv = 1)
        (τ : (n : ℕ) → Hecke K q qi n →ₗ[K] K),
        τ 0 1 = 1 →
        (∀ n (x y : Hecke K q qi n), τ n (x * y) = τ n (y * x)) →
        (∀ n (x : Hecke K q qi n), τ (n + 1) (ι K q qi n x) = τ n x) →
        (∀ n (x : Hecke K q qi n),
          τ (n + 1) (ι K q qi n x * σl K q qi n) = (q ^ 3 * dinv) * τ n x) →
        ∀ n, τ n = GeneralNOcneanuMarkovTraceTower.normalizedOcneanuTrace K hqi 2 dinv n) :=
  ⟨span_eq_top K q qi, fun z τ τ' h0 htr htr' hι hι' hM hM' =>
      markov_trace_unique K q qi z τ τ' h0 htr htr' hι hι' hM hM',
    fun hdinv τ h0 htr hι hM n =>
      markov_trace_ring_level_unique K hqi hdinv τ h0 htr hι hM n⟩

end HeckeTemperleyLieb.MarkovTraceUniqueness

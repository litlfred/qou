import MathlibExt.QuantumCasimir.LoweringVanish
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Algebra.BigOperators.Finprod

/-!
# Root spaces of a weight module at `q = 1`, and their pairing by the trace

Let `𝓔` be a weight module of the Lie algebra `𝔤`, that is, of the quantum group at `q = 1`. For a
weight `β` let `X_β ⊆ 𝓔` be the span of the iterated commutators `[F_{i_1}, [F_{i_2}, …, F_{i_r}]]` with
`α_{i_1} + ⋯ + α_{i_r} = β`, and `Y_β` the same with the `E_i` (`nm`, and `nm` of `flip`).

* `lie_E_mem`: `[E_i, X_β] ⊆ X_{β − α_i}` for `β ≠ α_i`.
* `eq_zero_of_trace`: let `τ` be a trace on `𝓔` whose values on the projections `P_μ` are natural
  numbers, not `0` if `P_μ ≠ 0`. If `x ∈ X_β` and `τ(x y) = 0` for all `y ∈ Y_β`, then `x = 0`.

*Proof of the second.* Induction on the number of simple roots in `β`. If `β = α_i`, then `x = c F_i`, and
`2 τ(F_i E_i) = τ(H_i²) = ∑_μ μ_i² τ(P_μ)`; if this is `0`, then `μ_i = 0` for all weights and `F_i = 0`.
Otherwise `[E_i, x] ∈ X_{β − α_i}` is orthogonal to `Y_{β − α_i}` by invariance of the trace, so it is `0`
for all `i`. Then `x = 0` by `eq_zero_of_comm`. ∎

So the trace form of a module is non-degenerate on the image of `𝔤`, with no appeal to Cartan's
criterion.

-- Ref: [humphreys1972introduction] Humphreys, "Introduction to Lie Algebras", §6.1–6.2
-/

namespace QuantumWeight

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A]
  {a : I → I → ℤ} {d : I → ℕ} {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔]

/-- The commutator `[x, y]`, as a linear map in `y`. -/
def ad (A : Type*) [CommRing A] {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (x : 𝓔) : 𝓔 →ₗ[A] 𝓔 :=
  LinearMap.mulLeft A x - LinearMap.mulRight A x

lemma ad_apply (x y : 𝓔) : ad A x y = x * y - y * x := rfl

namespace QPre

variable (ρ : QPre (1 : Aˣ) a d 𝓔)

/-- `[F_{i_1}, [F_{i_2}, …, F_{i_r}]]`; the empty word gives `0`. -/
def fb : List I → 𝓔
  | [] => 0
  | [i] => ρ.F i
  | i :: j :: w => ad A (ρ.F i) (fb (j :: w))

/-- `X_β`: the span of the iterated commutators of weight `−β`. -/
def nm (β : I → ℤ) : Submodule A 𝓔 := Submodule.span A (ρ.fb '' {w | rt a w = β})

/-- `H_i = [E_i, F_i]`. -/
def hh (i : I) : 𝓔 := ρ.E i * ρ.F i - ρ.F i * ρ.E i

lemma hh_P (i : I) (μ : I → ℤ) : ρ.hh i * ρ.P μ = ((μ i : ℤ) : A) • ρ.P μ := by
  rw [hh, ρ.EF, if_pos rfl, one_pow, qIntZ_one]

lemma P_hh (i : I) (μ : I → ℤ) : ρ.P μ * ρ.hh i = ((μ i : ℤ) : A) • ρ.P μ := by
  rw [hh, ρ.P_EF, if_pos rfl, one_pow, qIntZ_one]

lemma EF_ne {i j : I} (h : i ≠ j) : ρ.E i * ρ.F j - ρ.F j * ρ.E i = 0 :=
  ρ.ext_P fun μ => by rw [ρ.EF, if_neg h, zero_mul]

/-- `[H_i, x] = −β_i x` for `x` of weight `−β`. -/
lemma ad_hh {β : I → ℤ} {x : 𝓔} (hx : ∀ μ, x * ρ.P μ = ρ.P (μ - β) * x) (i : I) :
    ad A (ρ.hh i) x = -((β i : ℤ) : A) • x := by
  refine ρ.ext_P fun μ => ?_
  rw [ad_apply, sub_mul, mul_assoc, hx, ← mul_assoc, hh_P, mul_assoc, hh_P, mul_smul_comm, hx,
    smul_mul_assoc, smul_mul_assoc, hx, ← sub_smul]
  congr 1
  rw [Pi.sub_apply]; push_cast; ring

lemma F_mem (i : I) : ρ.F i ∈ ρ.nm (root a i) :=
  Submodule.subset_span ⟨[i], by simp [rt_cons], rfl⟩

lemma fb_cons_mem (i : I) (w : List I) : ad A (ρ.F i) (ρ.fb w) ∈ ρ.nm (rt a w + root a i) := by
  cases w with
  | nil => simp [fb]
  | cons j w => exact Submodule.subset_span ⟨i :: j :: w, by
      rw [Set.mem_setOf_eq, rt_cons a i, add_comm], rfl⟩

/-- `[F_i, X_β] ⊆ X_{β + α_i}`. -/
lemma ad_F_mem (i : I) {β : I → ℤ} {x : 𝓔} (hx : x ∈ ρ.nm β) :
    ad A (ρ.F i) x ∈ ρ.nm (β + root a i) := by
  have h : ρ.nm β ≤ (ρ.nm (β + root a i)).comap (ad A (ρ.F i)) := by
    rw [nm, Submodule.span_le]
    rintro _ ⟨w, hw, rfl⟩
    have h1 := ρ.fb_cons_mem i w
    rwa [show rt a w = β from hw] at h1
  exact h hx

lemma fb_P (w : List I) (μ : I → ℤ) : ρ.fb w * ρ.P μ = ρ.P (μ - rt a w) * ρ.fb w := by
  induction w generalizing μ with
  | nil => simp [fb]
  | cons i w ih =>
    cases w with
    | nil => rw [rt_cons, rt_nil, add_zero]; exact ρ.F_P i μ
    | cons j w =>
      rw [fb, ad_apply, sub_mul, mul_sub, mul_assoc, ih, ← mul_assoc, ρ.F_P, mul_assoc, mul_assoc,
        ρ.F_P, ← mul_assoc (ρ.fb (j :: w)), ih, mul_assoc, rt_cons a i, sub_sub, sub_sub,
        add_comm (rt a _)]

lemma nm_P {β : I → ℤ} {x : 𝓔} (hx : x ∈ ρ.nm β) (μ : I → ℤ) :
    x * ρ.P μ = ρ.P (μ - β) * x := by
  have h : ρ.nm β ≤ LinearMap.ker
      (LinearMap.mulRight A (ρ.P μ) - LinearMap.mulLeft A (ρ.P (μ - β))) := by
    rw [nm, Submodule.span_le]
    rintro _ ⟨w, hw, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]
    have h1 := ρ.fb_P w μ
    rwa [show rt a w = β from hw] at h1
  exact sub_eq_zero.mp (h hx)

variable (ha : ∀ i, a i i = 2) (hinj : ∀ u w : List I, rt a u = rt a w → u.Perm w)

omit [DecidableEq I] [Fintype I] in
include hinj in
lemma eq_singleton {w : List I} {i : I} (h : rt a w = root a i) : w = [i] :=
  List.perm_singleton.mp (hinj w [i] (by rw [h, rt_cons, rt_nil, add_zero]))

/-- `[E_i, [F_j, …]]` is a combination of iterated commutators with one `F_i` less. -/
lemma ad_E_fb (i : I) (w : List I) (hw : w ≠ [i]) :
    ad A (ρ.E i) (ρ.fb w) ∈ ρ.nm (rt a w - root a i) := by
  induction w with
  | nil => simp [fb]
  | cons j w ih =>
    cases w with
    | nil =>
      have hij : i ≠ j := fun h => hw (by rw [h])
      rw [fb, ad_apply, ρ.EF_ne hij]; exact Submodule.zero_mem _
    | cons k w =>
      have e1 : ad A (ρ.E i) (ρ.fb (j :: k :: w))
          = ad A (ρ.E i * ρ.F j - ρ.F j * ρ.E i) (ρ.fb (k :: w))
            + ad A (ρ.F j) (ad A (ρ.E i) (ρ.fb (k :: w))) := by
        simp only [fb, ad_apply]; noncomm_ring
      rw [e1]
      refine Submodule.add_mem _ ?_ ?_
      · by_cases hij : i = j
        · subst hij
          rw [show ρ.E i * ρ.F i - ρ.F i * ρ.E i = ρ.hh i from rfl, ρ.ad_hh (ρ.fb_P (k :: w)),
            rt_cons a i, add_sub_cancel_left]
          exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl, rfl⟩)
        · rw [ρ.EF_ne hij, ad_apply, zero_mul, mul_zero, sub_zero]; exact Submodule.zero_mem _
      · by_cases hk : k :: w = [i]
        · obtain ⟨rfl, rfl⟩ := List.cons_eq_cons.mp hk
          have h1 : ad A (ρ.F j) (ρ.hh k) = ((a k j : ℤ) : A) • ρ.F j := by
            have h2 := ρ.ad_hh (β := root a j) (fun μ => ρ.F_P j μ) k
            rw [ad_apply] at h2 ⊢
            rw [← neg_sub, h2, neg_smul, neg_neg, root]
          change ad A (ρ.F j) (ρ.hh k) ∈ _
          rw [h1, rt_cons, rt_cons, rt_nil, add_zero, add_sub_cancel_right]
          exact Submodule.smul_mem _ _ (ρ.F_mem j)
        · have h1 := ρ.ad_F_mem j (ih hk)
          rwa [show rt a (k :: w) - root a i + root a j = rt a (j :: k :: w) - root a i by
            rw [rt_cons a j]; abel] at h1

/-- `[E_i, X_β] ⊆ X_{β − α_i}` for `β ≠ α_i`. -/
lemma ad_E_mem (i : I) {β : I → ℤ} (hβ : β ≠ root a i) {x : 𝓔} (hx : x ∈ ρ.nm β) :
    ad A (ρ.E i) x ∈ ρ.nm (β - root a i) := by
  have h : ρ.nm β ≤ (ρ.nm (β - root a i)).comap (ad A (ρ.E i)) := by
    rw [nm, Submodule.span_le]
    rintro _ ⟨w, hw, rfl⟩
    have h1 := ρ.ad_E_fb i w (by
      rintro rfl
      exact hβ (by rw [← show rt a [i] = β from hw, rt_cons, rt_nil, add_zero]))
    rwa [show rt a w = β from hw] at h1
  exact h hx

include hinj in
/-- `X_{α_i}` is spanned by `F_i`. -/
lemma nm_root (i : I) {x : 𝓔} (hx : x ∈ ρ.nm (root a i)) : ∃ c : A, x = c • ρ.F i := by
  have h : ρ.nm (root a i) ≤ Submodule.span A {ρ.F i} := by
    rw [nm, Submodule.span_le]
    rintro _ ⟨w, hw, rfl⟩
    rw [eq_singleton hinj hw]; exact Submodule.mem_span_singleton_self _
  obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp (h hx)
  exact ⟨c, hc.symm⟩

include hinj in
lemma nm_zero : ρ.nm 0 = ⊥ := by
  rw [nm, Submodule.span_eq_bot]
  rintro _ ⟨w, hw, rfl⟩
  rw [List.perm_nil.mp (hinj w [] hw)]; rfl

/-! ### The trace -/

/-- A trace on `𝓔` that is positive on the weight projections. -/
structure PosTrace (τ : 𝓔 →ₗ[A] A) : Prop where
  comm : ∀ x y, τ (x * y) = τ (y * x)
  pos : ∀ μ, ∃ n : ℕ, τ (ρ.P μ) = n ∧ (n = 0 → ρ.P μ = 0)

variable {ρ} {τ : 𝓔 →ₗ[A] A} (hτ : ρ.PosTrace τ)
include hτ

lemma PosTrace.flip : ρ.flip.PosTrace τ := ⟨hτ.comm, fun μ => hτ.pos (-μ)⟩

/-- Invariance: `τ([z, x] y) = −τ(x [z, y])`. -/
lemma PosTrace.ad (z x y : 𝓔) : τ (ad A z x * y) = -τ (x * QuantumWeight.ad A z y) := by
  rw [ad_apply, ad_apply, sub_mul, mul_sub, map_sub, map_sub, mul_assoc z, hτ.comm z, mul_assoc,
    mul_assoc]
  ring

/-- `τ(H_i²) = ∑_μ μ_i² τ(P_μ)`, a natural number `m`, and `m = 0` only if `μ_i = 0` for all weights. -/
lemma PosTrace.hh_sq (i : I) : ∃ m : ℕ, τ (ρ.hh i * ρ.hh i) = m ∧
    (m = 0 → ∀ μ, μ i ≠ 0 → ρ.P μ = 0) := by
  choose n hn hn0 using hτ.pos
  refine ⟨∑ μ ∈ ρ.S, (μ i).natAbs ^ 2 * n μ, ?_, fun h μ hμ => ?_⟩
  · have h1 : ρ.hh i * ρ.hh i = ∑ μ ∈ ρ.S, (((μ i).natAbs ^ 2 : ℕ) : A) • ρ.P μ := by
      conv_lhs => rw [← mul_one (ρ.hh i * ρ.hh i), ← ρ.P_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun μ _ => ?_
      rw [mul_assoc, hh_P, mul_smul_comm, hh_P, smul_smul, ← Int.cast_mul, ← sq,
        ← Int.natAbs_sq]
      norm_cast
    rw [h1, map_sum]
    push_cast
    exact Finset.sum_congr rfl fun μ _ => by rw [map_smul, hn, smul_eq_mul]
  · by_cases hS : μ ∈ ρ.S
    · have h1 := Finset.sum_eq_zero_iff.mp h μ hS
      rcases Nat.mul_eq_zero.mp h1 with h2 | h2
      · exact absurd (Int.natAbs_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h2)) hμ
      · exact hn0 μ h2
    · exact ρ.P_eq_zero hS

/-- `τ(H_i H_j) = a_{ji} τ(E_i F_i)`. -/
lemma PosTrace.hh_hh (i j : I) : τ (ρ.hh i * ρ.hh j) = ((a j i : ℤ) : A) * τ (ρ.E i * ρ.F i) := by
  have h2 := ρ.ad_hh (β := root a i) (fun μ => ρ.F_P i μ) j
  have h3 : ρ.F i * ρ.hh j - ρ.hh j * ρ.F i = ((a j i : ℤ) : A) • ρ.F i := by
    rw [ad_apply] at h2; rw [← neg_sub, h2, neg_smul, neg_neg]; rfl
  have h1 : τ (ρ.hh i * ρ.hh j) = τ (ρ.E i * (ρ.F i * ρ.hh j - ρ.hh j * ρ.F i)) := by
    rw [hh, sub_mul, mul_sub, map_sub, map_sub, mul_assoc, mul_assoc (ρ.F i), hτ.comm (ρ.F i),
      mul_assoc (ρ.E i) (ρ.hh j)]
  rw [h1, h3, mul_smul_comm, map_smul, smul_eq_mul]

include ha in
/-- `2 τ(E_i F_i)` is a natural number `m`, and `m = 0` only if `F_i = 0`. -/
lemma PosTrace.EF [IsDomain A] [CharZero A] (i : I) : ∃ m : ℕ, 2 * τ (ρ.E i * ρ.F i) = m ∧
    (m = 0 → ρ.F i = 0) := by
  obtain ⟨m, hm, hm0⟩ := hτ.hh_sq i
  refine ⟨m, ?_, fun h => ρ.ext_P fun μ => ?_⟩
  · rw [← hm, hτ.hh_hh, ha]; norm_num
  · rw [zero_mul]
    by_cases h1 : μ i = 0
    · rw [ρ.F_P, hm0 h (μ - root a i) (by simp [root, ha, h1]), zero_mul]
    · rw [hm0 h μ h1, mul_zero]

end QPre

end QuantumWeight

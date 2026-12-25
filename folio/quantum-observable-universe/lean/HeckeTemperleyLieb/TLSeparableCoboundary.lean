import HeckeTemperleyLieb.TLLoopWeightCoboundary
import HeckeTemperleyLieb.TLRectDiagrams

/-!
# A separability idempotent kills the loop-weight class, on every number of strands

## The general fact (ring form)

Let `A` be a `K`-module with a bilinear associative product `μ` and a right unit `1`.
A *separability idempotent* is a finite family `x_i, y_i` with `Σ x_i y_i = 1` and
`Σ (b x_i) ⊗ y_i = Σ x_i ⊗ (y_i b)` for every `b`. The tensor condition is used in its applied
form: `Σ β(b x_i, y_i) = Σ β(x_i, y_i b)` for every bilinear `β : A → A → A`, which is what the
universal property of `A ⊗ A` gives. Then every Hochschild 2-cocycle `f` with values in `A` is a
coboundary: `ψ(a) = Σ f(a, x_i) y_i` has `dψ = f` (`coboundary_of_separable`). No field, no
semisimplicity: the idempotent is the hypothesis.

## Temperley–Lieb

* `tl_isCoboundary_of_separable`: for every `n`, if `End(n) ≅ TL_n(δ)` has a separability
  idempotent `Σ E(c, d) c ⊗ d` (coordinates in the diagram basis, `SepCoord`), then the
  loop-weight cocycle `Φ_δ` is a coboundary.
* `tl3_sepCoord`: on three strands such an idempotent exists whenever `δ² − 1 = [3]` is a unit,
  with explicit entries in `ℤ[δ, (δ² − 1)⁻¹]`; `δ` need not be a unit. This recovers
  `TLLoopWeightCoboundary.tl3_isCoboundary_of_isUnit` (`tl3_isCoboundary_of_isUnit'`).
* `tl3_separable_iff`: when `2` is a unit, `TL_3(δ)` has a separability idempotent iff
  `δ² − 1` is a unit, iff `Φ_δ` is a coboundary. The converse fails on two strands at `δ = 0`.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLSeparableCoboundary

open RTL QOU.HeckeTemperleyLieb.TLLoopWeightCocycle QOU.HeckeTemperleyLieb.TLLoopWeightCoboundary

section General

variable {K A : Type*} [CommRing K] [AddCommGroup A] [Module K A]

/-- **A separability idempotent makes every Hochschild 2-cocycle a coboundary.** -/
theorem coboundary_of_separable (μ : A →ₗ[K] A →ₗ[K] A)
    (assoc : ∀ a b c, μ (μ a b) c = μ a (μ b c)) (one : A) (h1 : ∀ m, μ m one = m)
    {ι : Type*} (s : Finset ι) (x y : ι → A) (hsum : ∑ i ∈ s, μ (x i) (y i) = one)
    (hsep : ∀ (b : A) (β : A →ₗ[K] A →ₗ[K] A),
      ∑ i ∈ s, β (μ b (x i)) (y i) = ∑ i ∈ s, β (x i) (μ (y i) b))
    (f : A →ₗ[K] A →ₗ[K] A)
    (hf : ∀ a b c, μ a (f b c) - f (μ a b) c + f a (μ b c) - μ (f a b) c = 0) :
    ∃ ψ : A →ₗ[K] A, ∀ a b, μ a (ψ b) - ψ (μ a b) + μ (ψ a) b = f a b := by
  refine ⟨∑ i ∈ s, (μ.flip (y i)) ∘ₗ (f.flip (x i)), fun a b => ?_⟩
  simp only [LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.comp_apply, LinearMap.flip_apply,
    map_sum]
  have hs := hsep b (μ ∘ₗ f a)
  simp only [LinearMap.comp_apply] at hs
  have key : ∀ i, μ (μ a (f b (x i))) (y i) - μ (f (μ a b) (x i)) (y i) =
      μ (μ (f a b) (x i)) (y i) - μ (f a (μ b (x i))) (y i) := by
    intro i
    rw [← LinearMap.sub_apply, ← map_sub, ← LinearMap.sub_apply, ← map_sub]
    congr 2
    rw [← sub_eq_zero, ← hf a b (x i)]; abel
  have e1 : ∀ i, μ a (μ (f b (x i)) (y i)) = μ (μ a (f b (x i))) (y i) := fun i => (assoc _ _ _).symm
  have e3 : ∀ i, μ (μ (f a (x i)) (y i)) b = μ (f a (x i)) (μ (y i) b) := fun i => assoc _ _ _
  have e4 : ∀ i, μ (μ (f a b) (x i)) (y i) = μ (f a b) (μ (x i) (y i)) := fun i => assoc _ _ _
  simp only [e1, e3]
  rw [← hs, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  simp only [key, e4, sub_add_cancel]
  rw [← map_sum, hsum, h1]

end General

section TL

variable {K : Type*} [CommRing K]

theorem sum_rev3 {α β γ M : Type*} [Fintype α] [Fintype β] [Fintype γ] [AddCommMonoid M]
    (F : α → β → γ → M) : ∑ a, ∑ b, ∑ c, F a b c = ∑ c, ∑ b, ∑ a, F a b c := by
  rw [Finset.sum_comm]
  rw [show (∑ b, ∑ a, ∑ c, F a b c) = ∑ b, ∑ c, ∑ a, F a b c from
    Finset.sum_congr rfl fun b _ => Finset.sum_comm]
  exact Finset.sum_comm

/-- Composition on `End(n)` as a bilinear map. -/
def compL (δ : K) (n : ℕ) : Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n :=
  LinearMap.mk₂ K (compLin δ)
    (fun f f' g => by funext e; simp [compLin, add_mul, Finset.sum_add_distrib])
    (fun r f g => by funext e; simp [compLin, Finset.mul_sum, mul_assoc])
    (fun f g g' => by funext e; simp [compLin, mul_add, add_mul, Finset.sum_add_distrib])
    (fun r f g => by
      funext e; simp only [compLin, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring)

/-- The loop-weight cochain as a bilinear map. -/
def PhiL (δ : K) (n : ℕ) : Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n :=
  LinearMap.mk₂ K (Phi δ)
    (fun f f' g => by funext e; simp [Phi, add_mul, Finset.sum_add_distrib])
    (fun r f g => by funext e; simp [Phi, Finset.mul_sum, mul_assoc])
    (fun f g g' => by funext e; simp [Phi, mul_add, add_mul, Finset.sum_add_distrib])
    (fun r f g => by
      funext e; simp only [Phi, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring)

/-- The basis vector of a diagram. -/
def sv {n : ℕ} (a : TLDiagram n n) : Hom (𝕜 := K) n n := fun j => if a = j then 1 else 0

theorem compLin_sv (δ : K) {n : ℕ} (a b : TLDiagram n n) (e : TLDiagram n n) :
    compLin δ (sv a) (sv b) e = coef δ a b e := by
  simp [compLin, sv]

theorem compLin_sv_eq (δ : K) {n : ℕ} (a b : TLDiagram n n) :
    compLin δ (sv a) (sv b) = ∑ u, coef δ a b u • (sv u : Hom (𝕜 := K) n n) := by
  funext e; rw [compLin_sv]; simp [sv, Finset.sum_apply]

/-- **Separability idempotent of `End(n)` in diagram coordinates**: `Σ E(c, d) c ⊗ d` with
`Σ E(c, d) c d = 1` and `Σ E(c, d) (b c) ⊗ d = Σ E(c, d) c ⊗ (d b)` for every diagram `b`. -/
structure SepCoord (δ : K) (n : ℕ) where
  /-- The coefficients. -/
  E : TLDiagram n n → TLDiagram n n → K
  hone : ∀ t, ∑ c, ∑ d, E c d * coef δ c d t = idHom (𝕜 := K) n t
  hsep : ∀ b u v, ∑ c, E c v * coef δ b c u = ∑ d, E u d * coef δ d b v

/-- **Every strand count: a separability idempotent makes `Φ_δ` a coboundary.** -/
theorem tl_isCoboundary_of_separable (δ : K) (n : ℕ) (S : SepCoord δ n) : IsCoboundary δ n := by
  have hlin : ∀ h : Hom (𝕜 := K) n n, h = ∑ u, h u • (sv u : Hom (𝕜 := K) n n) := fun h =>
    pi_eq_sum_univ h
  obtain ⟨ψ, hψ⟩ := coboundary_of_separable (compL δ n)
    (fun a b c => RTL.Assoc.compLin_assoc_all δ a b c) (idHom n)
    (fun m => compLin_id_right δ (fun d => QOU.HeckeTemperleyLieb.TLRect.comp_id_diag d) m)
    (Finset.univ : Finset (TLDiagram n n × TLDiagram n n))
    (fun p => sv p.1) (fun p => S.E p.1 p.2 • sv p.2)
    (by
      funext t
      simp only [compL, LinearMap.mk₂_apply, Finset.sum_apply, map_smul]
      rw [← S.hone t, Fintype.sum_prod_type]
      refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => ?_
      simp only [Pi.smul_apply, compLin_sv, smul_eq_mul])
    (by
      intro b β
      have hb : ∀ b0 : TLDiagram n n,
          ∑ p : TLDiagram n n × TLDiagram n n, β (compL δ n (sv b0) (sv p.1)) (S.E p.1 p.2 • sv p.2) =
          ∑ p : TLDiagram n n × TLDiagram n n, β (sv p.1) (compL δ n (S.E p.1 p.2 • sv p.2) (sv b0)) := by
        intro b0
        simp only [compL, LinearMap.mk₂_apply, compLin_sv_eq, map_sum, map_smul,
          LinearMap.sum_apply, LinearMap.smul_apply, Fintype.sum_prod_type]
        simp only [Finset.smul_sum, smul_smul]
        rw [sum_rev3 (fun c d u => (S.E c d * coef δ b0 c u) • β (sv u) (sv d))]
        rw [show (∑ c, ∑ d, ∑ v, (S.E c d * coef δ d b0 v) • β (sv c) (sv v)) =
            ∑ c, ∑ v, ∑ d, (S.E c d * coef δ d b0 v) • β (sv c) (sv v) from
          Finset.sum_congr rfl fun c _ => Finset.sum_comm]
        refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => ?_
        rw [← Finset.sum_smul, ← Finset.sum_smul, S.hsep b0 u v]
      let Lm : Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n :=
        ∑ p : TLDiagram n n × TLDiagram n n,
          (β.flip (S.E p.1 p.2 • sv p.2)) ∘ₗ ((compL δ n).flip (sv p.1))
      let Rm : Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n :=
        ∑ p : TLDiagram n n × TLDiagram n n, (β (sv p.1)) ∘ₗ (compL δ n (S.E p.1 p.2 • sv p.2))
      have hLR : Lm = Rm := by
        refine (Pi.basisFun K (TLDiagram n n)).ext fun b0 => ?_
        have hsv : (Pi.basisFun K (TLDiagram n n)) b0 = sv b0 := by
          funext j; simp [sv, Pi.single_apply, eq_comm]
        rw [hsv]
        simpa [Lm, Rm] using hb b0
      have := LinearMap.congr_fun hLR b
      simpa [Lm, Rm] using this)
    (PhiL δ n)
    (fun a b c => by
      simp only [compL, PhiL, LinearMap.mk₂_apply]
      have := phi_cocycle δ a b c
      rw [← sub_eq_zero] at this
      rw [← neg_eq_zero.mpr this]; abel)
  exact ⟨ψ, fun f g => hψ f g⟩

/-! ## Three strands: an explicit separability idempotent -/

/-- The position of a three-strand diagram in the list `s0, …, s4`. -/
def idx3 (c : TLDiagram 3 3) : Fin 5 :=
  if c = s0 then 0 else if c = s1 then 1 else if c = s2 then 2 else if c = s3 then 3 else 4

/-- Constant part of the idempotent's coefficients. -/
def EA (δ : K) : Fin 5 → Fin 5 → K := ![![3, -3*δ, 0, 3, 0], ![0, 3, 3, -3*δ, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 1]]

/-- `(δ² − 1)⁻¹`-part of the idempotent's coefficients. -/
def EB (δ : K) : Fin 5 → Fin 5 → K := ![![3, 0, -3*δ, 1, -δ], ![-3*δ, 0, 2, 0, 1], ![0, -1, 0, 0, 1], ![1, 0, 0, 0, -δ], ![-δ, 1, 1, -δ, 0]]

set_option maxHeartbeats 8000000 in
theorem EA_EB_sep (δ : K) (b u v : TLDiagram 3 3) :
    (δ ^ 2 - 1) * ((∑ c, EA δ (idx3 c) (idx3 v) * coef δ b c u) -
        ∑ d, EA δ (idx3 u) (idx3 d) * coef δ d b v) +
      ((∑ c, EB δ (idx3 c) (idx3 v) * coef δ b c u) -
        ∑ d, EB δ (idx3 u) (idx3 d) * coef δ d b v) = 0 := by
  rcases all3 b with rfl | rfl | rfl | rfl | rfl <;>
  rcases all3 u with rfl | rfl | rfl | rfl | rfl <;>
  rcases all3 v with rfl | rfl | rfl | rfl | rfl <;>
  simp [TLLoopWeightCoboundary.sum3, coef, scomp00, scomp01, scomp02, scomp03, scomp04, scomp10, scomp11, scomp12, scomp13, scomp14, scomp20, scomp21, scomp22, scomp23, scomp24, scomp30, scomp31, scomp32, scomp33, scomp34, scomp40, scomp41, scomp42, scomp43, scomp44, sne01, sne02, sne03, sne04, sne10, sne12, sne13, sne14, sne20, sne21, sne23, sne24, sne30, sne31, sne32, sne34, sne40, sne41, sne42, sne43, idx3, EA, EB] <;> ring

set_option maxHeartbeats 2000000 in
theorem EA_EB_one (δ : K) (t : TLDiagram 3 3) :
    (δ ^ 2 - 1) * ((∑ c, ∑ d, EA δ (idx3 c) (idx3 d) * coef δ c d t) - idHom (𝕜 := K) 3 t) +
      ∑ c, ∑ d, EB δ (idx3 c) (idx3 d) * coef δ c d t = 0 := by
  have hid : TLDiagram.id 3 = s4 := by decide
  rcases all3 t with rfl | rfl | rfl | rfl | rfl <;>
  simp [TLLoopWeightCoboundary.sum3, coef, scomp00, scomp01, scomp02, scomp03, scomp04, scomp10, scomp11, scomp12, scomp13, scomp14, scomp20, scomp21, scomp22, scomp23, scomp24, scomp30, scomp31, scomp32, scomp33, scomp34, scomp40, scomp41, scomp42, scomp43, scomp44, sne01, sne02, sne03, sne04, sne10, sne12, sne13, sne14, sne20, sne21, sne23, sne24, sne30, sne31, sne32, sne34, sne40, sne41, sne42, sne43, idx3, EA, EB, idHom, hid] <;> ring

theorem combine {x y u D : K} (key : D * x + y = 0) (hu : u * D = 1) : x + u * y = 0 := by
  linear_combination u * key - x * hu

/-- **Three strands: a separability idempotent whenever `δ² − 1` is a unit.** Its coefficients
are `EA + (δ² − 1)⁻¹ EB`, both integral in `δ`; `δ` itself need not be a unit. -/
noncomputable def tl3_sepCoord (δ : K) (h : IsUnit (δ ^ 2 - 1)) : SepCoord δ 3 where
  E c d := EA δ (idx3 c) (idx3 d) + h.unit⁻¹ * EB δ (idx3 c) (idx3 d)
  hone t := by
    have hu : ((h.unit⁻¹ : Kˣ) : K) * (δ ^ 2 - 1) = 1 := h.val_inv_mul
    have := combine (EA_EB_one δ t) hu
    simp only [add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum] at this ⊢
    linear_combination this
  hsep b u v := by
    have hu : ((h.unit⁻¹ : Kˣ) : K) * (δ ^ 2 - 1) = 1 := h.val_inv_mul
    have := combine (EA_EB_sep δ b u v) hu
    simp only [add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum] at this ⊢
    linear_combination this

/-- The separability route recovers `tl3_isCoboundary_of_isUnit`. -/
theorem tl3_isCoboundary_of_isUnit' (δ : K) (h : IsUnit (δ ^ 2 - 1)) : IsCoboundary δ 3 :=
  tl_isCoboundary_of_separable δ 3 (tl3_sepCoord δ h)

/-- **Three strands, `2` a unit: separable ⟺ `Φ_δ` a coboundary ⟺ `[3] = δ² − 1` a unit.**
So on three strands the loop-weight class is the whole obstruction to separability. On two
strands this fails: at `δ = 0` with `2` a unit, `Φ_δ` is a coboundary
(`tl2_isCoboundary_iff`) although `TL_2(0) = K[e]/(e²)` is not separable. -/
theorem tl3_separable_iff (δ : K) (h2 : IsUnit (2 : K)) :
    Nonempty (SepCoord δ 3) ↔ IsUnit (δ ^ 2 - 1) :=
  ⟨fun ⟨S⟩ => (tl3_isCoboundary_iff δ h2).1 (tl_isCoboundary_of_separable δ 3 S),
    fun h => ⟨tl3_sepCoord δ h⟩⟩

end TL

end QOU.HeckeTemperleyLieb.TLSeparableCoboundary

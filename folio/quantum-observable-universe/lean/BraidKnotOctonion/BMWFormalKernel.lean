import BraidKnotOctonion.BMWFormalConjugacy
import BraidKnotOctonion.BMWPositivity
import Mathlib.Tactic.LinearCombination

/-!
# The kernel comparison modulo a nilpotent parameter

Let `θ` and `ρ` be representations of the BMW algebra over a commutative `ℚ`-algebra `K` that agree
modulo a nilpotent `c` with a positive representation over `ℚ` (`PosRep`), and let the image of `θ` on
the first `k + 1` strands be spanned by elements defined over `ℚ`. Then every element on the first
`k + 1` strands that `ρ` kills is killed by `θ` (`ker_le`).

The closure pairing over `ℚ` is perfect, because the representation is positive
(`PosRep.eq_zero_of_forall_close`). Hence it is perfect over `K`, and `ker_le_of_gram` applies.
-/

namespace QOU.KohnoBCD.BMWNilpotent

/-- A vector `a = c T a` with `c` nilpotent is zero. -/
lemma eq_zero_of_eq_smul {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M] {c : K}
    (hc : IsNilpotent c) {T : Module.End K M} {a : M} (h : a = c • T a) : a = 0 := by
  obtain ⟨n, hn⟩ := hc
  have key : ∀ j, a = c ^ j • (T ^ j) a := by
    intro j
    induction j with
    | zero => rw [pow_zero, pow_zero, one_smul, Module.End.one_apply]
    | succ j ih =>
      conv_lhs => rw [ih, h]
      rw [map_smul, smul_smul, ← pow_succ, pow_succ T, Module.End.mul_apply]
  rw [key n, hn, zero_smul]

variable {K : Type*} [CommRing K] [Algebra ℚ K] {ι : Type*} [Fintype ι]
  [DecidableEq ι]

/-- A matrix over `K` that agrees modulo `c` with an injective one over `ℚ` is injective on row
vectors. -/
lemma row_injective {c : K} (hc : IsNilpotent c) {g₀ : ι → ι → ℚ} {g : ι → ι → K}
    (h : ∀ i j, ∃ y, g i j - algebraMap ℚ K (g₀ i j) = c * y)
    (h₀ : ∀ a : ι → ℚ, (∀ j, ∑ i, a i * g₀ i j = 0) → a = 0) (a : ι → K)
    (ha : ∀ j, ∑ i, a i * g i j = 0) : a = 0 := by
  let G₀ : (ι → ℚ) →ₗ[ℚ] (ι → ℚ) := opOf fun j i => g₀ i j
  have hG (a : ι → ℚ) (j : ι) : G₀ a j = ∑ i, a i * g₀ i j := by
    rw [opOf_apply]; exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  obtain ⟨L, hL⟩ := G₀.exists_leftInverse_of_injective (LinearMap.ker_eq_bot'.mpr fun a ha =>
    h₀ a fun j => by rw [← hG, ha]; rfl)
  let l : ι → ι → ℚ := fun j i => L (Pi.single j 1) i
  have hl (i i' : ι) : ∑ j, g₀ i j * l j i' = if i = i' then 1 else 0 := by
    have h1 := congrFun (LinearMap.congr_fun hL (Pi.single i 1)) i'
    have h2 : G₀ (Pi.single i 1) = ∑ j, g₀ i j • (Pi.single j (1 : ℚ) : ι → ℚ) := by
      ext j
      rw [hG]
      simp [Pi.single_apply, Finset.sum_apply]
    rw [LinearMap.comp_apply, h2, map_sum, Finset.sum_apply] at h1
    simp only [map_smul, Pi.smul_apply, smul_eq_mul, LinearMap.id_apply, Pi.single_apply] at h1
    simpa only [eq_comm (a := i')] using h1
  choose y hy using h
  refine eq_zero_of_eq_smul hc (T := opOf fun i' i => -∑ j, y i j * algebraMap ℚ K (l j i')) ?_
  funext i'
  have h3 : ∑ j, (∑ i, a i * g i j) * algebraMap ℚ K (l j i') = 0 :=
    Finset.sum_eq_zero fun j _ => by rw [ha, zero_mul]
  have h4 (i) : ∑ j, algebraMap ℚ K (g₀ i j) * algebraMap ℚ K (l j i') =
      if i = i' then 1 else 0 := by
    simp only [← map_mul, ← map_sum, hl]
    split_ifs <;> simp
  have h5 : ∑ j, (∑ i, a i * g i j) * algebraMap ℚ K (l j i') =
      a i' + c * ∑ i, (∑ j, y i j * algebraMap ℚ K (l j i')) * a i := by
    have e (i j) : g i j = algebraMap ℚ K (g₀ i j) + c * y i j := by rw [← hy]; ring
    calc _ = ∑ i, a i * ∑ j, g i j * algebraMap ℚ K (l j i') := by
          simp only [Finset.sum_mul, Finset.mul_sum]
          rw [Finset.sum_comm]
          simp only [mul_assoc]
      _ = ∑ i, (a i * (if i = i' then 1 else 0) +
            c * ((∑ j, y i j * algebraMap ℚ K (l j i')) * a i)) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [← h4]
          simp only [e, add_mul, Finset.sum_add_distrib, mul_add, Finset.mul_sum, Finset.sum_mul]
          congr 1
          exact Finset.sum_congr rfl fun j _ => by ring
      _ = _ := by simp [Finset.sum_add_distrib, Finset.mul_sum]
  rw [Pi.smul_apply, opOf_apply, smul_eq_mul]
  simp only [neg_mul, Finset.sum_neg_distrib, mul_neg]
  exact eq_neg_of_add_eq_zero_left (h5 ▸ h3)

section Kernel

variable {A A' W : Type*} [Ring A] [Algebra K A] [Algebra ℚ A] [Ring A'] [Algebra K A']
  [Algebra ℚ A'] [AddCommGroup W] [Module ℚ W] {c : K} (hc : IsNilpotent c)
  {m k : ℕ} {z r r' δ : K} {z₀ r₀ r₀' δ₀ : ℚ} {t₀ e₀ : Fin m → Module.End ℚ W}
  {B : LinearMap.BilinForm ℚ W} (H : PosRep m z₀ r₀ r₀' δ₀ t₀ e₀ B)

/-- The generators of the first `k + 1` strands, `k ≤ m`. -/
def gens (K : Type*) [CommRing K] {m k : ℕ} (hk : k ≤ m) (z r r' δ : K) :
    FreeAlgebra K (Fin k ⊕ Fin k) →ₐ[K] BMW m z r r' δ :=
  FreeAlgebra.lift K (Sum.elim (fun i => BMW.T (Fin.castLE hk i)) fun i => BMW.E (Fin.castLE hk i))

omit [Algebra ℚ K] in
lemma gens_mem (hk : k ≤ m) (x : FreeAlgebra K (Fin k ⊕ Fin k)) :
    gens K hk z r r' δ x ∈ tower K BMW.T BMW.E k := by
  induction x using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | grade1 g =>
    rw [gens, FreeAlgebra.lift_ι_apply]
    rcases g with i | i
    · exact Algebra.subset_adjoin ⟨_, i.2, Or.inl rfl⟩
    · exact Algebra.subset_adjoin ⟨_, i.2, Or.inr rfl⟩
  | mul x y hx hy => rw [map_mul]; exact Subalgebra.mul_mem _ hx hy
  | add x y hx hy => rw [map_add]; exact Subalgebra.add_mem _ hx hy

omit [Algebra ℚ K] in
lemma exists_gens (hk : k ≤ m) {x : BMW m z r r' δ} (hx : x ∈ tower K BMW.T BMW.E k) :
    ∃ y, gens K hk z r r' δ y = x := by
  refine Algebra.adjoin_le (S := (gens K hk z r r' δ).range) ?_ hx
  rintro _ ⟨i, hi, rfl | rfl⟩
  · exact ⟨FreeAlgebra.ι K (Sum.inl ⟨i, hi⟩), FreeAlgebra.lift_ι_apply _ _⟩
  · exact ⟨FreeAlgebra.ι K (Sum.inr ⟨i, hi⟩), FreeAlgebra.lift_ι_apply _ _⟩

section Words

variable (β : Module.End ℚ W →ₐ[ℚ] A) {e : Fin m → A} (he : ∀ i, ∃ y, e i - β (e₀ i) = c • y)

omit [Algebra ℚ K] in
include he in
/-- Words in the `e_i` agree modulo `c` with the words over `ℚ`. -/
lemma words_congr (x : FreeAlgebra ℚ (Fin m)) :
    ∃ y, FreeAlgebra.lift ℚ e x - β (FreeAlgebra.lift ℚ e₀ x) = c • y := by
  refine mem_near_top.mp (hom_congr (S := ⊤) (FreeAlgebra.lift ℚ e)
    (β.comp (FreeAlgebra.lift ℚ e₀)) (fun g => ?_) (fun _ => trivial) (fun _ => trivial) x).2
  change _ - β (FreeAlgebra.lift ℚ e₀ _) ∈ _
  rw [FreeAlgebra.lift_ι_apply, FreeAlgebra.lift_ι_apply]
  exact mem_near_top.mpr (he g)

omit [Algebra ℚ K] in
include he in
lemma cups_congr : ∃ y, cups e k - β (cups e₀ k) = c • y := by
  have h := words_congr β he (cups (FreeAlgebra.ι ℚ) k)
  rw [map_cups, map_cups] at h
  simpa only [FreeAlgebra.lift_ι_apply] using h

omit [Algebra ℚ K] in
include he in
lemma closeL_congr : ∃ y, closeL e k - β (closeL e₀ k) = c • y := by
  have h := words_congr β he (closeL (FreeAlgebra.ι ℚ) k)
  rw [map_closeL, map_closeL] at h
  simpa only [FreeAlgebra.lift_ι_apply] using h

omit [Algebra ℚ K] in
include he in
lemma closeR_congr : ∃ y, closeR e k - β (closeR e₀ k) = c • y := by
  have h := words_congr β he (closeR (FreeAlgebra.ι ℚ) k)
  rw [map_closeR, map_closeR] at h
  simpa only [FreeAlgebra.lift_ι_apply] using h

variable {f : A →ₗ[K] K} {f₀ : Module.End ℚ W →ₗ[ℚ] ℚ}
  (hf : ∀ a, f (β a) = algebraMap ℚ K (f₀ a)) (h1 : f₀ (cups e₀ k) = 1)

include he hf h1 in
lemma cups_value : ∃ y, f (cups e k) = 1 + c * y := by
  obtain ⟨y, hy⟩ := cups_congr (k := k) β he
  exact ⟨f y, by rw [eq_add_of_sub_eq hy, map_add, hf, h1, map_one, map_smul, smul_eq_mul, add_comm]⟩

include hc he hf h1 in
/-- The product `e_0 e_2 ⋯ e_{2k}` is torsion-free. -/
lemma cups_torsion_free (s : K) (hs : s • cups e k = 0) : s = 0 := by
  obtain ⟨y, hy⟩ := cups_value β he hf h1
  have h2 := congrArg f hs
  rw [map_smul, map_zero, hy, smul_eq_mul] at h2
  have h3 : IsUnit (1 + c * y) := by
    obtain ⟨n, hn⟩ := hc
    exact IsNilpotent.isUnit_one_add ⟨n, by rw [mul_pow, hn, zero_mul]⟩
  exact (h3.mul_left_eq_zero).mp h2

end Words

variable (hk : 2 * k + 1 < m) (β : Module.End ℚ W →ₐ[ℚ] A) (β' : Module.End ℚ W →ₐ[ℚ] A')
  (θ : BMW m z r r' δ →ₐ[K] A) (ρ : BMW m z r r' δ →ₐ[K] A')
  (hθe : ∀ i, ∃ y, θ (BMW.E i) - β (e₀ i) = c • y)
  (hρe : ∀ i, ∃ y, ρ (BMW.E i) - β' (e₀ i) = c • y)
  {f : A →ₗ[K] K} {f' : A' →ₗ[K] K} {f₀ : Module.End ℚ W →ₗ[ℚ] ℚ}
  (hf : ∀ a, f (β a) = algebraMap ℚ K (f₀ a)) (hf' : ∀ a, f' (β' a) = algebraMap ℚ K (f₀ a))
  (h1 : f₀ (cups e₀ k) = 1)

/-- The representation over `ℚ`, on the free algebra of the first `k + 1` strands. -/
def base (hk : k ≤ m) : FreeAlgebra ℚ (Fin k ⊕ Fin k) →ₐ[ℚ] Module.End ℚ W :=
  (BMW.lift H.toIsBMWRep).comp (gens ℚ hk z₀ r₀ r₀' δ₀)

omit [DecidableEq ι] in
include H h1 hk in
/-- The closure of an element over `ℚ` is a rational number, and the closure pairing over `ℚ` is
perfect. -/
lemma exists_closure_rat (hkm : k ≤ m) {w w' : ι → FreeAlgebra ℚ (Fin k ⊕ Fin k)}
    (hw' : ∀ x, base H hkm x ∈ Submodule.span ℚ (Set.range fun i => base H hkm (w' i)))
    (hind : ∀ a : ι → ℚ, ∑ i, a i • base H hkm (w i) = 0 → a = 0) :
    ∃ g₀ : ι → ι → ℚ, (∀ i j, closeL e₀ k * base H hkm (w i * w' j) * closeR e₀ k =
        g₀ i j • cups e₀ k) ∧
      ∀ a : ι → ℚ, (∀ j, ∑ i, a i * g₀ i j = 0) → a = 0 := by
  let ρ₁ := BMW.lift H.toIsBMWRep
  let j := gens ℚ hkm z₀ r₀ r₀' δ₀
  have hE : (fun i => ρ₁ (BMW.E i)) = e₀ := funext fun i => BMW.lift_E _ i
  have hj (x) : closeL e₀ k * base H hkm x * closeR e₀ k =
      ρ₁ (closeL BMW.E k * j x * closeR BMW.E k) := by
    rw [map_mul, map_mul, map_closeL, map_closeR, hE]; rfl
  have hcl (x) : ∃ s : ℚ, closeL e₀ k * base H hkm x * closeR e₀ k = s • cups e₀ k ∧
      closeL BMW.E k * j x * closeR BMW.E k = s • cups (BMW.E : Fin m → BMW m z₀ r₀ r₀' δ₀) k := by
    obtain ⟨s, hs⟩ := exists_closure (K := ℚ) (by omega) (gens_mem hkm x)
    exact ⟨s, by rw [hj, hs, map_smul, map_cups, hE], hs⟩
  have hzero {s : ℚ} (h : s • cups e₀ k = 0) : s = 0 := by
    have := congrArg f₀ h
    rwa [map_smul, h1, map_zero, smul_eq_mul, mul_one] at this
  choose g₀ hg₀ _ using fun i j => hcl (w i * w' j)
  refine ⟨g₀, hg₀, fun a ha => hind a ?_⟩
  have h2 : ρ₁ (j (∑ i, a i • w i)) = 0 := by
    refine H.eq_zero_of_forall_close hk (gens_mem hkm _) fun x' hx' => ?_
    obtain ⟨y, rfl⟩ := exists_gens hkm hx'
    obtain ⟨s, hs, hs'⟩ := hcl ((∑ i, a i • w i) * y)
    have h3 : closeL e₀ k * base H hkm ((∑ i, a i • w i) * y) * closeR e₀ k = 0 := by
      obtain ⟨b, hb⟩ := (Submodule.mem_span_range_iff_exists_fun ℚ).mp (hw' y)
      have h5 : closeL e₀ k * base H hkm ((∑ i, a i • w i) * y) * closeR e₀ k =
          ∑ l, b l • ∑ i, a i • (closeL e₀ k * base H hkm (w i * w' l) * closeR e₀ k) := by
        rw [map_mul, ← hb]
        simp only [map_sum, map_smul, map_mul, Finset.sum_mul, Finset.mul_sum, smul_mul_assoc,
          mul_smul_comm, Finset.smul_sum]
      rw [h5]
      refine Finset.sum_eq_zero fun l _ => ?_
      simp only [hg₀, smul_smul]
      rw [← Finset.sum_smul, ha, zero_smul, smul_zero]
    have h4 : s = 0 := hzero (hs ▸ h3)
    change closeL BMW.E k * (j _ * j y) * closeR BMW.E k = 0
    rw [← map_mul, hs', h4, zero_smul]
  have h3 : base H hkm (∑ i, a i • w i) = 0 := h2
  rw [map_sum] at h3
  simpa only [map_smul] using h3

include hc h1 hθe hρe hf hf' hk in
/-- **The kernel comparison**: what `ρ` kills on the first `k + 1` strands, `θ` kills. -/
theorem ker_le (hkm : k ≤ m) {w w' : ι → FreeAlgebra ℚ (Fin k ⊕ Fin k)}
    (hw : ∀ x, base H hkm x ∈ Submodule.span ℚ (Set.range fun i => base H hkm (w i)))
    (hw' : ∀ x, base H hkm x ∈ Submodule.span ℚ (Set.range fun i => base H hkm (w' i)))
    (hind : ∀ a : ι → ℚ, ∑ i, a i • base H hkm (w i) = 0 → a = 0)
    (hθ : ∀ g, θ (gens K hkm z r r' δ (FreeAlgebra.ι K g)) -
      β (base H hkm (FreeAlgebra.ι ℚ g)) ∈
        near c (Subalgebra.toSubmodule (img β (base H hkm) K)))
    (x : FreeAlgebra K (Fin k ⊕ Fin k)) (hx : ρ (gens K hkm z r r' δ x) = 0) :
    θ (gens K hkm z r r' δ x) = 0 := by
  let j := gens K hkm z r r' δ
  let θ' : FreeAlgebra K (Fin k ⊕ Fin k) →ₐ[K] A := θ.comp j
  obtain ⟨g₀, hg₀, hinj⟩ := exists_closure_rat H hk h1 hkm hw' hind
  have hcl (i l : ι) : ∃ s : K, closeL (fun i => θ (BMW.E i)) k *
      (θ (j (free K _ (w i))) * θ (j (free K _ (w' l)))) * closeR (fun i => θ (BMW.E i)) k =
        s • cups (fun i => θ (BMW.E i)) k := by
    obtain ⟨s, hs⟩ := exists_closure (by omega) (gens_mem hkm (free K _ (w i) * free K _ (w' l)))
    refine ⟨s, ?_⟩
    rw [← map_closeL θ, ← map_closeR θ, ← map_cups θ, ← map_mul, ← map_mul, ← map_mul, ← map_mul,
      hs, map_smul]
  choose g hg using hcl
  refine ker_le_of_gram (by omega) θ ρ (cups_torsion_free hc β hθe hf h1)
    (cups_torsion_free hc β' hρe hf' h1) (fun l => gens_mem hkm (free K _ (w' l))) ?_ hg
    (row_injective hc (g₀ := g₀) (fun i l => ?_) hinj) (gens_mem hkm x) hx
  · intro y hy
    obtain ⟨y, rfl⟩ := exists_gens hkm hy
    exact mem_span_of_near hc β (base H hkm) hw θ' hθ y
  · obtain ⟨y, hy⟩ := cups_value (k := k) β hθe hf h1
    have h2 := (congr_free β (base H hkm) θ' (S := ⊤)
      (fun g => mem_near_top.mpr ⟨_, (mem_near.mp (hθ g)).choose_spec.2.symm⟩) (fun _ => trivial)
      (w i * w' l)).2
    have h3 := mem_near_top.mp (near_mul (S := ⊤) (near_mul (S := ⊤)
      (mem_near_top.mpr (closeL_congr (k := k) β hθe)) h2 trivial trivial)
      (mem_near_top.mpr (closeR_congr (k := k) β hθe)) trivial trivial)
    obtain ⟨u, hu⟩ := h3
    have h4 : closeL (fun i => θ (BMW.E i)) k * θ' (free K _ (w i * w' l)) *
        closeR (fun i => θ (BMW.E i)) k = g i l • cups (fun i => θ (BMW.E i)) k := by
      rw [← hg]; simp only [map_mul]; rfl
    rw [h4, ← map_mul, ← map_mul, hg₀] at hu
    have h5 := congrArg f hu
    have h6 : f (β (g₀ i l • cups e₀ k)) = algebraMap ℚ K (g₀ i l) := by
      rw [hf, map_smul, h1, smul_eq_mul, mul_one]
    rw [map_sub, h6, map_smul, map_smul, smul_eq_mul, smul_eq_mul, hy] at h5
    exact ⟨f u - g i l * y, by linear_combination h5⟩

end Kernel

end QOU.KohnoBCD.BMWNilpotent

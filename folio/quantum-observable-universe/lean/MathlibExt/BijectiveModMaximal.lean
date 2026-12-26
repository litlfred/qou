import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.RingTheory.Finiteness.Nakayama
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.OrzechProperty

/-!
# A linear map that is injective modulo every maximal ideal

A linear map `φ : R^ι → R^κ` of free modules over a commutative ring, with `|κ| ≤ |ι|`, is bijective
as soon as it is injective modulo every ideal: if all coordinates of `φ x` lie in `I`, then so do
all coordinates of `x`. For the surjectivity the maximal ideals suffice, by Nakayama's lemma.
-/

set_option autoImplicit false

namespace MathlibExt

variable {R : Type*} [CommRing R]

/-- A finitely generated module `M` with `M = 𝔪 M` for every maximal ideal `𝔪` is zero. -/
theorem subsingleton_of_maximal {M : Type*} [AddCommGroup M] [Module R M] [Module.Finite R M]
    (h : ∀ I : Ideal R, I.IsMaximal → (⊤ : Submodule R M) ≤ I • ⊤) : Subsingleton M := by
  by_contra hM
  have ht : Module.annihilator R M ≠ ⊤ := fun h1 => hM ⟨fun x y => by
    have h2 : (1 : R) ∈ Module.annihilator R M := h1 ▸ Submodule.mem_top
    rw [← one_smul R x, ← one_smul R y, Module.mem_annihilator.1 h2, Module.mem_annihilator.1 h2]⟩
  obtain ⟨I, hI, hle⟩ := Ideal.exists_le_maximal _ ht
  obtain ⟨r, hr, hr0⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul I ⊤
    Module.Finite.fg_top (h I hI)
  have h1 : r ∈ I := hle (Module.mem_annihilator.2 fun x => hr0 x Submodule.mem_top)
  exact hI.ne_top ((Ideal.eq_top_iff_one I).2 (by simpa using I.sub_mem h1 hr))

/-- **A linear map of free modules that is injective modulo every ideal is bijective**, when the
rank of the target is at most that of the source. -/
theorem bijective_of_mod_maximal {ι κ : Type*} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] (φ : (ι → R) →ₗ[R] (κ → R)) (hc : Nat.card κ ≤ Nat.card ι)
    (h : ∀ (I : Ideal R) x, (∀ k, φ x k ∈ I) → ∀ i, x i ∈ I) : Function.Bijective φ := by
  constructor
  · exact (injective_iff_map_eq_zero φ).2 fun x hx => funext fun i =>
      Ideal.mem_bot.1 (h ⊥ x (fun k => by rw [hx]; exact Submodule.zero_mem _) i)
  rw [← LinearMap.range_eq_top, ← Submodule.subsingleton_quotient_iff_eq_top]
  refine subsingleton_of_maximal (R := R) fun I hI => ?_
  letI := Ideal.Quotient.field I
  let ψ : (ι → R ⧸ I) →ₗ[R ⧸ I] (κ → R ⧸ I) :=
    Fintype.linearCombination (R ⧸ I) fun i k => Ideal.Quotient.mk I (φ (Pi.single i 1) k)
  have hψ : ∀ x : ι → R, ψ (fun i => Ideal.Quotient.mk I (x i))
      = fun k => Ideal.Quotient.mk I (φ x k) := fun x => by
    funext k
    have hx : φ x = ∑ i, x i • φ (Pi.single i 1) := by
      conv_lhs => rw [pi_eq_sum_univ' x, map_sum]
      exact Finset.sum_congr rfl fun i _ => map_smul _ _ _
    rw [hx]
    simp [ψ, Fintype.linearCombination_apply]
  have hinj : Function.Injective ψ := by
    refine (injective_iff_map_eq_zero ψ).2 fun y hy => ?_
    choose x hx using fun i => Ideal.Quotient.mk_surjective (y i)
    obtain rfl : (fun i => Ideal.Quotient.mk I (x i)) = y := funext hx
    rw [hψ] at hy
    exact funext fun i => Ideal.Quotient.eq_zero_iff_mem.2
      (h I x (fun k => Ideal.Quotient.eq_zero_iff_mem.1 (congrFun hy k)) i)
  have hrank : Module.finrank (R ⧸ I) (ι → R ⧸ I) = Module.finrank (R ⧸ I) (κ → R ⧸ I) := by
    refine le_antisymm (LinearMap.finrank_le_finrank_of_injective hinj) ?_
    rw [Module.finrank_fintype_fun_eq_card, Module.finrank_fintype_fun_eq_card]
    simpa using hc
  have hsurj := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hrank).1 hinj
  rintro y -
  obtain ⟨y, rfl⟩ := Submodule.mkQ_surjective _ y
  obtain ⟨z, hz⟩ := hsurj fun k => Ideal.Quotient.mk I (y k)
  choose x hx using fun i => Ideal.Quotient.mk_surjective (z i)
  obtain rfl : (fun i => Ideal.Quotient.mk I (x i)) = z := funext hx
  rw [hψ] at hz
  have hd : ∀ k, y k - φ x k ∈ I := fun k => by
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, sub_eq_zero]; exact (congrFun hz k).symm
  have e : (LinearMap.range φ).mkQ y = (LinearMap.range φ).mkQ (y - φ x) := by
    rw [map_sub, (show (LinearMap.range φ).mkQ (φ x) = 0 from
      (Submodule.Quotient.mk_eq_zero _).2 ⟨x, rfl⟩), sub_zero]
  have e2 : y - φ x = ∑ k, (y k - φ x k) • (Pi.single k 1 : κ → R) := by
    conv_lhs => rw [pi_eq_sum_univ' (y - φ x)]
    exact Finset.sum_congr rfl fun k _ => rfl
  rw [e, e2, map_sum]
  exact Submodule.sum_mem _ fun k _ => by
    rw [map_smul]
    exact Submodule.smul_mem_smul (hd k) Submodule.mem_top

end MathlibExt

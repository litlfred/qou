import HeckeTemperleyLieb.MarkovTraceUnique
import MathlibExt.PermCycleCountSplice
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# The Markov trace at `q = 1` counts cycles

At `q = qi = 1` the Hecke relation is `σ_i² = 1`, so `σ_i ↦ (i, i+1)` defines an algebra map
`H_n(1) → K[S_{n+1}]`. Every Markov trace with parameter `z` on the tower `H_n(1)` is

    tr_n(x) = ∑_π x̂(π) · z ^ ((n + 1) − c(π)),

where `x̂` is the image of `x` in the group algebra and `c(π)` is the number of cycles of `π`,
fixed points included. In particular a word in the generators has trace
`z ^ (strands − cycles)`.

This is the algebraic core of Jones 1985, Theorem 15 (`V_L(1) = (−2)^{p−1}`): at `t = 1` the
normalised trace of a braid on `N` strands is `(−2)^{N−1} · tr`, Jones's Markov parameter there
satisfies `(−2)·z = 1`, and the permutation's cycles are the components of the closed braid.
`jones_value_at_one` gives `(−2)^{N−1} · tr = (−2)^{c − 1}`. The passage from braid closures to
links (Markov's theorem) is not proved here.

## Proof

The functional above is a Markov trace family (`atOneTrace`): it is `1` on `1` (the identity has
`n + 1` cycles), cyclic (`πρ` and `ρπ` are conjugate), compatible with the inclusion (extending
`π` by a fixed point adds one cycle), and Markov (multiplying the extension by the top
transposition splices the new point into a cycle, so the count does not change and the exponent
goes up by one). `HeckeCoset.markovTrace_unique` then identifies every Markov trace with it.

Base ring: generic `[CommRing K]`. No `ℝ`, no division.

Cited result: s0273-0979-1985-15304-2#theorem:15 (braid-level form)
-/

namespace QOU.SchurWeyl.MarkovTraceAtOne

open Equiv Equiv.Perm QOU.SchurWeyl Hecke HeckeInclusion HeckeCoset

variable {K : Type*} [CommRing K]

/-- The permutation of the generator `σ_i`: the transposition `(i, i+1)`. -/
def genPerm {n : ℕ} (i : Fin n) : Perm (Fin (n + 1)) := swap i.castSucc i.succ

/-- The image of `σ_i` in the group algebra. -/
noncomputable def genAlg {n : ℕ} (i : Fin n) : MonoidAlgebra K (Perm (Fin (n + 1))) :=
  MonoidAlgebra.of K _ (genPerm i)

theorem genPerm_mul_self {n : ℕ} (i : Fin n) : genPerm i * genPerm i = 1 := by
  simp [genPerm, swap_mul_self]

theorem genPerm_braid {n : ℕ} (i : Fin n) (hi : (i : ℕ) + 1 < n) :
    genPerm i * genPerm (⟨(i : ℕ) + 1, hi⟩ : Fin n) * genPerm i
      = genPerm (⟨(i : ℕ) + 1, hi⟩ : Fin n) * genPerm i * genPerm (⟨(i : ℕ) + 1, hi⟩ : Fin n) := by
  set a : Fin (n + 1) := i.castSucc
  set b : Fin (n + 1) := i.succ
  set c : Fin (n + 1) := (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ
  have hb : (⟨(i : ℕ) + 1, hi⟩ : Fin n).castSucc = b := Fin.ext (by simp [b])
  have hab : a ≠ b := by simp [a, b, Fin.ext_iff]
  have hbc : b ≠ c := by simp [b, c, Fin.ext_iff]
  have hac : a ≠ c := by simp [a, c, Fin.ext_iff]; omega
  simp only [genPerm, hb]
  change swap a b * swap b c * swap a b = swap b c * swap a b * swap b c
  calc swap a b * swap b c * swap a b = swap b a * swap c b * swap b a := by
        rw [swap_comm a b, swap_comm b c]
    _ = swap a c := swap_mul_swap_mul_swap hbc.symm hac.symm
    _ = swap c a := swap_comm a c
    _ = swap b c * swap a b * swap b c := (swap_mul_swap_mul_swap hab hac).symm

theorem genPerm_comm {n : ℕ} (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    genPerm i * genPerm j = genPerm j * genPerm i := by
  have e := swap_apply_apply (genPerm j) i.castSucc i.succ
  have h1 : genPerm j i.castSucc = i.castSucc := swap_apply_of_ne_of_ne
    (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
  have h2 : genPerm j i.succ = i.succ := swap_apply_of_ne_of_ne
    (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
  rw [h1, h2] at e
  change genPerm i = genPerm j * genPerm i * (genPerm j)⁻¹ at e
  calc genPerm i * genPerm j = genPerm j * genPerm i * (genPerm j)⁻¹ * genPerm j := by
        rw [← e]
    _ = genPerm j * genPerm i := by rw [inv_mul_cancel_right]

/-- `H_n(1) → K[S_{n+1}]`, `σ_i ↦ (i, i+1)`. -/
noncomputable def toPerm (n : ℕ) : Hecke K 1 1 n →ₐ[K] MonoidAlgebra K (Perm (Fin (n + 1))) :=
  Hecke.lift K 1 1 n (genAlg (K := K))
    (fun i => by
      simp only [genAlg, ← map_mul, genPerm_mul_self, map_one, sub_self, zero_smul, zero_add,
        mul_one, one_smul])
    (fun i hi => by simp only [genAlg, ← map_mul, genPerm_braid i hi])
    (fun i j h => by simp only [genAlg, ← map_mul, genPerm_comm i j h])

@[simp] theorem toPerm_σ (n : ℕ) (i : Fin n) :
    toPerm (K := K) n (σ K 1 1 n i) = MonoidAlgebra.of K _ (genPerm i) :=
  Hecke.lift_σ K 1 1 n _ _ _ _ i

/-! ## Extension by a fixed point -/

/-- `Fin (n+2) ≃ Option (Fin (n+1))`, the last point to `none`. -/
abbrev E (n : ℕ) : Fin (n + 2) ≃ Option (Fin (n + 1)) := finSuccEquivLast

/-- Extend a permutation of `n + 1` points by fixing the last of `n + 2`. -/
def extHom (n : ℕ) : Perm (Fin (n + 1)) →* Perm (Fin (n + 2)) where
  toFun π := (E n).symm.permCongr (optionCongr π)
  map_one' := by ext x; simp [Equiv.permCongr_apply]
  map_mul' π ρ := by
    ext x
    simp only [Equiv.permCongr_apply, Perm.mul_apply, Equiv.symm_symm, Equiv.apply_symm_apply,
      optionCongr_apply]
    rw [Option.map_map]
    rfl

theorem permCongr_mul' {α β : Type*} (e : α ≃ β) (p r : Perm α) :
    e.permCongr (p * r) = e.permCongr p * e.permCongr r := by
  ext x; simp [Equiv.permCongr_apply]

theorem permCongr_swap' {α β : Type*} [DecidableEq α] [DecidableEq β] (e : α ≃ β) (a b : α) :
    e.permCongr (swap a b) = swap (e a) (e b) := by
  rw [Equiv.permCongr_def]
  exact Equiv.symm_trans_swap_trans a b e

theorem cycleCount_extHom (n : ℕ) (π : Perm (Fin (n + 1))) :
    cycleCount (extHom n π) = cycleCount π + 1 := by
  change cycleCount ((E n).symm.permCongr (optionCongr π)) = _
  rw [cycleCount_permCongr, cycleCount_optionCongr]

theorem extHom_genPerm (n : ℕ) (i : Fin n) :
    extHom n (genPerm i) = genPerm i.castSucc := by
  change (E n).symm.permCongr (optionCongr (swap i.castSucc i.succ)) = _
  rw [optionCongr_swap, permCongr_swap']
  simp only [E, finSuccEquivLast_symm_some]
  rw [genPerm, Fin.succ_castSucc]

/-- Multiplying the extension by the top transposition splices the new point into a cycle. -/
theorem cycleCount_extHom_mul_top (n : ℕ) (π : Perm (Fin (n + 1))) :
    cycleCount (extHom n π * genPerm (Fin.last n)) = cycleCount π := by
  set s := genPerm (Fin.last n)
  have hs : s = (E n).symm.permCongr (swap none (some (Fin.last n))) := by
    rw [permCongr_swap']
    simp [s, genPerm, E, finSuccEquivLast_symm_some, swap_comm]
  have hc : cycleCount (extHom n π * s) = cycleCount (s * extHom n π) := by
    have := cycleCount_conj (extHom n π * s) s
    rw [← this, mul_assoc, mul_assoc, mul_inv_cancel, mul_one]
  rw [hc, hs]
  change cycleCount ((E n).symm.permCongr _ * (E n).symm.permCongr (optionCongr π)) = _
  rw [← permCongr_mul', cycleCount_permCongr]
  exact cycleCount_splice π (Fin.last n)

/-! ## The trace -/

variable (z : K)

/-- The weight of a permutation of `n + 1` points: `z ^ ((n + 1) − cycles)`. -/
noncomputable def wt (n : ℕ) (π : Perm (Fin (n + 1))) : K := z ^ ((n + 1) - cycleCount π)

/-- The linear functional `∑ x̂(π) z ^ ((n+1) − c(π))` on the group algebra. -/
noncomputable def tf (n : ℕ) : MonoidAlgebra K (Perm (Fin (n + 1))) →ₗ[K] K :=
  (Finsupp.linearCombination K (wt z n)).comp (MonoidAlgebra.coeffLinearEquiv K).toLinearMap

theorem tf_single (n : ℕ) (π : Perm (Fin (n + 1))) (r : K) :
    tf z n (MonoidAlgebra.single π r) = r * wt z n π := by
  show Finsupp.linearCombination K (wt z n) (Finsupp.single π r) = _
  rw [Finsupp.linearCombination_single, smul_eq_mul]

theorem tf_mul_comm (n : ℕ) (a b : MonoidAlgebra K (Perm (Fin (n + 1)))) :
    tf z n (a * b) = tf z n (b * a) := by
  induction a using MonoidAlgebra.induction_linear with
  | zero => simp
  | add a a' ha ha' => rw [add_mul, mul_add, map_add, map_add, ha, ha']
  | single π r =>
    induction b using MonoidAlgebra.induction_linear with
    | zero => simp
    | add b b' hb hb' => rw [mul_add, add_mul, map_add, map_add, hb, hb']
    | single ρ s =>
      change tf z n (MonoidAlgebra.single π r * MonoidAlgebra.single ρ s)
        = tf z n (MonoidAlgebra.single ρ s * MonoidAlgebra.single π r)
      rw [MonoidAlgebra.single_mul_single, MonoidAlgebra.single_mul_single, tf_single, tf_single,
        mul_comm s r]
      have h := cycleCount_conj (π * ρ) ρ
      rw [show ρ * (π * ρ) * ρ⁻¹ = ρ * π by group] at h
      rw [wt, wt, h]

theorem tf_mapDomain_ext (n : ℕ) (f : MonoidAlgebra K (Perm (Fin (n + 1)))) :
    tf z (n + 1) (MonoidAlgebra.mapDomainAlgHom K K (extHom n) f) = tf z n f := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f f' hf hf' => rw [map_add, map_add, map_add, hf, hf']
  | single π r =>
    change tf z (n + 1) (MonoidAlgebra.mapDomainAlgHom K K (extHom n) (MonoidAlgebra.single π r))
      = tf z n (MonoidAlgebra.single π r)
    rw [MonoidAlgebra.mapDomainAlgHom_apply, MonoidAlgebra.mapDomain_single, tf_single, tf_single]
    congr 1
    simp only [wt, cycleCount_extHom]
    congr 1
    omega

theorem toPerm_heckeIncl (n : ℕ) :
    (toPerm (K := K) (n + 1)).comp (heckeIncl K 1 1 n)
      = (MonoidAlgebra.mapDomainAlgHom K K (extHom n)).comp (toPerm n) := by
  apply Hecke.hom_ext
  intro i
  simp only [AlgHom.comp_apply, heckeIncl_σ, toPerm_σ, MonoidAlgebra.mapDomainAlgHom_apply,
    MonoidAlgebra.of_apply, MonoidAlgebra.mapDomain_single]
  rw [extHom_genPerm]

theorem tf_mul_top (n : ℕ) (f : MonoidAlgebra K (Perm (Fin (n + 1)))) :
    tf z (n + 1) (MonoidAlgebra.mapDomainAlgHom K K (extHom n) f
        * MonoidAlgebra.of K _ (genPerm (Fin.last n)))
      = z * tf z n f := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f f' hf hf' => rw [map_add, add_mul, map_add, hf, hf', map_add, mul_add]
  | single π r =>
    change tf z (n + 1) (MonoidAlgebra.mapDomainAlgHom K K (extHom n) (MonoidAlgebra.single π r)
        * MonoidAlgebra.of K _ (genPerm (Fin.last n))) = z * tf z n (MonoidAlgebra.single π r)
    rw [MonoidAlgebra.mapDomainAlgHom_apply, MonoidAlgebra.mapDomain_single,
      MonoidAlgebra.of_apply, MonoidAlgebra.single_mul_single, mul_one, tf_single, tf_single]
    simp only [wt, cycleCount_extHom_mul_top]
    have hle : cycleCount π ≤ n + 1 := by
      simpa using cycleCount_le π
    rw [show n + 1 + 1 - cycleCount π = (n + 1 - cycleCount π) + 1 by omega, pow_succ]
    ring

/-- **The Markov trace at `q = 1`**, built from cycle counts. -/
noncomputable def atOneTrace : MarkovTraceFamily K 1 1 z where
  tr n := (tf z n).comp (toPerm (K := K) n).toLinearMap
  tr_one n := by
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_one]
    rw [show (1 : MonoidAlgebra K (Perm (Fin (n + 1)))) = MonoidAlgebra.single 1 1 from rfl,
      tf_single, one_mul, wt, cycleCount_one]
    simp
  tr_cyclic n x y := by
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul]
    exact tf_mul_comm z n _ _
  tr_incl n x := by
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply]
    rw [← AlgHom.comp_apply, toPerm_heckeIncl, AlgHom.comp_apply, tf_mapDomain_ext]
  tr_markov n x := by
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul, toPerm_σ]
    rw [← AlgHom.comp_apply, toPerm_heckeIncl, AlgHom.comp_apply, tf_mul_top]

/-- **Every Markov trace at `q = 1` counts cycles.** -/
theorem tr_eq_tf (U : MarkovTraceFamily K 1 1 z) (n : ℕ) (x : Hecke K 1 1 n) :
    U.tr n x = tf z n (toPerm n x) :=
  markovTrace_unique U (atOneTrace z) n x

/-- **A word in the generators has trace `z ^ (strands − cycles)`.** -/
theorem tr_word (U : MarkovTraceFamily K 1 1 z) (n : ℕ) (ω : List (Fin n)) :
    U.tr n (ω.map (σ K 1 1 n)).prod = z ^ ((n + 1) - cycleCount (ω.map genPerm).prod) := by
  rw [tr_eq_tf, map_list_prod, List.map_map]
  have : (toPerm (K := K) n ∘ σ K 1 1 n) = (MonoidAlgebra.of K _) ∘ genPerm := by
    funext i; simp
  rw [this, ← List.map_map, ← map_list_prod, MonoidAlgebra.of_apply, tf_single, one_mul, wt]

/-- **Jones 1985, Theorem 15, braid-level form.** With Jones's normalisation at `t = 1`, where the
Markov parameter satisfies `(−2)·z = 1`, the normalised trace `(−2)^{N−1} · tr` of a word on
`N = n + 1` strands is `(−2)^{c − 1}`, `c` the number of cycles of its permutation. -/
theorem jones_value_at_one (hz : (-2 : K) * z = 1) (U : MarkovTraceFamily K 1 1 z) (n : ℕ)
    (ω : List (Fin n)) :
    (-2 : K) ^ n * U.tr n (ω.map (σ K 1 1 n)).prod
      = (-2 : K) ^ (cycleCount (ω.map genPerm).prod - 1) := by
  rw [tr_word]
  set c := cycleCount (ω.map genPerm).prod
  have hle : c ≤ n + 1 := by simpa using cycleCount_le (ω.map genPerm).prod
  have hpos : 0 < c := cycleCount_pos _
  set m := n + 1 - c
  have hpow : (-2 : K) ^ n = (-2) ^ (c - 1) * (-2) ^ m := by
    rw [← pow_add]; congr 1; omega
  rw [hpow, mul_assoc, ← mul_pow, hz, one_pow, mul_one]

/-- **The classical limit of the Markov trace, in the normalisation `z = 1/2`.**  If `2 z = 1`,
every Markov trace at `q = 1` of a braid word on `n + 1` strands whose permutation has `c` cycles
is `2 ^ (-(n + 1 - c))`: cleared of the fraction, `2 ^ (n + 1 - c) · tr = 1`. -/
theorem two_pow_mul_tr_word (hz : (2 : K) * z = 1) (U : MarkovTraceFamily K 1 1 z) (n : ℕ)
    (ω : List (Fin n)) :
    (2 : K) ^ ((n + 1) - cycleCount (ω.map genPerm).prod) * U.tr n (ω.map (σ K 1 1 n)).prod = 1 := by
  rw [tr_word, ← mul_pow, hz, one_pow]

end QOU.SchurWeyl.MarkovTraceAtOne

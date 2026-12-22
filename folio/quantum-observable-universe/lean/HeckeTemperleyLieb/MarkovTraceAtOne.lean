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

open Equiv QOU.SchurWeyl Hecke HeckeInclusion HeckeCoset QOU.MathlibExt.PermCycleCount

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

end QOU.SchurWeyl.MarkovTraceAtOne

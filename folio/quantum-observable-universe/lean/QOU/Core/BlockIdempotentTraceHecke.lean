import QOU.Core.BlockIdempotentTrace
import HeckeTemperleyLieb.HeckeMatsumoto

/-!
# The graded trace of `T_w` does not depend on the reduced word

For block idempotents in the Iwahori–Hecke algebra `H_{m+1}(q)`, the graded trace
`tr_M(T_w · ε_l)` of `QOU.Core.BlockIdempotentTrace` is a function of the permutation `w`
alone: the product of the generators along any reduced word for `w` is `T_w`
(Matsumoto's theorem, `QOU.SchurWeyl.HeckeCoset.matsumoto`).
-/

set_option autoImplicit false

namespace QOU.BlockIdempotentTrace

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeCoset

variable {K : Type*} [CommRing K] {q qi : K}

/-- **Value on a reduced word.** Along any reduced word `u` for `w`, the graded trace of the
word product is the graded trace of `T_w`. -/
theorem gradedTrace_reduced_word (m : ℕ) (B : Blocks K (Hecke K q qi m)) (l : ℕ)
    (u : List (Fin m)) (hu : u.length = ninv ((u.map adjT).prod)) :
    B.gradedTrace l ((u.map (σ K q qi m)).prod) = B.gradedTrace l (stdElt m ((u.map adjT).prod)) := by
  rw [prod_σ_of_reduced m u hu]

/-- **Independence of the word.** Two reduced words for the same permutation give the same
graded trace. -/
theorem gradedTrace_word_independent (m : ℕ) (B : Blocks K (Hecke K q qi m)) (l : ℕ)
    (u v : List (Fin m)) (hu : u.length = ninv ((u.map adjT).prod))
    (hv : v.length = ninv ((v.map adjT).prod)) (huv : (u.map adjT).prod = (v.map adjT).prod) :
    B.gradedTrace l ((u.map (σ K q qi m)).prod) = B.gradedTrace l ((v.map (σ K q qi m)).prod) := by
  rw [matsumoto m u v hu hv huv]

end QOU.BlockIdempotentTrace

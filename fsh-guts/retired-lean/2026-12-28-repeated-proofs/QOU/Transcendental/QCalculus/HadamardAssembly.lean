import QOU.Transcendental.QCalculus.HadamardAssembly.HadamardFactorizationUnconditionalStatement
import QOU.Transcendental.QCalculus.HadamardMinimumModulus.SummableSqRpowNeg
import QOU.Transcendental.QCalculus.HadamardQuotient
import QOU.Transcendental.QCalculus.HadamardQuotient.HadamardOfQuotientOrder

/-!
# Hadamard's factorisation theorem, assembled

Beans `qou-n4pv` / `qou-kp89`. This file discharges the class
`HadamardFactorization.HasHadamardFactorization`.

## Proved here (sorry-free, no new axioms)

* **The minimum-modulus degree bound over an arbitrary countable index type.**
  `QOU.Mathlib.HadamardMinimumModulus` proves the degree bound for an infinite
  `ℕ`-indexed zero sequence. The zero enumeration of `QOU.Mathlib.HadamardQuotient`
  is indexed by `zeroIndex f`, which is countable but may be finite or empty. The
  argument does not use infinitude, so it is restated here for `a : ι → ℂ`, `ι`
  countable: partial products along `Finset ι` (`exp_neg_le_norm_canonicalProduct`),
  the Lebesgue-measure choice of separated radii (`exists_separated_radius`, which is
  where countability is used), maximum modulus (`norm_exp_le_of_eq_exp_mul_canonicalProduct`),
  and Borel–Carathéodory + generalised Liouville
  (`exists_polynomial_of_eq_exp_mul_canonicalProduct`). The finite and empty cases are
  covered by the same proof, with no case split.
* **The assembly.** `hadamard_factorization_unconditional_statement`: the exact field
  statement of `HasHadamardFactorization`, from `hadamardQuotient_spec_of_order`
  (`f = q · P`, `q` entire and zero-free), `exists_entire_log` (`q = exp ∘ g`),
  `summable_divisor_mul_rpow_neg` + `summable_zeroSeq_rpow` (convergence exponent), and
  the degree bound above.
* `hadamard_factorization_unconditional : HasHadamardFactorization` (an instance).

## Not proved here

* Nothing about the *genus* being minimal: the genus used is `⌊ρ⌋₊`, which is what the
  class statement asks for (`p ≤ ρ`), not the least admissible genus.
* The constants are explicit and not sharp (inherited from `HadamardMinimumModulus`).

§7c: archimedean (norms, `Real.rpow`, complex analysis on `ℂ`).

This file is split into a chain under `HadamardAssembly/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/

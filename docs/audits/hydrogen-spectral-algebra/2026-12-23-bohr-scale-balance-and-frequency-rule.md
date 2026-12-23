# The Bohr scale balance and the frequency rule (2026-12-23)

Third note of the thread "Close mass, binding and spectra gaps". It bears on `conj:bohr-model-closure`,
items 1 and 2, and on bean `qou-gle4`. Lean only; no paper text or status changes. No measured value enters.

## Literature

Bohr 1913; Rydberg 1890; Pauli 1926 (`E (4C + 1)` constant); Fock 1935. Cited from memory, not re-read.

## 1. The scale balance follows from the radial equation (`QOU/Observations/CoulombScaleBalance.lean`)

The conjecture assumes the energy `K/s² − κ/s` at scale `s`, with `K = τ n²`. Take a bound state of the
radial Coulomb equation and dilate it. Read the scale by `1/s = ⟨1/r⟩`. Then, over a commutative ring:

* on every dilate the normalised energy is `τ n² ⟨1/r⟩² − κ ⟨1/r⟩` (`balance`);
* `n² = kin · norm / inv²` is the same for every `ℓ` with the same `n` (`kin_mul_norm`);
* completing the square gives the level `−κ²/(4τn²)` (`balance_square`).

So, once the Coulomb potential and the operator `−τΔ` are given, item 2 and the form of the balance in item 1
are proved for the bound states. The meaning of the scale matters: read by `⟨1/r²⟩` the coefficient is
`n(2ℓ + 1)/2`, which depends on `ℓ` (`kin_inverse_square`).

Still assumed in item 1: that the potential is the Green function of the aether Laplacian. The thread
"Derive the Coulomb potential and α" narrows that part. The identification of this `n²` with the full-twist
exponent of the diagram `(n − 1)` is an equality of numbers, not a map between the two constructions.

## 2. The frequency rule (`QOU/Observations/BohrFrequencyRule.lean`)

* If the transition conserves the total energy, and the photon energy adds to the atom's, then `w = E_m − E_n`
  wherever the amplitude is non-zero (`frequency_rule`, `photon_energy`), and Rydberg's formula follows (`rydberg`).
* If the level is read by the full twist, which is central on the strands of the atom, no element of the braid
  algebra on those strands joins two levels (`central_no_transition`). This includes the photon word.

The second result is a limit on the plan in bean `qou-gle4`: the photon word acting on the atom's own strands
cannot be the emission operator. The photon needs its own strands, or the level needs another reading.
The two premises of the first result stay assumed.

## 3. Not done

Bonds between nucleons that are not neighbours (`qou-rf43`): their sign is known from an exact computation
(`2026-11-22-light-nuclei-a2-a3-gg-chain.md`), not from a Lean proof. It was not attempted here.

# Mesons: reading quark generation on meson strands: no-go without a label slot

Date 2026-12-26 (22:2xZ). Requested from "Run the stability epic on SM and 8-fold gaps" §11. No measured mass
is used or compared.

## Premises (all from main, fixed before the argument)
- def:pion π⁺ = σ₀² ∈ B₂ (strands u, d̄); def:kaon K⁺ = σ₀² (strands u, s̄).
- def:quark: generation g ∈ {1,2,3} is "the generation of the lepton it descends from". The block says that no
  crossing or strand datum of 𝓑₃ carries it, so it is "recorded on the strand" as a bare label.
- Leptons: generation k = linking number of T(2,2k) (#9945, "generations = jet levels"; linking-number ladder).
- S5 ladder (EquivariantGenerationBridge): a C5 charge that is additive in the linking number k (no instance).
- Labelled trace (N30, retired into N34): labels in C_colour ⊠ C_weak, with no generation slot.

## Results
1. **Link readouts are blind to which strand is which.** The closure of σ₀² is the Hopf link. Its two
   components are exchanged by an isotopy, so every invariant of the closed link (linking number, framings, jet
   level, the C5 charge of the S5 ladder) takes the same value on both strands. A link readout cannot give u
   generation 1 and s̄ generation 2.
2. **What a link readout would say.** The jet level / linking readout of σ₀² is k = 1. Read per strand, it
   would put both quarks of K⁺ at generation 1, which contradicts def:strange-quark (g = 2). The S5 charge is a
   function of k, so it inherits the same problem.
3. **So the generation can only enter as a label.** A mass readout that separates K⁺ from π⁺ needs the
   generation in the strand label set: a generation slot in the labelled trace, i.e. labels in
   C_colour ⊠ C_weak ⊠ C_gen. That is a change to a core definition (def:labelled-mass-trace / N34), and it
   needs Carl's tap.
4. **The slot does not fix the size.** With a slot, the factor carried by a generation-g strand is still a free
   function F(g). The natural premise, "a strand carries the per-strand factor of the lepton link it descends
   from", would read F(g) off the lepton ladder T(2,2g). That is a further premise, and it is not on main.

## Old kaon model
rem/def meson-kaon-pion-hecke-seifert (mass-archimedean-realisation) uses a different kaon model, σ₁⁵ with
T(2,5) against T(2,3). It clashes with def:kaon = σ₀². This PR retires it to fsh-guts (owner tap 22:48:34Z).

## Verdict
No-go: quark generation cannot be read on meson strands from the word, the jet level or the S5 ladder. It can
only enter as a label slot (a core-definition change), and the size of the splitting would still be a premise.

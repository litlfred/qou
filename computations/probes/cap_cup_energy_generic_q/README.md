# Cap and cup energy away from q = 1

Exact sympy scripts for `docs/audits/2027-01-02-cap-cup-energy-generic-q.md`.

- `arc.py`: builds the braiding on `V^⊗3` (`d = 2`) and computes `Z(t) = Tr(t^H ρ(β))` for the electron, muon, tau and proton words. It checks the split `Z = A s₃ + B s₂₁` and prints the mean label weight `dZ/Z` at `t = q`.
- `gen_cofactors.py`: finds the cofactors of `q qi - 1` that the Lean proofs use.
- `gen_lean.py`: writes the first version of `QOU/MassTheory/ArcEnergyGenericQ.lean`. The committed file was then tidied by hand.

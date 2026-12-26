# Preregistration: α formation of ²¹⁰Po and ²¹²Po with the model's own pairing force

Bean `qou-o6v0`. Committed before the code. Known beforehand: the needed values, the constant-gap results,
and that this force is 14 to 16 times weaker than the gap production uses. So a failure is expected.

## Rule (no gap and no strength put in)

* One pair of each species outside ²⁰⁸Pb, or two neutron holes for ²¹⁰Po. Pair state `Σ c_j |j², 0⟩`: the
  lowest state of `2 e_j − M`, with `e_j` the arm's level energies and `M` the pair matrix of the pairing
  thread (`model-pairing-force-input.json`, isospin-1 bond only, on-site repulsion left out).
* For the holes the energies change sign and the matrix of the shell 82 to 126 is used.
* `F_s = Σ_j |c_j| √(singlet share · squared bracket)` over the orbits of oscillator shell `s` (the most
  favourable signs); `S = Σ share(2a, 2b) F²_a/P_a · F²_b/P_b` over shells 5 and 6.

## Predictions

* L1: the lowest orbit carries more than 95 % of each pair.
* L2: `S(²¹²Po)` is below its constant-gap value 0.0061.
* L3: the ratio of ²¹²Po to ²¹⁰Po is above 1.6, since weaker pairing separated the two in the earlier scan.
* L4: `S(²¹²Po)` stays more than a factor 5 below 0.069, the needed value with the bond edge.

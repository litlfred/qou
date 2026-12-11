# Modular C++ solver (degrees ≥ 10)

`assoc.cpp` uses the same conventions and normal form as `../even_associator.py`, modulo a prime
`P < 2^62`. It reproduces the exact degree 6 result and checks the natural degree-8 point in about
1 s (the Python version takes about 4 min for degree 8).

    g++ -O2 -std=c++17 -o assoc assoc.cpp
    ./assoc P 10 psi_lower.txt solve > sol10_P.txt   # about 80 s, about 5 GB RAM
    ./assoc P 10 psi_through_deg10.txt check         # prints "defects 0 0"
    ./assoc P 11 psi_through_deg10.txt check         # odd degree, needs no psi_11: "defects 0 0"

Degree 10: 99 Lyndon unknowns, 56 822 equations, rank 98, consistent. Rationals come from
`recon.py` (CRT over three primes, rational reconstruction, checked against a fourth).
`natural10.py` picks the natural point `t ≡ −1/7 (mod 1)` on the `grt₁` line. The common
denominator is `D(10)/6`. `phi10.py` writes `../even_natural_associator_deg10.json`.
Degree 12 (335 unknowns) needs more RAM than 15 GB; degree 11 already peaks at about 6 GB.
The modular checks are a computation, not a proof. The Lean pentagon check is bean qou-rat8, step 1.

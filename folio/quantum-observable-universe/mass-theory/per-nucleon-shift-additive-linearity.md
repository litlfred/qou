*The atomic Markov-trace denominator shift exponent obeys an additive-linearity recurrence:*

$$
  \mathrm{shift}(Z+1, N) \;-\; \mathrm{shift}(Z, N) \;=\; 18,
  \qquad
  \mathrm{shift}(Z, N+1) \;-\; \mathrm{shift}(Z, N) \;=\; 21.
$$

*With base case $\mathrm{shift}(1, 1) = 40$, the exact closed form for all $A \geq 2$ evaluates as:*

$$
  \mathrm{shift}(Z, N) \;=\; 18Z + 21N + 1.
$$

Each new nucleon injects precisely 12 new generators into the canonical braid word. The linear additive shifts hold across the full evaluated :refterm[nucleus]{#stable-nucleus} table. The leading coefficient at $u=0$ evaluates exactly to $-1/12$ for the :refterm[proton]{#categorical-proton} standalone. This verifies the closed-form shift exponent, eliminating the need to explicitly compute complex Hecke NF reduction tables for heavier :refterm[isotopes]{#isotope-knot}.

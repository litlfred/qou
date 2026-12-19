# Findings: KL (C_w) vs T_w basis conditioning, n=4 (bean qou-3y4s, issue #10379)

Scope (a): this probe, as run, does not support the bean's hope; it excludes no ingredient.

Run: `python3 -I probe.py 4 10`, q = 1.10997858275138, length-40 words, 10 random words per cell, 15-digit working arithmetic against an 80-digit truth. Output in `probe.out.txt`.

| words | T basis digits kept (min / mean) | C basis digits kept (min / mean) |
|---|---|---|
| sigma_i only | 14.89 / 14.90 | 11.62 / 12.19 |
| sigma_i and sigma_i^-1 | 12.62 / 13.41 | 11.70 / 12.58 |

Q3: the C-basis matrices of the plain generators sigma_i have 39 negative entries at n=4, so the generators themselves are not KL-positive.

Reading. The C basis loses about 2.7 digits on positive words and about 0.8 on mixed words, so the preregistered prediction (no advantage on mixed words) holds and the hoped-for advantage on positive words does not appear. Caveats, all of which limit the claim: (1) the C-basis matrices here are P R P^-1 built in 15-digit arithmetic, so the change of basis costs digits itself; a fair test builds C-basis data exactly and rounds once. (2) KL positivity (Elias-Williamson) is about the products C_s C_w, with C_s = q^-1/2 (T_s + 1) type elements, not about sigma_i; a test of positivity should multiply C_s elements, which this probe does not. (3) mpmath at 15 digits is not hecke-engine's MPFR code. (4) n=5 was started and not finished within the time given, so only n=4 is reported.

Next honest step if wanted: multiply C_s generators with exactly-built C-basis matrices at n=4,5 in the Rust MPFR path. Bean qou-3y4s stays open.

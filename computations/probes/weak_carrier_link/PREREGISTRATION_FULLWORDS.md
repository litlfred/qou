# Preregistration: full gamma-gamma words (3 strands, H3) in the pair matrix
Written before probe_fullwords.py ran. Words (corpus, qbeta_one_sided_weak_vertex_probe.py): core V^3=[s0,s1^-1]x3 (6 letters, the
gamma-gamma core), quark letters u=s_g, d=s_g^-1, mixed UD=s_g-h/2, gluon pair s0 s0; proton=core+[u,UD0,UD1]+gluon (11 letters),
neutron=core+[UD0,UD0,d1]+gluon. Electron s0s1s0, positron=its inverse, photon 1+f0 s0+f1 s1+f01 s0 s1^-1 (take f=1 each).
All live on 3 strands, so every pair is (m,k)=(3,3), not the 1/2/3 shortcuts of the earlier matrix.
Expectations:
F1 every full word has strand count 3; a quark or neutrino alone is a LETTER inside a 3-strand word, not its own strand.
F2 the earlier (1,1),(1,2) rows have no full-word analogue; the only pair type is (3,3) with channel exponents in {-18..18}.
F3 words differ by block support: record trace and Frobenius norm on irreps (3),(2,1),(1^3) at q0.
F4 proton and neutron differ only in the tail, so they share block support on (3) and (1^3) up to numbers; test with numbers.
F5 pair monodromy depends on the word only through which (lambda,mu) block pairs it populates, so charge/flavour still not visible
   in the monodromy exponents; the difference lives in block amplitudes. Negative if amplitudes equal for p and n on all blocks.

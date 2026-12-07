---
doc_id: 210811825v1
doc_title: "Properties of Eigenvalues on Riemann Surfaces with Large Symmetry Groups"
section_id: sec-022-freefem-code-for-genus-4
section_title: "FreeFEM++ Code for Genus 4"
section_number: null
pages: 144-150
source_pdf: 2108.11825v1.pdf
source_sha256: 1c2a4b317d6239c5
toc_source: outline
doc_brief: "Properties of Eigenvalues on Riemann Surfaces with Large Symmetry Groups — 26 sections: Front matter; Introduction; Background"
---
> Re-extracted 2026-12-07 from the PDF text layer (pdftotext -layout), replacing an OCR pass that garbled the group presentation and Table E.1. Page snapshots: `../snapshots/page-144.png` … `page-150.png`. Structured extract: `../appendix-e-bring.json`. The FreeFEM code listing keeps pdftotext's letter spacing.

Appendix E

FreeFEM++ Code for Genus 4




                      Figure E.1: Fundamental polygon for Bring’s surface


   The most symmetric surface of genus 4 is Bring’s surface (also referred to as Bring’s
curve) [71]. It can be obtained by associating the sides of a hyperbolic icosagon of
area 12π, as shown in Figure E.1. Similarly to the Bolza surface and Klein quartic, we
conjecture that because it has maximal symmetry among hyperbolic surfaces of genus 4,
it also maximizes the first positive eigenvalue of the Laplace-Beltrami operator among
surfaces of this class. In this appendix, we provide a finite element code for computing the
first 100 eigenvalues of Bring’s surface, along with the output, shown in Table E.1, which


                                             134
lists the eigenvalues and their predicted multiplicities based on the numerical results.
The FreeFEM++ code follows the same style as that in earlier appendices; please refer
to Appendix C for comments on how to interpret it.
    The fundamental polygon for Bring’s surface can be tessellated by 240 (2, 4, 5) tri-
angles. The group actions that provide maps between the triangles in this tessellation
give the 240 symmetries of Bring’s surface. Note that this means Bring’s surface is not a
Hurwitz surface (recall Theorem 1.30), and that there does not exist a Hurwitz surface
of genus 4. The generators of the group satisfy the following relations

                        hr, s, t | r5 = s2 = t2 = rtrt = stst = (rs)4 = (sr3 sr2 )2 = ei,

where r is rotation of order 5 about the center of the fundamental icosagon, s is rotation
of order 2 about a vertex where 4 triangles meet in the tessellation by (2, 4, 5) triangles,
and t is a reflection in the real line (see [71] for more details on this group). The final
piece of code in this appendix shows analysis of this finitely presented group in GAP. In
particular, we see that it is isomorphic to S5 × Z2 , and show its character table.
int n = 30;
i n t nev = 1 0 0 ;

s t r i n g fnm=" b r i n g s −s u r f a c e −E i g e n v a l u e s −n30−nev100 . t x t " ; // f i l e name f o r s a v i n g

r e a l cx = 1 . 0 0 1 5 6 ;
r e a l cy = 0 . 1 7 1 7 8 ;
real r = 0.180621;

real   s = 0.837843;
real   theta = 0.138855;
real   x01 = s ∗ c o s ( t h e t a ) ;
real   y01 = s ∗ s i n ( t h e t a ) ;
real   x02 = s ∗ c o s ( p i /5− t h e t a ) ;
real   y02 = s ∗ s i n ( p i /5− t h e t a ) ;
real   x03 = s ∗ c o s ( p i /5+ t h e t a ) ;
real   y03 = s ∗ s i n ( p i /5+ t h e t a ) ;
real   x04 = s ∗ c o s ( 2 ∗ p i /5− t h e t a ) ;
real   y04 = s ∗ s i n ( 2 ∗ p i /5− t h e t a ) ;
real   x05 = s ∗ c o s ( 2 ∗ p i /5+ t h e t a ) ;
real   y05 = s ∗ s i n ( 2 ∗ p i /5+ t h e t a ) ;
real   x06 = s ∗ c o s ( 3 ∗ p i /5− t h e t a ) ;
real   y06 = s ∗ s i n ( 3 ∗ p i /5− t h e t a ) ;
real   x07 = s ∗ c o s ( 3 ∗ p i /5+ t h e t a ) ;
real   y07 = s ∗ s i n ( 3 ∗ p i /5+ t h e t a ) ;
real   x08 = s ∗ c o s ( 4 ∗ p i /5− t h e t a ) ;
real   y08 = s ∗ s i n ( 4 ∗ p i /5− t h e t a ) ;
real   x09 = s ∗ c o s ( 4 ∗ p i /5+ t h e t a ) ;
real   y09 = s ∗ s i n ( 4 ∗ p i /5+ t h e t a ) ;
real   x10 = s ∗ c o s ( 5 ∗ p i /5− t h e t a ) ;
real   y10 = s ∗ s i n ( 5 ∗ p i /5− t h e t a ) ;
real   x11 = s ∗ c o s ( 5 ∗ p i /5+ t h e t a ) ;
real   y11 = s ∗ s i n ( 5 ∗ p i /5+ t h e t a ) ;
real   x12 = s ∗ c o s ( 6 ∗ p i /5− t h e t a ) ;
real   y12 = s ∗ s i n ( 6 ∗ p i /5− t h e t a ) ;
real   x13 = s ∗ c o s ( 6 ∗ p i /5+ t h e t a ) ;
real   y13 = s ∗ s i n ( 6 ∗ p i /5+ t h e t a ) ;
real   x14 = s ∗ c o s ( 7 ∗ p i /5− t h e t a ) ;
real   y14 = s ∗ s i n ( 7 ∗ p i /5− t h e t a ) ;



                                                                         135
real    x15 =      s ∗ c o s ( 7 ∗ p i /5+ t h e t a ) ;
real    y15 =      s ∗ s i n ( 7 ∗ p i /5+ t h e t a ) ;
real    x16 =      s ∗ c o s ( 8 ∗ p i /5− t h e t a ) ;
real    y16 =      s ∗ s i n ( 8 ∗ p i /5− t h e t a ) ;
real    x17 =      s ∗ c o s ( 8 ∗ p i /5+ t h e t a ) ;
real    y17 =      s ∗ s i n ( 8 ∗ p i /5+ t h e t a ) ;
real    x18 =      s ∗ c o s ( 9 ∗ p i /5− t h e t a ) ;
real    y18 =      s ∗ s i n ( 9 ∗ p i /5− t h e t a ) ;
real    x19 =      s ∗ c o s ( 9 ∗ p i /5+ t h e t a ) ;
real    y19 =      s ∗ s i n ( 9 ∗ p i /5+ t h e t a ) ;
real    x20 =      s∗ cos ( theta ) ;
real    y20 =      s ∗ s i n (− t h e t a ) ;

b o r d e r G1 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=cx+r ∗ c o s ( t ) ; y=cy+r ∗ s i n ( t ) ; } ;
b o r d e r G2 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=c o s ( p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( p i /5)∗( − cy−r ∗ s i n ( t ) ) ;
       y=s i n ( p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( p i /5)∗( − cy−r ∗ s i n ( t ) ) ; } ;
b o r d e r G3 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=c o s ( p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ;
       y=s i n ( p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ; } ;
b o r d e r G4 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=c o s ( 2 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 2 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ;
       y=s i n ( 2 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 2 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ; } ;
b o r d e r G5 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=c o s ( 2 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 2 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ;
       y=s i n ( 2 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 2 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ; } ;
b o r d e r G6 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=c o s ( 3 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 3 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ;
       y=s i n ( 3 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 3 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ; } ;
b o r d e r G7 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=c o s ( 3 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 3 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ;
       y=s i n ( 3 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 3 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ; } ;
b o r d e r G8 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=c o s ( 4 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 4 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ;
       y=s i n ( 4 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 4 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ; } ;
b o r d e r G9 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=c o s ( 4 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 4 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ;
       y=s i n ( 4 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 4 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ; } ;
b o r d e r G10 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=c o s ( p i ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( p i )∗( − cy−r ∗ s i n ( t ) ) ;
       y=s i n ( p i ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( p i )∗( − cy−r ∗ s i n ( t ) ) ; } ;
b o r d e r G11 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=c o s ( p i ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( p i ) ∗ ( cy+r ∗ s i n ( t ) ) ;
       y=s i n ( p i ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( p i ) ∗ ( cy+r ∗ s i n ( t ) ) ; } ;
b o r d e r G12 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=c o s ( 6 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 6 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ;
       y=s i n ( 6 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 6 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ; } ;
b o r d e r G13 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=c o s ( 6 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 6 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ;
       y=s i n ( 6 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 6 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ; } ;
b o r d e r G14 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=c o s ( 7 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 7 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ;
       y=s i n ( 7 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 7 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ; } ;
b o r d e r G15 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=c o s ( 7 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 7 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ;
       y=s i n ( 7 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 7 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ; } ;
b o r d e r G16 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=c o s ( 8 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 8 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ;
       y=s i n ( 8 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 8 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ; } ;
b o r d e r G17 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=c o s ( 8 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 8 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ;
       y=s i n ( 8 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 8 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ; } ;
b o r d e r G18 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=c o s ( 9 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 9 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ;
       y=s i n ( 9 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 9 ∗ p i /5)∗( − cy−r ∗ s i n ( t ) ) ; } ;
b o r d e r G19 ( t =7∗ p i / 5 , 4 ∗ p i / 5 ) { x=c o s ( 9 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t )) − s i n ( 9 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ;
       y=s i n ( 9 ∗ p i / 5 ) ∗ ( cx+r ∗ c o s ( t ))+ c o s ( 9 ∗ p i / 5 ) ∗ ( cy+r ∗ s i n ( t ) ) ; } ;
b o r d e r G20 ( t =4∗ p i / 5 , 7 ∗ p i / 5 ) { x=cx+r ∗ c o s ( t ) ; y=−cy−r ∗ s i n ( t ) ; } ;

p l o t (G1( n)+G2( n)+G3( n)+G4( n)+G5( n)+G6( n)+G7( n)+G8( n)+G9( n)+G10 ( n)+G11 ( n)+G12 ( n)+G13 ( n )
       +G14 ( n)+G15 ( n)+G16 ( n)+G17 ( n)+G18 ( n)+G19 ( n)+G20 ( n ) ) ; mesh
Th=b u i l d m e s h (G1( n)+G2( n)+G3( n)+G4( n)+G5( n)+G6( n)+G7( n)+G8( n)+G9( n)+G10 ( n)+G11 ( n)+G12 ( n )
       +G13 ( n)+G14 ( n)+G15 ( n)+G16 ( n)+G17 ( n)+G18 ( n)+G19 ( n)+G20 ( n ) , f i x e b o r d e r=true ) ;
p l o t (Th , w a i t=true , f i l l =true ) ;

f e s p a c e Vh(Th , P2 , p e r i o d i c = [ [ 1 , ( c o s ( p i / 1 0 ) ) ∗ ( y−y01 ) −( s i n ( p i / 1 0 ) ) ∗ ( x−x01 ) ] ,
        [ 1 4 , ( c o s ( 3 ∗ p i / 1 0 ) ) ∗ ( y−y14 ) −( s i n ( 3 ∗ p i / 1 0 ) ) ∗ ( x−x14 ) ] ,
        [ 3 , ( c o s ( 3 ∗ p i / 1 0 ) ) ∗ ( y−y03 ) −( s i n ( 3 ∗ p i / 1 0 ) ) ∗ ( x−x03 ) ] ,
        [ 1 2 , ( c o s ( p i / 1 0 ) ) ∗ ( y−y12 ) −( s i n ( p i / 1 0 ) ) ∗ ( x−x12 ) ] ,
        [ 5 , ( c o s ( 5 ∗ p i / 1 0 ) ) ∗ ( y−y05 ) −( s i n ( 5 ∗ p i / 1 0 ) ) ∗ ( x−x05 ) ] ,
        [ 1 8 , ( c o s ( 7 ∗ p i / 1 0 ) ) ∗ ( y−y18 ) −( s i n ( 7 ∗ p i / 1 0 ) ) ∗ ( x−x18 ) ] ,




                                                                                 136
       [ 7 , ( c o s ( 7 ∗ p i / 1 0 ) ) ∗ ( y−y07 ) −( s i n ( 7 ∗ p i / 1 0 ) ) ∗ ( x−x07 ) ] ,
       [ 1 6 , ( c o s ( 5 ∗ p i / 1 0 ) ) ∗ ( y−y16 ) −( s i n ( 5 ∗ p i / 1 0 ) ) ∗ ( x−x16 ) ] ,
       [ 9 , ( c o s ( 9 ∗ p i / 1 0 ) ) ∗ ( y−y09 ) −( s i n ( 9 ∗ p i / 1 0 ) ) ∗ ( x−x09 ) ] ,
       [ 2 , ( c o s ( 1 1 ∗ p i / 1 0 ) ) ∗ ( y−y02 ) −( s i n ( 1 1 ∗ p i / 1 0 ) ) ∗ ( x−x02 ) ] ,
       [ 1 1 , ( c o s ( 1 1 ∗ p i / 1 0 ) ) ∗ ( y−y11 ) −( s i n ( 1 1 ∗ p i / 1 0 ) ) ∗ ( x−x11 ) ] ,
       [ 2 0 , ( c o s ( 9 ∗ p i / 1 0 ) ) ∗ ( y−y20 ) −( s i n ( 9 ∗ p i / 1 0 ) ) ∗ ( x−x20 ) ] ,
       [ 1 3 , ( c o s ( 1 3 ∗ p i / 1 0 ) ) ∗ ( y−y13 ) −( s i n ( 1 3 ∗ p i / 1 0 ) ) ∗ ( x−x13 ) ] ,
       [ 6 , ( c o s ( 1 5 ∗ p i / 1 0 ) ) ∗ ( y−y06 ) −( s i n ( 1 5 ∗ p i / 1 0 ) ) ∗ ( x−x06 ) ] ,
       [ 1 5 , ( c o s ( 1 5 ∗ p i / 1 0 ) ) ∗ ( y−y15 ) −( s i n ( 1 5 ∗ p i / 1 0 ) ) ∗ ( x−x15 ) ] ,
       [ 4 , ( c o s ( 1 3 ∗ p i / 1 0 ) ) ∗ ( y−y04 ) −( s i n ( 1 3 ∗ p i / 1 0 ) ) ∗ ( x−x04 ) ] ,
       [ 1 7 , ( c o s ( 1 7 ∗ p i / 1 0 ) ) ∗ ( y−y17 ) −( s i n ( 1 7 ∗ p i / 1 0 ) ) ∗ ( x−x17 ) ] ,
       [ 1 0 , ( c o s ( 1 9 ∗ p i / 1 0 ) ) ∗ ( y−y10 ) −( s i n ( 1 9 ∗ p i / 1 0 ) ) ∗ ( x−x10 ) ] ,
       [ 1 9 , ( c o s ( 1 9 ∗ p i / 1 0 ) ) ∗ ( y−y19 ) −( s i n ( 1 9 ∗ p i / 1 0 ) ) ∗ ( x−x19 ) ] ,
       [ 8 , ( c o s ( 1 7 ∗ p i / 1 0 ) ) ∗ ( y−y08 ) −( s i n ( 1 7 ∗ p i / 1 0 ) ) ∗ ( x−x08 ) ] ] ) ;

Vh u1 , u2 ;
r e a l sigma = 0 . 0 0 0 0 1 ;
v a r f op ( u1 , u2)= i n t 2 d (Th ) ( dx ( u1 ) ∗ dx ( u2)+ dy ( u1 ) ∗ dy ( u2)− sigma ∗ u1 ∗ u2 ) ;
v a r f b ( [ u1 ] , [ u2 ] ) = i n t 2 d (Th ) ( ( 4 ∗ u1 ∗ u2 )/(1 − x^2−y ^ 2 ) ^ 2 ) ;

m a t r i x OP= op (Vh , Vh , s o l v e r=Crout , f a c t o r i z e = 1 ) ;
m a t r i x B=b (Vh , Vh , s o l v e r=CG, e p s=1e − 2 0 ) ;

r e a l [ i n t ] ev ( nev ) ;
Vh [ i n t ] eV ( nev ) ;

i n t k=E i g e n V a l u e (OP, B , sym=true , sigma=sigma , v a l u e=ev , v e c t o r=eV , t o l =1e −10 , maxit =0 , ncv = 0 ) ;
f o r ( i n t i =0; i <k ; i ++) {
u1=eV [ i ] ;
r e a l gg = i n t 2 d (Th ) ( dx ( u1 ) ∗ dx ( u1 ) + dy ( u1 ) ∗ dy ( u1 ) ) ; r e a l mm= i n t 2 d (Th ) ( u1 ∗ u1 ) ;

// cout <<"−−−−"<< i <<""<<ev [ i ]<<" e r r="
//<<i n t 2 d (Th)(4/(1 − x^2−y ^2)^2) << " −−− "<<e n d l ;                             p l o t (eV [ i ] ,cmm="Eigen Vector "+ i +" v a l e u r ="
     + ev [ i ] , w a i t =1 , v a l u e = 1 ) ;

o f s t r e a m Eva ( fnm , append ) ;
Eva << ev [ i ] << " \n" ;

}


      The following shows the GAP analysis of the symmetry group of Bring’s surface.
Please refer to Appendix A for details on how to interpret this code.
gap> f := FreeGroup ( 3 ) ;
< f r e e group on t h e g e n e r a t o r s [ f 1 , f 2 , f 3 ]>
gap> g := f / [ f . 1 ^ 5 , f . 2 ^ 2 , f . 3 ^ 2 , f . 1 ∗ f . 3 ∗ f . 1 ∗ f . 3 , f . 2 ∗ f . 3 ∗ f . 2 ∗ f . 3 ,
       ( f .1∗ f . 2 ) ^ 4 , ( f .2∗ f .1^3∗ f .2∗ f . 1 ^ 2 ) ^ 2 ] ;
<f p group on t h e g e n e r a t o r s [ f 1 , f 2 , f 3 ]>
gap> Order ( g ) ;
240
gap> S t r u c t u r e D e s c r i p t i o n ( g ) ;
"C2␣x␣ S5 "
gap> R e q u i r e P a c k a g e ( " r e p s n " ) ; ;
gap> D i s p l a y ( C h a r a c t e r T a b l e ( g ) ) ;
CT1


           2     4    3     4     2     3     2     1     3    2     3     2       1     4     4
           3     1    1      .    1     1     1     .     .    1      .    1       .     .     1
           5     1     .     .    .     .     .     1     .     .     .     .      1     .     1




                                                                                   137
              1 a 2 a 2b 6 a 2 c 3 a 5 a 4 a 6b 4b 6 c 10 a 2d 2 e
         2P 1 a 1 a 1 a 3 a 1 a 3 a 5 a 2d 3 a 2d 3 a              5a 1a 1a
         3P 1 a 2 a 2b 2 c 2 c 1 a 5 a 4 a 2 a 4b 2 e 10 a 2d 2 e
         5P 1 a 2 a 2b 6 a 2 c 3 a 1 a 4 a 6b 4b 6 c               2 e 2d 2 e
         7P 1 a 2 a 2b 6 a 2 c 3 a 5 a 4 a 6b 4b 6 c 10 a 2d 2 e


X. 1            1    1    1     1    1     1   1   1   1   1   1     1    1   1
X. 2            1 −1 −1         1    1     1   1 −1 −1     1 −1    −1     1 −1
X. 3            1 −1      1 −1 −1          1   1 −1 −1 −1      1     1    1   1
X. 4            1    1 −1 −1 −1            1   1   1   1 −1 −1     −1     1 −1
X. 5            4 −2       .    1 −2       1 −1    .   1   .   1   −1     .   4
X. 6            4    2     . −1      2     1 −1    . −1    .   1   −1     .   4
X. 7            4    2     .    1 −2       1 −1    . −1    . −1      1    . −4
X. 8            4 −2       . −1      2     1 −1    .   1   . −1      1    . −4
X. 9            5    1    1     1    1 −1      . −1    1 −1 −1       .    1   5
X. 1 0          5 −1      1 −1 −1 −1           .   1 −1    1 −1      .    1   5
X. 1 1          5 −1 −1         1    1 −1      .   1 −1 −1     1     .    1 −5
X. 1 2          5    1 −1 −1 −1 −1             . −1    1   1   1     .    1 −5
X. 1 3          6    . −2       .    .     .   1   .   .   .   .     1 −2     6
X. 1 4          6    .    2     .    .     .   1   .   .   .   .   −1 −2 −6
gap> C o n j u g a c y C l a s s e s ( g ) ;
[ < i d e n t i t y . . . > ^G, f 1 ^2∗( f 1 ^2∗ f 2 )^2∗ f 1 ∗ f 2 ∗ f 1 ∗ f 3 ^G, f 3 ^G,
   f 1 ^2∗( f 1 ^2∗ f 2 )^2∗ f 1 ∗ f 2 ∗ f 1 ^G, f 2 ^G, f 1 ^3∗( f 1 ∗ f 2 )^2∗ f 1 ^4^G, f 1 ^G,
   f 1 ^2∗( f 1 ^2∗ f 2 )^2∗ f 1 ∗ f 2 ∗ f 3 ^G, f 2 ∗ f 1 ^4∗ f 3 ^G, f 2 ∗ f 1 ^G,
   f 1 ^3∗( f 1 ∗ f 2 )^2∗ f 1 ^3∗ f 3 ^G, f 1 ^3∗( f 1 ∗ f 2 )^2∗ f 1 ^2∗ f 3 ^G, f 1 ∗ ( f 1 ∗ f 2 )^2∗ f 1 ^4^G,
   ( f 1 ∗ f 2 ∗ f 1 )^3∗ f 2 ∗ f 3 ^G ]




                                                                    138
         Eigenvalue    Numerical multiplicity
           1.91556                6
           2.78954                5
           5.89883                5
           7.3379                 5
           8.26099                4
           8.55338                6
           13.2289                6
           13.5082                4
           15.1462                4
           17.0459                6
           17.7721                5
           19.0882                6
           22.5953                4
           24.3521                5
           24.6075                4
           28.0573                6
           28.5767                6
           29.6861                4
           31.4013                5

Table E.1: First positive eigenvalues of Bring’s surface




                          139
Appendix F

Mathematica Code for Bolza Surface

The following block of code helps us to choose the optimal value of L to define the
spectral function h(t) in Section 3.4. We first define “lemult” as the ordered list of
lengths of geodesics in the length spectrum, using the formula in Section 3.2, along with
their multiplicities. Note that only the multiplicity of the first length in the spectrum is
precise; all others have been calculated numerically. Also note that whilst the multiplicity
of the systole of the Bolza surface is 12, here we are concerned about moving along the
geodesic in both a positive and negative direction, so we double the multiplicity to take
this into account. We then use “les” to flatten this into one list, rather than a list of pairs,
where each length appears multiple times.
   We define the spectral function
                                                                                     4
                                                                            sin Lx
                                                       h(x, L) =                           ,
                                                                              Lx
along with its Fourier transform g(ξ, L), and the derivative of the Fourier transform,
gd(x, L). Note that all of these are functions of L as well as the usual variable.
   For a given value of L, the function “multbound” calculates the bound on the mul-
tiplicity of the first eigenvalue, using the method described in Section 3.4. Finally, we
can use Mathematica’s “DiscretePlot” function to plot the bounds on m given by “mult-
bound(L)” for values of L between 0.4 and 1, with a step size of 0.01. The output is
                                           93
shown in Figure F.1, where we see that L = 100 gives the lowest bound.

l e m u l t = {{2 ArcCosh [ 1 + S q r t [ 2 ] ] , 2 4 } , {2 ArcCosh [ 3 + 2 S q r t [ 2 ] ] ,
     2 4 } , {2 ArcCosh [ 5 + 3 S q r t [ 2 ] ] , 4 8 } , {2 ArcCosh [ 7 + 5 S q r t [ 2 ] ] ,
     9 6 } , {2 ArcCosh [ 9 + 6 S q r t [ 2 ] ] , 4 8 } , {2 ArcCosh [ 9 + 7 S q r t [ 2 ] ] ,
     4 8 } , {2 ArcCosh [ 1 1 + 8 S q r t [ 2 ] ] , 8 } , {2 ArcCosh [ 1 3 + 9 S q r t [ 2 ] ] ,
     96}};


l e s = Flatten [
    Table [ Table [ l e m u l t [ [ i ] ] [ [ 1 ] ] , {k , 1 , l e m u l t [ [ i ] ] [ [ 2 ] ] } ] , { i , 1 ,
       8}]];


                                                                       140

from frows import *
n=4
kept=nf_words(n,(0,1,2),6)
bad=0
for i in range(24):
    for j in range(24):
        a=trace(hmul(kept[i][1],kept[j][1],n),n); b=trace(hmul(kept[j][1],kept[i][1],n),n)
        if a!=b: bad+=1
print("tr(ab)!=tr(ba) pairs:",bad)
print("tr(s1)=",trace(word_vec((0,),3),3),"z=",z)
print("tr(s1 s2)=",trace(word_vec((0,1),3),3),"z^2=",z*z)

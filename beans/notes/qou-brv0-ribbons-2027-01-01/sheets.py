from PIL import Image
def st(n,fs,h=0):
    a=[Image.open(f).convert('RGB') for f in fs];w=max(i.width for i in a);o=Image.new('RGB',(w,sum(i.height for i in a)),'#fbf8f1');y=0
    for i in a:o.paste(i,(0,y));y+=i.height
    o.save(n)
    if h:o.resize((o.width//2,o.height//2)).save('p'+n[5:])
st('styles.png',['s-satin.png','s-thread.png','s-flat.png'])
st('sheet1.png',['m1.png'],1);st('sheet2.png',['m2.png','m3.png'],1);st('sheet3.png',['g1.png','g2.png'],1)

from PIL import Image,ImageDraw
from math import sin,cos
import random
rng=random.Random(44)
atlas=Image.new("RGBA",(1536,768))
for n in range(6):
 im=Image.new("RGBA",(512,384))
 d=ImageDraw.Draw(im)
 palettes=[('#f79183','#ffde9e','#007978','#11444e'),('#6db5ec','#ffe69c','#237e91','#243351'),('#a79cd7','#ffc8ae','#946486','#392f50'),('#88d8cd','#fce4b5','#487867','#1e3946'),('#ef935e','#ffe1b3','#e76854','#64384d'),('#7ca7bf','#e8f4dc','#3a8573','#193849')]
 a,b,c,e=palettes[n]
 def rgb(h):return bytes.fromhex(h[1:])
 for y in range(290):
  d.line((0,y,512,y),tuple(round(i+(j-i)*y/290)for i,j in zip(rgb(a),rgb(b))))
 d.ellipse((300,42,423,165),'#fff4d5')
 for x in range(0,512,24):
  y=rng.randint(165,218)
  d.rectangle((x,y,x+24,265),c)
  for yy in range(y+8,236,14):d.rectangle((x+4,yy,x+9,yy+4),b)
 d.rectangle((0,235,512,384),e)
 d.rectangle((71,160,397,301),'#fff1d2')
 d.rectangle((72,166,397,186),'#f6b785')
 d.rectangle((50,147,417,166),e)
 if n%2:d.polygon([(49,148),(230,73),(418,148)],e)
 else:
  d.rectangle((115,89,287,145),'#ffecd3')
  d.rectangle((99,77,303,95),e)
  d.rectangle((140,100,260,143),c)
 for x in (94,180,266):
  d.rectangle((x,196,x+73,286),e)
  d.rectangle((x+6,203,x+66,279),c)
  d.polygon([(x+6,204),(x+50,204),(x+6,256)],b)
  d.line((x+34,200,x+34,284),e,5)
 d.rectangle((55,288,421,303),'#f2c397')
 d.polygon([(110,312),(510,312),(512,384),(0,384)],'#5cc3bd')
 for j in range(33):
  x=rng.randint(96,510);y=rng.randint(315,383)
  d.line((x,y,x+rng.randint(9,65),y),'#c4f4dd',2)
 for x,y,r in [(423,91,97),(26,157,63)]:
  d.polygon([(x,y),(x-25,321),(x-6,321),(x+7,y)],e)
  for k in range(9):
   t=k*.69
   d.polygon([(x,y),(x+.58*r*cos(t)-14*sin(t),y+.45*r*sin(t)-28),(x+r*cos(t),y+.78*r*sin(t)+14),(x+.45*r*cos(t),y+.4*r*sin(t))],e)
 mask=Image.new('L',im.size)
 ImageDraw.Draw(mask).rounded_rectangle((0,0,511,383),42,fill=255)
 im.putalpha(mask)
 atlas.paste(im,(512*(n%3),384*(n//3)))
atlas.save('scripts/vicebnb_stays.png')
im=Image.new('RGBA',(512,512));d=ImageDraw.Draw(im)
d.rounded_rectangle((0,0,511,511),106,fill='#ff385c')
d.line([(91,236),(256,102),(421,236)],'white',34,joint='curve')
d.line([(138,240),(138,373),(374,373),(374,240)],'white',32)
d.ellipse((210,206,302,298),'white')
d.polygon([(231,277),(281,277),(298,371),(214,371)],'white')
im.resize((128,128),Image.Resampling.LANCZOS).save('scripts/vicebnb.png')

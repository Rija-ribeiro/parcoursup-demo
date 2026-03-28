proc searchValue(
  f: proc(x:float): float,  # la fonction que nous voulons étudier
  value: float,                # l'image don nous voulons l'antécédant
  xmin: float,              # la plus petite borne de l'interval sur lequel f est continue
  xmax: float,           # la plus grande borne de l'interval sur lequel f est continue
  precision: float,  # la précision que nous voulons ateindre
):float =
  var (xmin, xmax) = (xmin, xmax)    # pour que xmin et xmax soient éditables
  let increasing = f(xmin)<f(xmax)     # f est croissante si xmin<xmax eq. f(xmin)<f(xmax)
  while abs(xmax-xmin)>precision:   # tant que la présision n'est pas ateinte
    let xmid = (xmin+xmax)*0.5           # on calcule le x central
    if (f(xmid)<value) xor increasing:
      xmax = xmid
    else:
      xmin = xmid
  return (xmin+xmax)*0.5 # on retourne le x centrale

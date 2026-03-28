from os import paramStr
type
  Card=seq[int]

let n:int = ord(paramStr(1)[0])-ord('0')
let q = n-1


var deck:seq[Card]
block:
  var card:Card
  for i in 0..n-1:
    card.add(i)
  deck.add(card)

for i in 0..q-1:
  var card:Card = @[0]
  for j in 0..q-1:
    card.add(n + q*i + j)
  deck.add(card)

for a in 0..q-1:
  for b in 0..q-1:
    var card:Card = @[a+1]
    for k in 0..q-1:
      card.add(n + q * k + ((a * k + b) mod q))
    deck.add(card)

for card in deck:
  echo card


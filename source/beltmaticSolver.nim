from strutils import parseInt, split
from os import paramStr
import std/tables
const MAX = 1000000


func `**`(n, exp:int):int =
  if n == 0: return 1
  result = 1
  for i in 0..exp-1:
    result *= n
    if abs(result) >= MAX:
      return 1

type
  Operation=enum
    extract, plus, multiplied, minus, divided, modulo, exponent
  Path = object
    left, right, len:int
    op:Operation
  Tree = Table[int, Path]

func get_keys(tree:Tree):seq[int] =
  for key in keys(tree):
    result.add(key)

proc echoStack(tree:Tree, number:int, tabs:seq[bool] = @[]) =
  let path = tree[number]
  let left = path.left
  let right = path.right
  let op = path.op
  var line:string
  for i in 0..len(tabs)-2:
    if tabs[i]:
      line &= "  ┃"
    else:
      line &= "   "
  if len(tabs)==0:
    discard
  elif tabs[^1]: line &= "  ┠╴"
  else: line &= "  ┖╴"

  if op == extract:
    line &= $number
    echo line
  else:
    line &= $number & " = " & $left & " " & $op & " " & $right
    echo line
    tree.echoStack(left, tabs&true)
    tree.echoStack(right, tabs&false)

func generateChildren(tree:var Tree, operations:seq[Operation]) =
  let keys = get_keys(tree)
  for left in keys:
    for right in keys:
      for op in operations:
        var res:int
        case op:
          of extract: continue
          of plus: res = left+right
          of multiplied: res = left*right
          of minus: res = left-right
          of divided:
            if right==0: continue
            res = left div right
          of modulo:
            if right==0: continue
            res = left mod right
          of exponent: res = left**right
        var path:Path
        path.len = tree[left].len + tree[right].len + 1
        if abs(res) >= MAX: continue
        if res in tree:
          if path.len>tree[res].len: continue
        path.left = left
        path.right = right
        path.op = op
        tree[res] = path

# TODO help




var mainTree:Tree

var allowedOperations:seq[Operation] = @[]
for c in paramStr(1):
  case c:
    of '+': allowedOperations.add(plus)
    of '*': allowedOperations.add(multiplied)
    of '-': allowedOperations.add(minus)
    of '/': allowedOperations.add(divided)
    of '%': allowedOperations.add(modulo)
    of '^': allowedOperations.add(exponent)
    else: discard

for i in 1..paramStr(2).parseInt():
  mainTree[i] = default(Path)

let target = paramStr(3).parseInt()

while target notin mainTree:
  mainTree.generateChildren(allowedOperations)

mainTree.echoStack(target)

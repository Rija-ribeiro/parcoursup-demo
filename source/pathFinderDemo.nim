import pathFinder, std/tables
from os import paramStr
from strutils import split, parseFloat

const ONE_WAY_CHAR = "~"
const TWO_WAY_CHAR = "="

var mainWorld:World
var nodesId:Table[string, int]
var names:Table[int, string]

proc createNode(name:string) =
  if nodesId.hasKey(name): return
  let id = mainWorld.newNode()
  names[id] = name
  nodesId[name] = id

echo "init mapp"
for line in readFile("pathFinderMapp").split("\n"):
  if line=="": continue

  let args = line.split(' ')
  let wayType = args[0]

  createNode(args[1])
  createNode(args[2])

  let id1 = nodesId[args[1]]
  let id2 = nodesId[args[2]]

  let length = parseFloat(args[3])

  if wayType == ONE_WAY_CHAR:
    mainWorld.addOneWay(id1, id2, length)
  else:
    mainWorld.addTwoWay(id1, id2, length)

echo "search path"
echo paramStr(1)
for id in mainWorld.searchPath(nodesId[paramStr(1)], nodesId[paramStr(2)]):
  echo names[id]
